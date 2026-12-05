# Architecture

How the parts of BookEasy fit together and how they talk to each other. The diagrams follow the first two levels of the [C4 model](https://c4model.com), and are written in [Mermaid](https://mermaid.js.org), so GitHub draws them from the text in this file.

## 1. System context

BookEasy as one box, with the people who use it and the outside services it depends on.

```mermaid
flowchart TB
    customer(["Customer<br/>Books courts and pays deposits"])
    owner(["Owner<br/>Manages a business and its bookings"])
    admin(["Admin<br/>Approves new businesses"])

    bookeasy["<b>BookEasy</b><br/>Online booking platform for<br/>Sri Lankan small businesses"]

    payhere["PayHere<br/>Online payments"]
    resend["Resend<br/>Email delivery"]
    gemini["Gemini API<br/>Large language model"]
    sms["SMS / WhatsApp provider<br/>(later)"]

    customer -->|"Books slots, pays, chats"| bookeasy
    owner -->|"Manages courts, prices and bookings"| bookeasy
    admin -->|"Reviews businesses"| bookeasy

    bookeasy -->|"Takes deposit payments"| payhere
    bookeasy -->|"Sends confirmations and reminders"| resend
    bookeasy -->|"Understands and answers chat messages"| gemini
    bookeasy -.->|"Sends reminders (later)"| sms
```

## 2. Containers

The separately running parts inside BookEasy. Every arrow is labelled with how the parts communicate. Dashed lines are planned for later.

```mermaid
flowchart LR
    subgraph clients["Clients"]
        web["Web app<br/>Next.js"]
        mobile["Mobile app<br/>Flutter"]
    end

    subgraph system["BookEasy"]
        api["Backend API<br/>Spring Boot"]
        ai["AI service<br/>Python, FastAPI"]
        db[("PostgreSQL<br/>with pgvector")]
        redis[("Redis")]
    end

    payhere["PayHere"]
    resend["Resend"]
    gemini["Gemini API"]
    sms["SMS provider"]

    web -->|"REST (HTTPS, JSON)<br/>WebSocket (STOMP)"| api
    mobile -->|"REST (HTTPS, JSON)<br/>WebSocket (STOMP)"| api
    web -->|"Redirect to checkout"| payhere

    api -->|"SQL (Spring Data JPA)"| db
    api -->|"Slot holds, 5-minute expiry"| redis
    api -->|"Chat messages (REST)"| ai
    ai -->|"Tool calls: check slots, book (REST)"| api
    ai -->|"Vector search (SQL)"| db
    ai -->|"Prompts (HTTPS)"| gemini

    payhere -->|"Payment webhook (HTTPS)"| api
    api -->|"Emails (HTTPS)"| resend
    api -.->|"Later"| sms
```

| Container | Technology | Responsibility | Hosted on (free tier) |
|---|---|---|---|
| Web app | Next.js, TypeScript | Public booking pages, owner dashboard, admin pages | Vercel |
| Mobile app | Flutter | Booking and "My bookings" for customers | Built as an APK |
| Backend API | Java 21, Spring Boot | All business rules: accounts, businesses, bookings, payments, notifications | Render |
| AI service | Python, FastAPI | Chat assistant in Sinhala, Tamil and English, using RAG and tool calling | Render |
| PostgreSQL | PostgreSQL with pgvector | Main data store (see the [database design](../database/README.md)) | Neon |
| Redis | Redis | Short-lived slot holds while a customer pays | Upstash |

## 3. How the parts communicate

| Method | How it works | Used for |
|---|---|---|
| **REST** (HTTPS, JSON) | The client sends a request and waits for the response | Almost everything: loading slots, booking, the dashboard, admin actions |
| **WebSocket** (STOMP) | A connection that stays open, so the server can push updates | Live slot grid (US-09) and the owner's live schedule (US-18) |
| **Webhook** | An outside service calls BookEasy's API when something happens | PayHere reports that a payment succeeded or failed (US-26) |
| **Scheduled job** | Code in the backend that runs on a timer | Sending reminders 2 hours before a booking (US-27) |
| **SQL and Redis commands** | The backend reads and writes its data stores | Bookings in PostgreSQL, slot holds in Redis |

## 4. Booking flow

What happens when a customer books a court online with a deposit (US-09 to US-12, US-26, US-27).

```mermaid
sequenceDiagram
    autonumber
    actor C as Customer
    participant W as Web app
    participant A as Backend API
    participant R as Redis
    participant D as PostgreSQL
    participant P as PayHere
    participant E as Resend

    C->>W: Open the booking link
    W->>A: GET free and booked slots for a date
    A->>D: Read courts, opening hours and bookings
    A-->>W: Slot grid

    C->>W: Pick Court 2 at 7 pm
    W->>A: POST hold for the slot
    A->>R: Create the hold with a 5-minute expiry
    alt Someone else already holds the slot
        A-->>W: 409 Conflict, slot unavailable
    else Hold created
        A-->>W: 201 Created
    end

    C->>W: Enter name and phone number, confirm
    W->>A: POST booking
    A->>D: Insert booking as PENDING_PAYMENT
    Note over D: The exclusion constraint rejects<br/>any overlapping booking
    A-->>W: Booking reference and checkout details
    W->>P: Redirect to PayHere checkout
    C->>P: Pay the deposit

    P->>A: Webhook: payment succeeded
    A->>A: Verify the PayHere signature
    A->>D: Booking CONFIRMED, payment SUCCESS,<br/>create confirmation and reminder notifications
    A->>R: Release the hold
    A-)W: WebSocket push: Court 2 at 7 pm is booked
    P-->>C: Return to the confirmation page

    Note over A,E: A scheduled job sends notifications when they are due
    A->>E: Send the confirmation email, then the reminder 2 hours before
```

If the business does not take deposits, there is no PayHere step: the booking is confirmed straight away, marked "Pay at venue", and its notifications are created at the same time. If the payment fails, or the customer does not pay within 5 minutes, the booking is marked `EXPIRED` and the slot becomes free again.

## 5. Architecture decisions

### A modular monolith, not microservices
The backend is a single Spring Boot application, divided into modules inside it: accounts, businesses, resources, bookings, payments and notifications. Each module keeps its own code and only uses other modules through their public services.

Microservices would add network calls between services, separate deployments, distributed transactions and harder debugging. They pay off when many teams work on one system. For a single developer they add cost without benefit. If one module ever needs to scale on its own, the clear module boundaries make it possible to move it out later.

### One separate AI service, in Python
The best libraries for working with language models, embeddings and RAG are in Python, so the AI assistant runs as its own FastAPI service. It is the only part of the system outside the monolith.

### The backend is the only entry point
The web and mobile apps only talk to the backend API. They never connect to the database, Redis or the AI service directly. Authentication (JWT), authorisation and validation therefore happen in one place.

### Only the backend creates bookings
When a customer books by chat (US-30), the AI service calls the backend's booking API through tool calling. It never writes to the bookings table itself. This means every booking, whether from the web page, the owner's dashboard or the chat, follows the same rules: the slot hold, the deposit and the double-booking check. The AI service only uses the database for its own vector search data.

### Two layers of protection against double booking
1. **Redis slot hold:** when a customer starts to book, the slot is held for 5 minutes, so a second customer cannot start paying for the same slot (US-11).
2. **PostgreSQL exclusion constraint:** the database rejects any booking whose time overlaps an active booking for the same court, even if two requests arrive at the same moment (US-10). This is the final guarantee.

### Payments are confirmed by webhook, not by the browser
A customer could close the browser after paying, or fake a "payment succeeded" page. The booking is only confirmed when PayHere calls the backend's webhook, and the backend checks PayHere's signature before trusting it.

### Free hosting for every part
Every container runs on a free tier (Vercel, Render, Neon, Upstash and Resend), so the project costs nothing to run. One trade-off: Render's free services sleep after 15 minutes without traffic, so the first request after a quiet period is slow.

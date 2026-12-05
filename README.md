# BookEasy

> 🚧 **In development.** I'm building this project step by step and sharing progress on LinkedIn.

**A multi-business booking platform for Sri Lankan small businesses, with an AI booking assistant that speaks Sinhala, Tamil and English.**

BookEasy gives sports courts, salons, clinics and vehicle service centres their own booking link and dashboard. Customers book in seconds from a link shared on WhatsApp or Instagram, with nothing to install.

![Java](https://img.shields.io/badge/Java_21-ED8B00?logo=openjdk&logoColor=white)
![Spring Boot](https://img.shields.io/badge/Spring_Boot-6DB33F?logo=springboot&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?logo=postgresql&logoColor=white)
![Redis](https://img.shields.io/badge/Redis-DC382D?logo=redis&logoColor=white)
![Next.js](https://img.shields.io/badge/Next.js-000000?logo=nextdotjs&logoColor=white)
![TypeScript](https://img.shields.io/badge/TypeScript-3178C6?logo=typescript&logoColor=white)
![FastAPI](https://img.shields.io/badge/FastAPI-009688?logo=fastapi&logoColor=white)
![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?logo=docker&logoColor=white)

---

## The problem

Many small businesses in Sri Lanka still take bookings through phone calls, WhatsApp messages and paper diaries. This causes:

- double bookings and forgotten appointments
- no-shows, because there are no reminders or deposits
- owners spending hours answering messages instead of serving customers
- customers waiting without knowing when it will be their turn

Large hospitals and car dealers have booking apps. Small, independent businesses have nothing simple or affordable.

## The solution

| For customers | For business owners |
|---|---|
| Book from a link, with nothing to install | A booking page to share on WhatsApp, Instagram and Facebook |
| See free slots in real time | A dashboard to manage bookings, staff and resources |
| Pay online or at the venue | Online advance payments to reduce no-shows |
| Get SMS, WhatsApp and email reminders | Reports on bookings and income |
| Book by chatting with an AI assistant in Sinhala, Tamil or English | An AI assistant that answers customer questions around the clock |

## Business types

The platform is built around a generic **resource + time slot** model, so new business types can be added as modules.

| Business type | What customers book | Special features | Status |
|---|---|---|---|
| 🏟️ Indoor sports courts | A court for an hour | Live court grid, instant slot locking, recurring weekly bookings | MVP (in progress) |
| 💇 Salons and barbers | A stylist for a service | Stylist selection, deposits for bridal packages | Planned |
| 🩺 Clinics | A token in the doctor's queue | Live token queue updates | Future |
| 🚗 Vehicle service centres | A service bay | Job status updates, digital service reminders | Future |

## Planned architecture

```mermaid
flowchart LR
    web["Web app<br/>Next.js"] -->|"REST + WebSocket"| api["Backend API<br/>Spring Boot"]
    mobile["Mobile app<br/>Flutter"] -->|"REST + WebSocket"| api
    api -->|"SQL"| db[("PostgreSQL<br/>with pgvector")]
    api -->|"Slot holds"| redis[("Redis")]
    api <-->|"Chat and tool calls (REST)"| ai["AI service<br/>FastAPI"]
    ai -->|"Prompts"| gemini["Gemini API"]
    payhere["PayHere"] -->|"Payment webhook"| api
    api -->|"Emails"| resend["Resend"]
```

The backend is a modular monolith and the only entry point for the apps. A separate Python service runs the AI assistant. See the [architecture documentation](docs/architecture/README.md) for the full diagrams, the booking flow and the reasons behind each decision, and the [database design](docs/database/README.md) for the ERD.

Key technical decisions are recorded as [Architecture Decision Records](docs/adr/), starting with [ADR-001: Use PostgreSQL](docs/adr/001-use-postgresql.md).

## Tech stack

| Layer | Technologies |
|---|---|
| Backend | Java 21, Spring Boot, Spring Security (JWT), Spring Data JPA, Flyway, WebSockets |
| Database | PostgreSQL (with exclusion constraints and pgvector), Redis |
| Web | Next.js, TypeScript, Tailwind CSS, shadcn/ui, TanStack Query |
| AI | Python, FastAPI, Gemini API, RAG, tool calling |
| Mobile | Flutter, Riverpod |
| DevOps | Docker, Docker Compose, GitHub Actions |
| Testing | JUnit 5, Mockito, Jest, Playwright |
| Hosting | Vercel, Render, Neon, Upstash (all free tiers) |

## Project structure

| Folder | Contents |
|---|---|
| [`backend/`](backend) | Spring Boot REST API |
| [`web/`](web) | Next.js web app: booking pages and owner dashboard |
| [`ai-service/`](ai-service) | Python FastAPI AI service |
| [`mobile/`](mobile) | Flutter customer app |
| [`e2e-tests/`](e2e-tests) | Playwright end-to-end tests |
| [`infra/`](infra) | Infrastructure as code |
| [`docs/`](docs) | Architecture, database design, decision records and learning log |

## Roadmap

- [ ] Phase 0: Project setup
- [ ] Phase 1: Planning and design (field research, user stories, database design, architecture)
- [ ] Phase 2: Backend API with double-booking prevention
- [ ] Phase 3: Web frontend
- [ ] Phase 4: Real-time features, payments and notifications
- [ ] Phase 5: Docker, CI/CD and deployment
- [ ] Phase 6: AI booking assistant
- [ ] Phase 7: Mobile app and test automation
- [ ] Phase 8: Salon module and launch

## Running locally

Setup instructions will be added once the first services are built. The goal is to run the whole system with one command:

```bash
docker compose up
```

## Author

Built by **Sanduni Herath** · [GitHub](https://github.com/SanduniHerath)

## License

This project is licensed under the [MIT License](LICENSE).

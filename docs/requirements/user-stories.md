# MVP User Stories

User stories for the BookEasy MVP: **online booking for indoor sports courts** (futsal, indoor cricket, badminton). They are based on the [field research](../research/field-research.md), and each story notes the research problem it helps solve.

## Research problems

| # | Problem |
|---|---|
| P1 | No-shows cause lost income |
| P2 | Booking only works by phone |
| P3 | No digital record of bookings |

## Roles

| Role | Who | Notes |
|---|---|---|
| **Customer** | A player booking a court | Can book as a guest with a name and phone number. An account is optional |
| **Owner** | The court or stadium owner | Manages the business, courts, prices and bookings |
| **Admin** | The BookEasy platform administrator | Approves new businesses |

## Priorities (MoSCoW)

- **Must:** the MVP does not work without it
- **Should:** important, built right after the core MVP
- **Could:** nice to have if time allows

## Story map

| ID | Story | Role | Epic | Priority | Solves |
|---|---|---|---|---|---|
| US-01 | Register as an owner | Owner | E1 Accounts | Must | – |
| US-02 | Log in and log out | All | E1 Accounts | Must | – |
| US-03 | Create a business profile | Owner | E2 Business setup | Must | P2 |
| US-04 | Get a shareable booking link | Owner | E2 Business setup | Must | P2 |
| US-05 | Add and manage courts | Owner | E3 Courts and pricing | Must | P3 |
| US-06 | Set opening hours and slot length | Owner | E3 Courts and pricing | Must | P2 |
| US-07 | Set court prices | Owner | E3 Courts and pricing | Must | P2 |
| US-08 | View a business's booking page | Customer | E4 Booking | Must | P2 |
| US-09 | See free and booked slots | Customer | E4 Booking | Must | P2 |
| US-10 | Book a free slot as a guest | Customer | E4 Booking | Must | P2 |
| US-11 | Hold a slot while paying | Customer | E4 Booking | Must | P3 |
| US-12 | Get a booking confirmation | Customer | E4 Booking | Must | P1 |
| US-13 | Cancel my booking | Customer | E4 Booking | Must | P1 |
| US-14 | Use the booking page in my language | Customer | E4 Booking | Should | P2 |
| US-15 | See my bookings in an account | Customer | E4 Booking | Should | – |
| US-16 | Book the same slot every week | Customer | E4 Booking | Should | P2 |
| US-17 | Split the payment with my team | Customer | E4 Booking | Could | – |
| US-18 | See today's schedule | Owner | E5 Booking management | Must | P3 |
| US-19 | Add a phone booking | Owner | E5 Booking management | Must | P2, P3 |
| US-20 | Cancel a booking for a customer | Owner | E5 Booking management | Must | P3 |
| US-21 | Mark a booking as a no-show | Owner | E5 Booking management | Must | P1 |
| US-22 | Block a slot | Owner | E5 Booking management | Should | P3 |
| US-23 | See a customer's booking history | Owner | E5 Booking management | Should | P1 |
| US-24 | See booking and income reports | Owner | E5 Booking management | Should | P1, P3 |
| US-25 | Set a deposit for bookings | Owner | E6 Payments | Must | P1 |
| US-26 | Pay a deposit online | Customer | E6 Payments | Must | P1 |
| US-27 | Get a reminder before my booking | Customer | E7 Notifications | Must | P1 |
| US-28 | Approve new businesses | Admin | E8 Admin | Must | – |
| US-29 | Ask questions in a chat | Customer | E9 AI assistant | Should | P2 |
| US-30 | Book a court by chatting | Customer | E9 AI assistant | Should | P2 |

**Totals:** 21 Must, 8 Should, 1 Could.

---

## E1 Accounts

### US-01 Register as an owner
> As an **owner**, I want to **register an account** so that **I can set up my business on BookEasy**.

**Priority:** Must

**Acceptance criteria**
1. **Given** I enter my name, email, phone number and a password of at least 8 characters, **when** I register, **then** my owner account is created and I am logged in.
2. **Given** an account already uses my email, **when** I try to register, **then** I see "An account with this email already exists" and no account is created.
3. **Given** a required field is empty or invalid, **when** I submit the form, **then** I see which field to fix.

### US-02 Log in and log out
> As a **user**, I want to **log in and log out** so that **only I can access my account**.

**Priority:** Must

**Acceptance criteria**
1. **Given** my email and password are correct, **when** I log in, **then** I am taken to the page for my role (owner dashboard, admin page or my bookings).
2. **Given** my password is wrong, **when** I log in, **then** I see "Incorrect email or password" and stay logged out.
3. **Given** I am logged in, **when** I log out, **then** I can no longer open pages that need a login.

---

## E2 Business setup

### US-03 Create a business profile
> As an **owner**, I want to **create a profile for my business** so that **customers can find my courts and book online**.

**Priority:** Must · **Solves:** P2

**Acceptance criteria**
1. **Given** I enter the business name, business type, address, contact number and description, **when** I save, **then** the business is created with the status "Pending approval".
2. **Given** my business is pending approval, **when** customers open its booking link, **then** they see that it is not yet open for bookings.
3. **Given** I upload a logo or photo, **when** I save, **then** it appears on the booking page.

### US-04 Get a shareable booking link
> As an **owner**, I want a **booking link for my business** so that **I can share it on WhatsApp, Instagram and Facebook instead of taking bookings by phone**.

**Priority:** Must · **Solves:** P2

**Acceptance criteria**
1. **Given** my business is approved, **when** I open my dashboard, **then** I see my booking link (for example `bookeasy.app/galaxy-futsal`) with a copy button.
2. **Given** two businesses have the same name, **when** their links are created, **then** each link is still unique.
3. **Given** a customer opens the link, **when** the page loads, **then** it works without logging in or installing an app.

---

## E3 Courts and pricing

### US-05 Add and manage courts
> As an **owner**, I want to **add, edit and deactivate my courts** so that **customers only see courts they can actually book**.

**Priority:** Must · **Solves:** P3

**Acceptance criteria**
1. **Given** I enter a court name and sport (for example "Court 2, badminton"), **when** I save, **then** the court appears on my booking page.
2. **Given** a court is under repair, **when** I deactivate it, **then** customers can no longer book it, and its existing bookings are kept.
3. **Given** a court has future bookings, **when** I try to delete it, **then** I am asked to deactivate it instead.

### US-06 Set opening hours and slot length
> As an **owner**, I want to **set my opening hours and the length of each booking slot** so that **customers can only book when the courts are open**.

**Priority:** Must · **Solves:** P2

**Acceptance criteria**
1. **Given** I set opening hours for each day of the week (for example 6:00 am to 11:00 pm), **when** customers view the court grid, **then** they only see slots within those hours.
2. **Given** I set the slot length to 60 minutes, **when** customers view the court grid, **then** slots are shown in 1-hour blocks.
3. **Given** a day is set as closed, **when** customers view that date, **then** they see that the business is closed.

### US-07 Set court prices
> As an **owner**, I want to **set an hourly price for each court** so that **customers see the price before they book**.

**Priority:** Must · **Solves:** P2

**Acceptance criteria**
1. **Given** I set a price in LKR for a court, **when** customers view a slot, **then** they see the price for that slot.
2. **Given** I change a price, **when** I save, **then** new bookings use the new price and existing bookings keep their original price.

**Later (Should):** different prices for peak hours, such as weekday evenings and weekends.

---

## E4 Booking (customer)

### US-08 View a business's booking page
> As a **customer**, I want to **see a business's courts, prices, opening hours and location** so that **I can decide where and when to play**.

**Priority:** Must · **Solves:** P2

**Acceptance criteria**
1. **Given** I open a booking link, **when** the page loads, **then** I see the business name, photo, address, contact number, courts, prices and opening hours.
2. **Given** I open the page on a phone, **when** it loads, **then** everything is readable without zooming or scrolling sideways.

### US-09 See free and booked slots
> As a **customer**, I want to **see which slots are free on a chosen date** so that **I can pick a time without calling the stadium**.

**Priority:** Must · **Solves:** P2

**Acceptance criteria**
1. **Given** I choose a date, **when** the court grid loads, **then** I see every court's slots marked as free, booked or blocked.
2. **Given** a slot is in the past, **when** I view the grid, **then** I cannot select it.
3. **Given** someone else books a slot while I am viewing the grid, **when** the booking is made, **then** the slot changes to booked on my screen without refreshing the page.

### US-10 Book a free slot as a guest
> As a **customer**, I want to **book a free slot with just my name and phone number** so that **I get a guaranteed time to play without creating an account**.

**Priority:** Must · **Solves:** P2

**Acceptance criteria**
1. **Given** a slot is free, **when** I select it, enter my name and phone number and confirm, **then** the booking is created.
2. **Given** a slot has just been booked by someone else, **when** I try to book it, **then** I see "This slot is no longer available" and no booking is created.
3. **Given** two customers try to book the same slot at the same moment, **when** both requests arrive, **then** only one booking is created.
4. **Given** my phone number is not a valid Sri Lankan number, **when** I submit, **then** I am asked to correct it.

### US-11 Hold a slot while paying
> As a **customer**, I want the **slot held for me while I pay** so that **nobody else takes it before I finish**.

**Priority:** Must · **Solves:** P3

**Acceptance criteria**
1. **Given** I have selected a free slot, **when** I go to payment, **then** the slot is held for me for 5 minutes and other customers see it as unavailable.
2. **Given** I do not finish paying within 5 minutes, **when** the time runs out, **then** the slot becomes free again.
3. **Given** I cancel the payment, **when** I go back, **then** the slot becomes free again straight away.

### US-12 Get a booking confirmation
> As a **customer**, I want a **confirmation with my booking details** so that **I know my booking is real and can show it at the venue**.

**Priority:** Must · **Solves:** P1

**Acceptance criteria**
1. **Given** my booking is confirmed, **when** the confirmation page opens, **then** I see a booking reference, the business, court, date, time, price and deposit paid.
2. **Given** I gave an email address, **when** the booking is confirmed, **then** I also receive the confirmation by email, with a link to cancel the booking.

### US-13 Cancel my booking
> As a **customer**, I want to **cancel my booking if my plans change** so that **the slot can be given to someone else instead of staying empty**.

**Priority:** Must · **Solves:** P1

**Acceptance criteria**
1. **Given** my booking starts more than the owner's cancellation time away (default 6 hours), **when** I cancel using my cancellation link, **then** the booking is cancelled and the slot becomes free.
2. **Given** my booking starts within the cancellation time, **when** I try to cancel, **then** I see that I need to contact the business directly.
3. **Given** I paid a deposit, **when** I cancel in time, **then** I see the owner's refund policy.

### US-14 Use the booking page in my language
> As a **customer**, I want to **use the booking page in Sinhala, Tamil or English** so that **I can book comfortably in the language I prefer**.

**Priority:** Should · **Solves:** P2

**Acceptance criteria**
1. **Given** I choose a language, **when** the page reloads, **then** all the page text is shown in that language, and my choice is remembered on my next visit.

### US-15 See my bookings in an account
> As a **customer**, I want to **create an account and see my upcoming and past bookings** so that **I don't have to keep every confirmation message**.

**Priority:** Should

**Acceptance criteria**
1. **Given** I have an account, **when** I book while logged in, **then** the booking appears in "My bookings".
2. **Given** I open "My bookings", **when** the page loads, **then** I see upcoming bookings first, then past ones.

### US-16 Book the same slot every week
> As a **customer** who plays with a regular group, I want to **book the same slot every week** so that **I don't have to book again each time**.

**Priority:** Should · **Solves:** P2

**Acceptance criteria**
1. **Given** I choose "Repeat weekly" for a number of weeks, **when** I confirm, **then** a booking is created for each week where the slot is free, and I am told about any weeks where it is not.

### US-17 Split the payment with my team
> As a **customer** booking for a team, I want to **share a payment link with my teammates** so that **everyone pays their share**.

**Priority:** Could

---

## E5 Booking management (owner)

### US-18 See today's schedule
> As an **owner**, I want to **see all of today's bookings by court** so that **I know who is coming and when, without checking a notebook**.

**Priority:** Must · **Solves:** P3

**Acceptance criteria**
1. **Given** I open my dashboard, **when** it loads, **then** I see today's bookings for each court in time order, with the customer's name, phone number and payment status.
2. **Given** I choose another date, **when** the schedule loads, **then** I see that day's bookings.
3. **Given** a customer books online, **when** the booking is confirmed, **then** it appears on my schedule without refreshing the page.

### US-19 Add a phone booking
> As an **owner**, I want to **add bookings that customers make by phone** so that **all bookings are in one schedule and online customers cannot take the same slot**.

**Priority:** Must · **Solves:** P2, P3

**Acceptance criteria**
1. **Given** a customer calls me, **when** I add a booking with their name, phone number, court and time, **then** it appears on the schedule and the slot shows as booked on the public page.
2. **Given** the slot is already booked, **when** I try to add the booking, **then** I see that the slot is taken.
3. **Given** the customer will pay at the venue, **when** I add the booking, **then** I can set its payment status to "Pay at venue", and later change it to "Paid".

### US-20 Cancel a booking for a customer
> As an **owner**, I want to **cancel a booking when a customer asks me** so that **the slot becomes free for others**.

**Priority:** Must · **Solves:** P3

**Acceptance criteria**
1. **Given** a booking is upcoming, **when** I cancel it and enter a reason, **then** the booking is cancelled, the slot becomes free and the reason is saved.
2. **Given** the customer gave an email address, **when** I cancel their booking, **then** they are told by email.

### US-21 Mark a booking as a no-show
> As an **owner**, I want to **mark a booking as a no-show** so that **I can see how often it happens and which customers repeat it**.

**Priority:** Must · **Solves:** P1

**Acceptance criteria**
1. **Given** a booking's start time has passed, **when** I mark it as a no-show, **then** its status changes to "No-show".
2. **Given** a booking has not started yet, **when** I view it, **then** I cannot mark it as a no-show.
3. **Given** a customer has 2 or more no-shows, **when** I view one of their bookings, **then** I see a warning with their no-show count.

### US-22 Block a slot
> As an **owner**, I want to **block slots for maintenance or private events** so that **customers cannot book them**.

**Priority:** Should · **Solves:** P3

**Acceptance criteria**
1. **Given** I block a court for a time range with a reason, **when** customers view the grid, **then** those slots show as unavailable.

### US-23 See a customer's booking history
> As an **owner**, I want to **see a customer's past bookings and no-shows** so that **I can recognise regular customers and decide whether to ask repeat no-shows for a deposit**.

**Priority:** Should · **Solves:** P1

**Acceptance criteria**
1. **Given** I search for a customer by name or phone number, **when** I open their record, **then** I see their bookings, cancellations and no-shows.

### US-24 See booking and income reports
> As an **owner**, I want to **see reports on bookings, income, busiest hours and no-shows** so that **I can plan prices and understand how much no-shows cost me**.

**Priority:** Should · **Solves:** P1, P3

**Acceptance criteria**
1. **Given** I choose a date range, **when** the report loads, **then** I see the number of bookings, income, the no-show rate, income lost to no-shows and the busiest hours.

---

## E6 Payments

### US-25 Set a deposit for bookings
> As an **owner**, I want to **require a deposit for online bookings** so that **customers are less likely to book and not come**.

**Priority:** Must · **Solves:** P1

**Acceptance criteria**
1. **Given** I turn on deposits, **when** I set a fixed amount (for example LKR 1,000) or a percentage of the price, **then** new online bookings require that deposit.
2. **Given** deposits are turned off, **when** a customer books online, **then** they can confirm without paying, and the booking is marked "Pay at venue".
3. **Given** I set a refund policy, **when** customers book, **then** they see the policy before paying.

### US-26 Pay a deposit online
> As a **customer**, I want to **pay the deposit online when I book** so that **my booking is confirmed straight away**.

**Priority:** Must · **Solves:** P1

**Acceptance criteria**
1. **Given** the business requires a deposit, **when** I pay successfully (PayHere sandbox in the MVP), **then** my booking is confirmed and marked "Deposit paid".
2. **Given** my payment fails, **when** I return to BookEasy, **then** I see that the payment failed, no booking is created and the slot becomes free.
3. **Given** I close the payment page without paying, **when** the 5-minute hold ends, **then** no booking is created.

---

## E7 Notifications

### US-27 Get a reminder before my booking
> As a **customer**, I want a **reminder before my booking** so that **I don't forget to come**.

**Priority:** Must · **Solves:** P1

**Acceptance criteria**
1. **Given** I gave an email address, **when** my booking is 2 hours away, **then** I receive a reminder with the business, court, time, address and a cancellation link.
2. **Given** my booking was cancelled, **when** the reminder time comes, **then** no reminder is sent.

**Later (Could):** reminders by SMS or WhatsApp, which most Sri Lankan customers read more often than email.

---

## E8 Admin

### US-28 Approve new businesses
> As an **admin**, I want to **review and approve new businesses** so that **only real businesses take bookings on BookEasy**.

**Priority:** Must

**Acceptance criteria**
1. **Given** a business is pending approval, **when** I approve it, **then** its booking page opens for bookings and the owner is told by email.
2. **Given** a business looks fake or incomplete, **when** I reject it with a reason, **then** the owner sees the reason and can update the profile.

---

## E9 AI assistant

### US-29 Ask questions in a chat
> As a **customer**, I want to **ask questions about a business in a chat, in Sinhala, Tamil or English** so that **I get answers any time without calling**.

**Priority:** Should · **Solves:** P2

**Acceptance criteria**
1. **Given** I ask about prices, opening hours or location, **when** the assistant replies, **then** the answer matches the business's current information.
2. **Given** I ask something the business has not provided, **when** the assistant replies, **then** it says it doesn't know and shows the business's contact number.

### US-30 Book a court by chatting
> As a **customer**, I want to **book a court by chatting**, for example "Court 2 this Friday after 7 pm?", so that **booking feels as easy as sending a message**.

**Priority:** Should · **Solves:** P2

**Acceptance criteria**
1. **Given** I ask for a time, **when** the assistant checks availability, **then** it offers only slots that are really free.
2. **Given** I agree to a slot, **when** the assistant books it, **then** it uses the same booking rules as the booking page, including the slot hold and the deposit.
3. **Given** the assistant is about to book, **when** it has all the details, **then** it asks me to confirm before creating the booking.

---

## Not in the MVP

| Feature | Why not now |
|---|---|
| Staff accounts | Not needed for courts. Planned with the salon module |
| Salon, clinic and vehicle service features | The MVP focuses on one business type first |
| Peak-hour pricing | Added after the basic pricing works (see US-07) |
| SMS and WhatsApp messages | Email first; the messaging layer is built so these can be added (see US-27) |
| Real (live) payments | The MVP uses the PayHere sandbox only |

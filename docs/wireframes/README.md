# Wireframes

Low-fidelity wireframes of the main MVP screens, drawn before writing any frontend code. They decide **what** goes on each screen and **where**. Colours, fonts and the final look come later from Tailwind CSS and shadcn/ui.

- **Mobile-first:** booking links are shared on WhatsApp and Instagram, so most customers open them on a phone, and owners check bookings on their phones at the venue. Every screen is drawn at phone width (360 px). Desktop versions are only drawn where the layout really changes.
- **Numbered markers** on each screen match the notes beside it, and each note names the [user story](../requirements/user-stories.md) it comes from.
- The images are SVG files, so they stay sharp at any size.

| # | Screen | User stories |
|---|---|---|
| 01 | [Public booking page](#01-public-booking-page) | US-03, 04, 07, 08, 14, 29 |
| 02 | [Court grid](#02-court-grid) | US-09, 11, 22 |
| 03 | [Booking form and confirmation](#03-booking-form-and-confirmation) | US-10 to 13, 25, 26, 27 |
| 04 | [Log in and register](#04-log-in-and-register) | US-01, 02, 10 |
| 05 | [Owner dashboard: schedule](#05-owner-dashboard-schedule) | US-18 to 24 |
| 06 | [Owner dashboard: courts and settings](#06-owner-dashboard-courts-and-settings) | US-04 to 07, 13, 25 |

## 01 Public booking page

The page a customer sees when they open a business's booking link.

![Public booking page, mobile](01-booking-page.svg)

## 02 Court grid

Choosing a date, a court and a free slot. On phones, customers see one court at a time. On desktops, all courts are shown side by side.

![Court grid, mobile](02-court-grid-mobile.svg)

![Court grid, desktop](02-court-grid-desktop.svg)

## 03 Booking form and confirmation

A guest books with a name and phone number, pays the deposit through PayHere and gets a booking reference. Includes the error states.

![Booking form and confirmation](03-booking-form.svg)

## 04 Log in and register

Accounts are for owners and admins. Customers book as guests.

![Log in and register](04-login-register.svg)

## 05 Owner dashboard: schedule

The owner's main screen: the day's bookings, phone bookings, no-shows and payments.

![Owner schedule, mobile](05-owner-schedule-mobile.svg)

![Owner schedule, desktop](05-owner-schedule-desktop.svg)

## 06 Owner dashboard: courts and settings

Setting up courts, prices, opening hours, the cancellation cutoff and deposits.

![Courts and settings](06-owner-courts-settings.svg)

## Not wireframed yet

| Screen | Why |
|---|---|
| Business profile setup (US-03) | A simple form, similar to the settings screen |
| Admin approval page (US-28) | A simple list of pending businesses with Approve and Reject buttons |
| Reports (US-24) | Should priority. Designed when it is built |
| My bookings and the AI chat (US-15, US-29, US-30) | Should priority. Designed in their own phases |

## Next steps

- [ ] Show the wireframes to the court owner from the [first interview](../research/interview-notes.md) and record their feedback

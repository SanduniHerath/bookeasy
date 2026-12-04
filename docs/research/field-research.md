# Field Research: Indoor Sports Courts in Sri Lanka

**Status:** initial research (1 owner interview and desk research). More interviews are planned to validate the assumptions below.

## Summary

The indoor stadium owner I spoke to takes all bookings by phone and has no digital system to manage them. His biggest problem is **no-shows**: customers book a slot, do not come, and the empty slot means lost income. Desk research found no widely used local booking platform for indoor courts, which supports building BookEasy's MVP for this business type.

## Method

| Source | Details |
|---|---|
| Owner interview | 1 phone call with the owner of an indoor stadium for cricket and badminton ([notes](interview-notes.md)) |
| Desk research | Published articles and venue listings about indoor sports venues in Sri Lanka (see [Sources](#sources)) |

## Key findings

### From the owner interview

| Finding | Evidence |
|---|---|
| Bookings are taken by phone call | Stated by the owner |
| There is no digital system to manage bookings | Stated by the owner |
| Customers come to the venue at their booked time | Stated by the owner |
| Some customers book but do not turn up, and the owner loses that income | Stated by the owner as a recurring problem |

### From desk research

- Colombo has a range of indoor sports venues offering futsal, indoor cricket and badminton, such as courts in Colombo 3 and Kirillapone ([Yamu](https://www.yamu.lk/highlights/8-indoor-sports-outlets-in-colombo/), [ClassifyLanka](https://classifylanka.com/?p=20646)).
- Some venues have offered online booking alongside phone booking, such as a futsal club in Dehiwala in an older article ([Roar Media](https://archive.roar.media/?p=101268)).
- An international platform, Playo, lists a few Colombo venues ([Playo](https://playo.co/venues/colombo-colombo/demo-club-sri-lanka-colombo-colombo)).
- No widely used Sri Lankan booking platform for indoor courts was found.

## Top problems for the MVP to solve

| # | Problem | Confidence |
|---|---|---|
| 1 | **No-shows cause lost income.** A booked slot that nobody uses cannot be sold to someone else. | Confirmed by the interview |
| 2 | **Booking only works by phone.** Customers cannot see free slots themselves, and every booking needs the owner's time. | Phone-only booking confirmed; the time cost is an assumption |
| 3 | **No digital record of bookings.** This makes mistakes such as double bookings more likely, and the owner has no data on busy times or regular customers. | No digital system confirmed; double bookings are an assumption |

## What this means for BookEasy

| Feature | Problem it solves |
|---|---|
| **Advance payment or deposit** when booking (PayHere sandbox) | Reduces no-shows (problem 1) |
| **Automatic reminders** before each booking | Reduces no-shows from customers who forget (problem 1) |
| **Public booking page with live free slots** | Customers book without calling (problem 2) |
| **Owner dashboard** that replaces the paper or memory record | Gives a single, reliable record of bookings (problem 3) |
| **Owner can add phone bookings in the dashboard** | Customers are used to calling, so phone bookings must still go into the same schedule (problems 2 and 3) |
| **Mark a booking as no-show** | Shows how often no-shows happen and which customers repeat them (problem 1) |

The owner's phone-booking habit is an important insight: BookEasy should not force everyone online at once. Owners must be able to record phone bookings in the same system, so the schedule stays complete.

## Assumptions to validate

| Assumption | Why it matters | How to validate |
|---|---|---|
| Bookings are recorded on paper or from memory | Decides how simple the dashboard must be | Ask in follow-up interviews |
| Double bookings happen | Supports the double-booking prevention feature | Ask about the last time two groups wanted the same slot |
| Weekday evenings and weekends are the busiest times | Shapes the court grid and reminder timing | Ask about busiest hours |
| Customers would pay a deposit online | The main no-show solution depends on it | Ask owners how customers pay today and whether advances are taken |
| Regular groups book the same slot every week | Supports recurring bookings | Ask about regular customers |
| Owners would try a free booking tool | Needed to get real users | Show a prototype and ask for feedback |

## Limitations

This research is based on one owner interview, so the findings show a real problem but are not representative of all venues. The assumptions above will be checked with 2 to 4 more interviews, and by showing a prototype to the first owner.

## Next steps

- [ ] Interview 2 to 4 more court owners or managers
- [ ] Ask the follow-up questions in [interview notes](interview-notes.md)
- [ ] Update this summary with the new findings

## Sources

- [8 indoor sports outlets in Colombo, Yamu](https://www.yamu.lk/highlights/8-indoor-sports-outlets-in-colombo/)
- [Indoor sports venues in Sri Lanka, ClassifyLanka](https://classifylanka.com/?p=20646)
- [Colombo futsal venue article, Roar Media archive](https://archive.roar.media/?p=101268)
- [Colombo venue listing, Playo](https://playo.co/venues/colombo-colombo/demo-club-sri-lanka-colombo-colombo)

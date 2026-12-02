# LUXORA — Project overview (for presentation)
**Concept:** luxury car rental across 8 Saudi cities, bilingual (EN/AR, RTL/LTR), with real booking, availability and admin.
**Stack:** HTML/CSS/vanilla JS frontend · Node.js + Express REST API · MySQL · JWT auth · bcrypt.
## Demonstrates
- HTML: multi-page (home, account, info, tools, admin), semantic forms, tables, cards, accordions.
- CSS: design system (black/champagne), Grid/Flexbox, responsive, RTL via `dir`.
- JS: filtering, sorting, date + price calculation, language switching, dialogs, availability calendar, comparison.
- Backend: REST, auth + role-based admin, server-side validation, upload whitelist, rate limiting.
- Database: 22 tables, FK/indexes, seed data (48 cars incl. 12 Audi), transactions with row lock to prevent double booking.
## Key flows
Search -> details/calendar -> booking (Make It Special options, services, promo) -> admin approves -> notification -> review after completion.
## Known limits
Fictional inventory; no photos shipped (upload via admin); no online payment; sample policies need legal review; not load/security audited.

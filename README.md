# LUXORA — Stage 1: Database + Backend API
Fictional demo inventory. Demo credentials and sample data must be changed/replaced before real use.
## Setup (VS Code terminal)
1. Install Node 18+ and MySQL 8.
2. `mysql -u root -p < database/schema.sql`
3. `cd backend && cp .env.example .env` (set DB password + JWT_SECRET)
4. `npm install && npm run seed && npm start`  -> open http://localhost:4000 (the Express server also serves the website from /frontend)
## Demo logins
- Admin: admin@luxora.test / Admin@12345
- Customer: customer@luxora.test / Customer@12345
## Endpoints so far
Public: POST /api/auth/register|login, GET /api/cars, /api/cars/:id, /api/lookups, GET /api/reviews, POST /api/contact|newsletter|concierge
Customer (token): GET|PUT /api/me, PUT /api/me/password, /api/bookings (POST, /mine, /:id/cancel), /api/favorites, /api/notifications, POST /api/reviews
Admin (token + role=admin): /api/admin/stats, /api/admin/t/{cars,cities,categories,brands,services,packages,promos} (CRUD), /api/admin/bookings, /users, /messages, /concierge, /reviews, /blocks; PATCH /api/bookings/:id/status
POST /api/bookings (auth); GET /api/bookings/mine; POST /api/bookings/:id/cancel; PATCH /api/bookings/:id/status (admin); GET /api/lookups
## Design notes
- Prices computed server-side from DB; client totals never trusted.
- Double-booking prevented by transaction + SELECT ... FOR UPDATE on the car row; admin confirm re-checks overlap.
- Availability = car status + city + bookings + admin blocks/maintenance.
Pages: /tools.html (rental calculator + concierge), /#brand=Audi (Audi collection), /#city=riyadh, /#category=suvs, /  (home, catalog, car details + calendar, compare), /account.html (bookings, favorites, notifications, profile), /info.html (FAQ, terms, privacy)
Admin dashboard: http://localhost:4000/admin.html (use the admin login above)
## Next stages
Frontend is plain HTML/CSS/JS (frontend/index.html). Remaining: favorites/reviews/notifications/contact/concierge routes; admin CRUD + dashboard; image upload.

## Notes
- Image uploads are saved in backend/uploads/ (JPG/PNG/WEBP, 5MB). Car photos are not included: upload your own licensed images.
- Run `npm install` again after updating (adds multer, express-async-errors).
- Fictional demo data and sample policies; change demo credentials before any real use.

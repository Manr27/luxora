require('dotenv').config();
require('express-async-errors'); // async route errors reach the error handler
const express = require('express'), cors = require('cors'), rate = require('express-rate-limit');
const app = express();
app.use(cors(), express.json({ limit: '1mb' }));
app.use('/uploads', express.static(require('path').join(__dirname, '../uploads')));
app.use(express.static(require('path').join(__dirname, '../../frontend'))); // serves the website
app.use('/api/auth', rate({ windowMs: 15 * 60e3, max: 30 }), require('./routes/auth'));
app.use('/api/cars', require('./routes/cars'));
app.use('/api/bookings', require('./routes/bookings'));
app.use('/api/admin', require('./routes/admin'));
app.use('/api', require('./routes/site'));
app.get('/api/lookups', async (_, res) => { const db = require('./db');
  const [[cities], [categories], [brands], [services], [packages], [options]] = await Promise.all([db.query("SELECT ci.*,(SELECT COUNT(*) FROM cars c WHERE c.city_id=ci.id AND c.status='available') n FROM cities ci"), db.query('SELECT * FROM categories'), db.query('SELECT b.*,c.flag FROM brands b JOIN countries c ON c.id=b.country_id'), db.query('SELECT * FROM services WHERE active=1'), db.query('SELECT * FROM occasion_packages WHERE active=1'), db.query('SELECT * FROM occasion_options WHERE active=1')]);
  res.json({ cities, categories, brands, services, packages, options }); });
app.use((e, req, res, next) => { console.error(e); res.status(500).json({ error: 'Server error' }); });
app.listen(process.env.PORT || 4000, () => console.log('LUXORA API running'));

const r = require('express').Router(), db = require('../db');
// A car is free if status=available and no pending/confirmed booking or admin block overlaps [from,to].
const FREE = `c.status='available' AND NOT EXISTS(SELECT 1 FROM bookings b WHERE b.car_id=c.id AND b.status IN('pending','confirmed') AND b.start_date<=? AND b.end_date>=?)
 AND NOT EXISTS(SELECT 1 FROM car_blocks k WHERE k.car_id=c.id AND k.start_date<=? AND k.end_date>=?)`;
r.get('/', async (req, res) => {
  const q = req.query, w = ['1=1'], p = [];
  const add = (cond, v) => { w.push(cond); p.push(...[].concat(v)); };
  if (q.city) add('ci.slug=?', q.city);
  if (q.brand) add('b.name=?', q.brand);
  if (q.category) add('ca.slug=?', q.category);
  if (q.country) add('co.id=?', q.country);
  if (q.fuel) add('c.fuel=?', q.fuel);
  if (q.seats) add('c.seats>=?', +q.seats);
  if (q.max_price) add('c.daily_price<=?', +q.max_price);
  if (q.min_price) add('c.daily_price>=?', +q.min_price);
  if (q.q) add('(c.model LIKE ? OR b.name LIKE ?)', [`%${q.q}%`, `%${q.q}%`]);
  if (q.from && q.to) add(FREE, [q.to, q.from, q.to, q.from]);
  const order = { price_asc: 'c.daily_price ASC', price_desc: 'c.daily_price DESC', newest: 'c.year DESC', popular: 'c.popularity DESC' }[q.sort] || 'c.popularity DESC';
  const page = Math.max(1, +q.page || 1), size = Math.min(100, +q.size || 12);
  const from = `FROM cars c JOIN brands b ON b.id=c.brand_id JOIN countries co ON co.id=b.country_id JOIN categories ca ON ca.id=c.category_id JOIN cities ci ON ci.id=c.city_id WHERE ${w.join(' AND ')}`;
  const [[{ total }]] = await db.query(`SELECT COUNT(*) total ${from}`, p);
  const [rows] = await db.query(`SELECT c.*, b.name brand, co.name_en country, co.flag, ca.name_en category, ci.name_en city,
    (SELECT url FROM car_images WHERE car_id=c.id ORDER BY sort_order LIMIT 1) image ${from} ORDER BY ${order} LIMIT ? OFFSET ?`, [...p, size, (page - 1) * size]);
  res.json({ total, page, cars: rows });
});
r.get('/:id', async (req, res) => {
  const [[car]] = await db.query(`SELECT c.*, b.name brand, co.name_en country, co.flag, ca.name_en category, ci.name_en city FROM cars c JOIN brands b ON b.id=c.brand_id JOIN countries co ON co.id=b.country_id JOIN categories ca ON ca.id=c.category_id JOIN cities ci ON ci.id=c.city_id WHERE c.id=?`, [req.params.id]);
  if (!car) return res.status(404).json({ error: 'Not found' });
  const [images] = await db.query('SELECT url,kind FROM car_images WHERE car_id=? ORDER BY sort_order', [car.id]);
  const [booked] = await db.query("SELECT start_date,end_date FROM bookings WHERE car_id=? AND status IN('pending','confirmed') AND end_date>=CURDATE()", [car.id]);
  const [blocks] = await db.query('SELECT start_date,end_date,type FROM car_blocks WHERE car_id=? AND end_date>=CURDATE()', [car.id]);
  res.json({ ...car, images, booked, blocks });
});
module.exports = r;

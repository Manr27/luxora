const r = require('express').Router(), db = require('../db'), { auth, admin } = require('../middleware/auth');
const VAT = 0.15, day = s => new Date(s + 'T00:00:00Z');
function rentalCost(car, days) {  // best-value mix of months/weeks/days
  const m = Math.floor(days / 30), w = Math.floor((days % 30) / 7), d = days % 30 % 7;
  return m * (car.monthly_price || car.daily_price * 30) + w * (car.weekly_price || car.daily_price * 7) + d * car.daily_price;
}
r.post('/', auth, async (req, res) => {
  const { car_id, start_date, end_date, pickup_time, return_time, package_id, custom_message, service_ids = [], option_ids = [], promo_code, notes } = req.body;
  const days = Math.round((day(end_date) - day(start_date)) / 864e5) + 1;
  if (!car_id || !(days >= 1) || day(start_date) < day(new Date().toISOString().slice(0, 10))) return res.status(400).json({ error: 'Invalid dates' });
  const conn = await db.getConnection();
  try {
    await conn.beginTransaction();
    const [[car]] = await conn.query('SELECT * FROM cars WHERE id=? FOR UPDATE', [car_id]); // row lock serialises competing bookings
    if (!car || car.status !== 'available') throw { code: 409, msg: 'Car not available' };
    const [[{ n }]] = await conn.query(`SELECT (SELECT COUNT(*) FROM bookings WHERE car_id=? AND status IN('pending','confirmed') AND start_date<=? AND end_date>=?)
      +(SELECT COUNT(*) FROM car_blocks WHERE car_id=? AND start_date<=? AND end_date>=?) n`, [car_id, end_date, start_date, car_id, end_date, start_date]);
    if (n) throw { code: 409, msg: 'Car is not available for these dates' };
    let extras = 0;
    if (package_id) { const [[p]] = await conn.query('SELECT price FROM occasion_packages WHERE id=? AND active=1', [package_id]); if (!p) throw { code: 400, msg: 'Bad package' }; extras += +p.price; }
    const svc = service_ids.length ? (await conn.query('SELECT id,price FROM services WHERE active=1 AND id IN(?)', [service_ids]))[0] : [];
    extras += svc.reduce((s, x) => s + +x.price, 0);  // prices always come from DB, never from client
    const opts = package_id && option_ids.length ? (await conn.query('SELECT id,price FROM occasion_options WHERE active=1 AND package_id=? AND id IN(?)', [package_id, option_ids]))[0] : [];
    extras += opts.reduce((s, x) => s + +x.price, 0);
    const sub = rentalCost(car, days);
    let discount = 0;
    if (promo_code) {
      const [[pr]] = await conn.query('SELECT * FROM promotions WHERE code=? AND active=1 AND CURDATE() BETWEEN starts_on AND ends_on', [promo_code]);
      if (!pr) throw { code: 400, msg: 'Invalid promo code' };
      discount = Math.min(sub + extras, sub * pr.percent / 100 + +pr.fixed);
    }
    const net = sub + extras - discount, vat = +(net * VAT).toFixed(2), total = +(net + vat).toFixed(2);
    const ref = 'LX' + Date.now().toString(36).toUpperCase();
    const [ins] = await conn.query(`INSERT INTO bookings(ref,user_id,car_id,city_id,start_date,end_date,pickup_time,return_time,days,rental_subtotal,extras_total,discount,vat,total,package_id,custom_message,promo_code,notes)
      VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)`, [ref, req.user.id, car_id, car.city_id, start_date, end_date, pickup_time || null, return_time || null, days, sub, extras, discount, vat, total, package_id || null, (custom_message || '').slice(0, 300), promo_code || null, notes || null]);
    for (const s of svc) await conn.query('INSERT INTO booking_services VALUES(?,?,?)', [ins.insertId, s.id, s.price]);
    for (const o of opts) await conn.query('INSERT INTO booking_customizations VALUES(?,?,?)', [ins.insertId, o.id, o.price]);
    await conn.query('INSERT INTO notifications(user_id,title_en,title_ar) VALUES(?,?,?)', [req.user.id, `Booking ${ref} submitted`, `تم إرسال الحجز ${ref}`]);
    await conn.commit();
    res.status(201).json({ id: ins.insertId, ref, days, total, status: 'pending' });
  } catch (e) { await conn.rollback(); res.status(e.code || 500).json({ error: e.msg || 'Server error' }); }
  finally { conn.release(); }
});
r.get('/mine', auth, async (req, res) => res.json((await db.query('SELECT b.*,c.model FROM bookings b JOIN cars c ON c.id=b.car_id WHERE user_id=? ORDER BY b.created_at DESC', [req.user.id]))[0]));
r.post('/:id/cancel', auth, async (req, res) => {
  const [u] = await db.query("UPDATE bookings SET status='cancelled' WHERE id=? AND user_id=? AND status IN('pending','confirmed') AND start_date>DATE_ADD(CURDATE(),INTERVAL 1 DAY)", [req.params.id, req.user.id]);
  u.affectedRows ? res.json({ ok: true }) : res.status(400).json({ error: 'Cannot cancel (must be 48h+ before pickup)' });
});
r.patch('/:id/status', auth, admin, async (req, res) => {  // admin approve/reject/complete
  const s = req.body.status;
  if (!['confirmed', 'rejected', 'cancelled', 'completed'].includes(s)) return res.status(400).json({ error: 'Bad status' });
  const [[b]] = await db.query('SELECT * FROM bookings WHERE id=?', [req.params.id]);
  if (!b) return res.status(404).json({ error: 'Not found' });
  if (s === 'confirmed') {
    const [[{ n }]] = await db.query("SELECT COUNT(*) n FROM bookings WHERE car_id=? AND id<>? AND status='confirmed' AND start_date<=? AND end_date>=?", [b.car_id, b.id, b.end_date, b.start_date]);
    if (n) return res.status(409).json({ error: 'Overlaps another confirmed booking' });
  }
  await db.query('UPDATE bookings SET status=? WHERE id=?', [s, b.id]);
  await db.query('INSERT INTO notifications(user_id,title_en,title_ar) VALUES(?,?,?)', [b.user_id, `Booking ${b.ref} ${s}`, `الحجز ${b.ref}: ${s}`]);
  res.json({ ok: true });
});
module.exports = r;

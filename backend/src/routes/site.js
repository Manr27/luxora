// Public forms + logged-in customer features (favorites, notifications, reviews)
const r = require('express').Router(), db = require('../db'), { auth } = require('../middleware/auth');
const okEmail = e => /^\S+@\S+\.\S+$/.test(e || ''), s = (v, n) => String(v || '').trim().slice(0, n);
r.post('/contact', async (q, res) => {
  const b = q.body; if (!s(b.name, 100) || !okEmail(b.email) || s(b.message, 2000).length < 5) return res.status(400).json({ error: 'Name, valid email and message required' });
  await db.query('INSERT INTO contact_messages(name,email,phone,subject,message) VALUES(?,?,?,?,?)', [s(b.name, 100), b.email, s(b.phone, 20), s(b.subject, 150), s(b.message, 2000)]);
  res.status(201).json({ ok: true });
});
r.post('/newsletter', async (q, res) => {
  if (!okEmail(q.body.email)) return res.status(400).json({ error: 'Invalid email' });
  await db.query('INSERT IGNORE INTO newsletter(email) VALUES(?)', [q.body.email]); res.status(201).json({ ok: true });
});
r.post('/concierge', async (q, res) => {
  const b = q.body; if (!s(b.type, 40) || !s(b.name, 100) || !okEmail(b.email) || !s(b.details, 2000)) return res.status(400).json({ error: 'Missing fields' });
  await db.query('INSERT INTO concierge_requests(type,city_id,req_date,name,email,phone,details,car_id) VALUES(?,?,?,?,?,?,?,?)',
    [s(b.type, 40), b.city_id || null, b.req_date || null, s(b.name, 100), b.email, s(b.phone, 20), s(b.details, 2000), b.car_id || null]);
  res.status(201).json({ ok: true });
});
r.get('/reviews', async (_, res) => res.json((await db.query(`SELECT r.rating,r.body,r.created_at,SUBSTRING_INDEX(u.full_name,' ',1) name,c.model,ci.name_en city
  FROM reviews r JOIN users u ON u.id=r.user_id JOIN cars c ON c.id=r.car_id JOIN cities ci ON ci.id=c.city_id WHERE r.visible=1 ORDER BY r.created_at DESC LIMIT 12`))[0]));
r.post('/reviews', auth, async (q, res) => {  // only the owner of a COMPLETED booking, once per booking
  const { booking_id, rating, body } = q.body;
  if (!(rating >= 1 && rating <= 5) || s(body, 1000).length < 3) return res.status(400).json({ error: 'Rating 1-5 and text required' });
  const [[b]] = await db.query("SELECT id,car_id FROM bookings WHERE id=? AND user_id=? AND status='completed'", [booking_id, q.user.id]);
  if (!b) return res.status(403).json({ error: 'Only completed bookings can be reviewed' });
  const [[d]] = await db.query('SELECT id FROM reviews WHERE booking_id=?', [b.id]); if (d) return res.status(409).json({ error: 'Already reviewed' });
  await db.query('INSERT INTO reviews(booking_id,user_id,car_id,rating,body) VALUES(?,?,?,?,?)', [b.id, q.user.id, b.car_id, rating, s(body, 1000)]);
  res.status(201).json({ ok: true });
});
r.get('/favorites', auth, async (q, res) => res.json((await db.query('SELECT c.*,b.name brand FROM favorites f JOIN cars c ON c.id=f.car_id JOIN brands b ON b.id=c.brand_id WHERE f.user_id=?', [q.user.id]))[0]));
r.post('/favorites/:id', auth, async (q, res) => { await db.query('INSERT IGNORE INTO favorites VALUES(?,?)', [q.user.id, q.params.id]).catch(() => res.status(404)); res.json({ ok: true }); });
r.delete('/favorites/:id', auth, async (q, res) => { await db.query('DELETE FROM favorites WHERE user_id=? AND car_id=?', [q.user.id, q.params.id]); res.json({ ok: true }); });
r.get('/notifications', auth, async (q, res) => res.json((await db.query('SELECT * FROM notifications WHERE user_id=? ORDER BY id DESC LIMIT 50', [q.user.id]))[0]));
r.post('/notifications/read', auth, async (q, res) => { await db.query('UPDATE notifications SET is_read=1 WHERE user_id=?', [q.user.id]); res.json({ ok: true }); });
const bcrypt = require('bcryptjs');
r.get('/me', auth, async (q, res) => res.json((await db.query('SELECT id,full_name,email,phone,role FROM users WHERE id=?', [q.user.id]))[0][0]));
r.put('/me', auth, async (q, res) => {
  if (!s(q.body.full_name, 100) || !/^(\+966|966|0)?5\d{8}$/.test(String(q.body.phone || '').replace(/\s/g, ''))) return res.status(400).json({ error: 'Valid name and Saudi phone required' });
  await db.query('UPDATE users SET full_name=?,phone=? WHERE id=?', [s(q.body.full_name, 100), q.body.phone, q.user.id]); res.json({ ok: true });
});
r.put('/me/password', auth, async (q, res) => {
  const [[u]] = await db.query('SELECT password_hash FROM users WHERE id=?', [q.user.id]);
  if (!(await bcrypt.compare(q.body.old_password || '', u.password_hash))) return res.status(401).json({ error: 'Current password is wrong' });
  if (!q.body.new_password || q.body.new_password.length < 8) return res.status(400).json({ error: 'New password must be 8+ characters' });
  await db.query('UPDATE users SET password_hash=? WHERE id=?', [await bcrypt.hash(q.body.new_password, 10), q.user.id]); res.json({ ok: true });
});
module.exports = r;

// All routes here require a valid token AND role=admin.
const r = require('express').Router(), db = require('../db'), { auth, admin } = require('../middleware/auth');
r.use(auth, admin);
const multer = require('multer'), path = require('path'), fs = require('fs'), UP = path.join(__dirname, '../../uploads'); fs.mkdirSync(UP, { recursive: true });
const EXT = { 'image/jpeg': '.jpg', 'image/png': '.png', 'image/webp': '.webp' };  // whitelist: images only, 5MB max, server-chosen file names
const up = multer({ storage: multer.diskStorage({ destination: UP, filename: (q, f, cb) => cb(null, Date.now() + '-' + Math.random().toString(36).slice(2, 8) + EXT[f.mimetype]) }), limits: { fileSize: 5 * 1024 * 1024 }, fileFilter: (q, f, cb) => cb(null, !!EXT[f.mimetype]) });
r.post('/upload', up.single('image'), (q, res) => q.file ? res.status(201).json({ url: '/uploads/' + q.file.filename }) : res.status(400).json({ error: 'JPG, PNG or WEBP up to 5MB only' }));
r.post('/cars/:id/images', async (q, res) => { if (!/^\/uploads\/[\w.-]+$/.test(q.body.url || '')) return res.status(400).json({ error: 'Bad url' });
  await db.query('INSERT INTO car_images(car_id,url,kind,sort_order) VALUES(?,?,?,(SELECT COALESCE(MAX(sort_order),0)+1 FROM car_images ci WHERE ci.car_id=?))', [q.params.id, q.body.url, ['exterior','interior','detail'].includes(q.body.kind) ? q.body.kind : 'exterior', q.params.id]); res.status(201).json({ ok: true }); });
r.get('/stats', async (_, res) => {
  const [[c]] = await db.query("SELECT COUNT(*) total,SUM(status='available') available,SUM(status='unavailable') unavailable,SUM(status='maintenance') maintenance FROM cars");
  const [[rs]] = await db.query("SELECT COUNT(DISTINCT car_id) reserved FROM bookings WHERE status='confirmed' AND CURDATE() BETWEEN start_date AND end_date");
  const [[b]] = await db.query("SELECT COUNT(*) total,SUM(status='pending') pending,SUM(status='confirmed') confirmed,SUM(status='cancelled') cancelled,SUM(status='completed') completed,SUM(status='rejected') rejected,COALESCE(SUM(CASE WHEN status IN('confirmed','completed') THEN total END),0) revenue FROM bookings");
  const [[u]] = await db.query("SELECT COUNT(*) users FROM users WHERE role='customer'");
  const [byCity] = await db.query('SELECT ci.name_en label,COUNT(b.id) n FROM cities ci LEFT JOIN bookings b ON b.city_id=ci.id GROUP BY ci.id');
  const [byCat] = await db.query('SELECT ca.name_en label,COUNT(c.id) n FROM categories ca LEFT JOIN cars c ON c.category_id=ca.id GROUP BY ca.id');
  const [byMonth] = await db.query("SELECT DATE_FORMAT(created_at,'%Y-%m') label,COUNT(*) n,COALESCE(SUM(total),0) revenue FROM bookings GROUP BY label ORDER BY label DESC LIMIT 6");
  res.json({ cars: { ...c, reserved: rs.reserved }, bookings: b, users: u.users, byCity, byCat, byMonth: byMonth.reverse() });
});
const CAR = ['brand_id','category_id','city_id','model','year','color','mileage','transmission','fuel','engine','horsepower','seats','doors','daily_price','weekly_price','monthly_price','desc_en','desc_ar','status'];
const CITY = ['slug','name_en','name_ar','desc_en','desc_ar','image'];
const T = { cars: ['cars', CAR], cities: ['cities', CITY], categories: ['categories', CITY], brands: ['brands', ['name','country_id']],
  services: ['services', ['name_en','name_ar','desc_en','desc_ar','price','active']], packages: ['occasion_packages', ['occasion','name_en','name_ar','price','active']],
  options: ['occasion_options', ['package_id','kind','name_en','name_ar','price','active']],
  promos: ['promotions', ['code','percent','fixed','starts_on','ends_on','active']] };
r.use('/t/:n', (q, res, next) => { const t = T[q.params.n]; if (!t) return res.status(404).json({ error: 'Unknown resource' }); q.tbl = t[0]; q.cols = t[1]; next(); }); // table names come from this whitelist only
const pick = q => Object.fromEntries(q.cols.filter(k => q.body[k] !== undefined && q.body[k] !== '').map(k => [k, q.body[k]]));
r.get('/t/:n', async (q, res) => res.json((await db.query(`SELECT * FROM ${q.tbl} ORDER BY id DESC LIMIT 300`))[0]));
r.post('/t/:n', async (q, res) => { const d = pick(q); if (!Object.keys(d).length) return res.status(400).json({ error: 'No data' });
  if (q.tbl === 'cars' && !(+d.daily_price > 0)) return res.status(400).json({ error: 'daily_price must be > 0' });
  try { const [i] = await db.query(`INSERT INTO ${q.tbl} SET ?`, [d]); res.status(201).json({ id: i.insertId }); } catch (e) { res.status(400).json({ error: e.sqlMessage || 'Invalid data' }); } });
r.put('/t/:n/:id', async (q, res) => { const d = pick(q); if (!Object.keys(d).length) return res.status(400).json({ error: 'No data' });
  try { await db.query(`UPDATE ${q.tbl} SET ? WHERE id=?`, [d, q.params.id]); res.json({ ok: true }); } catch (e) { res.status(400).json({ error: e.sqlMessage || 'Invalid data' }); } });
r.delete('/t/:n/:id', async (q, res) => { try { await db.query(`DELETE FROM ${q.tbl} WHERE id=?`, [q.params.id]); res.json({ ok: true }); }
  catch { res.status(409).json({ error: 'In use by other records. Disable or set unavailable instead.' }); } });
r.get('/bookings', async (q, res) => res.json((await db.query(`SELECT b.id,b.ref,b.status,b.start_date,b.end_date,b.days,b.total,u.full_name,u.phone,c.model,ci.name_en city
  FROM bookings b JOIN users u ON u.id=b.user_id JOIN cars c ON c.id=b.car_id JOIN cities ci ON ci.id=b.city_id ${q.query.status ? 'WHERE b.status=?' : ''} ORDER BY b.id DESC LIMIT 300`, q.query.status ? [q.query.status] : []))[0]));
r.get('/users', async (_, res) => res.json((await db.query("SELECT id,full_name,email,phone,suspended,created_at,(SELECT COUNT(*) FROM bookings WHERE user_id=users.id) bookings FROM users WHERE role='customer' ORDER BY id DESC"))[0]));
r.patch('/users/:id/suspend', async (q, res) => { await db.query("UPDATE users SET suspended=? WHERE id=? AND role='customer'", [q.body.suspended ? 1 : 0, q.params.id]); res.json({ ok: true }); });
r.get('/messages', async (_, res) => res.json((await db.query('SELECT * FROM contact_messages ORDER BY id DESC LIMIT 200'))[0]));
r.get('/concierge', async (_, res) => res.json((await db.query('SELECT * FROM concierge_requests ORDER BY id DESC LIMIT 200'))[0]));
r.get('/reviews', async (_, res) => res.json((await db.query('SELECT id,rating,body,visible,created_at FROM reviews ORDER BY id DESC LIMIT 200'))[0]));
r.patch('/reviews/:id', async (q, res) => { await db.query('UPDATE reviews SET visible=? WHERE id=?', [q.body.visible ? 1 : 0, q.params.id]); res.json({ ok: true }); });
r.post('/blocks', async (q, res) => { const { car_id, start_date, end_date, type } = q.body;
  if (!car_id || !start_date || !end_date || end_date < start_date) return res.status(400).json({ error: 'Invalid dates' });
  await db.query('INSERT INTO car_blocks(car_id,start_date,end_date,type) VALUES(?,?,?,?)', [car_id, start_date, end_date, type === 'maintenance' ? 'maintenance' : 'blocked']); res.status(201).json({ ok: true }); });
module.exports = r;

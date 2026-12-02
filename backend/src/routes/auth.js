const r = require('express').Router(), bcrypt = require('bcryptjs'), jwt = require('jsonwebtoken'), db = require('../db');
const sign = u => jwt.sign({ id: u.id, role: u.role }, process.env.JWT_SECRET, { expiresIn: '7d' });
const phoneOk = p => /^(\+966|966|0)?5\d{8}$/.test((p || '').replace(/\s/g, ''));
r.post('/register', async (req, res) => {
  const { full_name, email, phone, password } = req.body;
  if (!full_name || !/^\S+@\S+\.\S+$/.test(email || '')) return res.status(400).json({ error: 'Invalid name or email' });
  if (!phoneOk(phone)) return res.status(400).json({ error: 'Invalid Saudi phone number' });
  if (!password || password.length < 8) return res.status(400).json({ error: 'Password must be 8+ characters' });
  const [ex] = await db.query('SELECT id FROM users WHERE email=?', [email]);
  if (ex.length) return res.status(409).json({ error: 'Email already registered' });
  const hash = await bcrypt.hash(password, 10);
  const [ins] = await db.query('INSERT INTO users(full_name,email,phone,password_hash) VALUES(?,?,?,?)', [full_name, email, phone, hash]);
  res.status(201).json({ token: sign({ id: ins.insertId, role: 'customer' }) });
});
r.post('/login', async (req, res) => {
  const [[u]] = await db.query('SELECT * FROM users WHERE email=?', [req.body.email || '']);
  if (!u || !(await bcrypt.compare(req.body.password || '', u.password_hash))) return res.status(401).json({ error: 'Invalid credentials' });
  if (u.suspended) return res.status(403).json({ error: 'Account suspended' });
  res.json({ token: sign(u), user: { id: u.id, full_name: u.full_name, role: u.role } });
});
module.exports = r;

// Run AFTER importing database/schema.sql. Fictional demo inventory. Passwords are bcrypt-hashed here.
require('dotenv').config(); const bcrypt = require('bcryptjs'), db = require('./db');
(async () => {
  const q = (s, p) => db.query(s, p);
  for (const c of [['Germany','ألمانيا','🇩🇪'],['United Kingdom','المملكة المتحدة','🇬🇧'],['Italy','إيطاليا','🇮🇹'],['United States','الولايات المتحدة','🇺🇸']]) await q('INSERT INTO countries(name_en,name_ar,flag) VALUES(?,?,?)', c);
  for (const [n, c] of [['Audi',1],['Mercedes-Benz',1],['BMW',1],['Porsche',1],['Rolls-Royce',2],['Bentley',2],['Ferrari',3],['Lamborghini',3],['Cadillac',4],['Chevrolet',4],['McLaren',2]]) await q('INSERT INTO brands(name,country_id) VALUES(?,?)', [n, c]);
  for (const c of [['sedans','Luxury Sedans','سيدان فاخرة'],['suvs','Luxury SUVs','سيارات SUV'],['sports','Sports Cars','سيارات رياضية'],['supercars','Supercars','سوبر كار'],['coupes','Luxury Coupes','كوبيه فاخرة'],['convertibles','Convertibles','سيارات مكشوفة'],['limousines','Limousines','ليموزين'],['electric','Electric Luxury Cars','سيارات كهربائية فاخرة']]) await q('INSERT INTO categories(slug,name_en,name_ar) VALUES(?,?,?)', c);
  for (const c of [['riyadh','Riyadh','الرياض'],['jeddah','Jeddah','جدة'],['makkah','Makkah','مكة المكرمة'],['madinah','Madinah','المدينة المنورة'],['dammam','Dammam','الدمام'],['khobar','Al Khobar','الخبر'],['abha','Abha','أبها'],['taif','Taif','الطائف']]) await q('INSERT INTO cities(slug,name_en,name_ar) VALUES(?,?,?)', c);
  // [brand,category,model,year,hp,seats,fuel,daily,km]  categories: 1 sedans 2 suvs 3 sports 4 supercars 5 coupes 6 convertibles 7 limousines 8 electric
  const P='Petrol', E='Electric';
  const cars = [[1,1,'A8 L',2024,335,5,P,1100,22000],[1,1,'A6',2024,261,5,P,800,15000],[1,1,'S8',2024,563,5,P,1700,11000],[1,2,'Q7',2024,335,7,P,1000,17000],[1,2,'Q8',2025,335,5,P,1150,9000],[1,2,'SQ8',2025,500,5,P,1400,8000],[1,2,'RS Q8',2025,631,5,P,1500,9000],[1,3,'RS7 Sportback',2025,621,5,P,1450,18500],[1,3,'RS6 Avant',2025,621,5,P,1400,12000],[1,3,'R8',2023,602,2,P,2200,15000],[1,8,'e-tron GT',2024,522,4,E,1300,12000],[1,8,'RS e-tron GT',2025,637,4,E,1600,6000],
   [2,1,'S-Class',2025,429,5,P,1600,8000],[2,7,'Maybach S-Class',2025,496,4,P,3200,5000],[2,2,'G-Class',2024,577,5,P,2600,14000],[2,2,'GLS',2024,483,7,P,1500,12000],[2,2,'GLE',2024,362,5,P,1100,16000],[2,5,'AMG GT',2024,577,2,P,2800,9000],[2,6,'SL',2024,469,4,P,2300,7000],[2,8,'EQS',2024,516,5,E,1500,10000],
   [3,1,'7 Series',2024,375,5,P,1300,12000],[3,1,'M5',2025,717,5,P,1700,6000],[3,2,'X7',2024,523,7,P,1400,14000],[3,2,'X5',2024,375,5,P,1000,18000],[3,3,'M4',2024,503,4,P,1300,10000],[3,5,'8 Series',2024,523,4,P,1800,9000],[3,8,'i7',2024,536,5,E,1500,8000],
   [4,3,'911',2024,379,4,P,2000,9000],[4,3,'911 Turbo',2024,640,4,P,2400,11000],[4,6,'911 Cabriolet',2024,473,4,P,2300,10000],[4,2,'Cayenne',2024,349,5,P,1200,15000],[4,1,'Panamera',2024,325,4,P,1400,13000],[4,8,'Taycan',2024,523,4,E,1500,11000],
   [5,1,'Ghost',2024,563,5,P,4000,7000],[5,7,'Phantom',2024,563,4,P,5500,5000],[5,2,'Cullinan',2024,563,5,P,4200,6000],
   [6,5,'Continental GT',2024,650,4,P,3500,7000],[6,2,'Bentayga',2024,542,5,P,3300,9000],[6,7,'Flying Spur',2024,542,5,P,3400,8000],
   [7,4,'296 GTB',2024,818,2,P,4800,5000],[7,4,'F8 Tributo',2022,710,2,P,4600,12000],[7,5,'Roma',2024,612,4,P,3600,8000],
   [8,4,'Huracán',2023,631,2,P,4500,9500],[8,4,'Revuelto',2024,1001,2,P,7000,3000],[11,4,'720S',2023,710,2,P,5000,9000],[11,4,'750S',2024,740,2,P,5400,5000],[9,2,'Escalade',2024,420,7,P,1200,13000],[10,3,'Corvette',2024,495,2,P,1100,8000]];
  const feats = JSON.stringify(['Leather seats','Panoramic roof','Premium sound system','Adaptive cruise control','Ambient lighting','Wireless charging','Apple CarPlay','Android Auto','Parking sensors','360-degree camera','Heated seats']);
  let i = 0;
  for (const [b, c, m, y, hp, s, f, d, km] of cars) {
    await q('INSERT INTO cars(brand_id,category_id,city_id,model,year,mileage,horsepower,seats,fuel,daily_price,weekly_price,monthly_price,transmission,doors,color,desc_en,desc_ar,features,popularity) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,"Automatic",?,"Black",?,?,?,?)',
      [b, c, (i % 8) + 1, m, y, km, hp, s, f, d, Math.round(d * 6.2), Math.round(d * 22), s === 2 ? 2 : 4, `${m} — demo vehicle (fictional sample data).`, `${m} — سيارة تجريبية (بيانات وهمية).`, feats, 100 - i]); i++;
  }
  for (const s of [['Professional chauffeur','سائق محترف',500],['Airport pickup','استقبال من المطار',250],['Airport drop-off','توصيل إلى المطار',250],['Hotel delivery','توصيل إلى الفندق',200],['Vehicle collection','استلام السيارة من العميل',200],['Additional driver','سائق إضافي',100]]) await q('INSERT INTO services(name_en,name_ar,price) VALUES(?,?,?)', s);
  for (const p of [['wedding','Wedding Package','باقة الزفاف',900],['graduation','Graduation Package','باقة التخرج',600],['engagement','Engagement Package','باقة الخطوبة',700],['birthday','Birthday Package','باقة عيد الميلاد',500],['romantic','Romantic Package','الباقة الرومانسية',650],['corporate','Corporate Package','باقة الشركات',800],['vip','VIP Package','باقة VIP',1200]]) await q('INSERT INTO occasion_packages(occasion,name_en,name_ar,price) VALUES(?,?,?,?)', p);
  const OPT = {1:[['flower','White flowers','زهور بيضاء',250],['flower','Elegant floral arrangement','تنسيق زهور أنيق',400],['ribbon','Wedding ribbons','أشرطة الزفاف',120],['decor','Wedding decoration','تزيين الزفاف',300],['decor','Personalized wedding sign','لوحة زفاف مخصصة',150],['color','White & gold','أبيض وذهبي',0],['color','Ivory & champagne','عاجي وشمبانيا',0]],
   2:[['ribbon','Graduation ribbons','أشرطة التخرج',100],['flower','Graduation flowers','زهور التخرج',200],['decor','Graduation decorations','تزيين التخرج',250],['decor','Graduation signage','لوحة تخرج',120],['color','Black & gold','أسود وذهبي',0],['color','Navy & silver','كحلي وفضي',0]],
   3:[['flower','Romantic floral arrangement','تنسيق زهور رومانسي',400],['ribbon','Elegant ribbons','أشرطة أنيقة',120],['decor','Premium decorations','تزيين فاخر',350],['color','Blush & ivory','وردي فاتح وعاجي',0]],
   4:[['decor','Birthday decorations','تزيين عيد الميلاد',250],['flower','Flowers','زهور',200],['decor','Celebration styling','تنسيق احتفالي',200],['color','Gold','ذهبي',0],['color','Silver','فضي',0]],
   5:[['decor','Elegant interior decorations','تزيين داخلي أنيق',300],['flower','Roses','ورود',350],['decor','Romantic arrangement','ترتيب رومانسي',250],['color','Red & black','أحمر وأسود',0]],
   6:[['decor','Business pickup arrangement','ترتيب استقبال أعمال',200],['decor','Professional presentation','عرض احترافي',250]],
   7:[['decor','Personalized VIP service','خدمة VIP مخصصة',400],['decor','VIP transportation arrangements','ترتيبات نقل VIP',500]]};
  for (const [pk, list] of Object.entries(OPT)) for (const o of list) await q('INSERT INTO occasion_options(package_id,kind,name_en,name_ar,price) VALUES(?,?,?,?,?)', [pk, ...o]);
  await q("INSERT INTO promotions(code,percent,starts_on,ends_on) VALUES('WELCOME10',10,'2026-01-01','2027-12-31')");
  await q('INSERT INTO users(full_name,email,phone,password_hash,role) VALUES(?,?,?,?,?),(?,?,?,?,?)',
    ['LUXORA Admin','admin@luxora.test','0500000000',await bcrypt.hash('Admin@12345',10),'admin','Demo Customer','customer@luxora.test','0511111111',await bcrypt.hash('Customer@12345',10),'customer']);
  // two completed demo bookings + reviews so testimonials show real database data
  for (const [car, txt, rate] of [[8,'Outstanding car and a smooth, professional service.',5],[1,'Elegant, spotless and delivered right on time.',5]]) {
    const [[c]] = await q('SELECT city_id,daily_price FROM cars WHERE id=?', [car]);
    const [b] = await q("INSERT INTO bookings(ref,user_id,car_id,city_id,start_date,end_date,days,rental_subtotal,total,status) VALUES(?,?,?,?,'2026-09-01','2026-09-03',3,?,?,'completed')", ['LXDEMO' + car, 2, car, c.city_id, c.daily_price * 3, c.daily_price * 3 * 1.15]);
    await q('INSERT INTO reviews(booking_id,user_id,car_id,rating,body) VALUES(?,?,?,?,?)', [b.insertId, 2, car, rate, txt]);
  }
  console.log('Seeded.'); process.exit();
})().catch(e => { console.error(e); process.exit(1); });

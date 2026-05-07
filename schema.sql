-- BUSABA — Supabase Schema
-- Run this in your Supabase SQL editor

create table if not exists products (
  id          bigserial primary key,
  name        text        not null,
  price       integer     not null,
  orig_price  integer     default 0,
  category    text        default 'Tops',
  description text        default '',
  badge       text        default '',
  img         text        default '',
  alt_img     text        default '',
  swatches    text[]      default '{}',
  active      boolean     default true,
  created_at  timestamptz default now()
);

-- Enable public read access (RLS)
alter table products enable row level security;

create policy "Public can read active products"
  on products for select
  using (active = true);

create policy "Anyone can insert products"
  on products for insert
  with check (true);

create policy "Anyone can update products"
  on products for update
  using (true);

create policy "Anyone can delete products"
  on products for delete
  using (true);

-- Seed default products
insert into products (name, price, orig_price, category, description, badge, img, alt_img, swatches) values
  ('Lin Boatneck Tank',       590,  0,    'Tops',   'เสื้อคอเรือผ้าลินิน ทรงหลวมนิดๆ ใส่สบาย ระบายอากาศดี มีให้เลือก 4 สี',              'new',  'design/assets/products/tank-pants-3.png',  'design/assets/products/tank-pants-6.png', array['#ffffff','#1a1418','#c9a896','#7a8a78']),
  ('Saba Wide-Leg Trousers',  1032, 1290, 'Pants',  'กางเกงขาบานทรงเรียบหรู ผ้าวิสโคสนุ่มลื่น ไม่เป็นขน มีให้เลือก 3 สี',               'sale', 'design/assets/products/wide-pants-2.jpg',  'design/assets/products/wide-pants-4.jpg', array['#8b8a6f','#e8d5c4','#3a3635']),
  ('Malee A-Line Mini Skirt', 690,  0,    'Skirts', 'กระโปรงสั้นทรง A-Line คลาสสิก ผ้า Tencel นุ่มมาก มีซิปซ่อนด้านหลัง',               '',     'design/assets/products/mini-skirt-3.jpg',  'design/assets/products/mini-skirt-2.jpg', array['#1a1418','#ffffff','#5a5a5a']),
  ('Daisy Heart Wide Jeans',  1490, 0,    'Denim',  'ยีนส์ขาบานทรงสูง ปักลายหัวใจด้านหน้า ผ้าเดนิมหนา ไม่ยืด ดีไซน์ exclusive',           'new',  'design/assets/products/heart-jeans.jpg',   '', array['#3a4d6b','#5e7299']),
  ('Ploy Cap-Sleeve Tee',     490,  0,    'Tops',   'เสื้อแขนตุ๊กตาผ้าคอตตอนออร์แกนิก ทรงหลวม ใส่ง่าย มีให้เลือกถึง 5 สี',               '',     'design/assets/products/cap-tee-3.jpg',     'design/assets/products/cap-tee-1.jpg',    array['#fefcf5','#f5e8d8','#bfa792','#1a1418','#cf3f7a']),
  ('Nara Cargo Mini Skirt',   790,  0,    'Skirts', 'กระโปรงสั้น cargo style มีกระเป๋าข้างสองใบ ผ้าทวิลหนานุ่ม ทรงตรง',                  'best', 'design/assets/products/cargo-skirt.jpg',   '', array['#3a4d6b','#5b3a2e','#e8d5d0']),
  ('Anya Bias Mini Skirt',    690,  0,    'Skirts', 'กระโปรงสั้น bias cut ตัดเฉียง ทรงไหลสวย ผ้าซาตินเนื้อดี มีขาวและดำ',                '',     'design/assets/products/white-skirt-1.png', 'design/assets/products/white-skirt-3.png', array['#ffffff','#1a1418']),
  ('Mali Tailored Trousers',  1190, 0,    'Pants',  'กางเกงสแลคตัดเย็บอย่างดี ทรง straight leg ผ้าลินินผสม มี 3 สีคลาสสิก',               'new',  'design/assets/products/striped-pants-trio.jpg', '', array['#5b3a2e','#1f2c4a','#f5efe4']);

create table if not exists products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  description text default '',
  price numeric not null check (price > 0),
  old_price numeric default 0,
  category text default 'Разное',
  image text default 'svg:console',
  rating numeric default 4.5,
  stock int default 0,
  created_at timestamptz default now()
);
-- если таблица products уже была создана из прошлой версии:
alter table products add column if not exists old_price numeric default 0;
alter table products add column if not exists rating numeric default 4.5;

create table if not exists orders (
  id uuid primary key default gen_random_uuid(),
  customer_name text not null,
  phone text not null,
  address text not null,
  items jsonb not null,
  total numeric not null,
  created_at timestamptz default now()
);

alter table products enable row level security;
alter table orders enable row level security;
drop policy if exists "products read" on products;
drop policy if exists "products write" on products;
drop policy if exists "orders create" on orders;
drop policy if exists "orders read" on orders;
create policy "products read" on products for select using (true);
create policy "products write" on products for all to authenticated using (true) with check (true);
create policy "orders create" on orders for insert to anon, authenticated with check (true);
create policy "orders read" on orders for select to authenticated using (true);

delete from products;
insert into products (name,price,old_price,category,image,rating,stock,description) values
('Мышь Kraken X1',3490,4290,'Мышь','svg:mouse',4.8,10,'Игровая мышь 26000 DPI, 8 кнопок, RGB'),
('Клавиатура Nova K87',5990,0,'Клавиатура','svg:keyboard',4.7,10,'Механическая, красные свичи, hot-swap'),
('Гарнитура Echo 7.1',4590,5490,'Наушники','svg:headset',4.6,10,'Виртуальный звук 7.1, съёмный микрофон'),
('Монитор Vortex 27" 165Гц',21990,24990,'Монитор','svg:monitor',4.9,10,'IPS 2560×1440, 1 мс, HDR400'),
('Геймпад Pulse Pro',4990,0,'Геймпад','svg:gamepad',4.5,10,'Беспроводной, вибрация, 40 часов работы'),
('Видеокарта Titan RTX 12GB',54990,59990,'Видеокарта','svg:gpu',4.8,10,'12 ГБ GDDR6X, трассировка лучей'),
('Кресло Throne GT',15990,18990,'Кресло','svg:chair',4.4,10,'Эргономичная спинка, регулировка 4D'),
('Консоль Orbit S',39990,0,'Консоль','svg:console',4.9,10,'1 ТБ, 4K 60 FPS, два геймпада'),
('SSD Flash 1TB NVMe',7490,8990,'SSD','svg:ssd',4.7,10,'Скорость чтения до 7000 МБ/с'),
('Ноутбук Blaze 16"',109990,119990,'Ноутбук','svg:laptop',4.8,10,'Ryzen 7, 16 ГБ, 1 ТБ SSD, 165 Гц');

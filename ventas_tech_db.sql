-- SECCIÓN1: DROP TABLES 
Drop table if exists ventas;
Drop table if exists productos;
Drop table if exists clientes;
Drop table if exists categorias;

-- SECCIÓN2: CREATE TABLES
CREATE TABLE categorias(
id_categoria int primary key,
nombre_categoria varchar(50) not null,
descripción varchar(200));

CREATE TABLE clientes(
id_cliente int primary key,
nombre varchar(100) not null,
email varchar(100) unique,
ciudad varchar(50),
fecha_registro date not null);

CREATE TABLE productos(
id_producto int primary key,
nombre_producto varchar(100) not null,
id_categoria int references categorias (id_categoria),
precio decimal(10,2) not null,
stock int default 0,
activo bit default 1);

CREATE TABLE ventas(
id_venta int primary key,
id_cliente int references clientes(id_cliente),
id_producto int references productos (id_producto),
cantidad int not null,
precio_unitario decimal(10,2) not null,
fecha_venta date not null);

--SECCIÓN3: INSERT DATA

-- Tabla categorias
INSERT INTO categorias (
  id_categoria, nombre_categoria, descripción) 
VALUES 
  (1, 'Computación', 'Laptops, PCs y monitores'), 
  (2, 'Accesorios', 'Periféricos y complementos'), 
  (3, 'Audio', 'Auriculares y parlantes'), 
  (4, 'Almacenamiento', 'Discos y memorias');

-- Tabla clientes
  INSERT INTO clientes (id_cliente, nombre, email, ciudad, fecha_registro) VALUES
  (1, 'María López',  'maria@mail.com',  'Buenos Aires', '2024-01-05'),
  (2, 'Carlos Ruiz',  'carlos@mail.com', 'Córdoba',      '2024-01-10'),
  (3, 'Ana Gómez',    'ana@mail.com',    'Rosario',      '2024-02-01'),
  (4, 'Pedro Sanz',   'pedro@mail.com',  'Mendoza',      '2024-02-15'),
  (5, 'Laura Torres', 'laura@mail.com',  'Tucumán',      '2024-03-01');

-- Tabla productos
  INSERT INTO productos (id_producto, nombre_producto, id_categoria, precio, stock, activo) VALUES
  (1, 'Laptop Pro 15',      1, 1200.00, 15, 1),
  (2, 'Mouse Inalámbrico',  2,   28.00, 80, 1),
  (3, 'Monitor 4K 27',      1,  450.00, 12, 1),
  (4, 'Auriculares BT Pro', 3,  120.00, 35, 1),
  (5, 'SSD Externo 1TB',    4,  130.00, 18, 1),
  (6, 'Teclado Mecánico',   2,   95.00, 40, 1);

-- Tabla ventas
  INSERT INTO ventas (id_venta, id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES
  ( 1, 1, 1, 2, 1200.00, '2024-03-05'),
  ( 2, 2, 2, 5,   28.00, '2024-03-06'),
  ( 3, 3, 3, 1,  450.00, '2024-03-07'),
  ( 4, 1, 4, 2,  120.00, '2024-03-08'),
  ( 5, 4, 5, 3,  130.00, '2024-03-10'),
  ( 6, 2, 6, 4,   95.00, '2024-03-11'),
  ( 7, 5, 1, 1, 1200.00, '2024-03-12'),
  ( 8, 3, 2, 8,   28.00, '2024-03-13'),
  ( 9, 4, 4, 1,  120.00, '2024-03-14'),
  (10, 5, 3, 2,  450.00, '2024-03-15');

  --SECCIÓN4: VALIDACIÓN

SELECT * FROM categorias;   
SELECT * FROM clientes;     
SELECT * FROM productos;    
SELECT * FROM ventas; 

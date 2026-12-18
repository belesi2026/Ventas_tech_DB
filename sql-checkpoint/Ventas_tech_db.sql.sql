--Create database Ventas_Tech_DB;

--------DROP TABLES--------

DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS categorias;

--------CREATE TABLES--------

CREATE TABLE CATEGORIAS
(ID_Categoria int Primary key,
Nombre_categoria varchar (50) not null,
descripcion varchar (200));

CREATE TABLE CLIENTES
(ID_cliente int Primary key,
Nombre varchar (100) not null,
Email varchar (100) unique,
Ciudad varchar (50),
fecha_registro date not null);

CREATE TABLE PRODUCTOS
(ID_PRODUCTO INT Primary key,
Nombre_producto varchar (100) not null,
Id_Categoria int foreign key REFERENCES categorias(id_categoria),
Precio decimal (10,2) not null,
Stock int default 0,
Activo bit default 1);

create table VENTAS
(ID_VENTA INT PRIMARY KEY,
ID_CLIENTE INT FOREIGN KEY REFERENCES CLIENTES (ID_CLIENTE),
ID_PRODUCTO INT FOREIGN KEY REFERENCES PRODUCTOS (ID_PRODUCTO),
CANTIDAD INT NOT NULL,
PRECIO_UNITARIO DECIMAL (10,2) NOT NULL,
FECHA_VENTA DATE NOT NULL);

--------INSERT DATA--------

INSERT INTO categorias (id_categoria, nombre_categoria, descripcion) VALUES
(1,'Computación','Laptops, PCs y monitores'),
(2,'Accesorios','Periféricos y complementos'),
(3,'Audio', 'Auriculares y Parlantes'),
(4,'Almacenamiento', 'Discos y memorias');

INSERT INTO CLIENTES (id_cliente, nombre, email, ciudad, fecha_registro) VALUES  
(1,'María López',  'maria@mail.com',  'Buenos Aires', '2024-01-05'),
(2,'Carlos Ruiz',  'carlos@mail.com', 'Córdoba',      '2024-01-10'),
(3,'Ana Gómez',    'ana@mail.com',    'Rosario',      '2024-02-01'),
(4,'Pedro Sanz',   'pedro@mail.com',  'Mendoza',      '2024-02-15'),
(5,'Laura Torres', 'laura@mail.com',  'Tucumán',      '2024-03-01');

INSERT INTO PRODUCTOS (ID_PRODUCTO, Nombre_producto, id_categoria, precio, stock, activo) VALUES
(1, 'Laptop Pro 15', 1, 1200.00, 15, 1),
(2, 'Mouse Inalámbrico', 2, 28.00, 80, 1),
(3, 'Monitor 4K 27', 1, 450.00, 12, 1),
(4, 'Auriculares BT Pro', 3, 120.00, 35, 1),
(5, 'SSD Externo 1TB', 4, 130.00, 18, 1),
(6, 'Teclado Mecánico', 2, 95.00, 40, 1);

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

--------VALIDACION--------

select * from CATEGORIAS;

--esperando: 4 filas


select * from CLIENTES;

--esperando: 5 filas

select * from PRODUCTOS;

--esperando: 6 filas	

select * from VENTAS;

--esperando: 10 filas	




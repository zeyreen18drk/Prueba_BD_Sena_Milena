create database tienda_mascotas;

use tienda_mascotas;

create table direccion (
    direccion_id int auto_increment,
    calle varchar(100) not null,
    ciudad varchar(50) not null,
    departamento varchar(50) not null,
    pais varchar(50) not null,
    primary key (direccion_id)
);

create table cliente (
    cliente_id int auto_increment,
    nombre varchar(100) not null,
    apellido varchar(100) not null,
    email varchar(100) null,
    telefono varchar(20) null,
    primary key (cliente_id)
);

create table categoria (
    categoria_id int auto_increment,
    nombre varchar(50) not null,
    descripcion text null,
    primary key (categoria_id)
);

create table marca (
    marca_id int auto_increment,
    nombre varchar(50) not null,
    descripcion text null,
    primary key (marca_id)
);

create table proveedor (
    proveedor_id int auto_increment,
    nombre varchar(100) not null,
    email varchar(100) null,
    telefono varchar(20) null,
    direccion varchar(200) null,
    primary key (proveedor_id)
);

create table producto (
    producto_id int auto_increment,
    nombre varchar(100) not null,
    descripcion text null,
    precio decimal(10,2) not null,
    stock int not null,
    categoria_id int,
    marca_id int,
    primary key (producto_id),
    constraint fk_producto_categoria foreign key (categoria_id)
    references categoria(categoria_id),
    constraint fk_producto_marca foreign key (marca_id)
    references marca(marca_id)
);

create table inventario (
    inventario_id int auto_increment,
    producto_id int,
    cantidad_disponible int not null,
    ubicacion varchar(50) null,
    fecha_actualizacion datetime,
    primary key (inventario_id),
    constraint uq_inventario_producto unique (producto_id),
    constraint fk_inventario_producto foreign key (producto_id)
    references producto(producto_id)
);

create table pedido (
    pedido_id int auto_increment,
    cliente_id int,
    fecha_pedido datetime not null,
    estado varchar(20) not null,
    total decimal(10,2) not null,
    primary key (pedido_id),
    constraint fk_pedido_cliente foreign key (cliente_id)
    references cliente(cliente_id)
);

create table detalle_pedido (
    detalle_id int auto_increment,
    pedido_id int,
    producto_id int,
    cantidad int not null,
    precio_unitario decimal(10,2) not null,
    descuento decimal(10,2),
    primary key (detalle_id),
    constraint fk_detalle_pedido_pedido foreign key (pedido_id)
    references pedido(pedido_id),
    constraint fk_detalle_pedido_producto foreign key (producto_id)
    references producto(producto_id)
);

create table producto_proveedor (
    producto_id int,
    proveedor_id int,
    precio_compra decimal(10,2) not null,
    fecha_suministro date,
    primary key (producto_id, proveedor_id),
    constraint fk_producto_proveedor_producto foreign key (producto_id)
    references producto(producto_id),
    constraint fk_producto_proveedor_proveedor foreign key (proveedor_id)
    references proveedor(proveedor_id)
);

insert into direccion (calle, ciudad, departamento, pais) values
('calle 10 # 5-20', 'bogota', 'cundinamarca', 'colombia'),
('carrera 8 # 12-30', 'facatativa', 'cundinamarca', 'colombia'),
('calle 15 # 7-40', 'medellin', 'antioquia', 'colombia');

insert into cliente (nombre, apellido, email, telefono) values
('laura', 'gomez', 'laura@mail.com', '3001112233'),
('carlos', 'rodriguez', 'carlos@mail.com', '3102223344'),
('ana', 'martinez', 'ana@mail.com', '3203334455');

insert into categoria (nombre, descripcion) values
('alimento para perros', 'comida para perros'),
('alimento para gatos', 'comida para gatos'),
('accesorios', 'accesorios para mascotas');

insert into marca (nombre, descripcion) values
('dog chow', 'alimento para perros'),
('whiskas', 'alimento para gatos'),
('pedigree', 'productos para mascotas');

insert into proveedor (nombre, email, telefono, direccion) values
('distribuidora animal', 'animal@mail.com', '3001234567', 'bogota'),
('mascotas y mas', 'mascotas@mail.com', '3101234567', 'facatativa'),
('productos pet', 'pet@mail.com', '3201234567', 'medellin');

insert into producto (nombre, descripcion, precio, stock, categoria_id, marca_id) values
('concentrado para perro', 'alimento para perros', 85000, 20, 1, 1),
('concentrado para gato', 'alimento para gatos', 65000, 15, 2, 2),
('collar para mascota', 'collar ajustable', 25000, 10, 3, 3);

insert into inventario (producto_id, cantidad_disponible, ubicacion, fecha_actualizacion) values
(1, 20, 'bodega principal', '2026-12-02 08:00:00'),
(2, 15, 'bodega secundaria', '2026-12-02 08:30:00'),
(3, 10, 'estante 3', '2026-12-02 09:00:00');

insert into pedido (cliente_id, fecha_pedido, estado, total) values
(1, '2026-12-02 09:00:00', 'pendiente', 85000),
(2, '2026-12-02 09:30:00', 'enviado', 65000),
(3, '2026-12-02 10:00:00', 'entregado', 25000);

insert into detalle_pedido (pedido_id, producto_id, cantidad, precio_unitario, descuento) values
(1, 1, 1, 85000, 0),
(2, 2, 1, 65000, 0),
(3, 3, 1, 25000, 0);

insert into producto_proveedor (producto_id, proveedor_id, precio_compra, fecha_suministro) values
(1, 1, 60000, '2026-12-01'),
(2, 2, 45000, '2026-12-01'),
(3, 3, 15000, '2026-12-02');
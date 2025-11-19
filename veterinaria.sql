drop database veterinaria;
create database veterinaria;
use veterinaria;
create table cliente(
id_cliente int primary key auto_increment,
nombre varchar(50) NOT NULL,
apellido varchar(50) NOT NULL,
direccion varchar(50),
telefono varchar(20)
);

create table mascota(
id_mascota int primary key auto_increment,
nombre varchar(50) NOT NULL,
especie varchar(30) NOT NULL,
sexo enum('Macho', 'Hembra') NOT NULL,
raza varchar (30),
fecha_nacimiento date,
id_cliente int NOT NULL,
foreign key (id_cliente) references cliente(id_cliente)
);

create table servicio(
id_servicio int primary key auto_increment,
tipo varchar(50) NOT NULL,
nombre varchar(50) NOT NULL,
costo decimal (10,2) NOT NULL,
descripcion varchar(50),
observaciones varchar(50)
);

create table atenciones(
id_atencion int primary key auto_increment,
fecha date NOT NULL,
id_mascota int NOT NULL,
id_servicio int NOT NULL,
observaciones varchar (50),
foreign key (id_mascota) references mascota(id_mascota),
foreign key (id_servicio) references servicio(id_servicio)
);


-- INSERTS DE CLIENTE

INSERT INTO cliente (nombre, apellido, direccion, telefono) VALUES
('Juan', 'Pérez', 'Av. San Martín 123', '1122334455'),
('María', 'Gómez', 'Calle Belgrano 456', '1133445566'),
('Carlos', 'López', 'Av. Rivadavia 789', '1144556677'),
('Ana', 'Fernández', 'Calle Sarmiento 321', '1155667788'),
('Pedro', 'Martínez', 'Calle Mitre 654', '1166778899'),
('Lucía', 'Torres', 'Calle Lavalle 111', '1177889900'),
('Sofía', 'Ramírez', 'Calle Urquiza 222', '1188990011'),
('Diego', 'Suárez', 'Calle Moreno 333', '1199001122'),
('Marta', 'Rojas', 'Calle Pellegrini 444', '1100112233'),
('Nicolás', 'Méndez', 'Calle Tucumán 555', '1111222333'),
('Valentina', 'Castro', 'Calle Corrientes 666', '1122333444'),
('Jorge', 'Silva', 'Calle Entre Ríos 777', '1133444555'),
('Laura', 'Herrera', 'Calle Córdoba 888', '1144555666'),
('Ricardo', 'Flores', 'Calle Mendoza 999', '1155666777'),
('Camila', 'Arias', 'Calle Belgrano 1010', '1166777888'),
('Andrés', 'Domínguez', 'Calle Moreno 1111', '1177888999'),
('Daniela', 'Acosta', 'Calle Tucumán 1212', '1188999000'),
('Francisco', 'Sosa', 'Calle Catamarca 1313', '1199000111'),
('Paula', 'Vega', 'Calle Mitre 1414', '1100111222'),
('Gonzalo', 'Ruiz', 'Calle Roca 1515', '1111222334'),
('Rocío', 'Gutiérrez', 'Calle Urquiza 1616', '1122333445'),
('Hernán', 'Navarro', 'Calle Lavalle 1717', '1133444556'),
('Cecilia', 'Campos', 'Calle Rivadavia 1818', '1144555667'),
('Agustín', 'Molina', 'Calle San Martín 1919', '1155666778'),
('Pablo', 'Ortega', 'Calle Sarmiento 2020', '1166777889'),
('Julieta', 'Luna', 'Calle Corrientes 2121', '1177888990'),
('Santiago', 'Reyes', 'Calle Belgrano 2222', '1188999001'),
('Martina', 'Romero', 'Calle Moreno 2323', '1199000112'),
('Federico', 'Ibarra', 'Calle Tucumán 2424', '1100111223'),
('Noelia', 'Paz', 'Calle Roca 2525', '1111222335');


-- INSERTS DE MASCOTA

INSERT INTO mascota (nombre, especie, sexo, raza, fecha_nacimiento, id_cliente) VALUES
('Firulais', 'Perro', 'Macho', 'Labrador', '2019-03-10', 1),
('Michi', 'Gato', 'Hembra', 'Siames', '2020-05-15', 2),
('Rex', 'Perro', 'Macho', 'Ovejero Alemán', '2018-08-22', 3),
('Luna', 'Gato', 'Hembra', 'Persa', '2021-01-12', 4),
('Rocky', 'Perro', 'Macho', 'Boxer', '2020-10-05', 5),
('Nina', 'Perro', 'Hembra', 'Caniche', '2021-06-01', 6),
('Simba', 'Gato', 'Macho', 'Bengala', '2019-11-25', 7),
('Toby', 'Perro', 'Macho', 'Golden Retriever', '2020-07-19', 8),
('Mora', 'Gato', 'Hembra', 'Mestizo', '2022-02-03', 9),
('Coco', 'Perro', 'Macho', 'Pug', '2019-04-21', 10),
('Lola', 'Perro', 'Hembra', 'Beagle', '2020-09-11', 11),
('Chispita', 'Gato', 'Hembra', 'Común', '2021-12-09', 12),
('Max', 'Perro', 'Macho', 'Pitbull', '2018-03-30', 13),
('Mimi', 'Gato', 'Hembra', 'Angora', '2022-01-15', 14),
('Bobby', 'Perro', 'Macho', 'Bulldog', '2019-09-09', 15),
('Tina', 'Gato', 'Hembra', 'Sphynx', '2020-06-18', 16),
('Zeus', 'Perro', 'Macho', 'Doberman', '2017-07-22', 17),
('Lili', 'Gato', 'Hembra', 'Común', '2021-08-02', 18),
('Bruno', 'Perro', 'Macho', 'Cocker', '2019-05-05', 19),
('Nube', 'Gato', 'Hembra', 'Siames', '2020-04-12', 20),
('Toby', 'Perro', 'Macho', 'Labrador', '2018-10-23', 21),
('Chloe', 'Gato', 'Hembra', 'Persa', '2022-06-01', 22),
('Rocco', 'Perro', 'Macho', 'Mestizo', '2019-11-10', 23),
('Luna', 'Gato', 'Hembra', 'Angora', '2021-02-22', 24),
('Felix', 'Gato', 'Macho', 'Común', '2020-03-17', 25),
('Pipo', 'Perro', 'Macho', 'Caniche', '2021-07-19', 26),
('Maya', 'Perro', 'Hembra', 'Poodle', '2020-11-09', 27),
('Tango', 'Perro', 'Macho', 'Boxer', '2019-09-05', 28),
('Pelusa', 'Gato', 'Hembra', 'Común', '2022-01-01', 29),
('Beto', 'Perro', 'Macho', 'Mestizo', '2018-12-15', 30);


-- INSERTS DE SERVICIO

INSERT INTO servicio (tipo, nombre, costo, descripcion, observaciones) VALUES
('Vacunación', 'Antirrábica', 3500.00, 'Vacuna anual antirrábica', ''),
('Vacunación', 'Triple Felina', 4200.00, 'Vacuna para gatos', ''),
('Desparasitación', 'Interna', 2800.00, 'Desparasitación interna', ''),
('Desparasitación', 'Externa', 2900.00, 'Pulgas y garrapatas', ''),
('Baño', 'Baño común', 4000.00, 'Baño completo con shampoo neutro', ''),
('Baño', 'Baño medicado', 5000.00, 'Baño con shampoo terapéutico', ''),
('Consulta', 'Control general', 6000.00, 'Revisión general anual', ''),
('Consulta', 'Emergencia', 9000.00, 'Atención inmediata', ''),
('Cirugía', 'Castración', 15000.00, 'Esterilización', ''),
('Cirugía', 'Limpieza dental', 12000.00, 'Extracción de sarro', ''),
('Vacunación', 'Quíntuple canina', 3800.00, 'Vacuna múltiple para perros', ''),
('Desparasitación', 'Mixta', 3100.00, 'Interna y externa', ''),
('Consulta', 'Pediátrica', 5000.00, 'Consulta para cachorros', ''),
('Control', 'Chequeo prequirúrgico', 4500.00, '', ''),
('Control', 'Revisión post operatoria', 4700.00, '', ''),
('Baño', 'Baño y corte', 5200.00, '', ''),
('Peluquería', 'Corte de uñas', 2500.00, '', ''),
('Peluquería', 'Corte completo', 5500.00, '', ''),
('Vacunación', 'Sextuple', 4000.00, '', ''),
('Vacunación', 'Octuple', 4200.00, '', ''),
('Desparasitación', 'Felina', 2800.00, '', ''),
('Cirugía', 'Retiro de tumor', 20000.00, '', ''),
('Cirugía', 'Cesárea', 25000.00, '', ''),
('Consulta', 'Neurológica', 9500.00, '', ''),
('Control', 'Cardiológico', 8000.00, '', ''),
('Control', 'Oftalmológico', 8500.00, '', ''),
('Control', 'Dermatológico', 8800.00, '', ''),
('Consulta', 'Nutricional', 6500.00, '', ''),
('Peluquería', 'Baño Premium', 7000.00, '', ''),
('Baño', 'Baño seco', 3000.00, '', '');


-- INSERTS DE ATENCIONES

INSERT INTO atenciones (fecha, id_mascota, id_servicio, observaciones) VALUES
('2024-01-10', 1, 1, 'Vacuna anual aplicada'),
('2024-02-05', 2, 2, 'Aplicada sin reacciones'),
('2024-03-01', 3, 3, ''),
('2024-03-15', 4, 5, ''),
('2024-04-01', 5, 7, ''),
('2024-04-10', 6, 9, ''),
('2024-05-01', 7, 10, ''),
('2024-05-12', 8, 4, ''),
('2024-05-25', 9, 6, ''),
('2024-06-01', 10, 8, ''),
('2024-06-15', 11, 11, ''),
('2024-07-01', 12, 13, ''),
('2024-07-10', 13, 15, ''),
('2024-07-25', 14, 12, ''),
('2024-08-01', 15, 16, ''),
('2024-08-10', 16, 17, ''),
('2024-08-20', 17, 18, ''),
('2024-09-01', 18, 19, ''),
('2024-09-10', 19, 20, ''),
('2024-09-20', 20, 21, ''),
('2024-09-25', 21, 22, ''),
('2024-10-01', 22, 23, ''),
('2024-10-10', 23, 24, ''),
('2024-10-20', 24, 25, ''),
('2024-10-25', 25, 26, ''),
('2024-11-01', 26, 27, ''),
('2024-11-10', 27, 28, ''),
('2024-11-20', 28, 29, ''),
('2024-11-25', 29, 30, ''),
('2024-11-30', 30, 1, '');

-- Sistema distribuido - Base de datos PostgreSQL
-- Script de inicialización con tablas y datos de prueba

-- Tabla: clientes
CREATE TABLE clientes (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    telefono VARCHAR(20)
);

-- Tabla: productos
CREATE TABLE productos (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    precio DECIMAL(10,2) NOT NULL CHECK (precio >= 0),
    stock INTEGER NOT NULL CHECK (stock >= 0)
);

-- Tabla: proveedores
CREATE TABLE proveedores (
    id SERIAL PRIMARY KEY,
    empresa VARCHAR(150) NOT NULL,
    contacto VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    telefono VARCHAR(20),
    direccion VARCHAR(250)
);

-- Datos de prueba: clientes (20 registros)
INSERT INTO clientes (nombre, email, telefono) VALUES
('María González', 'maria.gonzalez@email.com', '+34 600 123 456'),
('Carlos Rodríguez', 'carlos.rodriguez@email.com', '+34 601 234 567'),
('Ana Martínez', 'ana.martinez@email.com', '+34 602 345 678'),
('Pedro Sánchez', 'pedro.sanchez@email.com', '+34 603 456 789'),
('Laura Fernández', 'laura.fernandez@email.com', '+34 604 567 890'),
('Diego López', 'diego.lopez@email.com', '+34 605 678 901'),
('Carmen García', 'carmen.garcia@email.com', '+34 606 789 012'),
('Javier Pérez', 'javier.perez@email.com', '+34 607 890 123'),
('Sofía Hernández', 'sofia.hernandez@email.com', '+34 608 901 234'),
('Miguel Torres', 'miguel.torres@email.com', '+34 609 012 345'),
('Lucía Jiménez', 'lucia.jimenez@email.com', '+34 610 123 456'),
('David Ruiz', 'david.ruiz@email.com', '+34 611 234 567'),
('Elena Díaz', 'elena.diaz@email.com', '+34 612 345 678'),
('Pablo Moreno', 'pablo.moreno@email.com', '+34 613 456 789'),
('Clara Álvarez', 'clara.alvarez@email.com', '+34 614 567 890'),
('Sergio Romero', 'sergio.romero@email.com', '+34 615 678 901'),
('Natalia Vargas', 'natalia.vargas@email.com', '+34 616 789 012'),
('Roberto Castro', 'roberto.castro@email.com', '+34 617 890 123'),
('Patricia Mendoza', 'patricia.mendoza@email.com', '+34 618 901 234'),
('Alejandro Guzmán', 'alejandro.guzman@email.com', '+34 619 012 345');

-- Datos de prueba: productos (20 registros)
INSERT INTO productos (nombre, precio, stock) VALUES
('Laptop HP Pavilion', 799.99, 25),
('Smartphone Samsung Galaxy S21', 699.50, 40),
('Auriculares Bluetooth Sony WH-1000XM4', 249.99, 60),
('Tablet iPad Pro 11 pulgadas', 899.00, 15),
('Monitor LG 27 pulgadas 4K', 429.99, 30),
('Teclado mecánico Corsair RGB', 129.99, 45),
('Ratón gaming Logitech G Pro', 79.99, 55),
('Impresora multifunción Epson EcoTank', 349.99, 20),
('Cámara web Logitech C920', 89.99, 35),
('Disco duro externo WD 2TB', 119.99, 50),
('Memoria USB SanDisk 64GB', 19.99, 100),
('Router WiFi 6 ASUS', 199.99, 25),
('Smartwatch Apple Watch Series 7', 399.00, 18),
('Altavoces Logitech Z623', 149.99, 28),
('Microfono Blue Yeti', 129.99, 22),
('Webcam Razer Kiyo', 99.99, 32),
('Tarjeta gráfica NVIDIA RTX 3060', 399.99, 12),
('Fuente de alimentación EVGA 650W', 89.99, 38),
('Caja PC NZXT H510', 79.99, 42),
('Ventilador Noctua NF-A12x25', 29.99, 65);

-- Datos de prueba: proveedores (20 registros)
INSERT INTO proveedores (empresa, contacto, email, telefono, direccion) VALUES
('TechDistribuciones S.L.', 'Antonio Ruiz', 'antonio.ruiz@techdistribuciones.com', '+34 91 123 45 67', 'Calle Mayor 123, 28013 Madrid'),
('Componentes Informáticos Plus', 'Isabel García', 'isabel.garcia@componentesplus.com', '+34 93 234 56 78', 'Avenida Diagonal 456, 08013 Barcelona'),
('Electrónica Global S.A.', 'Fernando Martínez', 'fernando.martinez@electronicaglobal.com', '+34 95 345 67 89', 'Paseo de la Castellana 789, 29071 Málaga'),
('Digital Supply Co.', 'Carmen López', 'carmen.lopez@digitalsupply.com', '+34 94 456 78 90', 'Plaza de España 321, 46023 Valencia'),
('Tecnología Avanzada', 'Manuel Sánchez', 'manuel.sanchez@tecnologiaavanzada.com', '+34 96 567 89 01', 'Gran Vía 654, 41011 Sevilla'),
('Importecno', 'Rosa Pérez', 'rosa.perez@importecno.com', '+34 98 678 90 12', 'Calle San Bernardo 987, 50003 Zaragoza'),
('Soluciones TIC', 'Jorge Fernández', 'jorge.fernandez@solucionestic.com', '+34 94 789 01 23', 'Avenida de la Constitución 147, 35010 Las Palmas'),
('Hardware Pro', 'Marta Torres', 'marta.torres@hardwarepro.com', '+34 91 890 12 34', 'Calle de Alcalá 258, 47002 Valladolid'),
('Nuevas Tecnologías', 'Luis Gómez', 'luis.gomez@nuevastecnologias.com', '+34 95 901 23 45', 'Paseo Marítimo 369, 36202 Vigo'),
('Distribuciones Premium', 'Elena Navarro', 'elena.navarro@distribucionespremium.com', '+34 93 012 34 56', 'Rambla de Cataluña 741, 08007 Barcelona'),
('TechInnovation', 'Alberto Romero', 'alberto.romero@techinnovation.com', '+34 96 123 45 67', 'Calle Colón 852, 03003 Alicante'),
('Componentes Elite', 'Silvia Vargas', 'silvia.vargas@componenteselite.com', '+34 94 234 56 78', 'Avenida de Andalucía 963, 29006 Málaga'),
('Suministros Digitales', 'Pablo Herrera', 'pablo.herrera@suministrosdigitales.com', '+34 91 345 67 89', 'Calle Princesa 159, 28008 Madrid'),
('TecnoWorld', 'Beatriz Castro', 'beatriz.castro@tecnoworld.com', '+34 95 456 78 90', 'Paseo de Gracia 357, 48009 Bilbao'),
('Electrónica Profesional', 'Diego Mendoza', 'diego.mendoza@electronprofesional.com', '+34 93 567 89 01', 'Avenida Meridiana 246, 08030 Barcelona'),
('Global Tech Solutions', 'Cristina Aguilar', 'cristina.aguilar@globaltechsolutions.com', '+34 96 678 90 12', 'Calle de la Paz 135, 46003 Valencia'),
('Innovatech', 'Roberto Delgado', 'roberto.delgado@innovatech.com', '+34 94 789 01 23', 'Plaza Mayor 753, 33007 Oviedo'),
('Componentes Avanzados', 'Teresa Rivas', 'teresa.rivas@componentesavanzados.com', '+34 98 890 12 34', 'Avenida de Galicia 864, 15701 Santiago de Compostela'),
('Tecnología Integral', 'Óscar Vega', 'oscar.vega@tecnologiaintegral.com', '+34 91 901 23 45', 'Calle de Serrano 975, 28006 Madrid'),
('Distribuidora Tecnológica', 'Nuria Molina', 'nuria.molina@distribuidoratecnologica.com', '+34 95 012 34 56', 'Paseo de Las Palmeras 486, 29640 Fuengirola');
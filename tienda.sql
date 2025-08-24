
CREATE DATABASE tienda;

-- Tabla empleado
CREATE TABLE employee (
    id_employee SERIAL PRIMARY KEY,
    apellidos VARCHAR(100) NOT NULL,
    nombres VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE,
    direccion VARCHAR(150),
    ciudad VARCHAR(100),
    pais VARCHAR(100),
    id_supervisor INT,
    CONSTRAINT fk_supervisor FOREIGN KEY (id_supervisor) REFERENCES employee(id_employee)
);

-- Tabla cliente
CREATE TABLE customer (
    id_customer SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    empresa VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    direccion VARCHAR(150),
    ciudad VARCHAR(100),
    pais VARCHAR(100)
);

-- Tabla categoría
CREATE TABLE category (
    id_category SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    id_categoria_padre INT,
    CONSTRAINT fk_categoria_padre FOREIGN KEY (id_categoria_padre) REFERENCES category(id_category)
);

-- Tabla producto
CREATE TABLE product (
    id_product SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    id_category INT NOT NULL,
    cantidad_por_unidad VARCHAR(50),
    precio_unitario NUMERIC(10,2) NOT NULL,
    unidades_stock INT DEFAULT 0,
    estado BOOLEAN DEFAULT TRUE, -- TRUE = activo, FALSE = descatalogado
    CONSTRAINT fk_categoria FOREIGN KEY (id_category) REFERENCES category(id_category)
);

-- Tabla compra
CREATE TABLE purchase (
    id_purchase SERIAL PRIMARY KEY,
    id_customer INT NOT NULL,
    id_employee INT NOT NULL,
    precio_total NUMERIC(12,2),
    detalles_envio TEXT,
    fecha DATE DEFAULT CURRENT_DATE,
    CONSTRAINT fk_customer FOREIGN KEY (id_customer) REFERENCES customer(id_customer),
    CONSTRAINT fk_employee FOREIGN KEY (id_employee) REFERENCES employee(id_employee)
);

-- Tabla detalle de compra
CREATE TABLE purchase_item (
    id_purchase INT NOT NULL,
    id_product INT NOT NULL,
    precio_unitario NUMERIC(10,2) NOT NULL,
    cantidad INT NOT NULL CHECK (cantidad > 0),
    PRIMARY KEY (id_purchase, id_product),
    CONSTRAINT fk_purchase FOREIGN KEY (id_purchase) REFERENCES purchase(id_purchase),
    CONSTRAINT fk_product FOREIGN KEY (id_product) REFERENCES product(id_product)
);

-- Datos

-- Empleados
INSERT INTO employee (apellidos, nombres, fecha_nacimiento, direccion, ciudad, pais) VALUES
('Gómez', 'Ana', '1985-04-12', 'Calle 123', 'Bogotá', 'Colombia'),
('Ruiz', 'Carlos', '1990-09-25', 'Carrera 45', 'Cali', 'Colombia'),
('López', 'Marta', '1978-11-10', 'Av 9', 'Medellín', 'Colombia');

-- Clientes
INSERT INTO customer (nombre, empresa, email, direccion, ciudad, pais) VALUES
('Luis Torres', 'LT Solutions', 'luis@lt.com', 'Av 30', 'Bogotá', 'Colombia'),
('Marta López', 'ML Corp', 'marta@ml.com', 'Calle 15', 'Medellín', 'Colombia'),
('Pedro Jiménez', 'PJ Import', 'pedro@pj.com', 'Calle 20', 'Knoxville', 'USA'),
('Ana Torres', 'AT Foods', 'ana@at.com', 'Calle 55', 'Cali', 'Colombia'),
('Juan Pérez', 'JP Group', 'juan@jp.com', 'Carrera 70', 'Stockton', 'USA');

-- Categorías
INSERT INTO category (id_category, nombre, descripcion) VALUES
(1, 'Alimentos', 'Productos alimenticios'),
(2, 'Bebidas', 'Productos líquidos'),
(3, 'Lácteos', 'Productos derivados de la leche'),
(4, 'Carnes', 'Productos de origen animal'),
(5, 'Frutas y Verduras', 'Productos frescos de frutas y vegetales');

-- Productos
INSERT INTO product (nombre, id_category, cantidad_por_unidad, precio_unitario, unidades_stock, estado) VALUES
('Pan Integral', 1, '1 unidad', 2.50, 50, TRUE),
('Leche Entera', 3, '1 litro', 3.60, 30, TRUE),
('Queso Mozzarella', 3, '500 gramos', 4.20, 20, FALSE),
('Carne de Res', 4, '1 kilo', 10.00, 15, FALSE),
('Manzana Roja', 5, '1 kilo', 4.00, 25, TRUE),
('Banano', 5, '1 kilo', 3.80, 40, FALSE),
('Uvas', 5, '1 kilo', 6.50, 10, FALSE),
('Pera', 5, '1 kilo', 3.20, 12, FALSE),
('Gaseosa Cola', 2, '1 litro', 2.80, 60, TRUE);

-- Compras
INSERT INTO purchase (id_customer, id_employee, precio_total, detalles_envio, fecha) VALUES
(1, 1, 15.60, 'Entrega rápida en Bogotá', '2024-06-01'),
(2, 2, 10.20, 'Entrega estándar en Medellín', '2024-06-03'),
(4, 3, 19.40, 'Entrega en Cali', '2024-06-05');

-- Items de compras
INSERT INTO purchase_item (id_purchase, id_product, precio_unitario, cantidad) VALUES
(1, 2, 3.60, 2), -- Leche Entera
(1, 5, 4.00, 2), -- Manzana Roja
(2, 1, 2.50, 2), -- Pan Integral
(2, 9, 2.80, 1), -- Gaseosa Cola
(3, 6, 3.80, 2), -- Banano
(3, 7, 6.50, 2); -- Uvas

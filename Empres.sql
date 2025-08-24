CREATE DATABASE Empresa;

-- Tabla Proveedor
CREATE TABLE proveedor (
    nit VARCHAR(20) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(150)
);

-- Tabla Cliente
CREATE TABLE cliente (
    id_cliente SERIAL PRIMARY KEY,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    identificacion VARCHAR(20) UNIQUE NOT NULL,
    direccion VARCHAR(150),
    fecha_nacimiento DATE
);

-- Tabla Producto (código como PK)
CREATE TABLE producto (
    codigo VARCHAR(50) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio_unitario NUMERIC(10,2) NOT NULL,
    nit_proveedor VARCHAR(20) NOT NULL,
    CONSTRAINT fk_proveedor FOREIGN KEY (nit_proveedor) 
        REFERENCES proveedor(nit)
);

-- Tabla Compra (relación N:M)
CREATE TABLE compra (
    id_cliente INT NOT NULL,
    codigo_producto VARCHAR(50) NOT NULL,
    fecha_compra DATE NOT NULL DEFAULT CURRENT_DATE,
    cantidad INT NOT NULL CHECK (cantidad > 0),
    total NUMERIC(12,2) GENERATED ALWAYS AS (cantidad * 
                 (SELECT precio_unitario 
                  FROM producto 
                  WHERE producto.codigo = compra.codigo_producto)) STORED,
    PRIMARY KEY (id_cliente, codigo_producto, fecha_compra),
    CONSTRAINT fk_cliente FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
    CONSTRAINT fk_producto FOREIGN KEY (codigo_producto) REFERENCES producto(codigo)
);

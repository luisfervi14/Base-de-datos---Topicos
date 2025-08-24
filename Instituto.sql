CREATE DATABASE Instituto

-- Tabla Docente
CREATE TABLE docente (
    id_docente SERIAL PRIMARY KEY,
    identificacion VARCHAR(20) UNIQUE NOT NULL,
    nombres VARCHAR(100) NOT NULL,
    direccion VARCHAR(150),
    telefono VARCHAR(20)
);

-- Tabla Materia
CREATE TABLE materia (
    codigo VARCHAR(20) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    id_docente INT NOT NULL,
    CONSTRAINT fk_docente FOREIGN KEY (id_docente)
        REFERENCES docente(id_docente)
);

-- Tabla Estudiante
CREATE TABLE estudiante (
    codigo_estudiante VARCHAR(20) PRIMARY KEY,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE
);

-- Tabla Matricula (relación N:M entre estudiante y materia)
CREATE TABLE matricula (
    codigo_estudiante VARCHAR(20) NOT NULL,
    codigo_materia VARCHAR(20) NOT NULL,
    fecha_matricula DATE NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (codigo_estudiante, codigo_materia),
    CONSTRAINT fk_estudiante FOREIGN KEY (codigo_estudiante)
        REFERENCES estudiante(codigo_estudiante),
    CONSTRAINT fk_materia FOREIGN KEY (codigo_materia)
        REFERENCES materia(codigo)
);

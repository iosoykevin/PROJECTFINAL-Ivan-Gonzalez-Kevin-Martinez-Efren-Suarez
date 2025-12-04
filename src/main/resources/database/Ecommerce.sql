-- =============================================
-- CREAR BASE DE DATOS
-- =============================================
CREATE DATABASE IF NOT EXISTS ecommerce_db;
USE ecommerce_db;

-- =============================================
-- TABLA: USUARIOS
-- =============================================
CREATE TABLE usuarios (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    tipo_usuario ENUM('CLIENTE', 'VENDEDOR') NOT NULL,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    activo BOOLEAN DEFAULT TRUE
);

-- =============================================
-- TABLA: PRODUCTOS
-- =============================================
CREATE TABLE productos (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(200) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    imagen_url VARCHAR(500),
    vendedor_id BIGINT NOT NULL,
    categoria VARCHAR(100),
    fecha_publicacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    activo BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (vendedor_id) REFERENCES usuarios(id) ON DELETE CASCADE
);

-- =============================================
-- TABLA: PEDIDOS
-- =============================================
CREATE TABLE pedidos (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    cliente_id BIGINT NOT NULL,
    vendedor_id BIGINT NOT NULL,
    producto_id BIGINT NOT NULL,
    cantidad INT NOT NULL,
    precio_total DECIMAL(10, 2) NOT NULL,
    estado ENUM('COMPRADO', 'EN_CAMINO', 'ENTREGADO', 'CANCELADO') DEFAULT 'COMPRADO',
    direccion_envio TEXT NOT NULL,
    fecha_pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    fecha_actualizacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (cliente_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    FOREIGN KEY (vendedor_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    FOREIGN KEY (producto_id) REFERENCIAS productos(id) ON DELETE CASCADE
);

-- =============================================
-- ÍNDICES PARA MEJORAR EL RENDIMIENTO
-- =============================================
CREATE INDEX idx_productos_vendedor ON productos(vendedor_id);
CREATE INDEX idx_pedidos_cliente ON pedidos(cliente_id);
CREATE INDEX idx_pedidos_vendedor ON pedidos(vendedor_id);
CREATE INDEX idx_usuarios_email ON usuarios(email);

-- =============================================
-- DATOS DE PRUEBA: USUARIOS
-- =============================================
INSERT INTO usuarios (nombre, email, password, tipo_usuario) VALUES
('Juan Vendedor', 'vendedor@email.com', '123456', 'VENDEDOR'),
('María Cliente', 'cliente@email.com', '123456', 'CLIENTE'),
('Pedro Vendedor', 'pedro@email.com', '123456', 'VENDEDOR'),
('Ana Cliente', 'ana@email.com', '123456', 'CLIENTE');

-- =============================================
-- DATOS DE PRUEBA: PRODUCTOS
-- =============================================
INSERT INTO productos (nombre, descripcion, precio, stock, categoria, vendedor_id) VALUES
('Laptop HP', 'Laptop HP Core i5, 8GB RAM, 256GB SSD', 1200.00, 10, 'Electrónica', 1),
('Mouse Inalámbrico', 'Mouse ergonómico inalámbrico', 25.50, 50, 'Accesorios', 1),
('Teclado Mecánico', 'Teclado mecánico RGB', 85.00, 30, 'Accesorios', 3),
('Monitor 24"', 'Monitor Full HD 24 pulgadas', 180.00, 15, 'Electrónica', 3),
('Webcam HD', 'Webcam 1080p con micrófono', 45.00, 25, 'Accesorios', 1);

-- =============================================
-- VERIFICAR DATOS
-- =============================================
SELECT * FROM usuarios;
SELECT * FROM productos;
SELECT * FROM pedidos;
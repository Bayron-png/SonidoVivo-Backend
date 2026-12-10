-- 1. Tabla de roles
CREATE TABLE IF NOT EXISTS roles (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(30) NOT NULL UNIQUE
);

-- 2. Roles existentes en SonidoVivo (id = 1: Administrador, id = 2: Cliente)
INSERT INTO roles (nombre) VALUES
('Administrador'),
('Cliente'),
('Vendedor')
ON CONFLICT (nombre) DO NOTHING;

-- 3. Tabla de usuarios
CREATE TABLE IF NOT EXISTS usuarios (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    rol_id INTEGER NOT NULL REFERENCES roles(id),
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 4. Usuario administrador de pruebas
-- Credenciales:
--   Correo: admin@sonidovivo.local
--   Contraseña: Admin123!
INSERT INTO usuarios (nombre, correo, password_hash, rol_id)
SELECT
    'Administrador',
    'admin@sonidovivo.local',
    '$2b$10$uuYiefsHFOOlaiMpYCBjFejQeKbTAB3j8IY.e4MzehjiBHPlGq4D6',
    roles.id
FROM roles
WHERE roles.nombre = 'Administrador'
ON CONFLICT (correo) DO UPDATE
SET
    nombre = EXCLUDED.nombre,
    password_hash = EXCLUDED.password_hash,
    rol_id = EXCLUDED.rol_id,
    activo = TRUE;

-- 5. Tabla de productos del catálogo
CREATE TABLE IF NOT EXISTS productos (
    id VARCHAR(20) PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    categoria VARCHAR(100) NOT NULL,
    categoria_slug VARCHAR(100) NOT NULL,
    marca VARCHAR(100) NOT NULL,
    modelo VARCHAR(100) NOT NULL,
    stock INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),
    precio INTEGER NOT NULL CHECK (precio >= 0),
    descripcion TEXT,
    imagen VARCHAR(255) NOT NULL,
    activo BOOLEAN NOT NULL DEFAULT TRUE
);

-- 6. Datos iniciales del catálogo
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('GA001', 'Guitarra Acústica Folk', 'Guitarras Acústicas', 'guitarras-acusticas', 'Yamaha', 'F310', '8', '129990', 'Tapa de abeto, aros y fondo de meranti. Ideal para iniciantes.', '/productos/guitarras-acusticas/ga001.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('GA002', 'Guitarra Acústica Dreadnought', 'Guitarras Acústicas', 'guitarras-acusticas', 'Fender', 'CD-60S', '5', '189990', 'Tapa de abeto macizo, brazo de caoba. Sonido cálido y proyectado.', '/productos/guitarras-acusticas/ga002.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('GA003', 'Guitarra Acústica Clásica 4/4', 'Guitarras Acústicas', 'guitarras-acusticas', 'Yamaha', 'C40', '10', '89990', 'Nailon, tapa de abeto. Ideal para estudio y flamenco.', '/productos/guitarras-acusticas/ga003.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('GA004', 'Guitarra Electroacústica', 'Guitarras Acústicas', 'guitarras-acusticas', 'Takamine', 'GN20CE', '3', '349990', 'Pickup integrado, afinador incorporado.', '/productos/guitarras-acusticas/ga004.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('GA005', 'Guitarra 3/4 Niños', 'Guitarras Acústicas', 'guitarras-acusticas', 'Yamaha', 'JR1', '6', '79990', 'Tamaño reducido para niños de 6 a 10 años.', '/productos/guitarras-acusticas/ga005.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('GE001', 'Guitarra Eléctrica Stratocaster', 'Guitarras Eléctricas', 'guitarras-electricas', 'Squier', 'Affinity Strat', '5', '249990', 'Cuerpo de álamo, mástil de arce, pastillas SSS.', '/productos/guitarras-electricas/ge001.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('GE002', 'Guitarra Eléctrica Les Paul', 'Guitarras Eléctricas', 'guitarras-electricas', 'Epiphone', 'Les Paul Std', '4', '329990', 'Cuerpo caoba, tapa arce, pastillas humbucker.', '/productos/guitarras-electricas/ge002.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('GE003', 'Guitarra Eléctrica SG', 'Guitarras Eléctricas', 'guitarras-electricas', 'Epiphone', 'SG Standard', '3', '319990', 'Cuerpo caoba, mástil caoba, 2 humbuckers.', '/productos/guitarras-electricas/ge003.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('GE004', 'Guitarra Eléctrica Telecaster', 'Guitarras Eléctricas', 'guitarras-electricas', 'Squier', 'Affinity Tele', '4', '239990', 'Cuerpo álamo, clavijero vintage, 2 pastillas single.', '/productos/guitarras-electricas/ge004.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('GE005', 'Guitarra Eléctrica Semi-hollow', 'Guitarras Eléctricas', 'guitarras-electricas', 'Epiphone', 'ES-335', '2', '549990', 'Semi-hueca, 2 humbuckers, ideal para jazz y blues.', '/productos/guitarras-electricas/ge005.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('BA001', 'Bajo Eléctrico 4 Cuerdas', 'Bajos Eléctricos', 'bajos-electricos', 'Squier', 'Affinity PJ', '5', '299990', 'Pickup PJ, cuerpo álamo, mástil arce.', '/productos/bajos-electricos/ba001.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('BA002', 'Bajo Eléctrico Jazz Bass', 'Bajos Eléctricos', 'bajos-electricos', 'Fender', 'Player Jazz', '2', '699990', 'Alder body, 2 Alnico V Jazz single-coil.', '/productos/bajos-electricos/ba002.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('BA003', 'Bajo Acústico 4 Cuerdas', 'Bajos Eléctricos', 'bajos-electricos', 'Yamaha', 'APX700II', '2', '429990', 'Electroacústico, afinador incorporado.', '/productos/bajos-electricos/ba003.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('BT001', 'Batería Acústica 5 piezas', 'Baterías', 'baterias', 'Pearl', 'Roadshow', '2', '599990', 'Incluye stands, platillos y pedal de bombo.', '/productos/baterias/bt001.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('BT002', 'Batería Electrónica 8 pads', 'Baterías', 'baterias', 'Roland', 'TD-02KV', '2', '799990', 'Módulo TD-02, 8 pads de goma, pedal hi-hat.', '/productos/baterias/bt002.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('BT003', 'Caja Snare 14"', 'Baterías', 'baterias', 'Pearl', 'STE1450', '4', '89990', 'Acero, 14x5", 10 tensores.', '/productos/baterias/bt003.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('BT004', 'Platillo Hi-Hat 14"', 'Baterías', 'baterias', 'Zildjian', 'A Series', '3', '149990', 'Latón B20, sonido brillante y claro.', '/productos/baterias/bt004.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('BT005', 'Platillo Crash 16"', 'Baterías', 'baterias', 'Zildjian', 'A Series', '3', '129990', 'Latón B20, ataque rápido.', '/productos/baterias/bt005.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('TC001', 'Teclado Digital 61 teclas', 'Teclados y Pianos', 'teclados-y-pianos', 'Yamaha', 'PSR-E373', '4', '249990', '61 teclas sensibles al tacto, 622 voces.', '/productos/teclados-pianos/tc001.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('TC002', 'Piano Digital 88 teclas', 'Teclados y Pianos', 'teclados-y-pianos', 'Yamaha', 'P-45', '2', '499990', '88 teclas pesadas, 10 voces, pedal sustain incluido.', '/productos/teclados-pianos/tc002.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('TC003', 'Sintetizador 49 teclas', 'Teclados y Pianos', 'teclados-y-pianos', 'Arturia', 'MiniLab MKII', '5', '129990', 'MIDI controller, 49 mini teclas.', '/productos/teclados-pianos/tc003.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('TC004', 'Teclado MIDI 88 teclas', 'Teclados y Pianos', 'teclados-y-pianos', 'M-Audio', 'Hammer 88', '2', '399990', '88 teclas martillo, sin sonidos propios.', '/productos/teclados-pianos/tc004.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('AM001', 'Amplificador Guitarra 15W', 'Amplificadores', 'amplificadores', 'Fender', 'Frontman 15G', '5', '99990', '15W, distorsión incorporada, entrada auxiliar.', '/productos/amplificadores/am001.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('AM002', 'Amplificador Guitarra 40W', 'Amplificadores', 'amplificadores', 'Marshall', 'MG40GFX', '3', '299990', '40W, 4 canales, efectos digitales integrados.', '/productos/amplificadores/am002.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('AM003', 'Amplificador Bajo 100W', 'Amplificadores', 'amplificadores', 'Hartke', 'HD100', '2', '449990', '100W, tweeter integrado, ecualizador de 4 bandas.', '/productos/amplificadores/am003.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('AM004', 'Amplificador Acústico 40W', 'Amplificadores', 'amplificadores', 'Fishman', 'Loudbox Mini', '2', '499990', '60W, 2 canales, reverb y chorus incorporados.', '/productos/amplificadores/am004.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('MI001', 'Micrófono Dinámico Cardioide', 'Micrófonos', 'microfonos', 'Shure', 'SM58', '8', '149990', 'Estándar industria para voz en vivo.', '/productos/microfonos/mi001.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('MI002', 'Micrófono Dinámico Instrumento', 'Micrófonos', 'microfonos', 'Shure', 'SM57', '6', '139990', 'Ideal para captura de instrumentos y amplificadores.', '/productos/microfonos/mi002.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('MI003', 'Micrófono Condensador', 'Micrófonos', 'microfonos', 'Audio-Tech.', 'AT2020', '4', '199990', 'Cardioide, XLR, ideal para grabación en estudio.', '/productos/microfonos/mi003.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('MI004', 'Micrófono USB de Condensador', 'Micrófonos', 'microfonos', 'Blue', 'Yeti', '5', '299990', 'USB, 4 patrones polares, ideal para streaming y podcast.', '/productos/microfonos/mi004.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('PE001', 'Pedal Distorsión', 'Pedales de Efectos', 'pedales-de-efectos', 'Boss', 'DS-1', '7', '79990', 'Clásico pedal de distorsión, 3 controles.', '/productos/pedales/pe001.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('PE002', 'Pedal Reverb', 'Pedales de Efectos', 'pedales-de-efectos', 'Boss', 'RV-6', '4', '179990', '8 modos de reverb, control de shimmer.', '/productos/pedales/pe002.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('PE003', 'Pedal Multi-efectos', 'Pedales de Efectos', 'pedales-de-efectos', 'Boss', 'ME-80', '2', '349990', 'Diseño tipo pedalboard, 8 efectos simultáneos.', '/productos/pedales/pe003.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('PE004', 'Pedal Tuner Cromático', 'Pedales de Efectos', 'pedales-de-efectos', 'Boss', 'TU-3', '8', '89990', 'Afinador cromático, indicador de tono.', '/productos/pedales/pe004.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('PE005', 'Pedal Delay', 'Pedales de Efectos', 'pedales-de-efectos', 'MXR', 'Carbon Copy', '4', '179990', 'Delay analógico cálido, tiempo 600ms.', '/productos/pedales/pe005.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('PE006', 'Pedal Overdrive', 'Pedales de Efectos', 'pedales-de-efectos', 'Ibanez', 'TS9', '6', '99990', 'Tube Screamer clásico, sonido suave y orgánico.', '/productos/pedales/pe006.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('AC001', 'Cuerdas Guitarra Eléctrica 09-42', 'Accesorios', 'accesorios', 'Ernie Ball', 'Super Slinky', '25', '8990', 'Juego 6 cuerdas, calibre ligero.', '/productos/accesorios/ac001.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('AC002', 'Cuerdas Guitarra Acústica 12-53', 'Accesorios', 'accesorios', 'Ernie Ball', 'Earthwood', '20', '10990', 'Bronce fósforo, sonido cálido.', '/productos/accesorios/ac002.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('AC003', 'Cuerdas Bajo 45-105', 'Accesorios', 'accesorios', 'Ernie Ball', 'Regular Slinky', '12', '14990', 'Cuerdas de níquel enrollado, set 4 cuerdas.', '/productos/accesorios/ac003.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('AC004', 'Púas de Guitarra x10 (0.73mm)', 'Accesorios', 'accesorios', 'Fender', '351', '50', '3990', 'Celulosa, grosor medio.', '/productos/accesorios/ac004.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('AC005', 'Capotraste Guitarra', 'Accesorios', 'accesorios', 'Dunlop', 'Trigger', '15', '12990', 'Capotraste de resorte, compatible 6 cuerdas.', '/productos/accesorios/ac005.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('AC006', 'Afinador de Clip', 'Accesorios', 'accesorios', 'Snark', 'SN-5', '20', '8990', 'Afinador cromático de clip, pantalla giratoria.', '/productos/accesorios/ac006.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('AC007', 'Cable Instrumento 3m', 'Accesorios', 'accesorios', 'Monster', 'S100-I-3', '15', '12990', 'Cable trenzado, conectores dorados, 3 metros.', '/productos/accesorios/ac007.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('AC008', 'Cable Instrumento 6m', 'Accesorios', 'accesorios', 'Monster', 'S100-I-6', '10', '17990', 'Cable trenzado, conectores dorados, 6 metros.', '/productos/accesorios/ac008.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('AC009', 'Soporte Guitarra de Piso', 'Accesorios', 'accesorios', 'Hercules', 'GS302B', '12', '22990', 'Soporte plegable con enganche automático.', '/productos/accesorios/ac009.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('AC010', 'Soporte Guitarra de Pared', 'Accesorios', 'accesorios', 'Hercules', 'WAH-202', '10', '18990', 'Montaje a pared, enganche automático.', '/productos/accesorios/ac010.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('ES001', 'Interfaz de Audio 2x2 USB', 'Estudio y Grabación', 'estudio-y-grabacion', 'Focusrite', 'Scarlett Solo', '4', '149990', '1 entrada XLR+instrumento, 2 salidas, 24bit/192kHz.', '/productos/estudio-grabacion/es001.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('ES002', 'Auriculares de Estudio', 'Estudio y Grabación', 'estudio-y-grabacion', 'Audio-Tech.', 'ATH-M20x', '6', '79990', 'Circumaurales, respuesta 15Hz-20kHz.', '/productos/estudio-grabacion/es002.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('ES003', 'Auriculares de Estudio Pro', 'Estudio y Grabación', 'estudio-y-grabacion', 'Audio-Tech.', 'ATH-M50x', '4', '219990', 'Referencia de industria, sonido neutro y detallado.', '/productos/estudio-grabacion/es003.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('ES004', 'Monitor de Estudio 5"', 'Estudio y Grabación', 'estudio-y-grabacion', 'Yamaha', 'HS5', '2', '349990', 'Altavoz activo, respuesta plana, ideal mezcla.', '/productos/estudio-grabacion/es004.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;
INSERT INTO productos (id, nombre, categoria, categoria_slug, marca, modelo, stock, precio, descripcion, imagen) VALUES ('ES005', 'Pop Filter para Micrófono', 'Estudio y Grabación', 'estudio-y-grabacion', 'Sennheiser', 'MZP 40', '8', '14990', 'Doble malla, brazo flexible con clip.', '/productos/estudio-grabacion/es005.png') ON CONFLICT (id) DO UPDATE SET nombre = EXCLUDED.nombre, categoria = EXCLUDED.categoria, categoria_slug = EXCLUDED.categoria_slug, marca = EXCLUDED.marca, modelo = EXCLUDED.modelo, stock = EXCLUDED.stock, precio = EXCLUDED.precio, descripcion = EXCLUDED.descripcion, imagen = EXCLUDED.imagen, activo = TRUE;

-- 7. Tabla independiente de categorías
-- Este bloque también debe ejecutarse en bases existentes que aún no tengan esta tabla.
CREATE TABLE IF NOT EXISTS categorias (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    slug VARCHAR(100) NOT NULL UNIQUE,
    creado_en TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Sincroniza las categorías utilizadas por el catálogo inicial
INSERT INTO categorias (nombre, slug)
SELECT DISTINCT categoria, categoria_slug
FROM productos
ON CONFLICT (nombre) DO UPDATE
SET slug = EXCLUDED.slug,
    actualizado_en = CURRENT_TIMESTAMP;

-- 8. Tabla principal de pedidos
CREATE TABLE IF NOT EXISTS pedidos (
    id SERIAL PRIMARY KEY,

    usuario_id INTEGER NOT NULL
        REFERENCES usuarios(id),

    estado VARCHAR(20) NOT NULL DEFAULT 'Pendiente'
        CHECK (estado IN (
            'Pendiente',
            'Confirmado',
            'Enviado',
            'Entregado',
            'Cancelado'
        )),

    tipo_envio VARCHAR(15) NOT NULL DEFAULT 'retiro'
        CHECK (tipo_envio IN ('retiro', 'domicilio')),

    costo_envio INTEGER NOT NULL DEFAULT 0
        CHECK (costo_envio >= 0),

    total INTEGER NOT NULL DEFAULT 0
        CHECK (total >= 0),

    creado_en TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Productos incluidos en cada pedido
CREATE TABLE IF NOT EXISTS pedido_detalles (
    pedido_id INTEGER NOT NULL
        REFERENCES pedidos(id) ON DELETE CASCADE,

    producto_id VARCHAR(20) NOT NULL
        REFERENCES productos(id),

    cantidad INTEGER NOT NULL
        CHECK (cantidad > 0),

    precio_unitario INTEGER NOT NULL
        CHECK (precio_unitario >= 0),

    subtotal INTEGER NOT NULL
        CHECK (subtotal >= 0),

    PRIMARY KEY (pedido_id, producto_id)
);

-- Índices para consultar pedidos
CREATE INDEX IF NOT EXISTS idx_pedidos_usuario
    ON pedidos(usuario_id);

CREATE INDEX IF NOT EXISTS idx_pedidos_estado
    ON pedidos(estado);
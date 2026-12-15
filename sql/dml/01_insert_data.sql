-- Inserta datos de prueba coherentes en todas las tablas.

-- 1. Ciudades
INSERT INTO ciudades (nombre, departamento, codigo_postal, activa) VALUES
('Bogota', 'Cundinamarca', '110111', TRUE),
('Medellin', 'Antioquia', '050001', TRUE),
('Cali', 'Valle del Cauca', '760001', TRUE),
('Barranquilla', 'Atlantico', '080001', TRUE);

-- 2. Vendedores
INSERT INTO vendedores (nombre_completo, documento, contacto, fecha_registro, activo) VALUES
('Carlos Mendoza', '1010202001', ROW('3001112233', 'carlos.mendoza@geomarket.co', '6012223344')::info_contacto, '2026-01-10', TRUE),
('Laura Ramirez', '1010202002', ROW('3002223344', 'laura.ramirez@geomarket.co', NULL)::info_contacto, '2026-01-15', TRUE),
('Andres Gomez', '1010202003', ROW('3013334455', 'andres.gomez@geomarket.co', '6043334455')::info_contacto, '2026-02-01', TRUE),
('Sofia Vargas', '1010202004', ROW('3024445566', 'sofia.vargas@geomarket.co', NULL)::info_contacto, '2026-02-12', TRUE),
('Diego Torres', '1010202005', ROW('3105556677', 'diego.torres@geomarket.co', '6025556677')::info_contacto, '2026-03-03', TRUE),
('Valentina Castro', '1010202006', ROW('3156667788', 'valentina.castro@geomarket.co', NULL)::info_contacto, '2026-03-20', TRUE);

-- 3. Clientes
INSERT INTO clientes (id_ciudad, nombre_completo, documento, contacto, direccion, fecha_registro) VALUES
(1, 'Juan Perez', '80010001', ROW('3111000001', 'juan.perez@correo.com', NULL)::info_contacto, 'Calle 45 # 12-30, Chapinero', '2026-02-05'),
(1, 'Maria Rodriguez', '80010002', ROW('3111000002', 'maria.rod@correo.com', '6014001122')::info_contacto, 'Carrera 15 # 82-14, Chico', '2026-02-10'),
(1, 'Pedro Sanchez', '80010003', ROW('3111000003', 'pedro.sanchez@correo.com', NULL)::info_contacto, 'Avenida 19 # 104-22, Usaquen', '2026-03-01'),
(2, 'Camila Herrera', '80010004', ROW('3122000004', 'camila.herrera@correo.com', '6045002233')::info_contacto, 'Calle 10 # 40-15, El Poblado', '2026-03-14'),
(2, 'Mateo Restrepo', '80010005', ROW('3122000005', 'mateo.restrepo@correo.com', NULL)::info_contacto, 'Carrera 70 # 44-18, Laureles', '2026-04-02'),
(2, 'Lucia Moreno', '80010006', ROW('3122000006', 'lucia.moreno@correo.com', NULL)::info_contacto, 'Circular 4 # 68-10, Estadio', '2026-04-18'),
(3, 'Santiago Diaz', '80010007', ROW('3133000007', 'santiago.diaz@correo.com', '6026003344')::info_contacto, 'Avenida 6N # 24-50, Granada', '2026-05-06'),
(3, 'Paula Jimenez', '80010008', ROW('3133000008', 'paula.jimenez@correo.com', NULL)::info_contacto, 'Calle 5 # 62-12, Ciudad Jardin', '2026-05-20'),
(4, 'Felipe Navarro', '80010009', ROW('3144000009', 'felipe.navarro@correo.com', '6057004455')::info_contacto, 'Carrera 53 # 76-40, Alto Prado', '2026-06-08'),
(4, 'Natalia Pineda', '80010010', ROW('3144000010', 'natalia.pineda@correo.com', NULL)::info_contacto, 'Calle 84 # 47-25, Riomar', '2026-06-22');

-- 4. Establecimientos
INSERT INTO establecimientos (
    id_ciudad, id_vendedor, nombre, descripcion, contacto,
    ubicacion, zona_cobertura, dias_atencion, configuracion, activo
) VALUES
(
    1, 1, 'Mercado Verde Chapinero',
    'Frutas, verduras organicas y productos locales.',
    ROW('3001112233', 'contacto@mercadoverde.co', '6012223344')::info_contacto,
    POINT(4.6486, -74.0628),
    POLYGON '((4.6200, -74.0900), (4.6200, -74.0400), (4.6800, -74.0400), (4.6800, -74.0900))',
    ARRAY['Lunes', 'Martes', 'Miercoles', 'Jueves', 'Viernes', 'Sabado'],
    '{"horario": {"apertura": "07:00", "cierre": "20:00"}, "metodos_pago": ["efectivo", "tarjeta", "nequi"], "pedido_minimo": 25000, "acepta_domicilio": true}',
    TRUE
),
(
    1, 2, 'Panaderia La Espiga Dorada',
    'Pan artesanal, reposteria y desayunos.',
    ROW('3002223344', 'pedidos@espigadorada.co', NULL)::info_contacto,
    POINT(4.6765, -74.0482),
    POLYGON '((4.6500, -74.0700), (4.6500, -74.0300), (4.7100, -74.0300), (4.7100, -74.0700))',
    ARRAY['Lunes', 'Martes', 'Miercoles', 'Jueves', 'Viernes', 'Sabado', 'Domingo'],
    '{"horario": {"apertura": "06:00", "cierre": "21:00"}, "metodos_pago": ["efectivo", "tarjeta"], "tiempo_promedio_min": 25, "horneado_continuo": true}',
    TRUE
),
(
    2, 3, 'Abastos El Poblado',
    'Supermercado de barrio con carnes, lacteos y abarrotes.',
    ROW('3013334455', 'ventas@abastospoblado.co', '6043334455')::info_contacto,
    POINT(6.2088, -75.5678),
    POLYGON '((6.1800, -75.5900), (6.1800, -75.5400), (6.2400, -75.5400), (6.2400, -75.5900))',
    ARRAY['Lunes', 'Martes', 'Miercoles', 'Jueves', 'Viernes', 'Sabado'],
    '{"horario": {"apertura": "08:00", "cierre": "22:00"}, "metodos_pago": ["tarjeta", "pse", "bancolombia"], "descuento_fidelidad": 0.05, "sucursales": 2}',
    TRUE
),
(
    2, 4, 'Lacteos y Campo Laureles',
    'Productos lacteos frescos y huevos campesinos.',
    ROW('3024445566', 'hola@lacteoslaureles.co', NULL)::info_contacto,
    POINT(6.2442, -75.5916),
    POLYGON '((6.2200, -75.6100), (6.2200, -75.5700), (6.2700, -75.5700), (6.2700, -75.6100))',
    ARRAY['Martes', 'Miercoles', 'Jueves', 'Viernes', 'Sabado', 'Domingo'],
    '{"horario": {"apertura": "07:30", "cierre": "19:30"}, "cadena_frio": true, "empaque_ecologico": true, "zonas_prioritarias": ["Laureles", "Estadio"]}',
    TRUE
),
(
    3, 5, 'Mercado Pacifico Cali',
    'Pescados, mariscos frescos y bebidas del Pacifico.',
    ROW('3105556677', 'info@mercadopacifico.co', '6025556677')::info_contacto,
    POINT(3.4516, -76.5320),
    POLYGON '((3.4200, -76.5600), (3.4200, -76.5000), (3.4800, -76.5000), (3.4800, -76.5600))',
    ARRAY['Miercoles', 'Jueves', 'Viernes', 'Sabado', 'Domingo'],
    '{"horario": {"apertura": "08:00", "cierre": "18:00"}, "metodos_pago": ["efectivo", "nequi", "daviplata"], "entrega_refrigerada": true}',
    TRUE
),
(
    4, 6, 'Despensa del Caribe',
    'Abarrotes, granos, frutas tropicales y bebidas.',
    ROW('3156667788', 'contacto@despensacaribe.co', NULL)::info_contacto,
    POINT(10.9878, -74.7889),
    POLYGON '((10.9600, -74.8200), (10.9600, -74.7600), (11.0200, -74.7600), (11.0200, -74.8200))',
    ARRAY['Lunes', 'Martes', 'Miercoles', 'Jueves', 'Viernes'],
    '{"horario": {"apertura": "07:00", "cierre": "19:00"}, "metodos_pago": ["efectivo", "tarjeta"], "pedido_minimo": 20000, "acepta_domicilio": true}',
    TRUE
);

-- 5. Categorias
INSERT INTO categorias (nombre, descripcion, activa) VALUES
('Frutas y Verduras', 'Productos agricolas frescos de temporada.', TRUE),
('Lacteos y Huevos', 'Leches, quesos, yogures y huevos frescos.', TRUE),
('Panaderia y Reposteria','Panes artesanales, tortas y productos horneados.', TRUE),
('Carnes y Pescados', 'Cortes frescos de res, pollo, cerdo y pescados.', TRUE),
('Bebidas', 'Jugos naturales, aguas, cafes e infusiones.', TRUE),
('Abarrotes', 'Granos, aceites, harinas y despensa basica.', TRUE);

-- 6. Productos
INSERT INTO productos (
    id_establecimiento, id_categoria, nombre, descripcion,
    precio_actual, stock, disponible, etiquetas, atributos_extra, ficha_tecnica
) VALUES
(
    1, 1, 'Aguacate Hass x 500g', 'Aguacate Hass maduro seleccionado.',
    7500.00, 80, TRUE,
    ARRAY['organico', 'fresco', 'nacional', 'vegano'],
    '{"origen": "Antioquia", "nutricion": {"calorias": 160, "grasas_saludables_g": 15}, "sellos": ["sin_pesticidas", "comercio_justo"]}',
    XML '<ficha_tecnica><origen pais="Colombia">Antioquia</origen><peso unidad="g">500</peso><conservacion>Lugar fresco y seco</conservacion><certificaciones><certificacion>Organico</certificacion></certificaciones></ficha_tecnica>'
),
(
    1, 1, 'Tomate Chonto x 1kg', 'Tomate rojo fresco de huerta.',
    4800.00, 120, TRUE,
    ARRAY['fresco', 'huerta', 'nacional'],
    '{"origen": "Boyaca", "maduracion": "media", "presentacion": "bolsa biodegradable"}',
    XML '<ficha_tecnica><origen pais="Colombia">Boyaca</origen><peso unidad="g">1000</peso><conservacion>Refrigerar entre 4C y 8C</conservacion><certificaciones><certificacion>BPA</certificacion></certificaciones></ficha_tecnica>'
),
(
    1, 1, 'Espinaca Baby x 250g', 'Hojas tiernas lavadas listas para consumo.',
    5200.00, 45, TRUE,
    ARRAY['organico', 'listo_para_comer', 'vegano'],
    '{"origen": "Cundinamarca", "lavado": true, "nutricion": {"hierro_mg": 2.7, "fibra_g": 2.2}}',
    XML '<ficha_tecnica><origen pais="Colombia">Cundinamarca</origen><peso unidad="g">250</peso><conservacion>Refrigerar a 4C</conservacion><certificaciones><certificacion>Organico</certificacion></certificaciones></ficha_tecnica>'
),
(
    1, 5, 'Jugo Verde Cold Press 300ml', 'Mezcla de espinaca, pina, apio y jengibre.',
    8900.00, 35, TRUE,
    ARRAY['sin_azucar', 'vegano', 'bebida_natural'],
    '{"envase": "vidrio_retornable", "ingredientes": ["espinaca", "pina", "apio", "jengibre"], "calorias": 95}',
    XML '<ficha_tecnica><origen pais="Colombia">Bogota</origen><volumen unidad="ml">300</volumen><conservacion>Mantener refrigerado</conservacion><certificaciones><certificacion>Sin Conservantes</certificacion></certificaciones></ficha_tecnica>'
),
(
    2, 3, 'Pan Masa Madre 600g', 'Pan artesanal de fermentacion lenta 24 horas.',
    12500.00, 25, TRUE,
    ARRAY['artesanal', 'masa_madre', 'sin_conservantes'],
    '{"harina": "trigo_integral", "fermentacion_horas": 24, "alergenos": ["gluten"]}',
    XML '<ficha_tecnica><origen pais="Colombia">Bogota</origen><peso unidad="g">600</peso><conservacion>Consumir en 4 dias</conservacion><certificaciones><certificacion>Artesanal</certificacion></certificaciones></ficha_tecnica>'
),
(
    2, 3, 'Croissant de Mantequilla x 4', 'Croissants hojaldrados con mantequilla pura.',
    14000.00, 30, TRUE,
    ARRAY['artesanal', 'horneado_diario', 'desayuno'],
    '{"unidades": 4, "mantequilla": "francesa", "alergenos": ["gluten", "lacteos"]}',
    XML '<ficha_tecnica><origen pais="Colombia">Bogota</origen><peso unidad="g">280</peso><conservacion>Lugar seco</conservacion><certificaciones><certificacion>Receta Tradicional</certificacion></certificaciones></ficha_tecnica>'
),
(
    2, 3, 'Torta de Zanahoria Porcion', 'Bizcocho humedo de zanahoria con nueces.',
    9500.00, 20, TRUE,
    ARRAY['reposteria', 'artesanal', 'nueces'],
    '{"peso_g": 180, "cobertura": "queso_crema", "alergenos": ["gluten", "nueces", "lacteos"]}',
    XML '<ficha_tecnica><origen pais="Colombia">Bogota</origen><peso unidad="g">180</peso><conservacion>Refrigerar</conservacion><certificaciones><certificacion>Artesanal</certificacion></certificaciones></ficha_tecnica>'
),
(
    2, 5, 'Cafe Molido Origen Huila 250g', 'Cafe especial tostion media.',
    18500.00, 40, TRUE,
    ARRAY['cafe_especial', 'nacional', 'tostion_media'],
    '{"altura_msnm": 1750, "notas": ["caramelo", "chocolate", "citricos"], "puntaje_sca": 85}',
    XML '<ficha_tecnica><origen pais="Colombia">Huila</origen><peso unidad="g">250</peso><conservacion>Envase hermetico</conservacion><certificaciones><certificacion>Denominacion de Origen</certificacion></certificaciones></ficha_tecnica>'
),
(
    3, 4, 'Pechuga de Pollo Sin Hueso 1kg', 'Filete de pechuga fresca refrigerada.',
    19800.00, 50, TRUE,
    ARRAY['fresco', 'alto_proteina', 'nacional'],
    '{"corte": "filete", "empaque": "al_vacio", "nutricion": {"proteina_g_100g": 23}}',
    XML '<ficha_tecnica><origen pais="Colombia">Antioquia</origen><peso unidad="g">1000</peso><conservacion>Refrigerar 0C a 4C</conservacion><certificaciones><certificacion>INVIMA</certificacion></certificaciones></ficha_tecnica>'
),
(
    3, 4, 'Lomo de Res Maduro 500g', 'Corte premium de res madurado 15 dias.',
    26500.00, 30, TRUE,
    ARRAY['premium', 'madurado', 'alto_proteina'],
    '{"maduracion_dias": 15, "empaque": "al_vacio", "sugerencia": "parrilla"}',
    XML '<ficha_tecnica><origen pais="Colombia">Cordoba</origen><peso unidad="g">500</peso><conservacion>Refrigerar 0C a 4C</conservacion><certificaciones><certificacion>INVIMA</certificacion></certificaciones></ficha_tecnica>'
),
(
    3, 6, 'Arroz Blanco Premium 3kg', 'Grano entero seleccionado de primera calidad.',
    13200.00, 100, TRUE,
    ARRAY['despensa', 'basico', 'sin_gluten'],
    '{"tipo_grano": "largo", "rendimiento_porciones": 40, "libre_gluten": true}',
    XML '<ficha_tecnica><origen pais="Colombia">Tolima</origen><peso unidad="g">3000</peso><conservacion>Lugar fresco y seco</conservacion><certificaciones><certificacion>Calidad Icontec</certificacion></certificaciones></ficha_tecnica>'
),
(
    3, 6, 'Aceite de Oliva Extra Virgen 500ml', 'Primera prensada en frio.',
    29900.00, 45, TRUE,
    ARRAY['importado', 'saludable', 'vegano'],
    '{"acidez_max": 0.4, "envase": "botella_oscura", "origen_importado": "Espana"}',
    XML '<ficha_tecnica><origen pais="Espana">Andalucia</origen><volumen unidad="ml">500</volumen><conservacion>Proteger de la luz</conservacion><certificaciones><certificacion>DOP</certificacion></certificaciones></ficha_tecnica>'
),
(
    4, 2, 'Leche Entera Fresca 1L', 'Leche pasteurizada de pastoreo.',
    4600.00, 90, TRUE,
    ARRAY['fresco', 'pastoreo', 'calcio'],
    '{"pasteurizada": true, "grasa_porcentaje": 3.2, "envase": "carton_reciclable"}',
    XML '<ficha_tecnica><origen pais="Colombia">Antioquia</origen><volumen unidad="ml">1000</volumen><conservacion>Refrigerar a 4C</conservacion><certificaciones><certificacion>INVIMA</certificacion></certificaciones></ficha_tecnica>'
),
(
    4, 2, 'Queso Campesino Artesanal 400g', 'Queso fresco bajo en sal.',
    11200.00, 40, TRUE,
    ARRAY['artesanal', 'fresco', 'bajo_en_sal'],
    '{"sodio_mg": 180, "textura": "suave", "alergenos": ["lacteos"]}',
    XML '<ficha_tecnica><origen pais="Colombia">Antioquia</origen><peso unidad="g">400</peso><conservacion>Refrigerar entre 2C y 6C</conservacion><certificaciones><certificacion>Artesanal</certificacion></certificaciones></ficha_tecnica>'
),
(
    4, 2, 'Huevos Campesinos AA x 12', 'Huevos de gallinas libres de jaula.',
    10800.00, 70, TRUE,
    ARRAY['libre_de_jaula', 'fresco', 'proteina'],
    '{"unidades": 12, "tamano": "AA", "tipo_crianza": "pastoreo"}',
    XML '<ficha_tecnica><origen pais="Colombia">Antioquia</origen><peso unidad="g">720</peso><conservacion>Lugar fresco</conservacion><certificaciones><certificacion>Bienestar Animal</certificacion></certificaciones></ficha_tecnica>'
),
(
    4, 2, 'Yogur Griego Natural 500g', 'Yogur cremoso sin azucar anadida.',
    13500.00, 35, TRUE,
    ARRAY['sin_azucar', 'probioticos', 'alto_proteina'],
    '{"probioticos": ["L. acidophilus", "Bifidobacterium"], "azucar_anadida": false}',
    XML '<ficha_tecnica><origen pais="Colombia">Antioquia</origen><peso unidad="g">500</peso><conservacion>Refrigerar a 4C</conservacion><certificaciones><certificacion>Sin Azucar Anadida</certificacion></certificaciones></ficha_tecnica>'
),
(
    5, 4, 'Filete de Salmon Fresco 400g', 'Filete sin espinas listo para preparar.',
    34500.00, 22, TRUE,
    ARRAY['omega3', 'fresco', 'premium'],
    '{"omega3_mg": 2200, "corte": "filete_con_piel", "alergenos": ["pescado"]}',
    XML '<ficha_tecnica><origen pais="Chile">Patagonia</origen><peso unidad="g">400</peso><conservacion>Refrigerar 0C a 2C</conservacion><certificaciones><certificacion>ASC</certificacion></certificaciones></ficha_tecnica>'
),
(
    5, 4, 'Camaron Tigre Limpio 500g', 'Camaron pelado y desvenado congelado.',
    28900.00, 28, TRUE,
    ARRAY['mariscos', 'congelado', 'listo_para_cocinar'],
    '{"calibre": "21/25", "empaque": "bolsa_sellada", "alergenos": ["crustaceos"]}',
    XML '<ficha_tecnica><origen pais="Colombia">Buenaventura</origen><peso unidad="g">500</peso><conservacion>Congelar a -18C</conservacion><certificaciones><certificacion>Pesca Sostenible</certificacion></certificaciones></ficha_tecnica>'
),
(
    5, 5, 'Limonada de Coco Natural 500ml', 'Bebida refrescante preparada al dia.',
    7800.00, 40, TRUE,
    ARRAY['fresco', 'bebida_natural', 'sin_conservantes'],
    '{"ingredientes": ["limon", "leche_de_coco", "hielo"], "dulzor": "bajo"}',
    XML '<ficha_tecnica><origen pais="Colombia">Cali</origen><volumen unidad="ml">500</volumen><conservacion>Refrigerar</conservacion><certificaciones><certificacion>Natural</certificacion></certificaciones></ficha_tecnica>'
),
(
    6, 6, 'Frijol Zaragoza 1kg', 'Frijol rojo seleccionado cosecha reciente.',
    9200.00, 65, TRUE,
    ARRAY['despensa', 'nacional', 'alto_fibra'],
    '{"tiempo_remojo_horas": 8, "origen": "Caribe", "libre_gluten": true}',
    XML '<ficha_tecnica><origen pais="Colombia">Sucre</origen><peso unidad="g">1000</peso><conservacion>Lugar seco</conservacion><certificaciones><certificacion>Origen Nacional</certificacion></certificaciones></ficha_tecnica>'
),
(
    6, 1, 'Mango Tommy x 1kg', 'Mango dulce maduro de la costa.',
    5600.00, 75, TRUE,
    ARRAY['fresco', 'tropical', 'vegano'],
    '{"dulzor": "alto", "origen": "Magdalena", "temporada": true}',
    XML '<ficha_tecnica><origen pais="Colombia">Magdalena</origen><peso unidad="g">1000</peso><conservacion>Lugar fresco</conservacion><certificaciones><certificacion>BPA</certificacion></certificaciones></ficha_tecnica>'
),
(
    6, 5, 'Agua de Coco Pura 1L', 'Agua de coco verde sin azucares anadidos.',
    9800.00, 50, TRUE,
    ARRAY['hidratante', 'sin_azucar', 'vegano'],
    '{"electrolitos": ["potasio", "magnesio"], "envase": "tetrapak"}',
    XML '<ficha_tecnica><origen pais="Colombia">Atlantico</origen><volumen unidad="ml">1000</volumen><conservacion>Refrigerar despues de abrir</conservacion><certificaciones><certificacion>100% Natural</certificacion></certificaciones></ficha_tecnica>'
);

-- 7. Pedidos
INSERT INTO pedidos (id_cliente, id_establecimiento, fecha_pedido, estado, direccion_entrega, observaciones) VALUES
(1, 1, '2026-11-01 09:15:00', 'ENTREGADO', 'Calle 45 # 12-30, Chapinero', 'Dejar en porteria'),
(2, 1, '2026-11-03 11:30:00', 'ENTREGADO', 'Carrera 15 # 82-14, Chico', NULL),
(3, 2, '2026-11-05 08:05:00', 'ENTREGADO', 'Avenida 19 # 104-22, Usaquen', 'Entregar antes de las 9 am'),
(1, 2, '2026-11-08 16:40:00', 'CANCELADO', 'Calle 45 # 12-30, Chapinero', 'Cliente solicito cancelacion'),
(4, 3, '2026-11-10 14:20:00', 'ENTREGADO', 'Calle 10 # 40-15, El Poblado', NULL),
(5, 4, '2026-11-12 10:00:00', 'ENTREGADO', 'Carrera 70 # 44-18, Laureles', 'Llamar al llegar'),
(6, 4, '2026-11-15 15:10:00', 'EN_CAMINO', 'Circular 4 # 68-10, Estadio', NULL),
(7, 5, '2026-11-18 12:45:00', 'EN_CAMINO', 'Avenida 6N # 24-50, Granada', 'Traer datafono'),
(8, 5, '2026-11-20 17:30:00', 'ENTREGADO', 'Calle 5 # 62-12, Ciudad Jardin', NULL),
(9, 6, '2026-11-22 09:50:00', 'EN_PREPARACION', 'Carrera 53 # 76-40, Alto Prado', NULL),
(10, 6, '2026-11-24 13:15:00', 'CONFIRMADO', 'Calle 84 # 47-25, Riomar', 'Empacar en caja'),
(2, 1, '2026-12-01 10:20:00', 'EN_CAMINO', 'Carrera 15 # 82-14, Chico', NULL),
(3, 2, '2026-12-02 07:45:00', 'EN_PREPARACION', 'Avenida 19 # 104-22, Usaquen', NULL),
(4, 3, '2026-12-03 18:05:00', 'CONFIRMADO', 'Calle 10 # 40-15, El Poblado', NULL),
(5, 3, '2026-12-04 12:10:00', 'PENDIENTE', 'Carrera 70 # 44-18, Laureles', 'Confirmar disponibilidad'),
(9, 6, '2026-12-05 14:00:00', 'CANCELADO', 'Carrera 53 # 76-40, Alto Prado', 'Pedido duplicado');

-- 8. Detalles de pedidos
INSERT INTO detalles_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES
-- Pedido 1
(1, 1, 2, 7500.00),
(1, 2, 3, 4800.00),
(1, 4, 2, 8900.00),
-- Pedido 2
(2, 1, 1, 7500.00),
(2, 3, 2, 5200.00),
-- Pedido 3
(3, 5, 1, 12500.00),
(3, 6, 2, 14000.00),
-- Pedido 4
(4, 7, 2, 9500.00),
(4, 8, 1, 18500.00),
-- Pedido 5
(5, 9, 2, 19800.00),
(5, 11, 1, 13200.00),
(5, 12, 1, 29900.00),
-- Pedido 6
(6, 13, 3, 4600.00),
(6, 14, 1, 11200.00),
(6, 15, 2, 10800.00),
-- Pedido 7
(7, 13, 2, 4600.00),
(7, 16, 2, 13500.00),
-- Pedido 8
(8, 17, 2, 34500.00),
(8, 19, 3, 7800.00),
-- Pedido 9
(9, 18, 2, 28900.00),
(9, 19, 2, 7800.00),
-- Pedido 10
(10, 20, 2, 9200.00),
(10, 21, 3, 5600.00),
-- Pedido 11
(11, 20, 1, 9200.00),
(11, 22, 4, 9800.00),
-- Pedido 12
(12, 2, 2, 4800.00),
(12, 3, 1, 5200.00),
(12, 4, 2, 8900.00),
-- Pedido 13
(13, 5, 2, 12500.00),
(13, 8, 1, 18500.00),
-- Pedido 14
(14, 10, 2, 26500.00),
(14, 11, 1, 13200.00),
-- Pedido 15
(15, 9, 1, 19800.00),
(15, 12, 1, 29900.00),
-- Pedido 16
(16, 21, 2, 5600.00);

-- 9. Entregas
INSERT INTO entregas (
    id_pedido, nombre_repartidor, vehiculo, punto_entrega, fecha_salida, fecha_entrega, entregado
) VALUES
(1, 'Julian Ospina', 'Bicicleta electrica', POINT(4.6490, -74.0600), '2026-11-01 09:35:00', '2026-11-01 09:58:00', TRUE),
(2, 'Julian Ospina', 'Bicicleta electrica', POINT(4.6680, -74.0520), '2026-11-03 11:50:00', '2026-11-03 12:15:00', TRUE),
(3, 'Ricardo Silva', 'Motocicleta', POINT(4.6920, -74.0450), '2026-11-05 08:20:00', '2026-11-05 08:42:00', TRUE),
(5, 'Esteban Suarez', 'Motocicleta', POINT(6.2105, -75.5650), '2026-11-10 14:45:00', '2026-11-10 15:10:00', TRUE),
(6, 'Monica Rojas', 'Motocicleta', POINT(6.2460, -75.5880), '2026-11-12 10:25:00', '2026-11-12 10:50:00', TRUE),
(7, 'Monica Rojas', 'Motocicleta', POINT(6.2510, -75.5800), '2026-11-15 15:30:00', NULL, FALSE),
(8, 'Oscar Medina', 'Furgon refrigerado', POINT(3.4550, -76.5350), '2026-11-18 13:05:00', NULL, FALSE),
(9, 'Oscar Medina', 'Furgon refrigerado', POINT(3.3950, -76.5450), '2026-11-20 17:55:00', '2026-11-20 18:25:00', TRUE),
(12, 'Julian Ospina', 'Bicicleta electrica', POINT(4.6710, -74.0510), '2026-12-01 10:40:00', NULL, FALSE);

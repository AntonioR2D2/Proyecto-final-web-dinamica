-- Compatible con Ave.java y spring.jpa.hibernate.ddl-auto=validate
CREATE DATABASE IF NOT EXISTS aves_andalucia CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE aves_andalucia;
CREATE TABLE IF NOT EXISTS aves (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(255),
  cientifico VARCHAR(255),
  habitat VARCHAR(255),
  alimentacion VARCHAR(255),
  tipo VARCHAR(255),
  descripcion TEXT,
  caracteristicas TEXT,
  UNIQUE KEY uq_aves_cientifico (cientifico)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- La clave científica evita duplicados al volver a importar.
-- Si la tabla ya existía sin índice único, añadirlo una sola vez manualmente.

INSERT INTO aves (nombre,cientifico,habitat,alimentacion,tipo,descripcion,caracteristicas) VALUES
  ('Golondrina común','Hirundo rustica','Pueblos, campiñas, cultivos y construcciones rurales','Moscas, mosquitos, pequeños escarabajos y otros insectos capturados en vuelo','Estival; insectívora aérea','Ave migratoria habitual en primavera y verano, asociada a edificaciones rurales y espacios abiertos.','Dorso oscuro con reflejos azulados, garganta rojiza, vientre claro y cola larga muy ahorquillada.'),
  ('Avión común occidental','Delichon urbicum','Núcleos urbanos, pueblos, puentes y campos abiertos','Mosquitos, moscas y otros insectos voladores pequeños','Estival; insectívora aérea','Especie migratoria que cría en colonias y construye nidos cerrados de barro bajo aleros.','Dorso oscuro azulado, partes inferiores blancas, obispillo blanco y cola corta ahorquillada.'),
  ('Vencejo común','Apus apus','Ciudades, pueblos, cortados y espacios aéreos abiertos','Insectos y pequeños artrópodos capturados en el aire','Estival; insectívora aérea','Migrador de larga distancia que pasa gran parte de su vida en vuelo y nidifica en huecos de edificios y roquedos.','Silueta oscura, alas muy largas en forma de hoz, cola corta ahorquillada y vuelo veloz.'),
  ('Abubilla común','Upupa epops','Dehesas, olivares, huertos, pastizales y arboledas abiertas','Larvas, grillos, escarabajos, hormigas y otros invertebrados del suelo','Residente o estival; principalmente insectívora','Ave característica de medios abiertos con árboles dispersos; busca alimento introduciendo el pico en el suelo.','Plumaje anaranjado, cresta eréctil, alas anchas con bandas blancas y negras y pico largo curvado.'),
  ('Carbonero común','Parus major','Bosques, dehesas, parques, jardines y arboledas','Orugas, insectos, arañas y también semillas según la estación','Residente; insectívora parcial','Paseriforme frecuente en ambientes arbolados; consume numerosos insectos durante la reproducción.','Cabeza negra con mejillas blancas, vientre amarillo con banda negra central y dorso verdoso.'),
  ('Herrerillo común','Cyanistes caeruleus','Bosques claros, encinares, olivares arbolados, parques y jardines','Orugas, pulgones, pequeños insectos y arañas; semillas ocasionales','Residente; insectívora parcial','Pequeña ave que explora ramas finas y hojas en busca de invertebrados, especialmente en primavera.','Coronilla azul, mejillas blancas, alas azules, dorso verdoso y vientre amarillo.'),
  ('Petirrojo europeo','Erithacus rubecula','Sotos, matorrales, bosques, jardines y parques sombríos','Insectos, larvas, arañas y lombrices; también frutos en otoño e invierno','Residente e invernante; insectívora parcial','Ave visible en jardines y zonas arboladas, especialmente durante los meses fríos; busca pequeños invertebrados cerca del suelo.','Pecho y cara anaranjados, dorso pardo oliváceo y cuerpo redondeado.'),
  ('Mosquitero común','Phylloscopus collybita','Sotos, matorrales, bosques, parques y jardines','Mosquitos, moscas, pulgones, pequeños insectos y arañas','Invernante y migratoria; principalmente insectívora','Pequeño pájaro muy activo entre el follaje; habitual en paso e invernada en numerosos ambientes andaluces.','Plumaje pardo verdoso discreto, partes inferiores claras, pico fino y ceja tenue.')
ON DUPLICATE KEY UPDATE nombre=VALUES(nombre),habitat=VALUES(habitat),alimentacion=VALUES(alimentacion),tipo=VALUES(tipo),descripcion=VALUES(descripcion),caracteristicas=VALUES(caracteristicas);

SELECT id,nombre,cientifico,habitat,tipo FROM aves ORDER BY nombre;
-- Crear usuario y otorgar permisos según tu entorno MySQL.

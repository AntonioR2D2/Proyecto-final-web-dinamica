# Buscador de aves: Thymeleaf + MySQL + JPA
Requisitos: Java 21, Maven y MySQL 8.
1. Ejecuta `schema.sql` en MySQL. Introduce tus propias aves en la tabla `aves`.
2. Configura las variables de entorno `DB_URL`, `DB_USER` y `DB_PASSWORD` (por defecto DB_URL apunta a localhost:3306/aves_andalucia y DB_USER es aves_app).
3. Ejecuta `mvn spring-boot:run` desde la carpeta del proyecto.
4. Abre http://localhost:8080/buscador.
La búsqueda es por GET y filtra nombre, científico, hábitat, alimentación, tipo, características y descripción. El enlace Ver mantiene el filtro y muestra el detalle de la especie. No incluye datos ficticios ni imágenes; el HTML original no tenía un campo de URL de imagen.

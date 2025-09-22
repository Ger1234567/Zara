USE ZaraBusiness;

-- 1) Selecciona todos los clientes
SELECT * FROM Clientes;

-- 2) Selecciona todos los empleados
SELECT * FROM Empleados;

-- 3) Selecciona todas las tiendas
SELECT * FROM Tiendas;

-- 4) Selecciona todas las prendas de ropa
SELECT * FROM Prendas;

-- 5) Clientes cuyo nombre comienza con "L"
SELECT * FROM Clientes
WHERE nombre_cliente LIKE 'L%';

-- 6) Cuenta cuántos clientes hay
SELECT COUNT(*) AS total_clientes
FROM Clientes;

-- 7) Compras realizadas después del 1 de mayo de 2023
SELECT * FROM Compras
WHERE fecha_compra > '2023-05-01';

-- 8) Actualiza el correo electrónico de un cliente 
UPDATE Clientes
SET email_cliente = 'c.ramirez@nuevoemail.com'
WHERE id_cliente = 1;

-- 9) Elimina un cliente por su ID 
DELETE FROM Compras WHERE id_cliente = 5;
DELETE FROM Clientes WHERE id_cliente = 5;

-- 10) Prendas de color Negro
SELECT * FROM Prendas
WHERE color = 'Negro';

-- 11) Tiendas en Madrid
SELECT * FROM Tiendas
WHERE ciudad = 'Madrid';

-- 12) Cuántas prendas tienen precio > 50
SELECT COUNT(*) AS prendas_mayor_50
FROM Prendas
WHERE precio > 50;

-- 13) Empleados que trabajan en la tienda con ID 1
SELECT * FROM Empleados
WHERE tienda_id = 1;

-- 14) Clientes cuyo nombre contiene "Andrés"
SELECT * FROM Clientes
WHERE nombre_cliente LIKE '%Andrés%';

-- 15) Compras del cliente con ID 2
SELECT * FROM Compras
WHERE id_cliente = 2;

-- 16) Elimina todas las compras cuyo monto sea < 30
DELETE FROM Compras
WHERE monto_total < 30;

-- 17) Prendas cuyo precio está entre 20 y 40 
SELECT * FROM Prendas
WHERE precio BETWEEN 20 AND 40;

-- 18) Empleados cuyo nombre contiene la letra "a" 
SELECT * FROM Empleados
WHERE nombre_empleado LIKE '%a%';

-- 19) Las 5 prendas más caras
SELECT * FROM Prendas
ORDER BY precio DESC
LIMIT 5;

-- 20) Compras de un cliente con monto > 75 
SELECT * FROM Compras
WHERE id_cliente = 2 AND monto_total > 75;

-- 21) Prendas de talla M
SELECT * FROM Prendas
WHERE talla = 'M';

-- 22) Actualiza la talla de una prenda por su ID
UPDATE Prendas
SET talla = 'L'
WHERE id_prenda = 1;

-- 23) Empleados contratados después del 1 de enero de 2022
SELECT * FROM Empleados
WHERE fecha_contratacion > '2022-01-01';

-- 24) Tiendas en Barcelona
SELECT * FROM Tiendas
WHERE ciudad = 'Barcelona';

-- 25) Elimina un empleado por su ID
DELETE FROM Empleados
WHERE id_empleado = 4;

-- 26) Compras antes del 1 de julio de 2023
SELECT * FROM Compras
WHERE fecha_compra < '2023-07-01';

-- 27) Prendas cuyo nombre termina en "eta"
SELECT * FROM Prendas
WHERE tipo_prenda LIKE '%eta';

-- 28) Clientes cuyo email NO contiene "hotmail"
SELECT * FROM Clientes
WHERE email_cliente NOT LIKE '%hotmail%';

-- 29) Cuántas compras se realizaron en septiembre de 2023
SELECT COUNT(*) AS compras_sep_2023
FROM Compras
WHERE fecha_compra BETWEEN '2023-09-01' AND '2023-09-30';

-- 30) Actualiza la dirección de una tienda por su ID
UPDATE Tiendas
SET direccion = 'Calle Gran Vía, 100'
WHERE id_tienda = 1;

-- 31) Prendas que sean camisetas
SELECT * FROM Prendas
WHERE tipo_prenda = 'Camiseta';

-- 32) Elimina todas las prendas con precio < 20
DELETE FROM Prendas
WHERE precio < 20;

-- 33) Todas las tiendas ordenadas por ciudad
SELECT * FROM Tiendas
ORDER BY ciudad ASC;

-- 34) Empleados que sean vendedores
SELECT * FROM Empleados
WHERE puesto = 'Vendedor';

-- 35) Cuántas prendas son de color blanco
SELECT COUNT(*) AS prendas_blancas
FROM Prendas
WHERE color = 'Blanco';

-- 36) Clientes con nombres de más de 10 caracteres 
SELECT * FROM Clientes
WHERE CHAR_LENGTH(nombre_cliente) > 10;

-- 37) Compras cuyo monto total esté entre 50 y 100
SELECT * FROM Compras
WHERE monto_total BETWEEN 50 AND 100;

-- 38) Las 3 compras más recientes
SELECT * FROM Compras
ORDER BY fecha_compra DESC
LIMIT 3;

-- 40) Agrupa las prendas por color y cuenta cuántas hay de cada color
SELECT color, COUNT(*) AS cantidad
FROM Prendas
GROUP BY color
ORDER BY cantidad DESC;

-- 41) Añade dos tiendas más en Madrid 
INSERT INTO Tiendas (nombre_tienda, direccion, ciudad, pais)
VALUES('Zara Castellana', 'Paseo de la Castellana, 200', 'Madrid', 'España'), ('Zara Goya', 'Calle de Goya, 45', 'Madrid', 'España');

-- 42) Cambiar a Miguel Torres por Micaela
UPDATE Clientes
SET nombre_cliente = 'Micaela Torres', email_cliente  = 'micaela.torres@email.com'
WHERE nombre_cliente = 'Miguel Torres';
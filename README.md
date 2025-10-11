# ✨ Taller de SQL – MySQL 

Bienvenido al **Taller de SQL**, un ejercicio práctico diseñado para reforzar los conocimientos en **consultas básicas**, **consultas multitabla (JOINs)**  utilizando el gestor de bases de datos **MySQL**.

---

## 📋 Descripción General

En este taller se trabaja con una base de datos relacional compuesta por las siguientes tablas principales:

- **usuarios** → contiene la información de los clientes y empleados (nombre, correo, ciudad, etc.)
- **empleados** → almacena datos laborales como puesto y salario
- **productos** → catálogo de productos con su precio, categoría y proveedor
- **proveedores** → empresas que suministran los productos
- **pedidos** → registros de compras realizadas por los clientes, con fecha, cantidad y estado

El propósito del taller es practicar el uso de comandos `SELECT`, `WHERE`, `GROUP BY`, `ORDER BY`, `JOIN`, `LEFT JOIN`, `RIGHT JOIN`, `CROSS JOIN` y funciones de agregación (`SUM`, `AVG`, `COUNT`, `MAX`, `MIN`).

---

##  Objetivos del Taller

Durante el desarrollo del taller aprenderás a:

1. Realizar **consultas SQL básicas** para extraer, filtrar y organizar datos.
2. Comprender y aplicar **JOINs** para combinar información entre varias tablas.
3. Utilizar **subconsultas** para obtener resultados dependientes de otras consultas.
4. Implementar **funciones de agregación** para calcular promedios, totales y conteos.
5. Interpretar resultados y optimizar consultas según el tipo de relación entre tablas.

---

##  Requisitos

Antes de ejecutar las consultas, asegúrate de tener instalado:

- **MySQL Server** (versión 8.0 o superior)
- **MySQL Workbench** o cualquier cliente SQL
- Una base de datos creada con las tablas:  
  `usuarios`, `empleados`, `productos`, `pedidos`, `proveedores`

---

## 📍 Ejemplo de Resultado

Ejemplo de salida esperada para una consulta de JOIN:

| cliente   | producto     | cantidad | total_gastado |
|------------|--------------|-----------|----------------|
| Ana López  | Laptop Dell  | 1         | 3500000        |
| Juan Pérez | Teclado RGB  | 2         | 300000         |

---

## 💻 Conclusión

Este taller permite comprender cómo manejar datos de forma profesional utilizando **consultas SQL**.  
Dominar estas operaciones es fundamental para cualquier rol relacionado con análisis, desarrollo o administración de bases de datos.

---

## 🧑‍💻 Autor

- Dayana Barbosa 

--- 
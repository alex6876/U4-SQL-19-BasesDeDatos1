# Gestion de Proyectos, Roles, Recompensas y Aportes en SQL (3FN)

Este repositorio contiene el script **SQL (DDL y DML)** elaborado a partir del proceso de normalizacion (0FN, 1FN, 2FN y 3FN) aplicado a una plataforma de financiamiento de proyectos que administra usuarios, roles, asignaciones de rol a usuarios, proyectos, recompensas y aportes.

## En Que Consiste el Trabajo

El trabajo consiste en transformar el modelo de datos desnormalizado en un esquema relacional en **Tercera Forma Normal (3FN)** e implementarlo en SQL para definir la estructura y manipular los registros del sistema:

- **Definicion de estructura (DDL):** Creacion de la base de datos `plataforma_proyectos_aportes_3fn` y de sus 6 tablas (`Usuario`, `Rol`, `Usuario_Rol`, `Proyecto`, `Recompensa` y `Aporte`), estableciendo claves primarias simples y compuestas, claves foraneas (`FK`), restricciones `UNIQUE` y `NOT NULL`, y reglas `ON UPDATE` y `ON DELETE` para resguardar la integridad referencial.
- **Carga de registros (INSERT):** Insercion de datos iniciales respetando el orden de dependencia entre tablas y las relaciones entre cuentas de usuario, catalogos de roles, asignaciones vigentes, iniciativas publicadas, niveles de recompensa y aportes registrados.
- **Consultas, filtros y ordenamientos (`SELECT`, `WHERE`, `DISTINCT`, `ORDER BY`):** Recuperacion de registros con seleccion de columnas, alias (`AS`), valores unicos (`DISTINCT`), condiciones logicas (`AND`), busqueda por patrones (`LIKE`), comprobacion de nulos (`IS NOT NULL`) y ordenamiento ascendente (`ASC`) y descendente (`DESC`).
- **Actualizacion y eliminacion de datos (`UPDATE`, `DELETE`):** Modificacion controlada de objetivos financieros de proyectos y estados de asignacion en `Usuario_Rol`, y eliminacion puntual de registros en `Aporte` manteniendo la coherencia del modelo.

<img width="399" height="77" alt="Captura de pantalla 2026-12-04 131752" src="https://github.com/user-attachments/assets/caaf50ad-762f-4f2c-ad82-a0afcc36c764" />

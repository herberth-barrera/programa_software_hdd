-- ============================================================
--  Limpiar documentos de prueba (IRREVERSIBLE)
--  Borra todos los archivos subidos (con sus versiones) y las líneas del historial que dicen
--  "subió documento". NO borra empleados, cuentas, documentos solicitados ni el resto del historial.
--  Ejecutar en phpMyAdmin (pestaña SQL) con la base correcta seleccionada.
-- ============================================================
DELETE FROM archivo_partes;
DELETE FROM archivos;
DELETE FROM historial_cambios WHERE tipo = 'documento';
UPDATE expediente SET entregado = 0;
-- Solo si ya aplicaste migracion_v5.sql, ejecuta además estas dos líneas:
-- DELETE FROM envios_documento;
-- UPDATE expediente SET resubida = 0;
-- (y borra a mano los archivos que haya dentro de la carpeta pendientes/ del servidor)

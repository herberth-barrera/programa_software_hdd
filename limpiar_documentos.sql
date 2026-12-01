-- ============================================================
--  Limpiar documentos de prueba (IRREVERSIBLE)
--  Borra todos los archivos subidos (con sus versiones) y las líneas del historial que dicen
--  "subió documento". NO borra empleados, cuentas, documentos solicitados ni el resto del historial.
--  Ejecutar en phpMyAdmin (pestaña SQL) con la base correcta seleccionada.
-- ============================================================
DELETE FROM archivo_partes;
DELETE FROM archivos;
DELETE FROM historial_cambios WHERE tipo = 'documento';
UPDATE expediente SET entregado = 0, resubida = 0;
-- Solo después de la v5 (si ya existe la tabla de envíos en revisión), ejecuta también:
-- DELETE FROM envios_documento;

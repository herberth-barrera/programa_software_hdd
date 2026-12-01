-- ============================================================
--  Migración v5: aprobación de documentos por RRHH
--  Ejecutar en phpMyAdmin con la base seleccionada (hospital_hdd en XAMPP o la de alwaysdata).
--  Conserva todos los datos. Los archivos que ya están subidos quedan como aprobados.
--  Se puede ejecutar más de una vez.
-- ============================================================
-- 1. RRHH puede habilitar que el empleado suba otra versión de un documento ya aprobado
ALTER TABLE expediente ADD COLUMN IF NOT EXISTS resubida TINYINT NOT NULL DEFAULT 0;

-- 2. Envíos en revisión. El archivo pendiente no se guarda en la base: vive en la carpeta
--    privada "pendientes/" del servidor hasta que RRHH lo aprueba o lo rechaza.
CREATE TABLE IF NOT EXISTS envios_documento (
    id INT AUTO_INCREMENT PRIMARY KEY,
    empleado_id INT NOT NULL,
    documento_id INT NOT NULL,
    nombre_original VARCHAR(255) NOT NULL,
    tamano BIGINT NOT NULL,
    ruta VARCHAR(64) NULL,
    fecha_vencimiento DATE NULL,
    estado VARCHAR(12) NOT NULL DEFAULT 'pendiente',
    motivo VARCHAR(500) NULL,
    archivo_id INT NULL,
    fecha_envio DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    revisado_por VARCHAR(150) NULL,
    fecha_revision DATETIME NULL,
    INDEX idx_envios_empleado (empleado_id, documento_id, estado),
    FOREIGN KEY (empleado_id) REFERENCES empleados(id) ON DELETE CASCADE,
    FOREIGN KEY (documento_id) REFERENCES documentos(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

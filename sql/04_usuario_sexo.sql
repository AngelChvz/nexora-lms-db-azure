-- ============================================================
-- Nexora LMS - Sexo del usuario
-- Permite mostrar un avatar diferente (persona / mujer).
-- ============================================================

SET NOCOUNT ON;

IF COL_LENGTH('usuario', 'sexo') IS NULL
BEGIN
    ALTER TABLE usuario ADD sexo NVARCHAR(20) NULL;
END;
GO

-- Clasificación de los usuarios demo creados en V2 y V4.
UPDATE usuario
SET sexo = CASE
    WHEN id IN (1, 3, 6, 8, 10, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29) THEN N'FEMENINO'
    WHEN id IN (2, 4, 5, 7, 9, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30) THEN N'MASCULINO'
    ELSE N'NO_ESPECIFICADO'
END
WHERE sexo IS NULL;
GO

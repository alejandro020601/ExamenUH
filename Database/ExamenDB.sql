CREATE DATABASE ExamenDB;
GO
USE ExamenDB;
GO

-- 1. TABLAS

CREATE TABLE Roles (
    IdRol INT IDENTITY(1,1) PRIMARY KEY,
    Descripcion VARCHAR(50) NOT NULL UNIQUE
);
GO

CREATE TABLE Tipo (
    IdTipo INT IDENTITY(1,1) PRIMARY KEY,
    Descripcion VARCHAR(30) NOT NULL
);
GO

CREATE TABLE Persona (
    IdPersona INT IDENTITY(1,1) PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    IdTipo INT NOT NULL,
    FOREIGN KEY (IdTipo) REFERENCES Tipo(IdTipo)
);
GO

CREATE TABLE Usuarios (
    IdUsuario INT IDENTITY(1,1) PRIMARY KEY,
    Correo VARCHAR(120) NOT NULL UNIQUE,
    ClaveHash VARCHAR(100) NOT NULL,
    IdRol INT NOT NULL,
    IdPersona INT NOT NULL,
    Activo BIT NOT NULL,
    FOREIGN KEY (IdRol) REFERENCES Roles(IdRol),
    FOREIGN KEY (IdPersona) REFERENCES Persona(IdPersona)
);
GO

CREATE TABLE Pregunta (
    IdPregunta INT IDENTITY(1,1) PRIMARY KEY,
    Descripcion VARCHAR(300) NOT NULL,
    Activa BIT NOT NULL
);
GO

CREATE TABLE Respuesta (
    IdRespuesta INT IDENTITY(1,1) PRIMARY KEY,
    IdPregunta INT NOT NULL,
    Descripcion VARCHAR(300) NOT NULL,
    Correcta BIT NOT NULL,
    FOREIGN KEY (IdPregunta) REFERENCES Pregunta(IdPregunta)
);
GO

CREATE TABLE Intento (
    IdIntento INT IDENTITY(1,1) PRIMARY KEY,
    IdUsuario INT NOT NULL,
    FechaInicio DATETIME NOT NULL,
    FechaFin DATETIME NULL,
    Nota FLOAT NULL,
    Aprobado BIT NULL,
    CantidadPreguntas INT NOT NULL,
    Variante VARCHAR(10) NOT NULL,
    FOREIGN KEY (IdUsuario) REFERENCES Usuarios(IdUsuario),
    CHECK (Nota IS NULL OR (Nota >= 0 AND Nota <= 100)),
    CHECK (CantidadPreguntas > 0)
);
GO

CREATE TABLE DetalleIntento (
    IdDetalle INT IDENTITY(1,1) PRIMARY KEY,
    IdIntento INT NOT NULL,
    IdPregunta INT NOT NULL,
    DescripcionPregunta VARCHAR(300) NOT NULL,
    Orden INT NOT NULL,
    IdRespuestaSeleccionada INT NULL,
    RespuestaSeleccionada VARCHAR(300) NULL,
    TextoRespuestaCorrecta VARCHAR(300) NOT NULL,
    EsCorrecta BIT NULL,
    FOREIGN KEY (IdIntento) REFERENCES Intento(IdIntento),
    FOREIGN KEY (IdPregunta) REFERENCES Pregunta(IdPregunta)
);
GO

-- 2. DATOS INICIALES

INSERT INTO Roles (Descripcion) VALUES ('Administrador');
INSERT INTO Roles (Descripcion) VALUES ('Estudiante');
INSERT INTO Roles (Descripcion) VALUES ('Empleado');

INSERT INTO Tipo (Descripcion) VALUES ('Estudiante');
INSERT INTO Tipo (Descripcion) VALUES ('Profesor');

INSERT INTO Persona (Nombre, IdTipo) VALUES ('Administrador del sistema', 1);
INSERT INTO Persona (Nombre, IdTipo) VALUES ('Estudiante de prueba', 1);

INSERT INTO Usuarios (Correo, ClaveHash, IdRol, IdPersona, Activo) VALUES ('admin@examen.local', 'PrP+ZrMeO00Q+nC1ytSccRIpSvauTkdqHEBRVdRaoSE=', 1, 1, 1);
INSERT INTO Usuarios (Correo, ClaveHash, IdRol, IdPersona, Activo) VALUES ('alumno@examen.local', 'ijtWosBwTvncS4J/BR4qidsBnpvruS5FqAQAVTtpILE=', 2, 2, 1);

-- 2. DATOS INICIALES

-- Preguntas de fútbol europeo: torneos de selecciones y Liga de Campeones desde 2000.
INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué selección ganó la Eurocopa de 2000?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (1, 'Italia', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (1, 'Francia', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (1, 'Portugal', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (1, 'Países Bajos', 0);

INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué selección ganó la Eurocopa de 2004?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (2, 'República Checa', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (2, 'Portugal', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (2, 'Grecia', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (2, 'España', 0);

INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué selección ganó la Eurocopa de 2008?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (3, 'Alemania', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (3, 'Italia', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (3, 'España', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (3, 'Países Bajos', 0);

INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué club ganó la Liga de Campeones 2004-05 tras empatar 3-3 y vencer en los penales?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (4, 'AC Milan', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (4, 'Juventus', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (4, 'Liverpool', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (4, 'Chelsea', 0);

INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿A qué equipo derrotó Barcelona en la final de la Liga de Campeones de 2006?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (5, 'Arsenal', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (5, 'AC Milan', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (5, 'Manchester United', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (5, 'Chelsea', 0);

INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué club ganó la Liga de Campeones 2006-07?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (6, 'Liverpool', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (6, 'AC Milan', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (6, 'Barcelona', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (6, 'Inter de Milán', 0);

INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué equipo ganó la final de la Liga de Campeones de 2008 frente a Chelsea?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (7, 'Chelsea', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (7, 'Arsenal', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (7, 'Liverpool', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (7, 'Manchester United', 1);

INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué equipo perdió ante Barcelona en la final de la Liga de Campeones de 2009?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (8, 'Chelsea', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (8, 'Manchester United', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (8, 'Bayern Múnich', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (8, 'Arsenal', 0);

INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué club italiano ganó la Liga de Campeones 2009-10?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (9, 'AC Milan', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (9, 'Roma', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (9, 'Inter de Milán', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (9, 'Juventus', 0);

INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué selección ganó la Eurocopa de 2012?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (10, 'Alemania', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (10, 'Italia', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (10, 'Portugal', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (10, 'España', 1);

INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué club derrotó a Bayern Múnich en la final de la Liga de Campeones de 2012?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (11, 'Barcelona', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (11, 'Chelsea', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (11, 'Real Madrid', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (11, 'Manchester United', 0);

INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué club ganó la Liga de Campeones 2012-13?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (12, 'Borussia Dortmund', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (12, 'Barcelona', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (12, 'Bayern Múnich', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (12, 'Real Madrid', 0);

INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué equipo fue derrotado por Real Madrid en la final de la Liga de Campeones de 2014?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (13, 'Atlético de Madrid', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (13, 'Bayern Múnich', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (13, 'Chelsea', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (13, 'Juventus', 0);

INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué selección ganó la Eurocopa de 2016?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (14, 'Francia', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (14, 'Alemania', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (14, 'España', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (14, 'Portugal', 1);

INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué equipo fue subcampeón ante Liverpool en la final de la Liga de Campeones de 2019?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (15, 'Ajax', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (15, 'Manchester City', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (15, 'Tottenham', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (15, 'Barcelona', 0);

INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué club ganó la Liga de Campeones 2019-20?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (16, 'Bayern Múnich', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (16, 'Paris Saint-Germain', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (16, 'Liverpool', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (16, 'Real Madrid', 0);

INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué selección ganó la Eurocopa 2020, disputada en 2021?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (17, 'Inglaterra', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (17, 'Italia', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (17, 'España', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (17, 'Francia', 0);

INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué equipo perdió ante Chelsea en la final de la Liga de Campeones de 2021?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (18, 'Real Madrid', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (18, 'Paris Saint-Germain', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (18, 'Bayern Múnich', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (18, 'Manchester City', 1);

INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué club ganó la Liga de Campeones 2021-22?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (19, 'Liverpool', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (19, 'Chelsea', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (19, 'Real Madrid', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (19, 'Manchester City', 0);

INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué club ganó la Liga de Campeones 2022-23 y consiguió su primer título en la competición?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (20, 'Manchester City', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (20, 'Inter de Milán', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (20, 'Real Madrid', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (20, 'Bayern Múnich', 0);

-- 3. PROCEDIMIENTOS ALMACENADOS: ROLES

GO
CREATE PROCEDURE sp_Roles_Listar

AS
BEGIN
    SELECT IdRol, Descripcion FROM Roles ORDER BY IdRol;
END;
GO

CREATE PROCEDURE sp_Roles_Ingresar
    @Descripcion VARCHAR(50)
AS
BEGIN
    INSERT INTO Roles (Descripcion) VALUES (@Descripcion);
END;
GO

CREATE PROCEDURE sp_Roles_Actualizar
    @IdRol INT,
    @Descripcion VARCHAR(50)
AS
BEGIN
    UPDATE Roles SET Descripcion = @Descripcion WHERE IdRol = @IdRol;
END;
GO

CREATE PROCEDURE sp_Roles_Borrar
    @IdRol INT
AS
BEGIN
    DELETE FROM Roles WHERE IdRol = @IdRol;
END;
GO

-- 4. PROCEDIMIENTOS ALMACENADOS: TIPOS

CREATE PROCEDURE sp_Tipo_Listar

AS
BEGIN
    SELECT IdTipo, Descripcion FROM Tipo ORDER BY IdTipo;
END;
GO

CREATE PROCEDURE sp_Tipo_Ingresar
    @Descripcion VARCHAR(30)
AS
BEGIN
    INSERT INTO Tipo (Descripcion) VALUES (@Descripcion);
END;
GO

CREATE PROCEDURE sp_Tipo_Actualizar
    @IdTipo INT,
    @Descripcion VARCHAR(30)
AS
BEGIN
    UPDATE Tipo SET Descripcion = @Descripcion WHERE IdTipo = @IdTipo;
END;
GO

CREATE PROCEDURE sp_Tipo_Borrar
    @IdTipo INT
AS
BEGIN
    DELETE FROM Tipo WHERE IdTipo = @IdTipo;
END;
GO

-- 5. PROCEDIMIENTOS ALMACENADOS: PERSONAS

CREATE PROCEDURE sp_Personas_Listar

AS
BEGIN
    SELECT Persona.IdPersona, Persona.Nombre, Persona.IdTipo, Tipo.Descripcion AS Tipo
    FROM Persona INNER JOIN Tipo ON Persona.IdTipo = Tipo.IdTipo
    ORDER BY Persona.IdPersona;
END;
GO

CREATE PROCEDURE sp_Personas_Ingresar
    @Nombre VARCHAR(100),
    @IdTipo INT
AS
BEGIN
    INSERT INTO Persona (Nombre, IdTipo) VALUES (@Nombre, @IdTipo);
END;
GO

CREATE PROCEDURE sp_Personas_Actualizar
    @IdPersona INT,
    @Nombre VARCHAR(100),
    @IdTipo INT
AS
BEGIN
    UPDATE Persona SET Nombre = @Nombre, IdTipo = @IdTipo WHERE IdPersona = @IdPersona;
END;
GO

CREATE PROCEDURE sp_Personas_Borrar
    @IdPersona INT
AS
BEGIN
    DELETE FROM Persona WHERE IdPersona = @IdPersona;
END;
GO

-- 6. PROCEDIMIENTOS ALMACENADOS: USUARIOS Y LOGIN

CREATE PROCEDURE sp_Usuarios_Listar

AS
BEGIN
    SELECT Usuarios.IdUsuario, Usuarios.Correo, Usuarios.IdRol, Roles.Descripcion AS Rol,
           Usuarios.IdPersona, Persona.Nombre, Usuarios.Activo
    FROM Usuarios
    INNER JOIN Roles ON Usuarios.IdRol = Roles.IdRol
    INNER JOIN Persona ON Usuarios.IdPersona = Persona.IdPersona
    ORDER BY Usuarios.IdUsuario;
END;
GO

CREATE PROCEDURE sp_Usuarios_ValidarLogin
    @Correo VARCHAR(120)
AS
BEGIN
    SELECT Usuarios.IdUsuario, Usuarios.Correo, Usuarios.ClaveHash, Usuarios.IdRol,
           Roles.Descripcion AS Rol, Persona.Nombre
    FROM Usuarios
    INNER JOIN Roles ON Usuarios.IdRol = Roles.IdRol
    INNER JOIN Persona ON Usuarios.IdPersona = Persona.IdPersona
    WHERE Usuarios.Correo = @Correo AND Usuarios.Activo = 1;
END;
GO

CREATE PROCEDURE sp_Usuarios_Ingresar
    @Correo VARCHAR(120),
    @ClaveHash VARCHAR(100),
    @IdRol INT,
    @IdPersona INT,
    @Activo BIT
AS
BEGIN
    INSERT INTO Usuarios (Correo, ClaveHash, IdRol, IdPersona, Activo)
    VALUES (@Correo, @ClaveHash, @IdRol, @IdPersona, @Activo);
END;
GO

CREATE PROCEDURE sp_Usuarios_Actualizar
    @IdUsuario INT,
    @Correo VARCHAR(120),
    @ClaveHash VARCHAR(100),
    @IdRol INT,
    @IdPersona INT,
    @Activo BIT
AS
BEGIN
    UPDATE Usuarios
    SET Correo = @Correo, ClaveHash = @ClaveHash, IdRol = @IdRol,
        IdPersona = @IdPersona, Activo = @Activo
    WHERE IdUsuario = @IdUsuario;
END;
GO

CREATE PROCEDURE sp_Usuarios_Borrar
    @IdUsuario INT
AS
BEGIN
    DELETE FROM Usuarios WHERE IdUsuario = @IdUsuario;
END;
GO

-- 7. PROCEDIMIENTOS ALMACENADOS: PREGUNTAS Y RESPUESTAS

CREATE PROCEDURE sp_Preguntas_Listar

AS
BEGIN
    SELECT IdPregunta, Descripcion, Activa
    FROM Pregunta
    ORDER BY IdPregunta;
END;
GO

CREATE PROCEDURE sp_Preguntas_Activas

AS
BEGIN
    SELECT Pregunta.IdPregunta, Pregunta.Descripcion, Respuesta.IdRespuesta,
           Respuesta.Descripcion AS TextoRespuestaCorrecta
    FROM Pregunta INNER JOIN Respuesta ON Pregunta.IdPregunta = Respuesta.IdPregunta
    WHERE Pregunta.Activa = 1 AND Respuesta.Correcta = 1;
END;
GO

CREATE PROCEDURE sp_Preguntas_Ingresar
    @Descripcion VARCHAR(300),
    @Activa BIT
AS
BEGIN
    INSERT INTO Pregunta (Descripcion, Activa) VALUES (@Descripcion, @Activa);
    SELECT SCOPE_IDENTITY() AS IdPregunta;
END;
GO

CREATE PROCEDURE sp_Preguntas_Actualizar
    @IdPregunta INT,
    @Descripcion VARCHAR(300),
    @Activa BIT
AS
BEGIN
    UPDATE Pregunta SET Descripcion = @Descripcion, Activa = @Activa
    WHERE IdPregunta = @IdPregunta;
END;
GO

CREATE PROCEDURE sp_Preguntas_EnUso
    @IdPregunta INT
AS
BEGIN
    SELECT IdDetalle FROM DetalleIntento WHERE IdPregunta = @IdPregunta;
END;
GO

CREATE PROCEDURE sp_Preguntas_Borrar
    @IdPregunta INT
AS
BEGIN
    DELETE FROM Respuesta WHERE IdPregunta = @IdPregunta;
    DELETE FROM Pregunta WHERE IdPregunta = @IdPregunta;
END;
GO

CREATE PROCEDURE sp_Respuestas_PorPregunta
    @IdPregunta INT
AS
BEGIN
    SELECT IdRespuesta, IdPregunta, Descripcion, Correcta
    FROM Respuesta WHERE IdPregunta = @IdPregunta ORDER BY IdRespuesta;
END;
GO

CREATE PROCEDURE sp_Respuestas_BorrarPregunta
    @IdPregunta INT
AS
BEGIN
    DELETE FROM Respuesta WHERE IdPregunta = @IdPregunta;
END;
GO

CREATE PROCEDURE sp_Respuestas_Ingresar
    @IdPregunta INT,
    @Descripcion VARCHAR(300),
    @Correcta BIT
AS
BEGIN
    INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta)
    VALUES (@IdPregunta, @Descripcion, @Correcta);
END;
GO

-- Este procedimiento muestra las opciones de respuesta, sin indicar cual es correcta.
CREATE PROCEDURE sp_Respuestas_Examen
    @IdIntento INT,
    @IdUsuario INT,
    @IdPregunta INT
AS
BEGIN
    SELECT Respuesta.IdRespuesta, Respuesta.IdPregunta, Respuesta.Descripcion
    FROM Respuesta INNER JOIN DetalleIntento ON Respuesta.IdPregunta = DetalleIntento.IdPregunta
    INNER JOIN Intento ON DetalleIntento.IdIntento = Intento.IdIntento
    WHERE DetalleIntento.IdIntento = @IdIntento
      AND Intento.IdUsuario = @IdUsuario
      AND Intento.FechaFin IS NULL
      AND Respuesta.IdPregunta = @IdPregunta
    ORDER BY Respuesta.IdRespuesta;
END;
GO

-- 8. PROCEDIMIENTOS ALMACENADOS: INTENTOS DE EXAMEN

CREATE PROCEDURE sp_Intento_Activo
    @IdUsuario INT
AS
BEGIN
    SELECT MAX(IdIntento) AS IdIntento FROM Intento
    WHERE IdUsuario = @IdUsuario AND FechaFin IS NULL;
END;
GO

CREATE PROCEDURE sp_Intento_Iniciar
    @IdUsuario INT,
    @CantidadPreguntas INT,
    @Variante VARCHAR(10)
AS
BEGIN
    INSERT INTO Intento (IdUsuario, FechaInicio, CantidadPreguntas, Variante)
    VALUES (@IdUsuario, GETDATE(), @CantidadPreguntas, @Variante);
    SELECT SCOPE_IDENTITY() AS IdIntento;
END;
GO

CREATE PROCEDURE sp_Intento_AgregarPregunta
    @IdIntento INT,
    @IdPregunta INT,
    @DescripcionPregunta VARCHAR(300),
    @Orden INT,
    @TextoRespuestaCorrecta VARCHAR(300)
AS
BEGIN
    INSERT INTO DetalleIntento (IdIntento, IdPregunta, DescripcionPregunta, Orden, TextoRespuestaCorrecta)
    VALUES (@IdIntento, @IdPregunta, @DescripcionPregunta, @Orden, @TextoRespuestaCorrecta);
END;
GO

CREATE PROCEDURE sp_Intento_Preguntas
    @IdIntento INT,
    @IdUsuario INT
AS
BEGIN
    SELECT DetalleIntento.IdPregunta, DetalleIntento.DescripcionPregunta, DetalleIntento.Orden,
           DetalleIntento.IdRespuestaSeleccionada, DetalleIntento.RespuestaSeleccionada,
           DetalleIntento.TextoRespuestaCorrecta, DetalleIntento.EsCorrecta
    FROM DetalleIntento INNER JOIN Intento ON DetalleIntento.IdIntento = Intento.IdIntento
    WHERE DetalleIntento.IdIntento = @IdIntento AND Intento.IdUsuario = @IdUsuario
    ORDER BY DetalleIntento.Orden;
END;
GO

CREATE PROCEDURE sp_Intento_GuardarRespuesta
    @IdIntento INT,
    @IdPregunta INT,
    @IdRespuesta INT
AS
BEGIN
    DECLARE @Texto VARCHAR(300);
    DECLARE @Correcta BIT;

    SELECT @Texto = Descripcion, @Correcta = Correcta
    FROM Respuesta
    WHERE IdRespuesta = @IdRespuesta AND IdPregunta = @IdPregunta;

    UPDATE DetalleIntento
    SET IdRespuestaSeleccionada = @IdRespuesta,
        RespuestaSeleccionada = @Texto,
        EsCorrecta = @Correcta
    WHERE IdIntento = @IdIntento AND IdPregunta = @IdPregunta;
END;
GO

CREATE PROCEDURE sp_Intento_Finalizar
    @IdIntento INT,
    @IdUsuario INT,
    @Nota FLOAT,
    @Aprobado BIT
AS
BEGIN
    UPDATE Intento
    SET Nota = @Nota, Aprobado = @Aprobado, FechaFin = GETDATE()
    WHERE IdIntento = @IdIntento AND IdUsuario = @IdUsuario AND FechaFin IS NULL;
END;
GO

CREATE PROCEDURE sp_Intento_ObtenerResultado
    @IdIntento INT,
    @IdUsuario INT,
    @EsAdministrador BIT
AS
BEGIN
    SELECT Intento.IdIntento, Intento.IdUsuario, Persona.Nombre, Intento.FechaInicio,
           Intento.Nota, Intento.Aprobado, Intento.Variante, Intento.CantidadPreguntas
    FROM Intento
    INNER JOIN Usuarios ON Intento.IdUsuario = Usuarios.IdUsuario
    INNER JOIN Persona ON Usuarios.IdPersona = Persona.IdPersona
    WHERE Intento.IdIntento = @IdIntento
      AND (Intento.IdUsuario = @IdUsuario OR @EsAdministrador = 1)
      AND Intento.FechaFin IS NOT NULL;
END;
GO

CREATE PROCEDURE sp_Intento_DetalleResultado
    @IdIntento INT,
    @IdUsuario INT,
    @EsAdministrador BIT
AS
BEGIN
    SELECT DetalleIntento.Orden, DetalleIntento.DescripcionPregunta,
           DetalleIntento.RespuestaSeleccionada, DetalleIntento.TextoRespuestaCorrecta,
           DetalleIntento.EsCorrecta
    FROM DetalleIntento INNER JOIN Intento ON DetalleIntento.IdIntento = Intento.IdIntento
    WHERE Intento.IdIntento = @IdIntento
      AND (Intento.IdUsuario = @IdUsuario OR @EsAdministrador = 1)
    ORDER BY DetalleIntento.Orden;
END;
GO

CREATE PROCEDURE sp_Intentos_Historial
    @IdUsuario INT,
    @EsAdministrador BIT
AS
BEGIN
    SELECT Intento.IdIntento, Intento.IdUsuario, Persona.Nombre, Intento.FechaInicio,
           Intento.Nota, Intento.Aprobado, Intento.Variante, Intento.CantidadPreguntas
    FROM Intento
    INNER JOIN Usuarios ON Intento.IdUsuario = Usuarios.IdUsuario
    INNER JOIN Persona ON Usuarios.IdPersona = Persona.IdPersona
    WHERE Intento.FechaFin IS NOT NULL
      AND (Intento.IdUsuario = @IdUsuario OR @EsAdministrador = 1)
    ORDER BY Intento.FechaInicio DESC;
END;
GO

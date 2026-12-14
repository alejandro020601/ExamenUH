-- Plataforma de examenes ExamenDB.
-- Script para ejecutar completo en una base de datos limpia.
-- Se utilizan instrucciones basicas vistas en el curso: CREATE TABLE, PK, FK,
-- IDENTITY, CHECK, SELECT, INSERT, UPDATE, DELETE y CREATE PROCEDURE.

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

INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Cuánto es 2 + 2?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (1, '3', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (1, '4', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (1, '5', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (1, '6', 0);
INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Cuánto es 5 × 3?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (2, '8', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (2, '10', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (2, '15', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (2, '20', 0);
INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Cuál es la capital de Costa Rica?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (3, 'Heredia', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (3, 'Cartago', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (3, 'San José', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (3, 'Alajuela', 0);
INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Cuántos días tiene una semana?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (4, '5', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (4, '6', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (4, '7', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (4, '8', 0);
INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Cuánto es 10 - 4?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (5, '4', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (5, '5', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (5, '6', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (5, '7', 0);
INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Cuál es el resultado de 8 ÷ 2?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (6, '2', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (6, '3', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (6, '4', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (6, '5', 0);
INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué tipo de dato representa verdadero o falso?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (7, 'int', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (7, 'string', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (7, 'bool', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (7, 'float', 0);
INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué palabra se utiliza para crear un objeto en C#?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (8, 'new', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (8, 'class', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (8, 'void', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (8, 'static', 0);
INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué instrucción permite consultar datos en SQL?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (9, 'INSERT', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (9, 'SELECT', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (9, 'UPDATE', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (9, 'DELETE', 0);
INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué instrucción agrega registros a una tabla?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (10, 'SELECT', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (10, 'DELETE', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (10, 'INSERT', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (10, 'WHERE', 0);
INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué significa PK en una base de datos?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (11, 'Llave primaria', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (11, 'Llave foránea', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (11, 'Columna calculada', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (11, 'Procedimiento', 0);
INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué significa FK en una base de datos?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (12, 'Llave primaria', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (12, 'Llave foránea', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (12, 'Índice', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (12, 'Vista', 0);
INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué control permite escribir texto en Web Forms?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (13, 'Label', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (13, 'TextBox', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (13, 'Button', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (13, 'GridView', 0);
INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué evento se ejecuta al presionar un botón?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (14, 'Page_Load', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (14, 'Click', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (14, 'SelectedIndex', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (14, 'DataBind', 0);
INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué lenguaje define los estilos de una página web?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (15, 'HTML', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (15, 'SQL', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (15, 'CSS', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (15, 'C#', 0);
INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué método se utiliza para leer la siguiente fila de SqlDataReader?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (16, 'Read()', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (16, 'Open()', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (16, 'Close()', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (16, 'Add()', 0);
INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué método ejecuta una consulta que devuelve filas?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (17, 'ExecuteNonQuery()', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (17, 'ExecuteReader()', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (17, 'Close()', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (17, 'Open()', 0);
INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué palabra se utiliza para declarar una clase?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (18, 'object', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (18, 'new', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (18, 'class', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (18, 'return', 0);
INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué instrucción permite tomar una decisión?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (19, 'if', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (19, 'using', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (19, 'namespace', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (19, 'class', 0);
INSERT INTO Pregunta (Descripcion, Activa) VALUES ('¿Qué estructura permite repetir instrucciones mientras se cumpla una condición?', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (20, 'if', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (20, 'while', 1);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (20, 'return', 0);
INSERT INTO Respuesta (IdPregunta, Descripcion, Correcta) VALUES (20, 'new', 0);

-- 3. PROCEDIMIENTOS ALMACENADOS: ROLES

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

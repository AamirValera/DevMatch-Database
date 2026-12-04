-- TeamForge / DevMatch - SQL Server
-- 4.3.1 Creación de base, tablas y relaciones


CREATE DATABASE TeamForge
GO

USE TeamForge
GO

CREATE TABLE ENTREGA
(
  CodEntrega    INT          NOT NULL,
  CodHito       INT          NOT NULL,
  CodEval       INT          NOT NULL UNIQUE,
  FechaEntrega  DATETIME     NOT NULL,
  EstadoEntrega VARCHAR(100) NOT NULL CHECK (EstadoEntrega IN ('Pendiente', 'Finalizada', 'Cancelada')),
  EnlaceEntrega VARCHAR(100) NOT NULL,
  DescEntrega   VARCHAR(500) NOT NULL,
  CONSTRAINT PK_ENTREGA PRIMARY KEY (CodEntrega)
)
GO

CREATE TABLE EQUIPO
(
  CodEquipo INT NOT NULL,
  NomEquipo VARCHAR(100) NOT NULL,
  EstadoEquipo VARCHAR(100) NOT NULL CHECK(EstadoEquipo IN ('En formacion', 'Formado')),
  FechaFormacion DATETIME NOT NULL,
  CONSTRAINT PK_EQUIPO PRIMARY KEY (CodEquipo)
)
GO

CREATE TABLE EVALUACION
(
  CodEval     INT          NOT NULL,
  Puntaje     INT          NOT NULL CHECK(Puntaje >= 0 AND Puntaje <= 20),
  FechaEval   DATETIME     NOT NULL,
  Observacion VARCHAR(500) DEFAULT 'Sin observaciones',
  CONSTRAINT PK_EVALUACION PRIMARY KEY (CodEval)
)
GO

CREATE TABLE EVENTO
(
  CodEvento         INT          NOT NULL,
  CodOrg            INT          NOT NULL,
  FechaInicioEvento DATETIME     NOT NULL,
  NomEvento         VARCHAR(100) NOT NULL,
  DescEvento        VARCHAR(500) NOT NULL,
  EstadoEvento      VARCHAR(100) NOT NULL CHECK (EstadoEvento IN ('Pendiente', 'Activo', 'Finalizado', 'Cancelado')),
  ModalidadEvento   VARCHAR(100) NOT NULL CHECK(ModalidadEvento IN('Presencial', 'Virtual', 'Hibrido')),
  LugarEvento       VARCHAR(100) NOT NULL,
  CONSTRAINT PK_EVENTO PRIMARY KEY (CodEvento)
)
GO

CREATE TABLE EVENTO_EQUIPO
(
  CodEvento INT NOT NULL,
  CodEquipo INT NOT NULL,
  PRIMARY KEY (CodEvento, CodEquipo)
)
GO

CREATE TABLE EVENTO_PATROCINADOR
(
  CodPatr   INT NOT NULL,
  CodEvento INT NOT NULL,
  PRIMARY KEY (CodPatr, CodEvento)
)
GO

CREATE TABLE HABILIDAD
(
  CodHabilidad   INT          NOT NULL,
  NomHabilidad   VARCHAR(100) NOT NULL,
  CategHabilidad VARCHAR(100) NOT NULL,
  CONSTRAINT PK_HABILIDAD PRIMARY KEY (CodHabilidad)
)
GO

CREATE TABLE HITO
(
  CodHito      INT          NOT NULL,
  NomHito      VARCHAR(100) NOT NULL,
  FechaLimHito DATETIME     NOT NULL,
  EstadoHito   VARCHAR(100) NOT NULL CHECK (EstadoHito IN ('Pendiente', 'Finalizado', 'Cancelado')),
  DescHito     VARCHAR(500) NOT NULL,
  CodProy      INT          NOT NULL,
  CONSTRAINT PK_HITO PRIMARY KEY (CodHito)
)
GO

CREATE TABLE JURADO
(
  CodJur          INT          NOT NULL,
  CodEval         INT          NOT NULL,
  NomJur          VARCHAR(100) NOT NULL,
  ApellJur        VARCHAR(100) NOT NULL,
  CorreoJur       VARCHAR(100) NOT NULL UNIQUE,
  EspecialidadJur VARCHAR(100) NOT NULL,
  FechaRegJur     DATE         NOT NULL,
  CONSTRAINT PK_JURADO PRIMARY KEY (CodJur)
)
GO

CREATE TABLE LOG_PARTICIPANTE_EQUIPO
(
  CodLog          INT          NOT NULL,
  CodParticipante INT          NOT NULL,
  CodEquipo       INT          NOT NULL,
  FechaLog        DATETIME     NOT NULL,
  AccionLog       VARCHAR(100) NOT NULL,
  ResultadoLog    VARCHAR(500) NOT NULL,
  DescLog         VARCHAR(500) NOT NULL,
  CONSTRAINT PK_LOG_PARTICIPANTE_EQUIPO PRIMARY KEY (CodLog)
)
GO

CREATE TABLE ORGANIZADOR
(
  CodOrg      INT          NOT NULL,
  NomOrg      VARCHAR(100) NOT NULL,
  ApellOrg    VARCHAR(100) NOT NULL,
  CorreoOrg   VARCHAR(100) NOT NULL UNIQUE,
  TelefOrg    VARCHAR(9)   NOT NULL UNIQUE,
  FechaRegOrg DATE         NOT NULL,
  CONSTRAINT PK_ORGANIZADOR PRIMARY KEY (CodOrg)
)
GO

CREATE TABLE PARTICIPANTE
(
  CodParticipante INT          NOT NULL,
  NomPart         VARCHAR(100) NOT NULL,
  ApellPart       VARCHAR(100) NOT NULL,
  CorreoPart      VARCHAR(100) NOT NULL UNIQUE,
  TelefPart       VARCHAR(9)   NOT NULL UNIQUE,
  CONSTRAINT PK_PARTICIPANTE PRIMARY KEY (CodParticipante)
)
GO

CREATE TABLE PATROCINADOR
(
  CodPatr    INT          NOT NULL,
  NomEmpresa VARCHAR(100) NOT NULL,
  Rubro      VARCHAR(100) NOT NULL,
  CorreoPatr VARCHAR(100) NOT NULL UNIQUE,
  TelefPatr  VARCHAR(9)   NOT NULL UNIQUE,
  CONSTRAINT PK_PATROCINADOR PRIMARY KEY (CodPatr)
)
GO

CREATE TABLE PERFIL_HABILIDADES
(
  CodPerfil       INT          NOT NULL,
  CodHabilidad    INT          NOT NULL,
  CodParticipante INT          NOT NULL,
  NivelPerfil     VARCHAR(100),
  ReposPerfil     VARCHAR(100),
  CONSTRAINT PK_PERFIL_HABILIDADES PRIMARY KEY (CodPerfil),
  CONSTRAINT U_CODHABILIDAD_CODPARTICIPANET UNIQUE (CodHabilidad, CodParticipante)
)
GO

CREATE TABLE PREMIO
(
  CodPremio    INT          NOT NULL,
  NomPremio    VARCHAR(100) NOT NULL,
  DescPremio   VARCHAR(500) NOT NULL,
  TipoPremio   VARCHAR(100) NOT NULL,
  PuestoPremio INT          NOT NULL CHECK(PuestoPremio >= 1),
  CodPatr      INT          NOT NULL,
  CodEvento    INT          NOT NULL,
  CodEquipo    INT          NOT NULL,
  CONSTRAINT PK_PREMIO PRIMARY KEY (CodPremio),
  CONSTRAINT U_PUESTOEVENTO UNIQUE (CodEvento, PuestoPremio)
)
GO

CREATE TABLE PROYECTO
(
  CodProy      INT          NOT NULL,
  CodEquipo    INT          NOT NULL UNIQUE,
  NomProy      VARCHAR(100) NOT NULL,
  DescProy     VARCHAR(500) NOT NULL,
  FechaRegProy DATETIME     NOT NULL,
  EstadoProy   VARCHAR(100) NOT NULL CHECK (EstadoProy IN ('Pendiente', 'Finalizado', 'Cancelado')),
  ReposProy    VARCHAR(100) NOT NULL,
  CONSTRAINT PK_PROYECTO PRIMARY KEY (CodProy)
)
GO

ALTER TABLE EVENTO
  ADD CONSTRAINT FK_ORGANIZADOR_TO_EVENTO
    FOREIGN KEY (CodOrg)
    REFERENCES ORGANIZADOR (CodOrg)
GO

ALTER TABLE EVENTO_PATROCINADOR
  ADD CONSTRAINT FK_PATROCINADOR_TO_EVENTO_PATROCINADOR
    FOREIGN KEY (CodPatr)
    REFERENCES PATROCINADOR (CodPatr)
GO

ALTER TABLE EVENTO_PATROCINADOR
  ADD CONSTRAINT FK_EVENTO_TO_EVENTO_PATROCINADOR
    FOREIGN KEY (CodEvento)
    REFERENCES EVENTO (CodEvento)
GO

ALTER TABLE PREMIO
  ADD CONSTRAINT FK_PATROCINADOR_TO_PREMIO
    FOREIGN KEY (CodPatr)
    REFERENCES PATROCINADOR (CodPatr)
GO

ALTER TABLE PREMIO
  ADD CONSTRAINT FK_EVENTO_TO_PREMIO
    FOREIGN KEY (CodEvento)
    REFERENCES EVENTO (CodEvento)
GO

ALTER TABLE EVENTO_EQUIPO
  ADD CONSTRAINT FK_EVENTO_TO_EVENTO_EQUIPO
    FOREIGN KEY (CodEvento)
    REFERENCES EVENTO (CodEvento)
GO

ALTER TABLE EVENTO_EQUIPO
  ADD CONSTRAINT FK_EQUIPO_TO_EVENTO_EQUIPO
    FOREIGN KEY (CodEquipo)
    REFERENCES EQUIPO (CodEquipo)
GO

ALTER TABLE PREMIO
  ADD CONSTRAINT FK_EQUIPO_TO_PREMIO
    FOREIGN KEY (CodEquipo)
    REFERENCES EQUIPO (CodEquipo)
GO

ALTER TABLE LOG_PARTICIPANTE_EQUIPO
  ADD CONSTRAINT FK_PARTICIPANTE_TO_LOG_PARTICIPANTE_EQUIPO
    FOREIGN KEY (CodParticipante)
    REFERENCES PARTICIPANTE (CodParticipante)
GO

ALTER TABLE LOG_PARTICIPANTE_EQUIPO
  ADD CONSTRAINT FK_EQUIPO_TO_LOG_PARTICIPANTE_EQUIPO
    FOREIGN KEY (CodEquipo)
    REFERENCES EQUIPO (CodEquipo)
GO

ALTER TABLE PERFIL_HABILIDADES
  ADD CONSTRAINT FK_HABILIDAD_TO_PERFIL_HABILIDADES
    FOREIGN KEY (CodHabilidad)
    REFERENCES HABILIDAD (CodHabilidad)
GO

ALTER TABLE PERFIL_HABILIDADES
  ADD CONSTRAINT FK_PARTICIPANTE_TO_PERFIL_HABILIDADES
    FOREIGN KEY (CodParticipante)
    REFERENCES PARTICIPANTE (CodParticipante)
GO

ALTER TABLE PROYECTO
  ADD CONSTRAINT FK_EQUIPO_TO_PROYECTO
    FOREIGN KEY (CodEquipo)
    REFERENCES EQUIPO (CodEquipo)
GO

ALTER TABLE HITO
  ADD CONSTRAINT FK_PROYECTO_TO_HITO
    FOREIGN KEY (CodProy)
    REFERENCES PROYECTO (CodProy)
GO

ALTER TABLE ENTREGA
  ADD CONSTRAINT FK_HITO_TO_ENTREGA
    FOREIGN KEY (CodHito)
    REFERENCES HITO (CodHito)
GO

ALTER TABLE ENTREGA
  ADD CONSTRAINT FK_EVALUACION_TO_ENTREGA
    FOREIGN KEY (CodEval)
    REFERENCES EVALUACION (CodEval)
GO

ALTER TABLE JURADO
  ADD CONSTRAINT FK_EVALUACION_TO_JURADO
    FOREIGN KEY (CodEval)
    REFERENCES EVALUACION (CodEval)
GO

-- 4.4.1 Consultas

-- Consulta 1: Hitos próximos a vencer (Índice no agrupado)
CREATE NONCLUSTERED INDEX IX_HITO_FechaLimHito
ON HITO (FechaLimHito)
INCLUDE (NomHito, EstadoHito);
GO

-- Consulta 2: Participantes por habilidad (Índice no agrupado)
CREATE NONCLUSTERED INDEX IX_PERFILHABILIDADES_CodHabilidad
ON PERFIL_HABILIDADES (CodHabilidad);
GO

-- Consulta 3: Equipos con su proyecto y evento (INNER JOIN)
SELECT eq.CodEquipo, eq.NomEquipo, pr.NomProy, pr.ReposProy, ev.NomEvento
FROM EQUIPO eq
INNER JOIN PROYECTO pr ON eq.CodEquipo = pr.CodEquipo
INNER JOIN EVENTO_EQUIPO ee ON eq.CodEquipo = ee.CodEquipo
INNER JOIN EVENTO ev ON ee.CodEvento = ev.CodEvento;
GO

-- Consulta 4: Avance detallado de un proyecto (INNER JOIN de tres tablas)
-- Parámetro de ejemplo agregado para ejecutar la consulta.
DECLARE @CodProy INT = 1;

SELECT h.NomHito, h.FechaLimHito, e.FechaEntrega, e.EstadoEntrega, ev.Puntaje, ev.Observacion
FROM HITO h
INNER JOIN ENTREGA e ON h.CodHito = e.CodHito
INNER JOIN EVALUACION ev ON e.CodEval = ev.CodEval
WHERE h.CodProy = @CodProy
ORDER BY h.FechaLimHito;
GO

-- Consulta 5: Equipos y su premio, si lo tienen (LEFT JOIN)
SELECT eq.CodEquipo, eq.NomEquipo, pm.NomPremio, pm.PuestoPremio
FROM EQUIPO eq
LEFT JOIN PREMIO pm ON eq.CodEquipo = pm.CodEquipo
ORDER BY eq.CodEquipo;
GO

-- Consulta 6: Patrocinadores y los premios que financian (RIGHT JOIN)
SELECT pat.CodPatr, pat.NomEmpresa, pm.NomPremio, pm.PuestoPremio
FROM PREMIO pm
RIGHT JOIN PATROCINADOR pat ON pm.CodPatr = pat.CodPatr
ORDER BY pat.NomEmpresa;
GO

-- Consulta 7: Participantes sin equipo (Subconsulta con NOT EXISTS) (nunca se han unido)
SELECT p.CodParticipante, p.NomPart, p.ApellPart, p.CorreoPart
FROM PARTICIPANTE p
WHERE NOT EXISTS (
    SELECT 1
    FROM LOG_PARTICIPANTE_EQUIPO l
    WHERE l.CodParticipante = p.CodParticipante
      AND l.AccionLog = 'Union'
);
GO

-- Consulta 8: Equipos sobre el promedio general (Subconsulta correlacionada)
SELECT eq.CodEquipo, eq.NomEquipo
FROM EQUIPO eq
WHERE (
    SELECT AVG(ev.Puntaje)
    FROM PROYECTO pr
    INNER JOIN HITO h ON pr.CodProy = h.CodProy
    INNER JOIN ENTREGA e ON h.CodHito = e.CodHito
    INNER JOIN EVALUACION ev ON e.CodEval = ev.CodEval
    WHERE pr.CodEquipo = eq.CodEquipo
) > (
    SELECT AVG(Puntaje) FROM EVALUACION
);
GO

-- Consulta 9: Registro de una entrega (Procedimiento almacenado con transacción)
CREATE PROCEDURE sp_RegistrarEntrega
    @CodEntrega     INT,
    @CodHito        INT,
    @CodEval        INT,
    @EnlaceEntrega  VARCHAR(100),
    @DescEntrega    VARCHAR(500)
AS
BEGIN
    DECLARE @EstadoHitoActual VARCHAR(100);

    BEGIN TRY
        SELECT @EstadoHitoActual = EstadoHito FROM HITO WHERE CodHito = @CodHito;

        IF @EstadoHitoActual IS NULL
        BEGIN
            RAISERROR('El hito especificado no existe.', 16, 1);
            RETURN;
        END

        IF @EstadoHitoActual IN ('Finalizado', 'Cancelado')
        BEGIN
            RAISERROR('No se puede registrar una entrega para un hito finalizado o cancelado.', 16, 1);
            RETURN;
        END

        BEGIN TRANSACTION;

            INSERT INTO EVALUACION (CodEval, Puntaje, FechaEval, Observacion)
            VALUES (@CodEval, 0, GETDATE(), 'Pendiente de evaluación por el jurado');

            INSERT INTO ENTREGA (CodEntrega, CodHito, CodEval, FechaEntrega, EstadoEntrega, EnlaceEntrega, DescEntrega)
            VALUES (@CodEntrega, @CodHito, @CodEval, GETDATE(), 'Pendiente', @EnlaceEntrega, @DescEntrega);

        COMMIT TRANSACTION;

    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        PRINT 'Error al registrar la entrega: ' + ERROR_MESSAGE();
    END CATCH
END
GO

-- Consulta 10: Cierre de un hito (Procedimiento almacenado con transacción)
CREATE PROCEDURE sp_FinalizarHito
    @CodHito INT
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

            UPDATE HITO
            SET EstadoHito = 'Finalizado'
            WHERE CodHito = @CodHito;

            UPDATE ENTREGA
            SET EstadoEntrega = 'Finalizada'
            WHERE CodHito = @CodHito
              AND EstadoEntrega = 'Pendiente';

        COMMIT TRANSACTION;

    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        PRINT 'Error al finalizar el hito: ' + ERROR_MESSAGE();
    END CATCH
END
GO

-- Consulta 11: Promedio de evaluación de un equipo (Función escalar)
CREATE FUNCTION fn_PromedioEvaluacionEquipo (@CodEquipo INT)
RETURNS DECIMAL(5,2)
AS
BEGIN
    DECLARE @Promedio DECIMAL(5,2);

    SELECT @Promedio = AVG(CAST(ev.Puntaje AS DECIMAL(5,2)))
    FROM PROYECTO pr
    INNER JOIN HITO h ON pr.CodProy = h.CodProy
    INNER JOIN ENTREGA e ON h.CodHito = e.CodHito
    INNER JOIN EVALUACION ev ON e.CodEval = ev.CodEval
    WHERE pr.CodEquipo = @CodEquipo;

    RETURN @Promedio;
END
GO

SELECT CodEquipo, NomEquipo, dbo.fn_PromedioEvaluacionEquipo(CodEquipo) AS Promedio
FROM EQUIPO;
GO

-- Consulta 12: Habilidades de un participante (Función de tabla) 
CREATE FUNCTION fn_HabilidadesParticipante (@CodParticipante INT)
RETURNS TABLE
AS
RETURN
(
    SELECT h.NomHabilidad, h.CategHabilidad, ph.NivelPerfil, ph.ReposPerfil
    FROM PERFIL_HABILIDADES ph
    INNER JOIN HABILIDAD h ON ph.CodHabilidad = h.CodHabilidad
    WHERE ph.CodParticipante = @CodParticipante
);
GO

SELECT * FROM dbo.fn_HabilidadesParticipante(1);
GO

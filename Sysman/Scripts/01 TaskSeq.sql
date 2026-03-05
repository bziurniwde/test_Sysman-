
/********************************************************************************************* 
Autor:		Edwin Giovanny Ruiz
Fecha:		04 marzo 2026
Objetivo:	Secuencia para el campo Task_ID al crear una registro en la tabla Task, 
			para ejercicio de pruebas tecnicas Sysman
Empresa:	Sysman
**********************************************************************************************/

DROP SEQUENCE [dbo].[TaskSeq]
GO

CREATE SEQUENCE [dbo].[TaskSeq] 
 AS [bigint]
 START WITH 1
 INCREMENT BY 1
 MINVALUE -9223372036854775808
 MAXVALUE 9223372036854775807
 CACHE 
GO



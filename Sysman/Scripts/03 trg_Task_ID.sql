/********************************************************************************************* 
Autor:		Edwin Giovanny Ruiz
Fecha:		04 marzo 2026
Objetivo:	Trigger para guardar guardar la secuencia del campo Task_ID al crear una registro 
			en la tabla Task, para ejercicio de pruebas tecnicas Sysman
Empresa:	Sysman
**********************************************************************************************/

DROP TRIGGER [dbo].[trg_Task_ID]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TRIGGER [dbo].[trg_Task_ID] 
ON [dbo].[TASKS] INSTEAD OF INSERT AS 
BEGIN 
	INSERT INTO TASKS (TASK_ID, TITLE,DESCRIPTION,  CREATED_AT) 
	SELECT 
		NEXT VALUE 
		FOR TaskSeq,TITLE, DESCRIPTION, 
		ISNULL(CREATED_AT, GETDATE()) 
	FROM inserted
END
GO

ALTER TABLE [dbo].[TASKS] ENABLE TRIGGER [trg_Task_ID]
GO



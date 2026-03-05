/********************************************************************************************* 
Autor:		Edwin Giovanny Ruiz
Fecha:		04 marzo 2026
Objetivo:	Trigger para Actualizar el campo UPDATED_AT al modificar un registro 
			en la tabla Task, para ejercicio de pruebas tecnicas Sysman
Empresa:	Sysman
**********************************************************************************************/

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TRIGGER 
	[dbo].[trg_Update_Tasks] ON [dbo].[TASKS] AFTER UPDATE AS 
BEGIN 
	SET NOCOUNT ON; 
	UPDATE T 
	SET UPDATED_AT = GETDATE() 
	FROM TASKS T INNER JOIN inserted i 
	ON T.TASK_ID = i.TASK_ID 
END;
GO

ALTER TABLE [dbo].[TASKS] ENABLE TRIGGER [trg_Update_Tasks]
GO



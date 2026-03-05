/********************************************************************************************* 
Autor:		Edwin Giovanny Ruiz
Fecha:		04 marzo 2026
Objetivo:	Sp CRUD para la tabla TASKS, para ejercicio de pruebas tecnicas Sysman
Empresa:	Sysman
**********************************************************************************************/

ALTER PROCEDURE [dbo].[TASK_PKG] (
	@TRANSACTION				NVARCHAR(20),	/* GET_ALL_TASKS, GET_TASK_BY_ID, CREATE_TASK, UPDATE_TASK, DELETE_TASK*/
	@TITLE						NVARCHAR(100)	= NULL, 
	@DESCRIPTION				NVARCHAR(4000)	= NULL, 
	@COMPLETED					BIT				= NULL,
	@TASK_ID					INT				= NULL  OUT,

	@ErrorNumber				INT				= 0		OUT,
	@ErrorMessage				NVARCHAR(MAX)	= ''	OUT ) as

BEGIN
	BEGIN TRY

	------------------------------------
	--TRANSACCIONES
	------------------------------------
		---------------------------------------------------------------------------------------
		--Selects
		---------------------------------------------------------------------------------------	
			
			IF @TRANSACTION = 'GET_ALL_TASKS'
			BEGIN
				SELECT 
					*				  
				FROM 
					TASKS
			END

			IF @TRANSACTION = 'GET_TASK_BY_ID'
			BEGIN
				SELECT 
					*				  
				FROM 
					TASKS
				WHERE 
					TASK_ID = @TASK_ID
			END

		---------------------------------------------------------------------------------------
		--INSERT
		---------------------------------------------------------------------------------------	
			IF @TRANSACTION = 'CREATE_TASK'
			BEGIN
				INSERT INTO 
					TASKS
					(TITLE, [DESCRIPTION])
				SELECT 
					@TITLE, @DESCRIPTION

				SELECT @TASK_ID = MAX(TASK_ID) FROM TASKS
			END
		---------------------------------------------------------------------------------------
		--UPDATE
		---------------------------------------------------------------------------------------	
			IF @TRANSACTION = 'UPDATE_TASK'
			BEGIN
				UPDATE       
					TASKS
				SET	
					TITLE			=	ISNULL(@TITLE, TITLE), 
					[DESCRIPTION]	=	ISNULL(@DESCRIPTION, [DESCRIPTION]),
					COMPLETED		=	ISNULL(@COMPLETED, COMPLETED)
				WHERE
					TASK_ID			=	@TASK_ID
			END
		---------------------------------------------------------------------------------------
		--DELETE
		---------------------------------------------------------------------------------------					
			IF @TRANSACTION = 'DELETE_TASK'
			BEGIN
				DELETE
					TASKS
				WHERE 
					TASK_ID = @TASK_ID
			END			

	END TRY

	BEGIN CATCH
		SET @ErrorNumber=ERROR_NUMBER()
		SET @ErrorMessage=ERROR_MESSAGE()
		RETURN ERROR_NUMBER()
	END CATCH

	RETURN 0
END

/*
DECLARE
	@TRANSACTION				NVARCHAR(20)	= 'DELETE_TASK' ,	/* GET_ALL_TASKS, GET_TASK_BY_ID, CREATE_TASK, UPDATE_TASK, DELETE_TASK*/
	@TITLE						NVARCHAR(100)	= 'Prueba de Titulo', 
	@DESCRIPTION				NVARCHAR(4000)	= 'PruebaSp', 
	@COMPLETED					BIT				= NULL,
	@TASK_ID					INT				= 17,

	@ErrorNumber				INT				= 0	,
	@ErrorMessage				NVARCHAR(MAX)	= ''

EXEC TASK_PKG @TRANSACTION, @TITLE, @DESCRIPTION, @COMPLETED, @TASK_ID OUT, @ErrorNumber OUT, @ErrorMessage OUT
SELECT @TASK_ID, @ErrorNumber, @ErrorMessage 

SELECT * FROM TASKS

*/ 
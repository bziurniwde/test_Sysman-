/********************************************************************************************* 
Autor:		Edwin Giovanny Ruiz
Fecha:		04 marzo 2026
Objetivo:	Tabla para guardar las listas de tarea, para ejercicio de pruebas tecnicas Sysman
Empresa:	Sysman
**********************************************************************************************/


ALTER TABLE [dbo].[TASKS] DROP CONSTRAINT [DF_TASKS_CREATED_AT]
GO

ALTER TABLE [dbo].[TASKS] DROP CONSTRAINT [DF_TASKS_COMPLETED]
GO

DROP TABLE [dbo].[TASKS]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[TASKS](
	[TASK_ID] [int] NOT NULL,
	[TITLE] [nvarchar](100) NOT NULL,
	[DESCRIPTION] [nvarchar](4000) NULL,
	[COMPLETED] [bit] NOT NULL,
	[CREATED_AT] [datetime2](7) NOT NULL,
	[UPDATED_AT] [datetime2](7) NULL,
 CONSTRAINT [PK_TASKS] PRIMARY KEY CLUSTERED 
(
	[TASK_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[TASKS] ADD  CONSTRAINT [DF_TASKS_COMPLETED]  DEFAULT ((0)) FOR [COMPLETED]
GO

ALTER TABLE [dbo].[TASKS] ADD  CONSTRAINT [DF_TASKS_CREATED_AT]  DEFAULT (getdate()) FOR [CREATED_AT]
GO



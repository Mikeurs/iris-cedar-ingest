CREATE TABLE [iris_import].[load_control]
(
	[process_name] [varchar](100) NOT NULL,
	[load_status] [bit] NOT NULL,
	[etl_by] [varchar](64) NOT NULL,
	[etl_at] [datetime] NOT NULL
)
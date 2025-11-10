CREATE TABLE [iris_import].[SITE_ICD]
(
	[STUDY] [nvarchar](4000) NULL,
	[REGION] [nvarchar](4000) NULL,
	[SITE_NUM] [nvarchar](4000) NULL,
	[CONSENT_TYPE] [nvarchar](4000) NULL,
	[VERSION_DATE] [date] NULL,
	[VERSION_DESCRIPTION] [nvarchar](4000) NULL,
	[STATUS] [nvarchar](4000) NULL,
	[ICF_LANGUAGE] [nvarchar](4000) NULL,
	[DATE_OF_IRB_EC_APPROVAL] [date] NULL,
	[DATE_OF_IRB_EC_SUBMISSION] [date] NULL,
	[APPROVAL_DATE] [date] NULL,
	[PROTOCOL_ICF_NAME] [nvarchar](4000) NULL,
	[REGIONAL_ICF_NAME] [nvarchar](4000) NULL,
	[COMMENTS] [nvarchar](4000) NULL,
	[ETL_BY] [nvarchar](4000) NULL,
	[ETL_AT] [datetime] NULL
)
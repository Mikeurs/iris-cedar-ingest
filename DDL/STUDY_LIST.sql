
CREATE TABLE [iris_import].[STUDY_LIST] (
	[STUDY] [nvarchar](4000) NULL,
	[STUDY_PHASE] [nvarchar](4000) NULL,
	[STUDY_OBJECTIVE] [nvarchar](4000) NULL,
	[STUDY_STATUS] [nvarchar](4000) NULL,
	[STUDY_TITLE] [nvarchar](4000) NULL,
	[STUDY_TYPE] [nvarchar](4000) NULL,
	[_ENROLLED] [bigint] NULL,
	[PRODUCT] [nvarchar](4000) NULL,
	[PROGRAM] [nvarchar](4000) NULL,
	[INDICATION] [nvarchar](4000) NULL,
	[__STUDY_SITES_PLANNED_FOR_STUDY] [bigint] NULL,
	[__SUBJECTS_PLANNED_FOR_STUDY] [bigint] NULL,
	[_1ST_SITE_INITIATED_DATE] [datetime] NULL,
	[_1ST_SUBJECT_ENROLLED_DATE] [datetime] NULL,
	[_LAST_SUBJECT_ENROLLED_DATE_] [nvarchar](4000) NULL,
	[LATEST_SUBJECT_ENROLLED_DATE] [datetime] NULL,
	[D_CODE] [nvarchar](4000) NULL,
	[T_CODE] [nvarchar](4000) NULL,
	[ETL_BY] [nvarchar](4000) NULL,
	[ETL_AT] [datetime] NULL
)


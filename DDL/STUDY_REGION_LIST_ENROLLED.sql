/****** Object:  Table [iris_import].[ISSUE_AND_ACTIONS]    Script Date: 5/16/2024 11:36:57 PM ******/
SET ANSI_''S ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [iris_import].[STUDY_REGION_LIST_ENROLLED]
(
   PROTOCOL_NUM  [nvarchar](4000) '',
   Ratio_A1217 [float] '',	
   Ratio_A317_mono [float] '',		
   Ratio_A317_combo [float] '',	
   Ratio_3111_Mono [float] '',	
   Ratio_3111 [float] '',	
   Ratio_11417 [float] '',	
   Ratio_15025 [float] '',		
   Ratio_16673 [float] '',		
   Ratio_283 [float] '',	
   Ratio_290 [float] '',	
   Ratio_3245 [float] '',
   Ratio24714 [float] '',	
   [ETL_BY] [nvarchar](4000) '',
   [ETL_AT] [datetime] ''
)
WITH
(
	DISTRIBUTION = ROUND_ROBIN,
	CLUSTERED COLUMNSTORE INDEX
)
GO



UPDATE  [iris_import].[STUDY_REGION_LIST_ENROLLED] set ETL_BY = 'etl.user', ETL_AT = CURRENT_TIMESTAMP




INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-301','',0.5,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-16673-301','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-LC-203','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-16673-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-309','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-Sitravatinib-302','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-43606-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-111','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-303','',0.666666666666667,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-306','',0.5,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-208','',1.0,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3245-AU-001','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-11417-301','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-DXP593-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-103','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-B167-102','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-900-102 Phase II','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-Sitravatinib-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-A445-202','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-402','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-10188-101-HEME','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-209','',1.0,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-16673-302','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('AdvanTIG-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317/BGB 290_Study_001','','','','','','','','','','','','','','');

INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-306','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-115','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-LBL-007-201','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-23339-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-11417-204','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('AdvanTIG-206',0.67,0.0,1.0,'','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-A538-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-A3055-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111_A317_study_001','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-314','',0.6666666666666666,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-217','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BG-C477-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('AdvanTIG-305','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-C354-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-107','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-109','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-290-106','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-104','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-45035-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-10188-101-IO','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-B167-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-11417-107','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-290-LTE1','','','','','','','','','','','','','','');

INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-205','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-214','',1.0,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-290-201','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-900-105',1.0,'','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-103','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('AdvanTIG-201','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-206','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-204','',1.0,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-16673-103','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-290-103','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-110','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-210','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-315','',0.5,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-11417-201','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-404','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-308','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-A445-201','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-26808-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-290-202','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-A445-101','','','','','','','','','','','','','','');

INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-R046-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-11417-202','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-HNSCC-201','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-283-CN-001','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-43395-102','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-290-104','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-DXP593-102','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-1002','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-290-AU-002','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-290-105','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-213','',1.0,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-11417-203','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-11417-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-210','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-113','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-105','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('AdvanTIG-205',0.5,0.0,1.0,'','','','','','','','','','','');

INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-23339-102','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-219','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-214','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-900-104','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-11417-106','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-304','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-112','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-LTE1','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-403','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-16673-102','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-205','',1.0,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-307','',0.6666666666666666,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-B2033-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-AU003','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-11417-104','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-310','',0.5,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-900-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-24714-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-309','',0.5,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-290-303','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-Sitravatinib-203','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-A445-101 Expansion','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-B3227-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('ZWI-ZW25-301','',0.3333333333333333,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-304','',0.6666666666666666,'','','','','','','','','','','','');

INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-900-103','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-207','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-900-102 Phase 1','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-215','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-283-PD-0325901-AU-001','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-DXP604-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-108','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-30813-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-16673-104','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-290-302','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('AdvanTIG-301',0.33,0.0,0.66,'','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('AdvanTIG-302',0.3,0.1,0.4,'','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-43395-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-LC-202','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BG-C9074-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-305','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-211','',1.0,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-B455-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-212','',1.0,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-Dinutuximab beta-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-Sitravatinib-303','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-LC-201','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-11417-103','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-283-AU-001','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-15025-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-fruquintinib-201','','','','','','','','','','','','','','');

INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-305','',0.5,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-203','',1.0,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-206','',1.0,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-216','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-290-102','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-21447-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-001','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-312','',0.5,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-114','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-302','',0.5,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-212','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BG-68501-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-B033-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('AdvanTIG-202',0.775,0.22,0.78,'','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-CTU-001','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('AdvanTIG-203',0.5,0.5,0.5,'','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-302','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-LBL-007-202','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-Sitravatinib-301','',0.5,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-213','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-311','',0.5,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-11417-105','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('AdvanTIG-204',0.3333333333333333,0.0,0.66,'','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-218','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-102','',1.0,'','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111_GA101_Study_001','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-11417-102','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('AdvanTIG-304','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-106','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-207','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-A317-ZW25-101','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('BGB-3111-220','','','','','','','','','','','','','','');
INSERT INTO [iris_import].[STUDY_REGION_LIST_ENROLLED] VALUES('ZWI-ZW25-203','','','','','','','','','','','','','','');

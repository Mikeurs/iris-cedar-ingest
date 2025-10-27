SELECT 
ptcl.PTCL_NUM Study,
ptcl.PTCL_STAT_CD Study_Status,
rgn.REGION_CD Region_Name,
ste.SITE_NUM Site_NUM,
org.NAME as Site_Name,
ste.STATUS_CD Site_status,
b.SUBTYPE_CD Activity,
b.TODO_CD Activity_Type,
'Study-Site Level Document' Document_Domain,
b.NAME Document_Name,
x.ATTRIB_07 Document_Version_No,
x.ATTRIB_30 Document_Version_Date,
b.COMMENTS_LONG Document_Comments,
x.ATTRIB_31 Document_Approval_Date,
b.DOC_SENT_DT Document_Sent_Date,
DOC_EXPCTD_DT Document_Expected_Date,
b.DOC_RCVD_DT Document_Received_Date,
b.APPT_START_DT Document_Expiration_Date,
x.ATTRIB_04 Document_Status,
b.CREATOR_LOGIN Assigned_To,
b.TODO_PLAN_START_DT Document_Planned_Date,
b.TODO_ACTL_END_DT Completed,
b.EVT_PRIORITY_CD Priority,
b.ASGN_USR_EXCLD_FLG Lock_Assignment,
b.APPT_DURATION_MIN Duration,
b.ALARM_FLAG Alarm_Flag,
b.CREATOR_LOGIN Created_By,
b.CAL_DISP_FLG Suppress_Calendar,
'etl.user' AS etl_by,
sysdate AS etl_at
FROM S_EVT_ACT b
LEFT JOIN S_EVT_ACT_x x ON x.PAR_ROW_ID = b.ROW_ID
LEFT JOIN S_PTCL_SITE_lS ste ON Ste.ROW_ID = b.CL_PTCL_ST_ID
LEFT JOIN S_ORG_EXT org ON org.ROW_ID = ste.SITE_ORG_ID
LEFT JOIN (SELECT * FROM S_CL_PTCL_LS WHERE PAR_PTCL_ID IS NULL) ptcl ON ptcl.ROW_ID = ste.CL_PTCL_ID
LEFT JOIN (SELECT * FROM S_CL_PTCL_LS WHERE PAR_PTCL_ID IS NOT NULL) rgn ON rgn.ROW_ID = ste.PTCL_RGN_ID 
WHERE b.SUBTYPE_CD = 'Document'
AND b.CL_PTCL_ST_ID IS NOT NULL
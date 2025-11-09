SELECT DISTINCT
ptcl.PTCL_NUM Study,
ptcl.PTCL_STAT_CD Study_Status,
rgn.REGION_CD Region_Name,
STE.SITE_NUM Site_num,
org.NAME Site_Name,
ste.STATUS_CD SITE_STATUS,
b.SUBTYPE_CD Activity,
b.TODO_CD Activity_Type,
'Study-Site Level Document' Document_Domain,
b.NAME Document_Name,
x.ATTRIB_07 Document_Version_No,
x.ATTRIB_30 Document_Version_Date,
b.COMMENTS_LONG Document_Comments,
x.ATTRIB_30 Document_Approval_Date,
b.DOC_SENT_DT Document_Sent_Date,
b.DOC_EXPCTD_DT Document_Expected_Date,
b.DOC_RCVD_DT Document_Received_Date,
b.APPT_START_DT Document_Expiration_Date,
b.EVT_STAT_CD Document_Status,
b.OWNER_LOGIN Assigned_To,
b.TODO_PLAN_START_DT Document_Planned_Date,
CASE WHEN b.PCT_COMPLETE = 100 THEN 'Y' ELSE 'N' END AS Completed,
b.EVT_PRIORITY_CD Priority,
b.ASGN_USR_EXCLD_FLG Lock_Assignment,
b.APPT_DURATION_MIN Duration,
b.ALARM_FLAG Alarm_Flag,
b.CREATOR_LOGIN Created_By,
b.CAL_DISP_FLG Suppress_Calendar,
'etl.user' AS etl_by,
sysdate AS etl_at
FROM S_EVT_ACT b
LEFT JOIN S_EVT_ACT_X x on x.PAR_ROW_ID = b.ROW_ID
LEFT JOIN S_PTCL_SITE_LS ste ON ste.ROW_ID = b.CL_PTCL_ST_ID
LEFT JOIN S_ORG_EXT org ON org.row_id = ste.SITE_ORG_ID
LEFT JOIN (SELECT * FROM S_CL_PTCL_LS WHERE PAR_PTCL_ID IS NOT NULL) rgn ON rgn.ROW_ID = ste.PTCL_RGN_ID 
LEFT JOIN (SELECT * FROM S_CL_PTCL_LS WHERE PAR_PTCL_ID IS NULL) ptcl ON ptcl.ROW_ID = ste.CL_PTCL_ID 
WHERE b.SUBTYPE_CD = 'Site-Initiation' AND b.TEMPLATE_FLG = 'N' and b.X_HSGBU_ATTRIB_02 IS NULL
AND b.CL_PTCL_ST_ID IS NOT NULL 
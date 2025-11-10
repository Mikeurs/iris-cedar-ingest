SELECT
ptcl.PTCL_NUM Study,
rgn.REGION_CD Region_Name,
STE.SITE_NUM Site_num,
org.NAME Site_Name,
par.TODO_CD Submission_Type,
org.NAME Submission_To,
par_x.ATTRIB_03 Submission_Status,
submit.EMAIL_ADDR Submitter,
par_x.ATTRIB_07 Submission_Name,
par.TODO_DUE_TM Submission_Date_Baseline,
par_x.ATTRIB_13 Submission_Date_Planned,
par_x.ATTRIB_29 Submission_Date_Actual,
par.COMMENTS_LONG Submission_Comments,
review.EMAIL_ADDR Reviewer,
ver.AMND_VERSION Protocol_Version,
par_x.ATTRIB_30 Meeting_Date_Planned,
par_x.ATTRIB_31 Meeting_Date_Actual,
par_x.ATTRIB_12 Date_of_Expiration,
par.TODO_AFTER_TM Core_Package_Release_Baseline,
par_x.ATTRIB_26 Core_Package_Release_Planned,
par.DOC_SENT_DT Core_Package_Release_Actual,
par_x.ATTRIB_32 Approval_Date_Planned,
par_x.ATTRIB_27 Approval_Date_Actual,
'' Planned_Contract_Date,
'' Actual_Contract_Date,
b.SUBTYPE_CD Document_Activity,
x.ATTRIB_30 Document_Version_Date,
b.TODO_CD Document_Type,
b.NAME Document_Name,
x.ATTRIB_31 Document_Approval_Date_Actual,
b.COMMENTS If_Other_Specify,
b.COMMENTS_LONG Document_Comments,
'etl.user' AS etl_by,
sysdate AS etl_at
FROM S_EVT_ACT b
LEFT JOIN S_EVT_ACT_X x ON x.PAR_ROW_ID = b.ROW_ID
LEFT JOIN S_EVT_ACT par ON par.ROW_ID = b.PREV_ACT_ID
LEFT JOIN S_EVT_ACT_X par_x ON par_x.PAR_ROW_ID = par.ROW_ID
LEFT JOIN S_PTCL_SITE_LS ste ON ste.ROW_ID = b.CL_PTCL_ST_ID
LEFT JOIN (SELECT * FROM S_CL_PTCL_LS WHERE PAR_PTCL_ID IS NOT NULL) rgn ON rgn.ROW_ID = ste.PTCL_RGN_ID
LEFT JOIN (SELECT * FROM S_CL_PTCL_LS WHERE PAR_PTCL_ID IS NULL) ptcl ON ptcl.ROW_ID = ste.CL_PTCL_ID 
LEFT JOIN S_ORG_EXT org ON org.row_id = ste.SITE_ORG_ID
LEFT JOIN S_PTCL_VER_LS ver ON ver.ROW_ID = par.X_HSGBU_PTCL_VER_ID
LEFT JOIN S_CONTACT submit ON submit.ROW_ID = par_x.ATTRIB_06
LEFT JOIN S_CONTACT review ON review.ROW_ID = par_x.ATTRIB_36
WHERE b.SUBTYPE_CD = 'Document'
AND b.X_HSGBU_ATTRIB_02 = 'Submission Tracking'
AND par.SUBTYPE_CD = 'Submission'
AND b.CL_PTCL_ST_ID IS NOT NULL 
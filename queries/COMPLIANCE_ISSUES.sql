SELECT DISTINCT
b.ROW_ID issue_id,
ptcl.PTCL_NUM protocol,
rgn.REGION_CD region,
b.X_HSGBU_ATTRIB_05 business_region,
ste.SITE_NUM site,
b.EVT_STAT_CD issue_status,
crt.LOGIN issue_created_by,
b.X_HSGBU_ATTRIB_04 issue_identifier,
own.LOGIN issue_owner,
usr.LOGIN gcpc_representative,
b.X_HSGBU_ATTRIB_02 escalated_to_global,
x.ATTRIB_26 issue_occurred_date,
b.CEM_PLAN_START_DT issue_identified_date,
b.CEM_PLAN_END_DT issue_reported_date,
b.X_HSGBU_COMMENTS_2 problem_statement,
b.LOC_DESC detailed_description,
x.ATTRIB_35 category,
x.ATTRIB_41 sub_category,
b.COMMENTS_LONG immediate_action,
b.X_HSGBU_COMMENTS_1 impact_assessment,
b.X_HSGBU_COMMENTS_4 root_cause,
b.CAL_TYPE_CD SQE,
b.OBJECTIVE_CD scope_of_impact,
b.DOC_EXPCTD_DT issue_due_date,
b.PARTICIPANT_NUM number_of_extensions,
b.X_HSGBU_COMMENTS_5 comments,
b.SUBTYPE_CD effectiveness_check,
b.X_HSGBU_EDC_COHORT effectiveness_check_action,
b.X_HSGBU_ATTRIB_03 effectiveness_check_outcome,
b.X_EFFECTIVENESS_CHECK effectiveness_check_result
FROM S_EVT_ACT b
LEFT JOIN S_EVT_ACT_X x ON x.PAR_ROW_ID = b.ROW_ID
LEFT JOIN (SELECT * FROM S_CL_PTCL_LS WHERE PAR_PTCL_ID IS NULL) ptcl ON ptcl.ROW_ID = b.X_PTCL_ID
LEFT JOIN (SELECT * FROM S_CL_PTCL_LS WHERE PAR_PTCL_ID IS NOT NULL) rgn ON rgn.ROW_ID = b.X_REGION_ID
LEFT JOIN S_PTCL_SITE_LS ste ON ste.ROW_ID = b.X_SITE_ID
LEFT JOIN S_USER usr ON usr.ROW_ID = b.X_GCPC_ID
LEFT JOIN S_USER crt ON crt.ROW_ID = b.created_by
LEFT JOIN S_USER own ON own.ROW_ID = b.X_ISSUE_OWNER_ID
WHERE b.TODO_CD = 'Process Issue'
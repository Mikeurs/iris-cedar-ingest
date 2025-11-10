-- SELECT DISTINCT 
--                 t5079.study_name  STUDY,
--                 t5079.integration_id         PROTOCOL_ROW_ID,
--                 t5079.study_status_code      STUDY_STATUS,
--                 t107602.fst_name          FIRST_NAME,
--                 t107602.last_name         LAST_NAME,
--                 t150689.team_member_role ROLE ,
--                 t107602.email_addr       EMAIL ,
--                 t150689.effective_from_dt as START_DATE,
--                 CASE
--                                 WHEN NOT t150689.src_eff_to_dt IS NULL THEN
--                                                 CASE
--                                                                 WHEN t150689.src_eff_from_dt <= sysdate
--                                                                 AND             t150689.src_eff_to_dt >= sysdate THEN 'Y'
--                                                                 ELSE 'N'
--                                                 END
--                                 ELSE
--                                                 CASE
--                                                                 WHEN t150689.src_eff_from_dt <= sysdate THEN 'Y'
--                                                                 ELSE 'N'
--                                                 END
--                 END                          AS TEAM_MEMBER_ACTIVE,
--                 t150689.effective_to_dt as END_DATE,
--                 t150689.team_member_comments TEAM_MEMBER_COMMENT,
--     'etl.user' AS ETL_BY,
--     SYSDATE AS ETL_AT
                           
-- FROM            CTMS_CDA.V_w_employee_d T107602,
--                 CTMS_CDA.V_w_rxi_study_team_dhl T150689,
--                 CTMS_CDA.V_w_rxi_study_d T5079
-- WHERE           

--                 t107602.row_wid = t150689.team_member_wid
--                 AND             t5079.row_wid = t150689.study_wid
--                 AND             Nvl(t5079.delete_flg , 'N') = 'N'
--                 AND             Nvl(t5079.merge_flag , 'N') = 'N'
--                 AND             Nvl(t107602.delete_flg , 'N') = 'N'
--                 AND             Nvl(t107602.merge_flag , 'N') = 'N'
--                 AND             Nvl(t150689.delete_flg , 'N') = 'N'
--                 AND             Nvl(t150689.merge_flag , 'N') = 'N' 
-- ORDER BY 1            

SELECT DISTINCT
ptcl.PTCL_NUM STUDY,
ptcl.ROW_ID PROTOCOL_ROW_ID,
ptcl.PTCL_STAT_CD STUDY_STATUS,
con.FST_NAME FIRST_NAME,
con.LAST_NAME LAST_NAME,
st.ROLE_CD AS ROLE,
con.email_addr EMAIL,
st.START_DT START_DATE,
CASE
  WHEN NOT st.END_DT IS NULL THEN
   CASE
    WHEN st.START_DT <= sysdate
     AND st.END_DT  >= sysdate THEN 'Y'
     ELSE 'N'
      END
 ELSE
  CASE
    WHEN st.START_DT <= sysdate THEN 'Y'
     ELSE 'N'
      END
END AS TEAM_MEMBER_ACTIVE,
st.END_DT END_DATE,
st.COMMENTS TEAM_MEMBER_COMMENT,
    'etl.user' AS ETL_BY,
    SYSDATE AS ETL_AT
FROM S_PT_POS_HST_LS st
LEFT JOIN S_POSTN psn on psn.ROW_ID = st.postn_id
LEFT JOIN S_CONTACT con on con.ROW_ID = psn.pr_emp_id
INNER JOIN (SELECT * FROM s_cl_ptcl_ls WHERE PAR_PTCL_ID IS NULL) ptcl ON ptcl.ROW_ID = st.CL_PTCL_ID 
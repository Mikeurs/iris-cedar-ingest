-- SELECT DISTINCT                
--                 T130182.study_name STUDY,
--                 T130182.region_name REGION_NAME,
--                 T130182.study_region_status_code STUDY_REGION_STATUS,
--                 T107602.fst_name FIRST_NAME,
--                 T107602.last_name LAST_NAME,
--                 T150903.team_member_role ROLE,
--                 T107602.email_addr EMAIL,
--                 T150903.effective_from_dt  as START_DATE,
--                 CASE
--                   WHEN NOT T150903.src_eff_to_dt IS NULL THEN
--                     CASE
--                       WHEN T150903.src_eff_from_dt <= sysdate
--                            AND T150903.src_eff_to_dt >= sysdate
--                     THEN 'Y'
--                       ELSE 'N'
--                     END
--                   ELSE
--                     CASE
--                       WHEN T150903.src_eff_from_dt <= sysdate
--                     THEN 'Y'
--                       ELSE 'N'
--                     END
--                 END AS TEAM_MEMBER_ACTIVE,
--                 T150903.team_member_comments TEAM_MEMBER_COMMENT,
--                 T150903.effective_to_dt  as END_DATE,
--     'etl.user' AS ETL_BY,
--     SYSDATE AS ETL_AT
-- FROM   CTMS_CDA.V_w_employee_d T107602 /* Dim_W_EMPLOYEE_D */,
--        CTMS_CDA.V_w_rxi_study_region_team_dhl T150903 /* Dim_W_RXI_STUDY_REGION_TEAM_DHL */
--        ,
--        CTMS_CDA.V_w_rxi_study_region_d T130182 /* Dim_W_RXI_STUDY_REGION_D */
-- WHERE  
--         T107602.row_wid = T150903.team_member_wid
--        AND T130182.row_wid = T150903.study_region_wid
--        AND Nvl(T107602.delete_flg, 'N') = 'N'
--        AND Nvl(T107602.merge_flag, 'N') = 'N'
--        AND Nvl(T130182.delete_flg, 'N') = 'N'
--        AND Nvl(T130182.merge_flag, 'N') = 'N'
--        AND Nvl(T150903.delete_flg, 'N') = 'N'
--        AND Nvl(T150903.merge_flag, 'N') = 'N' 
-- ORDER BY 1 ,2 

SELECT DISTINCT
rgn.PTCL_NUM STUDY,
rgn.REGION_CD REGION_NAME,
rgn.PTCL_STAT_CD STUDY_REGION_STATUS,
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
INNER JOIN (SELECT * FROM s_cl_ptcl_ls WHERE PAR_PTCL_ID IS NOT NULL) rgn ON rgn.ROW_ID = st.CL_PTCL_ID
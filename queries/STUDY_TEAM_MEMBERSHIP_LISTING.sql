SELECT DISTINCT 
                t5079.study_name  STUDY,
                t5079.integration_id         PROTOCOL_ROW_ID,
                t5079.study_status_code      STUDY_STATUS,
                t107602.fst_name          FIRST_NAME,
                t107602.last_name         LAST_NAME,
                t150689.team_member_role ROLE ,
                t107602.email_addr       EMAIL ,
                t150689.effective_from_dt as START_DATE,
                CASE
                                WHEN NOT t150689.src_eff_to_dt IS NULL THEN
                                                CASE
                                                                WHEN t150689.src_eff_from_dt <= sysdate
                                                                AND             t150689.src_eff_to_dt >= sysdate THEN 'Y'
                                                                ELSE 'N'
                                                END
                                ELSE
                                                CASE
                                                                WHEN t150689.src_eff_from_dt <= sysdate THEN 'Y'
                                                                ELSE 'N'
                                                END
                END                          AS TEAM_MEMBER_ACTIVE,
                t150689.effective_to_dt as END_DATE,
                t150689.team_member_comments TEAM_MEMBER_COMMENT,
    'etl.user' AS ETL_BY,
    SYSDATE AS ETL_AT
                           
FROM            CTMS_CDA.V_w_employee_d T107602,
                CTMS_CDA.V_w_rxi_study_team_dhl T150689,
                CTMS_CDA.V_w_rxi_study_d T5079
WHERE           

                t107602.row_wid = t150689.team_member_wid
                AND             t5079.row_wid = t150689.study_wid
                AND             Nvl(t5079.delete_flg , 'N') = 'N'
                AND             Nvl(t5079.merge_flag , 'N') = 'N'
                AND             Nvl(t107602.delete_flg , 'N') = 'N'
                AND             Nvl(t107602.merge_flag , 'N') = 'N'
                AND             Nvl(t150689.delete_flg , 'N') = 'N'
                AND             Nvl(t150689.merge_flag , 'N') = 'N' 
ORDER BY 1            
    
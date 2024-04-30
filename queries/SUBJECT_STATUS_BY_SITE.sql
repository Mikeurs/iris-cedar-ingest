SELECT DISTINCT T5105.study_name                   STUDY,
                T5105.study_status_code            STUDY_STATUS,
                T5105.region_name                  REGION_NAME,
                T5105.study_site_identification    STUDY_SITE_ID,
                T5141.study_subject_identification SUBJECT_ID,
                T6855.val                          CURRENT_SUBJECT_STATUS,
                T4866.subject_enrollment_dt       DATE_ENROLLED ,
                T4866.subject_screen_dt            DATE_SCREENED,
                T5141.FLEX_ATTRIB_1_CHAR            SUBJECT_COHORT,
    'etl.user' AS ETL_BY,
    SYSDATE AS ETL_AT
                
FROM   CTMS_CDA.V_w_rxi_subject_prtcptn_f T4866 /* Fact_W_RXI_SUBJECT_PRTCPTN_F */,
       CTMS_CDA.V_w_lov_d T6855 /* Dim_W_LOV_D_Subject_Participation_Status_Code */,
       CTMS_CDA.V_w_rxi_study_site_d T5105 /* Dim_W_RXI_STUDY_SITE_D */,
       CTMS_CDA.V_w_rxi_study_subject_d T5141 /* Dim_W_RXI_STUDY_SUBJECT_D */
WHERE  
       T4866.subject_status_code_wid = T6855.row_wid
       AND T4866.study_site_wid = T5105.row_wid
       AND T4866.study_subject_wid = T5141.row_wid
       AND T4866.delete_flg = 'N'
       AND T4866.merge_flag = 'N'
       AND T5141.delete_flg = 'N'
       AND T5141.merge_flag = 'N'
       AND Nvl(T5105.delete_flg, 'N') = 'N'
       AND Nvl(T5105.merge_flag, 'N') = 'N'
       
       
ORDER BY 4
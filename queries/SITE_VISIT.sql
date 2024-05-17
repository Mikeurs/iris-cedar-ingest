SELECT DISTINCT 
                0 AS S_0,
                t139753.assgined_to                   ASSGINED_TO,
                t139753.confirmation_letter_sent_dt  CONFIRMATION_LETTER_SENT_DATE ,
                t139753.days_on_site                 DAYS_ON_SITE ,
                t139753.first_submission_dt           FIRST_SUBMISSION_DATE,
                t139753.followup_letter_sent_dt       FOLLOW_UP_LETTER_SENT_DATE,
                t139753.rejection_counter             REJECTION_COUNTER,
                t139753.site_visit_approver          SITE_VISIT_APPROVER ,
                t139753.site_visit_cmplt_dt          SITE_VISIT_COMPLETED_DATE ,
                t139753.site_visit_name              SITE_VISIT_NAME ,
                t139703.site_visit_report_aprvd_dt    SITE_VISIT_REPORT_APPROVED_DATE,
                t139703.site_visit_report_cmplt_dt    SITE_VISIT_REPORT_COMPLETED_DATE,
                t139703.site_visit_report_revwd_dt   SITE_VISIT_REPORT_REVIEWED_DATE ,
                t139753.site_visit_report_status_code SITE_VISIT_REPORT_STATUS,
                t139753.site_visit_reviewer           SITE_VISIT_REVIEWER,
                t139753.site_visit_start_dt           SITE_VISIT_START_DATE,
                t139753.site_visit_status_code       SITE_VISIT_STATUS ,
                t139753.site_visit_type_code          SITE_VISIT_TYPE,
                t5105.flex_attrib_1_char              EDC_SITE_NO,
                t5105.study_site_principal_inv_name  PRINCIPAL_INVESTIGATOR ,
                t5105.region_name                    REGION_NAME ,
                t5105.site_name                       SITE_NAME,
                t5105.study_name                     STUDY ,
                t5105.study_site_identification       STUDY_SITE_ID__,
                T139753.CREATE_BY as CREATE_BY,
                'etl.user' AS ETL_BY,
                SYSDATE AS ETL_AT
FROM            CTMS_CDA.V_w_rxi_site_visit_d T139753,
                CTMS_CDA.V_w_rxi_study_site_d T5105,
                CTMS_CDA.V_w_hs_study_site_access_sec T124889,
                CTMS_CDA.V_w_rxi_site_visit_f T139703
WHERE           
                                t124889.study_site_wid = t139703.study_site_wid
                AND             t5105.row_wid = t124889.study_site_wid
                AND             t5105.row_wid = t139703.study_site_wid
                AND             t139703.site_visit_wid = t139753.row_wid
                AND             t139753.delete_flg = 'N'
                AND             Nvl(t5105.delete_flg , 'N') = 'N'
                AND             Nvl(t5105.merge_flag , 'N') = 'N'
                AND             Nvl(t124889.application_user_wid , 0) = 0
                AND             Nvl(t139703.delete_flg , 'N') = 'N' 
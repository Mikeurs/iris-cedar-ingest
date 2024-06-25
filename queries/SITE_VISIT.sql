SELECT DISTINCT 		 
    0 AS S_0,
	T139753.assgined_to                   AS ASSGINED_TO,
	T139753.confirmation_letter_sent_dt   AS CONFIRMATION_LETTER_SENT_DATE,
	T139753.days_on_site                  AS DAYS_ON_SITE,
	T139753.first_submission_dt           AS FIRST_SUBMISSION_DATE,
	T139753.followup_letter_sent_dt       AS FOLLOW_UP_LETTER_SENT_DATE,
	T139753.rejection_counter             AS REJECTION_COUNTER,
	T139753.site_visit_approver           AS SITE_VISIT_APPROVER,
	T139753.site_visit_cmplt_dt           AS SITE_VISIT_COMPLETED_DATE,
	T139753.site_visit_name               AS SITE_VISIT_NAME,
	T139703.site_visit_report_aprvd_dt    AS SITE_VISIT_REPORT_APPROVED_DATE,
	T139703.site_visit_report_cmplt_dt    AS SITE_VISIT_REPORT_COMPLETED_DATE,
	T139703.site_visit_report_revwd_dt    AS SITE_VISIT_REPORT_REVIEWED_DATE,
	T139753.site_visit_report_status_code AS SITE_VISIT_REPORT_STATUS,
	T139753.site_visit_reviewer           AS SITE_VISIT_REVIEWER,
	T139753.site_visit_start_dt           AS SITE_VISIT_START_DATE,
	T139753.site_visit_status_code        AS SITE_VISIT_STATUS,
	T139753.site_visit_type_code          AS SITE_VISIT_TYPE,
	T5105.flex_attrib_1_char              AS EDC_SITE_NO,
	T5105.study_site_principal_inv_name   AS PRINCIPAL_INVESTIGATOR,
	T5105.region_name                     AS REGION_NAME,
	T5105.site_name                       AS SITE_NAME,
	T139753.study_name                      AS STUDY,
	T139753.study_site_identification       AS STUDY_SITE_ID__,
	T139753.create_by                     AS CREATE_BY,
	'etl.user' AS ETL_BY,
	SYSDATE AS ETL_AT
FROM   ( ( CTMS_CDA.V_w_rxi_site_visit_d T139753 /* Dim_W_RXI_SITE_VISIT_D */
               left outer join CTMS_CDA.V_wc_rxi_site_visit_attendee_f T223420
               /* Fact_WC_RXI_SITE_VISIT_ATTENDEE_F */
                            ON T139753.row_wid = T223420.site_visit_wid)
            -- left outer join CTMS_CDA.V_wc_site_visit_attachment_f T223670
             /* Fact_WC_SITE_VISIT_ATTACHMENT_F */
                         -- ON T139753.row_wid = T223670.site_visit_wid
                         )
           left outer join ( ( CTMS_CDA.V_w_rxi_study_site_d T5105
                             /* Dim_W_RXI_STUDY_SITE_D */
                               inner join CTMS_CDA.V_w_hs_study_site_access_sec
                                          T124889
                               /* Dim_W_HS_STUDY_SITE_ACCESS_SEC */
                                       ON T5105.row_wid =
                             T124889.study_site_wid)
                             inner join CTMS_CDA.V_w_rxi_site_visit_f T139703
                             /* Fact_W_RXI_SITE_VISIT_F */
                                     ON T5105.row_wid =
                                        T139703.study_site_wid
                                        AND T124889.study_site_wid =
           T139703.study_site_wid)
                        ON T5105.row_wid = T223420.study_site_wid
                           --AND T5105.row_wid = T223670.study_site_wid
                           AND T139703.site_visit_wid = T139753.row_wid
WHERE  ( T139753.delete_flg = 'N'
          AND Nvl(T5105.delete_flg, 'N') = 'N'
          AND Nvl(T5105.merge_flag, 'N') = 'N'
          AND Nvl(T124889.application_user_wid, 0) = 0
          AND Nvl(T139703.delete_flg, 'N') = 'N' )

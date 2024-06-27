SELECT 
       0 as S_0,
       T5105.integration_id                        PROTOCOL_SITE_ROW_ID_,
       T5105.study_site_identification                STUDY_SITE_ID__,
       T5105.num_subj_enrl                         "_ENROLLED",
       T5105.num_subj_scrn                         "_SCREENED",
       T5105.study_site_city                       CITY,
       T5105.study_site_country                    COUNTRY,
       T5105.flex_attrib_1_char                   EDC_SITE_NO,
       T5105.study_site_zipcode                    POSTAL_CODE,
       T5105.study_site_principal_inv_name         PRINCIPAL_INVESTIGATOR,
       T5105.region_name                           REGION_NAME,
       T5105.site_name                             SITE_NAME,
       T5105.study_site_state                      STATE,
       T5105.street_address                        STREET_ADDRESS,
       T5105.study_status_code                     STUDY_STATUS,
       T5105.study_name                            STUDY,
       T5105.study_site_status_code                STUDY_SITE_STATUS,
       T4309.first_subject_enrollment_dt           "_1ST_SUBJECT_ENROLLED_DATE",
       T5105.study_site_initiation_dt              SITE_INITIATED_DATE,
       T5105.study_site_termination_dt             SITE_TERMINATED_DATE,
       Sum(T105531.planned_subject_enrollment_cnt) AS "__SUBJECTS_PLANNED_FOR_STUDY_SITE",
       Min(T4309.first_subject_screened_dt)  AS "_1ST_SUBJECT_SCREENED_DATE",
       Max(T4309.ls_enrld_dt)                AS "_LAST_SUBJECT_ENROLLED_DATE_",
       Max(T4309.latest_subject_enrolled_dt) AS LATEST_SUBJECT_ENROLLED_DATE,
       Max(T4309.latest_subject_screened_dt) AS LATEST_SUBJECT_SCREENED_DATE,
    'etl.user' AS ETL_BY,
    SYSDATE AS ETL_AT
from 
     CTMS_CDA.V_W_RXI_SITE_ENRLMNT_PLN_F T105531 /* Fact_W_RXI_SITE_ENRLMNT_PLN_F */ ,
     CTMS_CDA.V_W_HS_STUDY_SITE_ACCESS_SEC T124889 /* Dim_W_HS_STUDY_SITE_ACCESS_SEC */ ,
     CTMS_CDA.V_W_RXI_STUDY_SITE_D T5105 /* Dim_W_RXI_STUDY_SITE_D */ ,
     CTMS_CDA.V_W_RXI_SUBJECT_PRTCPTN_A T4309 /* Fact_Agg_W_RXI_SUBJECT_PRTCPTN_A */ 
where  ( T5105.STUDY_SITE_PRINCIPAL_INV_NAME not in ('No data available') 
		and T5105.SITE_NAME not in ('No data available') 
		and T4309.STUDY_SITE_WID = T5105.ROW_WID 
		and T4309.STUDY_SITE_WID = T124889.STUDY_SITE_WID 
		and T5105.ROW_WID = T105531.STUDY_SITE_WID 
		and T5105.ROW_WID = T124889.STUDY_SITE_WID 
		and T105531.STUDY_SITE_WID = T124889.STUDY_SITE_WID 
		and T105531.DELETE_FLG = 'N' 
		and T105531.MERGE_FLAG = 'N' 
		and T124889.APPLICATION_USER_WID = 0 
		and nvl(T5105.DELETE_FLG , 'N') = 'N' 
		and nvl(T5105.MERGE_FLAG , 'N') = 'N' 
		and nvl(T124889.APPLICATION_USER_WID , 0) = 0 )
GROUP  BY T4309.first_subject_enrollment_dt,
          T5105.integration_id,
          T5105.row_wid,
          T5105.study_site_identification,
          T5105.study_site_principal_inv_name,
          T5105.study_identification,
          T5105.site_name,
          T5105.study_site_city,
          T5105.study_site_country,
          T5105.study_site_state,
          T5105.study_name,
          T5105.study_site_zipcode,
          T5105.study_site_status_code,
          T5105.study_status_code,
          T5105.study_site_termination_dt,
          T5105.study_site_initiation_dt,
          T5105.street_address,
          T5105.flex_attrib_1_char,
          T5105.region_name,
          T5105.num_subj_enrl,
          T5105.num_subj_scrn 
ORDER BY 1
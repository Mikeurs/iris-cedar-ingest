SELECT DISTINCT 
                t5105.study_name                STUDY,
                t5105.region_name               REGION_NAME,
                t5105.study_site_identification STUDY_SITE_ID__,
                t5105.site_name                 SITE_NAME,
                t5105.study_site_status_code STUDY_SITE_STATUS,
                t131205.fst_name                FIRST_NAME,
                t131205.last_name              LAST_NAME ,
                t131205.email_address          EMAIL_ADDRESS ,
                t130209.study_site_contact_role TYPE,
                t131205.st_address1            STREET_ADDRESS ,
                t131205.city_name               CITY,
                t131205.state_name              STATE,
                t131205.country_name            COUNTRY,
                t131205.postal_code             POSTAL_CODE,
                t130209.aux1_changed_on_dt      STARTDATE,
                t130209.aux2_changed_on_dt      ENDDATE,
    'etl.user' AS ETL_BY,
    SYSDATE AS ETL_AT
                
FROM            CTMS_CDA.V_w_rxi_study_site_d T5105,
                CTMS_CDA.V_w_rxi_study_site_con_dhl T130209,
                CTMS_CDA.V_w_party_per_d T131205
WHERE           
	   T5105.row_wid = T130209.study_site_wid
       AND T130209.study_site_contact_wid = T131205.row_wid
       AND T130209.delete_flg = 'N'
       AND T130209.merge_flag = 'N'
       AND T131205.delete_flg = 'N'
       AND T131205.merge_flag = 'N'
       AND Nvl(T5105.delete_flg, 'N') = 'N'
       AND Nvl(T5105.merge_flag, 'N') = 'N'

ORDER BY 1,2,3

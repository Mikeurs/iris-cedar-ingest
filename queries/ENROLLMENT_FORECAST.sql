 SELECT DISTINCT 
  PTCL.ptcl_num as STUDY,
  RGN.REGION_CD AS REGION,
  ver.row_id as FORECAST_ROWID,
  ver_x.attrib_03 as FORECAST_VERSION,
  ver_x.attrib_26 as VERSION_DATE,
  ver_x.attrib_07 as VERSION_STATUS,
  ver_x.attrib_47 as VERSION_COMMENTS,
  ver_d.TODO_CD AS TODO_CD,
  ver_dx.attrib_14 as FORECAST_SEQUENCE,
  TO_CHAR(TO_DATE(ver_dx.attrib_07,'MON-YYYY'),'YYYY-MM') as PERIOD,
  ver_d.x_hsgbu_edc_cohort as STUDY_PARAMETER_NAME,
  ver_dx.attrib_19 AS SCREENING_COUNT,
  ver_dx.attrib_20 as ENROLMENT_COUNT,
  ver_dx.attrib_18 as SITE_INITIATION_COUNT,
  'etl.user' AS etl_by,
  sysdate AS etl_at
FROM s_evt_act ver_d
LEFT JOIN s_evt_act_x ver_dx  ON ver_d.ROW_ID = ver_dx.PAR_ROW_ID
LEFT JOIN (SELECT * FROM s_evt_act WHERE TODO_CD = 'IRT Version' ) ver ON ver.ROW_ID = ver_d.PAR_EVT_ID
LEFT JOIN s_evt_act_x ver_x ON ver_d.PAR_EVT_ID = ver_x.PAR_ROW_ID
LEFT JOIN (SELECT * FROM s_cl_ptcl_ls WHERE PAR_PTCL_ID IS NOT NULL ) RGN ON RGN.ROW_ID = ver.CL_PTCL_ID
LEFT JOIN (SELECT * FROM s_cl_ptcl_ls WHERE PAR_PTCL_ID IS NULL ) PTCL ON PTCL.ROW_ID = RGN.PAR_PTCL_ID    
WHERE ver_d.TODO_CD IN ('IRT Forecast','IRT Site Activation')
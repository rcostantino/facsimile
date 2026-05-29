CLASS /eacm/facjob DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_apj_rt_run.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS /eacm/facjob IMPLEMENTATION.

  METHOD if_apj_rt_run~execute.
    "Come se impostassi un lock sul record
    UPDATE /eacm/zprim
    SET file_name = 'xxGENxx'
    WHERE file_name = @space.

    SELECT FROM /eacm/zprim
    FIELDS bukrs, gjahr, zidfs
    WHERE file_name = 'xxGENxx'
    INTO TABLE  @DATA(lt_zprim).

    LOOP AT lt_zprim INTO DATA(ls_zprim).
      TRY.
          /eacm/cl_zprim_form=>generate_and_store(
            iv_bukrs = ls_zprim-bukrs
            iv_gjahr = ls_zprim-gjahr
            iv_zidfs = ls_zprim-zidfs
          ).
        CATCH cx_fp_fdp_error cx_fp_form_reader cx_fp_ads_util.
          "handle exception
          CONTINUE.
      ENDTRY.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.

@ObjectModel.query.implementedBy: 'ABAP:/EACM/CL_PRIM_I_RUN'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS_C Generazione facsimile - ZPRIM'
@Metadata.allowExtensions: true
define root view entity /EACM/PRIM_C_RUN
  provider contract transactional_query
  as projection on /EACM/PRIM_I_RUN
{
  key RunUuid,
      RunStatus,
      CreatedBy,
      Vkorg,
      Vtweg,
      Zclpr,
      Bukrs,
      Gjahr,
      Zidfs,
      Lifnr,
      Zcdaz,
      Zamcf,
      Bldat,
      Waerk,
      @Semantics.amount.currencyCode : 'Waerk'
      Zimprv,
      @Semantics.amount.currencyCode : 'Waerk'
      Zimena,
      @Semantics.amount.currencyCode : 'Waerk'
      Zibcef,
      @Semantics.amount.currencyCode : 'Waerk'
      Zimprac,
      Qproz,
      Zimrac,
      @Semantics.amount.currencyCode : 'Waerk'
      Qsatz,
      Zimiva,
      @Semantics.amount.currencyCode : 'Waerk'
      Ztotfs,
      /* Associations */
      _Enasarco  : redirected to composition child /EACM/PRFAC_C_RUN,
      _IVA       : redirected to composition child /EACM/FACIVA_C_RUN,
      _Positions : redirected to composition child /EACM/FACPOS_C_RUN
}

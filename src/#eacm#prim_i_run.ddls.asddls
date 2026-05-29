@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Generazione facsimile - ZPRIM'
@Metadata.ignorePropagatedAnnotations: true
define root view entity /EACM/PRIM_I_RUN
  as select from /eacm/prim_run
  composition [0..*] of /EACM/FACPOS_I_RUN as _Positions
  composition [0..*] of /EACM/PRFAC_I_RUN  as _Enasarco
  composition [0..*] of /EACM/FACIVA_I_RUN as _IVA
{
  key run_uuid        as RunUuid,
      run_status      as RunStatus,
      created_by      as CreatedBy,
      vkorg           as Vkorg,
      vtweg           as Vtweg,
      zclpr           as Zclpr,
      bukrs           as Bukrs,
      gjahr           as Gjahr,
      zidfs           as Zidfs,
      lifnr           as Lifnr,
      zcdaz           as Zcdaz,
      zamcf           as Zamcf,
      bldat           as Bldat,
      waerk           as Waerk,
      @Semantics.amount.currencyCode : 'Waerk'
      zimprv          as Zimprv,
      @Semantics.amount.currencyCode : 'Waerk'
      zimena          as Zimena,
      @Semantics.amount.currencyCode : 'Waerk'
      zibcef          as Zibcef,
      @Semantics.amount.currencyCode : 'Waerk'
      zimprac         as Zimprac,
      qproz           as Qproz,
      @Semantics.amount.currencyCode : 'Waerk'
      zimrac          as Zimrac,
      qsatz           as Qsatz,
      @Semantics.amount.currencyCode : 'Waerk'
      zimiva          as Zimiva,
      @Semantics.amount.currencyCode : 'Waerk'
      ztotfs - zimrac as Ztotfs,
      _Positions,
      _Enasarco,
      _IVA
}

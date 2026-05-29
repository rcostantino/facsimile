@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS_I Generazione facsimile - FACIVA'
@Metadata.ignorePropagatedAnnotations: true
define view entity /EACM/FACIVA_I_RUN as select from /eacm/faciva_run
association to parent /EACM/PRIM_I_RUN as _Root on $projection.RunUuid = _Root.RunUuid
{
    key run_uuid as RunUuid,
    key bukrs as Bukrs,
    key gjahr as Gjahr,
    key mwskz as Mwskz,
    key kalsm as Kalsm,
    zidfs as Zidfs,
    percentuale as Percentuale,
    @Semantics.amount.currencyCode : 'Waerk'
    imponibile as Imponibile,
    @Semantics.amount.currencyCode : 'Waerk'
    imposta as Imposta,
    @Semantics.amount.currencyCode : 'Waerk'
    imponibile_vs as ImponibileVs,
    waerk as Waerk,
    _Root
}

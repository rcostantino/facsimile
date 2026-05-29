@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Visualizzazione Facsimili'
@Metadata.ignorePropagatedAnnotations: true
define view entity /EACM/I_FACIVA_VIEW as select from /eacm/faciva
association to parent /EACM/I_ZPRIM_VIEW as _Root 
on $projection.Bukrs = _Root.Bukrs
and $projection.gjahr = _Root.gjahr
and $projection.zidfs = _Root.zidfs
{
    key bukrs as Bukrs,
    key gjahr as Gjahr,
    key zidfs as Zidfs,
    key mwskz as Mwskz,
    key kalsm as Kalsm,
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

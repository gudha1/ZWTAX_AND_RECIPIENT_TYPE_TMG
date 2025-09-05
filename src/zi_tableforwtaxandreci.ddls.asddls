@EndUserText.label: 'Table For Wtax And Recipient Type'
@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
define view entity ZI_TableForWtaxAndReci
  as select from ZWT_AN_RE_TY_TAB
  association to parent ZI_TableForWtaxAndReci_S as _TableForWtaxAndRAll on $projection.SingletonID = _TableForWtaxAndRAll.SingletonID
{
  key WITHHOLDING_TAX_TYPE as WithholdingTaxType,
  key RECIPIENT_TYPE as RecipientType,
  TEXT as Text_000,
  @Semantics.user.createdBy: true
  LOCALCREATEDBY as Localcreatedby,
  @Semantics.systemDateTime.createdAt: true
  LOCALCREATEDAT as Localcreatedat,
  @Semantics.user.localInstanceLastChangedBy: true
  @Consumption.hidden: true
  LOCALLASTCHANGEDBY as Locallastchangedby,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  @Consumption.hidden: true
  LOCALLASTCHANGEDAT as Locallastchangedat,
  @Semantics.systemDateTime.lastChangedAt: true
  LASTCHANGEDAT as Lastchangedat,
  @Consumption.hidden: true
  1 as SingletonID,
  _TableForWtaxAndRAll
  
}

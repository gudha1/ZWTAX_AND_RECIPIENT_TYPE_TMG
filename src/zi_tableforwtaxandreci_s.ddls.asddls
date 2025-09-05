@EndUserText.label: 'Table For Wtax And Recipient Type Single'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@ObjectModel.semanticKey: [ 'SingletonID' ]
@UI: {
  headerInfo: {
    typeName: 'TableForWtaxAndRAll'
  }
}
define root view entity ZI_TableForWtaxAndReci_S
  as select from I_Language
    left outer join ZWT_AN_RE_TY_TAB on 0 = 0
  association [0..*] to I_ABAPTransportRequestText as _ABAPTransportRequestText on $projection.TransportRequestID = _ABAPTransportRequestText.TransportRequestID
  composition [0..*] of ZI_TableForWtaxAndReci as _TableForWtaxAndReci
{
  @UI.facet: [ {
    id: 'ZI_TableForWtaxAndReci', 
    purpose: #STANDARD, 
    type: #LINEITEM_REFERENCE, 
    label: 'Table For Wtax And Recipient Type', 
    position: 1 , 
    targetElement: '_TableForWtaxAndReci'
  } ]
  @UI.lineItem: [ {
    position: 1 
  } ]
  key 1 as SingletonID,
  _TableForWtaxAndReci,
  @UI.hidden: true
  max( ZWT_AN_RE_TY_TAB.LASTCHANGEDAT ) as LastChangedAtMax,
  @ObjectModel.text.association: '_ABAPTransportRequestText'
  @UI.identification: [ {
    position: 2 , 
    type: #WITH_INTENT_BASED_NAVIGATION, 
    semanticObjectAction: 'manage'
  } ]
  @Consumption.semanticObject: 'CustomizingTransport'
  cast( '' as SXCO_TRANSPORT) as TransportRequestID,
  _ABAPTransportRequestText
  
}
where I_Language.Language = $session.system_language

@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Travel Booking projection layer'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZKJ_PRJ_TRV_BOOKING as projection on ZKJ_C_BOOKING
{
    
key TravelId,
key BookingId,
BookingDate,
@Consumption.valueHelpDefinition: [{ entity.name: '/DMO/I_Customer',
entity.element: 'CustomerID' }] 
CustomerId,
@Consumption.valueHelpDefinition: [{ entity.name: '/DMO/I_Carrier',
entity.element: 'AirlineID' }] 
CarrierId,
@Consumption.valueHelpDefinition: [{ entity.name: '/DMO/I_Connection',
entity.element: 'ConnectionID', 
additionalBinding: [
{ 
  localElement: 'CarrierId',
  element     : 'AirlineID'
 }
 
 ] 
 
 }] 
ConnectionId,
FlightDate,
@Semantics.amount.currencyCode: 'CurrencyCode'
FlightPrice,
CurrencyCode,
@Consumption.valueHelpDefinition: [{ entity.name: '/DMO/I_Overall_Status_VH',
entity.element: 'OverallStatus' }] 
BookingStatus,
@Semantics.systemDateTime.lastChangedAt: true
LastChangedAt,
/* Associations */
_BookingStatus,
_BookingSupplm: redirected to composition child ZKJ_PRJ_TRV_BOOKING_SUPPL,
_carr,
_con,
_cust,
_travel: redirected to parent ZKJ_PRJ_TRAVEL_EMP
    
}

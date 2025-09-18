@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking - Child Entity'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZKJ_C_BOOKING as select from /dmo/booking_m
composition[0..*] of ZKJ_C_BOOKING_SUPPLM as _BookingSupplm
association to parent ZKJ_R_TRAVEL as _travel on $projection.TravelId = _travel.TravelId
association[1..1] to /DMO/I_Customer as _cust on $projection.CustomerId = _cust.CustomerID
association[1..1] to /DMO/I_Carrier as _carr on $projection.CarrierId = _carr.AirlineID
association[1..1] to /DMO/I_Connection as _con on $projection.ConnectionId = _con.ConnectionID and $projection.CarrierId = _con.AirlineID
association[1..1] to /DMO/I_Booking_Status_VH as _BookingStatus on $projection.BookingStatus = _BookingStatus.BookingStatus
{

key travel_id as TravelId,
key booking_id as BookingId,
booking_date as BookingDate,
customer_id as CustomerId,
carrier_id as CarrierId,
connection_id as ConnectionId,
flight_date as FlightDate,
@Semantics.amount.currencyCode: 'CurrencyCode'
flight_price as FlightPrice,
currency_code as CurrencyCode,
booking_status as BookingStatus,
-- For Future Etag Purpose
@Semantics.systemDateTime.lastChangedAt: true
last_changed_at as LastChangedAt,   
/*Expose Association*/
_cust,
_carr,
_con,
_BookingStatus,
_travel,
_BookingSupplm

}

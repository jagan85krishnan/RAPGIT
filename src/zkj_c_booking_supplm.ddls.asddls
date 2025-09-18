@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking Supplement Child view for composition tree'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZKJ_C_BOOKING_SUPPLM as select from /dmo/booksuppl_m
association to parent ZKJ_C_BOOKING as _booking on $projection.BookingId = _booking.BookingId and $projection.TravelId = _booking.TravelId
association[1..1] to ZKJ_R_TRAVEL as _Travel on $projection.TravelId = _Travel.TravelId
association[1..1] to /DMO/I_Supplement as _prod on $projection.SupplementId = _prod.SupplementID
association[1..*] to /DMO/I_SupplementText as _SuppText on $projection.SupplementId = _SuppText.SupplementID
{

key travel_id as TravelId,
key booking_id as BookingId,
key booking_supplement_id as BookingSupplementId,
supplement_id as SupplementId,
@Semantics.amount.currencyCode: 'CurrencyCode'
price as Price,
currency_code as CurrencyCode,
@Semantics.systemDateTime.lastChangedAt: true
last_changed_at as LastChangedAt,
/*Expose Association*/
_Travel,
_prod,
_SuppText,
_booking

}

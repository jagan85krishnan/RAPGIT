@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Travel Booking Supplement Projection'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZKJ_PRJ_TRV_BOOKING_SUPPL as projection on ZKJ_C_BOOKING_SUPPLM
{
    key TravelId,
    key BookingId,
    key BookingSupplementId,
    SupplementId,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    Price,
    CurrencyCode,
    @Semantics.systemDateTime.lastChangedAt: true
    LastChangedAt,
    /* Associations */
    _booking: redirected to parent ZKJ_PRJ_TRV_BOOKING,
    _prod,
    _SuppText,
    _Travel: redirected to ZKJ_PRJ_TRAVEL_EMP
}

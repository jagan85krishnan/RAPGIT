@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Travel Root of by RAP BO'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZKJ_R_TRAVEL as select from /dmo/travel_m
--Composition child for travel is booking
composition[0..*] of ZKJ_C_BOOKING as _booking 
-- Lets do association for secondary information to get for F4,description etc..
-- If we see here we can clearly see, agency_id, customer_id, we can use this and get
-- secondary information from different tables using 'Association'[Its a loose coupling data]
-- association[1..1] --> every travel request containing flights booked, must have a status
association[1] to /DMO/I_Agency as _Agency on $projection.AgencyId = _Agency.AgencyID
association[1] to /DMO/I_Customer as _Customer on $projection.CustomerId = _Customer.CustomerID
association[1] to I_Currency as _Currency on $projection.CurrencyCode = _Currency.Currency
association[1..1] to /DMO/I_Overall_Status_VH as _OverallStatus on $projection.OverallStatus = _OverallStatus.OverallStatus
{

key travel_id as TravelId,
agency_id as AgencyId,
customer_id as CustomerId,
begin_date as BeginDate,
end_date as EndDate,
@Semantics.amount.currencyCode: 'CurrencyCode'
booking_fee as BookingFee,
@Semantics.amount.currencyCode: 'CurrencyCode'
total_price as TotalPrice,
currency_code as CurrencyCode,
description as Description,
overall_status as OverallStatus,

/*Lets use Annotation to auto fill created on created by
changed on changed by, here LastChangedAt is used as timestamp for ETag and Odata*/

@Semantics.user.createdBy: true
created_by as CreatedBy,
@Semantics.systemDateTime.createdAt: true
created_at as CreatedAt,

@Semantics.user.lastChangedBy: true
last_changed_by as LastChangedBy,
@Semantics.systemDateTime.lastChangedAt: true
last_changed_at as LastChangedAt,

case overall_status 
when 'O' then 'Open'
when 'A' then 'Approved'
when 'R' then 'Rejected'
when 'X' then 'Cancelled' end as StatusText,

case overall_status
when 'O' then 2
when 'A' then 3
when 'R' then 1
when 'X' then 1 end as Criticality,

/*Expose Association*/
_booking,
_Agency,
_Customer,
_Currency,
_OverallStatus


}

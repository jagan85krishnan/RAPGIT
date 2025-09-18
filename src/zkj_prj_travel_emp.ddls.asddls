@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Employee or Processor Travel projection layer'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZKJ_PRJ_TRAVEL_EMP as projection on ZKJ_R_TRAVEL
{
    @ObjectModel.text.element: [ 'Description' ]
    key TravelId,
    @ObjectModel.text.element: [ 'AgencyName' ]
    @Consumption.valueHelpDefinition: [{ entity.name: '/DMO/I_Agency',
    entity.element: 'AgencyID' }]
    AgencyId,
    @Semantics.text: true
    _Agency.Name as AgencyName,
    @ObjectModel.text.element: [ 'CustomerNam' ]
    @Consumption.valueHelpDefinition: [{ entity.name: '/DMO/I_Customer',
    entity.element: 'CustomerID' }]    
    CustomerId,
    _Customer.LastName as CustomerName,
    @Semantics.text: true
    _Customer.FirstName as CustomerNam,
    BeginDate,
    EndDate,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    BookingFee,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    TotalPrice,
    CurrencyCode,
    @Semantics.text: true
    Description,
    @ObjectModel.text.element: [ 'Statustext' ]
    @Consumption.valueHelpDefinition: [{ entity.name: '/DMO/I_Overall_Status_VH',
    entity.element: 'OverallStatus' }]    
    OverallStatus,
    @Semantics.user.createdBy: true
    CreatedBy,
    @Semantics.systemDateTime.createdAt: true
    CreatedAt,
    
    @Semantics.user.lastChangedBy: true
    LastChangedBy,
    @Semantics.systemDateTime.lastChangedAt: true
    LastChangedAt,
    @Semantics.text: true
    StatusText,
    Criticality,
    /* Associations */
    _Agency,
    _booking: redirected to composition child ZKJ_PRJ_TRV_BOOKING,
    _Currency,
    _Customer,
    _OverallStatus
    
}

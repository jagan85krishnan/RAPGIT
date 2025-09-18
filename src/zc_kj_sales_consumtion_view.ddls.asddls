@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Analytics Consumtion View'
@Metadata.ignorePropagatedAnnotations: false
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}

define view entity ZC_KJ_SALES_CONSUMTION_VIEW as select from ZI_KJ_SALES_CUBE
{
key _bp.Country,
key Buyer,
@Semantics.amount.currencyCode: 'currency'
sum(amount) as amount,
currency,
@Semantics.quantity.unitOfMeasure: 'UnitOfMeasure'
sum(Quantity) as Quantity,
UnitOfMeasure
} group by _bp.Country, Buyer, currency, UnitOfMeasure

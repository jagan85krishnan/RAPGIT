@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Composite cube view'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@Analytics.dataCategory: #CUBE
define view entity ZI_KJ_SALES_CUBE as select from ZI_KJ_SALES 
association[1..1] to ZI_KJ_BP_MAS as _bp on $projection.Buyer = _bp.BpId
association[1..1] to ZI_KJ_Product_MAS as _Prod on $projection.Product = _Prod.ProductId
{
    key ZI_KJ_SALES.OrderId,
    key ZI_KJ_SALES._item.item_id as ItemId,    
    ZI_KJ_SALES.OrderNo,
    ZI_KJ_SALES.Buyer,
    ZI_KJ_SALES.CreatedBy,
    ZI_KJ_SALES.CreatedOn,
    /* Associations */
    ZI_KJ_SALES._item.product as Product,
    @DefaultAggregation: #SUM
    @Semantics.amount.currencyCode: 'currency'
    ZI_KJ_SALES._item.amount as amount,
    ZI_KJ_SALES._item.currency as currency,
    @DefaultAggregation: #SUM    
    @Semantics.quantity.unitOfMeasure: 'UnitOfMeasure'
    ZI_KJ_SALES._item.qty as Quantity,
    ZI_KJ_SALES._item.uom as UnitOfMeasure,
    _Prod,
    _bp
    
}

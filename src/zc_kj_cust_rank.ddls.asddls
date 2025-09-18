@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Customer Ranking'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZC_KJ_CUST_RANK as select from ZKJ_RANK_CUST_TF as tf
inner join zkj_bp_mas as bp on tf.company_name = bp.company_name
inner join zkj_region_mas as regio on bp.region = regio.region
{
    key tf.company_name,
    @Semantics.amount.currencyCode: 'currency_code' 
    tf.total_sales,
    tf.currency_code,
    tf.customer_rank,
    regio.regionname
    
}

@EndUserText.label: 'Ranking Customer Table Function'
@ClientHandling:{
  type: #CLIENT_DEPENDENT,
  clientSafe: true,
  algorithm: #SESSION_VARIABLE
}
define table function ZKJ_RANK_CUST_TF
//with parameters 
//@Environment.systemField: #CLIENT
//p_client : abap.clnt 
returns {
  client          : abap.clnt;
  company_name    : abap.char(256);
  total_sales     : abap.curr(15,2); 
  currency_code   : abap.cuky(5);
  customer_rank   : abap.int4;
  
}
implemented by method zcl_kj_amdp=>get_total_sales;
CLASS zcl_kj_amdp DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_amdp_marker_hdb .
    INTERFACES if_oo_adt_classrun .

    class-methods add_numbers amdp options cds session client DEPENDENT
                              importing VALUE(a) type i
                                        value(b) type i
                              exporting value(c) type i.

    class-methods get_cust_id amdp options cds session client DEPENDENT
                              importing value(bp_id) type zjk_dte_id
                              EXPORTING value(e_bp_id) type zjk_dte_id.

*&-- Product price / MRP price (based on the input tax) --> if the price of the product is more than 15000,
*&-- then we are going to provide additional 10% discount
*&-- We will input tax, based on this we need to calculate price of all the products
    class-methods get_product_mrp amdp options cds session client DEPENDENT
                                  importing value(i_tax) type i
                                  EXPORTING value(otab) type zkj_tt_prod_out.

*&-- Rank customer based on total sales
    class-methods get_total_sales for table function ZKJ_RANK_CUST_TF .

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_KJ_AMDP IMPLEMENTATION.


  METHOD add_numbers by DATABASE PROCEDURE FOR HDB LANGUAGE SQLSCRIPT OPTIONS READ-ONLY .

  DECLARE x integer;
  DECLARE y integer;

  x := a;
  y := b;

  c := :x + :y;

  ENDMETHOD.


  METHOD get_cust_id by DATABASE procedure FOR HDB LANGUAGE SQLSCRIPT OPTIONS READ-ONLY
                     using ZKJ_BP_MAS.

*&-- Select Single doesnt work in HANA Cloud, just check
   select company_name into e_bp_id from ZKJ_BP_MAS where bp_id = :bp_id;

  ENDMETHOD.


  METHOD get_product_mrp by DATABASE procedure FOR HDB LANGUAGE SQLSCRIPT OPTIONS READ-ONLY
                     using ZKJ_PRODUCT_MAS.

  declare lv_count integer;
  declare i integer;
  declare lv_mrp bigint;
  declare lv_dis_prc integer;

  lt_prod = select * from zkj_product_mas;

  lv_count := record_count( :lt_prod );

  for i in 1..lv_count do
  lv_dis_prc := :lt_prod.price[i] * ( 100 - :lt_prod.discount[i] ) / 100;
*&-- Maximum Retail Price( MRP )
  lv_mrp := :lv_dis_prc * ( 100 + :i_tax ) / 100;

  if lv_mrp > 15000 then
*&-- Providing 10% additional discount
   lv_mrp := :lv_mrp * 0.90;
  end if;

*&-- Append data to our internal table
:otab.insert( ( :lt_prod.name[i],
               :lt_prod.category[i],
               :lt_prod.price[i],
               :lt_prod.currency[i],
               :lt_prod.discount[i],
               :lv_dis_prc,
               :lv_mrp ),i );
  end for;

  ENDMETHOD.


  METHOD get_total_sales by DATABASE function FOR HDB LANGUAGE SQLSCRIPT OPTIONS READ-ONLY
                         using zkj_bp_mas zkj_so_hdr zkj_so_itm.

  return select bp.client,
                bp.company_name,
             sum( itm.amount ) as total_sales,
                itm.currency as currency_code,
                rank( ) over ( order by sum( itm.amount ) desc ) as customer_rank
            from zkj_bp_mas as bp
         inner join zkj_so_hdr as hdr on bp.bp_id = hdr.buyer
         inner join zkj_so_itm as itm on hdr.order_id = itm.order_id
         group by bp.client, bp.company_name, itm.currency;  -- For restricting top 3 records

  ENDMETHOD.


  METHOD if_oo_adt_classrun~main.

*&-- Product MRP
zcl_kj_amdp=>get_product_mrp(
  EXPORTING
    i_tax = 18
  IMPORTING
    otab  = data(it_final)
).

  out->write(
    EXPORTING
      data   = it_final
  ).

*&-- Get single business partner company name by using ID
  zcl_kj_amdp=>get_cust_id(
    EXPORTING
      bp_id   = '6AB9A638E48F1FD09AD5C88A99CF1BBE'
    IMPORTING
      e_bp_id = data(lv_new)
  ).

  out->write(
    EXPORTING
      data   = |The result of AMDP is --> { lv_new }|
*      name   =
*    RECEIVING
*      output =
  ).

*&-- Adding Numbers
  zcl_kj_amdp=>add_numbers(
    EXPORTING
      a = 13
      b = 17
    IMPORTING
      c = data(lv_result)
  ).

  out->write(
    EXPORTING
      data   = |The result of AMDP is --> { lv_result }|
*      name   =
*    RECEIVING
*      output =
  ).
  ENDMETHOD.
ENDCLASS.

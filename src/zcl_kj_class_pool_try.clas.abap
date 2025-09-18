CLASS zcl_kj_class_pool_try DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    data: it_final type TABLE of string.

    INTERFACES if_oo_adt_classrun .

    methods: final_status.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_kj_class_pool_try IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  me->final_status( ).

  loop at it_final into data(ls_final).
    out->write(
    exporting
      data = ls_final
         ).
  endloop.

  ENDMETHOD.

  method final_status.
  data: lv_text type string.

  data(lo_home) = new zcl_home( ).
  data(lo_kathipara) = new zcl_kathipara( ).
  data(lo_office) = new zcl_office( ).

  lv_text = lo_home->morning_breakfast( ).
  append lv_text to it_final.
  lv_text = lo_home->left_home( ).
  append lv_text to it_final.


  lv_text = lo_kathipara->struck_traffic( ).
  append lv_text to it_final.
  lv_text = lo_kathipara->heading_office( ).
  append lv_text to it_final.


  lv_text = lo_office->reached_office( ).
  append lv_text to it_final.
  lv_text = lo_office->started_work( ).
  append lv_text to it_final.
  endmethod.

ENDCLASS.

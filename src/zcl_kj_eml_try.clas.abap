CLASS zcl_kj_eml_try DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    data: lv_crud type c value 'D'.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_kj_eml_try IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

   case lv_crud.

   when 'R'.

   READ ENTITIES OF ZKJ_R_TRAVEL ENTITY Travel
*        ALL FIELDS WITH
        FIELDS ( TRAVELID AGENCYID CUSTOMERID ) WITH
        value #( ( TravelId = '00000010' )
                 ( TravelId = '00000024' )
                 ( TravelId = 'ABC12321' ) )
        RESULT data(lt_result)
        FAILED data(lt_failed)
        REPORTED data(lt_messages).

out->write(
exporting
  data =  lt_result ).

out->write(
exporting
  data =  lt_failed ).

   when 'C'.

MODIFY ENTITIES OF ZKJ_R_TRAVEL ENTITY Travel
       CREATE FIELDS ( TravelId  AgencyId  CustomerId  BeginDate EndDate OverallStatus )
       WITH VALUE #(
       (
         %cid = 'cid1'
         TravelId    = '00155000'
         AgencyId    = '012139'
         CustomerId  = '999999'
         BeginDate   = cl_abap_context_info=>get_system_date(  )
         EndDate     = cl_abap_context_info=>get_system_date(  ) + 30
         OverallStatus = 'N'
        )
       (
         %cid = 'cid2'
         TravelId    = '00144599'
         AgencyId    = '012939'
         CustomerId  = '988999'
         BeginDate   = cl_abap_context_info=>get_system_date(  )
         EndDate     = cl_abap_context_info=>get_system_date(  ) + 30
         OverallStatus = 'P'
          )
       (
         %cid = 'cid3'
         TravelId    = '00000010'
         AgencyId    = '012939'
         CustomerId  = '988999'
         BeginDate   = cl_abap_context_info=>get_system_date(  )
         EndDate     = cl_abap_context_info=>get_system_date(  ) + 30
         OverallStatus = 'P'
          )
       )
       MAPPED data(lt_mapped)
       FAILED data(lt_faild)
       REPORTED data(lt_messg).

COMMIT ENTITIES.

out->write(
exporting
  data =  lt_mapped ).

out->write(
exporting
  data =  lt_faild ).

   when 'U'.

MODIFY ENTITIES OF ZKJ_R_TRAVEL ENTITY Travel
       UPDATE FIELDS ( AgencyId  CustomerId )
       WITH VALUE #(
       (
         TravelId    = '00155000'
         AgencyId    = '070003'
         CustomerId  = '000003'
        )
       (
         TravelId    = '00144599'
         AgencyId    = '005677'
         CustomerId  = '000002'
          )

       )
       MAPPED data(lt_map)
       FAILED data(lt_fld)
       REPORTED data(lt_msg).

COMMIT ENTITIES.

out->write(
exporting
  data =  lt_map ).

out->write(
exporting
  data =  lt_fld ).

   when 'D'.

MODIFY ENTITIES OF ZKJ_R_TRAVEL ENTITY Travel
       DELETE FROM VALUE #(
       (
         TravelId    = '00155000'
        )
       )
       MAPPED lt_map
       FAILED lt_fld
       REPORTED lt_msg.

COMMIT ENTITIES.

out->write(
exporting
  data =  lt_map ).

out->write(
exporting
  data =  lt_fld ).
   endcase.

  ENDMETHOD.

ENDCLASS.

CLASS lhc_Travel DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR Travel RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR Travel RESULT result.
    METHODS copyTrv FOR MODIFY
      IMPORTING keys FOR ACTION Travel~copyTrv.
    METHODS earlynumbering_create FOR NUMBERING
      IMPORTING entities FOR CREATE Travel.

    METHODS earlynumbering_cba_Booking FOR NUMBERING
      IMPORTING entities FOR CREATE Travel\_Booking.

ENDCLASS.

CLASS lhc_Travel IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD earlynumbering_create.

  data: ls_entity type structure for create zkj_r_travel,
        lv_max type /dmo/travel_id.

*&-- If there is Travel id existing, we are going to retain it
loop at entities into ls_entity where TravelId <> ' '.
APPEND CORRESPONDING #( ls_entity ) to mapped-travel.
ENDLOOP.

*&-- Getting records, wherein there are no travel id and get the latest number(num_key)
*&-- say we are getting 10 travel id request in here and out of this 10 travel id request,
*&-- user has entered travel id for 5 request, we need to consider auto id generation for only
*&-- these 5 cases
data(ent_wo_trvid) = entities.
delete ent_wo_trvid where TravelId is not initial.

try.
    cl_numberrange_runtime=>number_get(
      EXPORTING
        nr_range_nr       = '01'
        object            = conv #( '/DMO/TRAVL' )
        quantity          = conv #( lines( ent_wo_trvid ) )
      IMPORTING
        number            = data(num_key)
        returncode        = data(ret_code)
        returned_quantity = data(ret_qty)
    ).
*    CATCH cx_nr_object_not_found.
*    CATCH cx_number_ranges.
  catch cx_number_ranges into data(lx_number_ranges).

  clear: ls_entity.
  loop at ent_wo_trvid into ls_entity.
  append value #( %cid = ls_entity-%cid
                  %key = ls_entity-%key
                  %msg = lx_number_ranges ) to reported-travel.

  append value #( %cid = ls_entity-%cid
                  %key = ls_entity-%key  ) to failed-travel.
  endloop.
  exit.
endtry.

case ret_code.

when '1'.

  clear: ls_entity.
  loop at ent_wo_trvid into ls_entity.
  append value #( %cid = ls_entity-%cid
                  %key = ls_entity-%key
                  %msg = new /dmo/cm_flight_messages(
                  textid = /dmo/cm_flight_messages=>number_range_depleted
                  severity = if_abap_behv_message=>severity-warning
                   ) ) to reported-travel.
  endloop.

when '2' or '3'.

  append value #( %cid = ls_entity-%cid
                  %key = ls_entity-%key
                  %msg = new /dmo/cm_flight_messages(
                  textid = /dmo/cm_flight_messages=>not_sufficient_numbers
                  severity = if_abap_behv_message=>severity-warning
                   ) ) to reported-travel.
    append value #( %cid = ls_entity-%cid
                  %key = ls_entity-%key  ) to failed-travel.
endcase.


if ret_qty = lines( ent_wo_trvid ).

clear: ls_entity.
lv_max = num_key - ret_qty.

loop at ent_wo_trvid into ls_entity.

lv_max = lv_max + 1.
ls_entity-TravelId = lv_max.

append value #( %cid = ls_entity-%cid
                %key = ls_entity-%key ) to mapped-travel.
endloop.

endif.

  ENDMETHOD.

  METHOD earlynumbering_cba_Booking.

data: lv_max type /dmo/booking_id.

*&-- Get Booking entity as such from BO
  read ENTITIES OF zkj_r_travel in local mode
       ENTITY Travel by \_Booking from corresponding #( entities )
       LINK DATA(bookings).

clear: lv_max.
*&-- For every Travel id request there can be multiple bookings
loop at entities ASSIGNING FIELD-SYMBOL(<Travel>) group by <Travel>-TravelId.

*&-- Already existing booking Id
loop at bookings into data(ls_bookings) using key entity where source-TravelId = <Travel>-TravelId.
if ( lv_max < ls_bookings-target-BookingId ).
   lv_max = ls_bookings-target-BookingId.
endif.
endloop.

*&-- Incoming booking Id
loop at entities into data(ls_entity) using key entity where TravelId = <Travel>-TravelId.
loop at ls_entity-%target into data(ls_target).
if ( lv_max < ls_target-BookingId ).
lv_max = ls_target-BookingId.
endif.
endloop.
ENDLOOP.

*&-- Assign the numbering accordingly
clear: ls_entity.
loop at entities into ls_entity using key entity where TravelId = <Travel>-TravelId.
clear: ls_target.
loop at ls_entity-%target into ls_target.
APPEND CORRESPONDING #( ls_target ) to mapped-booking ASSIGNING FIELD-SYMBOL(<fs_mapped_booking>).

if <fs_mapped_booking>-BookingId is INITIAL.
lv_max = lv_max + 10.
<fs_mapped_booking>-BookingId = lv_max.
endif.

endloop.
ENDLOOP.

ENDLOOP.
  ENDMETHOD.

  METHOD copyTrv.

  data: lt_trav type table for create zkj_r_travel\\Travel,
        lt_book type table for create zkj_r_travel\\Travel\_booking,
        lt_bsuppl type table for create zkj_r_travel\\Booking\_BookingSupplm.

  read table keys with key %cid = '' into data(lv_cid).
  assert lv_cid is INITIAL.

*&-- Reading Travel, Booking, Booking Supplement from Key(Import parameter in Copy Travel
*&-- Travel
  read ENTITIES OF zkj_r_travel in local mode entity Travel
  all FIELDS WITH CORRESPONDING #( keys )
  result data(lt_trv)
  failed data(lt_trv_fail).

*&-- Booking
  read ENTITIES OF zkj_r_travel in local mode entity Travel by \_booking
  all FIELDS WITH CORRESPONDING #( lt_trv )
  result data(lt_bking)
  failed data(lt_bking_fail).

*&-- Booking Supplement
  read ENTITIES OF zkj_r_travel in local mode entity booking by \_BookingSupplm
  all FIELDS WITH CORRESPONDING #( lt_bking )
  result data(lt_bking_suppl)
  failed data(lt_bking_suppl_fail).

*&-- Lets fill our Travel, Booking, Booking Supplement and save the same
loop at lt_trv into data(ls_trv).

append value #( %cid = keys[ key entity %tky = ls_trv-%tky ]-%cid
                %data = corresponding #( ls_trv except travelId ) )
             to lt_trav ASSIGNING FIELD-SYMBOL(<fs_trv>).

<fs_trv>-BeginDate = cl_abap_context_info=>get_system_date( ).
<fs_trv>-EndDate = cl_abap_context_info=>get_system_date( ) + 30.
<fs_trv>-OverallStatus = 'O'.

append value #( %cid_ref = keys[ key entity %tky = ls_trv-%tky ]-%cid )
             to lt_book ASSIGNING FIELD-SYMBOL(<fs_bk>).

loop at lt_bking into data(ls_bking) using key entity where travelId = ls_trv-travelId.

append value #( %cid = keys[ key entity %tky = ls_trv-%tky ]-%cid && ls_bking-BookingId
                %data = corresponding #( lt_bking[ key entity %tky = ls_bking-%tky ] except travelId ) )
                to <fs_bk>-%target ASSIGNING FIELD-SYMBOL(<fs_book>).

<fs_book>-BookingStatus = 'N'.

append value #( %cid_ref = keys[ key entity %tky = ls_trv-%tky ]-%cid && ls_bking-BookingId )
             to lt_bsuppl ASSIGNING FIELD-SYMBOL(<fs_suppl>).

loop at lt_bking_suppl into data(ls_bking_suppl) using key entity where travelId = ls_trv-travelId
                                                   and BookingId = ls_bking-BookingId.

append value #( %cid = keys[ key entity %tky = ls_trv-%tky ]-%cid && ls_bking-BookingId && ls_bking_suppl-BookingSupplementId
                %data = corresponding #( ls_bking_suppl except travelId BookingId ) )
                to <fs_suppl>-%target.

endloop.

endloop.


endloop.

modify ENTITIES OF zkj_r_travel in local mode
       entity Travel
       create fields ( AgencyId CustomerId BeginDate EndDate BookingFee TotalPrice CurrencyCode OverallStatus )
       with lt_trav
       create by \_Booking FIELDS ( BookingId BookingDate CustomerId CarrierId ConnectionId FlightDate FlightPrice CurrencyCode BookingStatus )
       with lt_book
       entity Booking
       create by \_BookingSupplm fields ( BookingSupplementId SupplementId price CurrencyCode )
       with lt_bsuppl
       MAPPED data(mapped_create).

mapped-travel = mapped_create-travel.

  ENDMETHOD.

ENDCLASS.

CLASS lhc_booking DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS earlynumbering_cba_Bookingsupp FOR NUMBERING
      IMPORTING entities FOR CREATE Booking\_Bookingsupplm.

ENDCLASS.

CLASS lhc_booking IMPLEMENTATION.

  METHOD earlynumbering_cba_Bookingsupp.

data: lv_max type /dmo/booking_supplement_id.

*&-- Get Booking entity as such from BO
  read ENTITIES OF zkj_r_travel in local mode
       ENTITY Booking by \_BookingSupplm from corresponding #( entities )
       LINK DATA(bookingsuppl).

clear: lv_max.
*&-- For every Travel id request there can be multiple bookings
loop at entities ASSIGNING FIELD-SYMBOL(<Booking>) group by <Booking>-%tky.

*&-- Already existing booking Id
loop at bookingsuppl into data(ls_bookingsuppl) using key entity where source-TravelId = <Booking>-TravelId
                                                                   and source-BookingId = <Booking>-BookingId.
if ( lv_max < ls_bookingsuppl-target-BookingSupplementId ).
   lv_max = ls_bookingsuppl-target-BookingSupplementId.
endif.
endloop.

*&-- Incoming booking Id
loop at entities into data(ls_entity) using key entity where TravelId = <Booking>-TravelId
                                                         and BookingId = <Booking>-BookingId.
loop at ls_entity-%target into data(ls_target).
if ( lv_max < ls_target-BookingSupplementId ).
lv_max = ls_target-BookingSupplementId.
endif.
endloop.
ENDLOOP.

*&-- Assign the numbering accordingly
clear: ls_entity.
loop at entities into ls_entity using key entity where TravelId = <Booking>-TravelId
                                                   and BookingId = <Booking>-BookingId.
clear: ls_target.
loop at ls_entity-%target into ls_target.
APPEND CORRESPONDING #( ls_target ) to mapped-bookingsuppl ASSIGNING FIELD-SYMBOL(<fs_mapped_bookingsuppl>).

if <fs_mapped_bookingsuppl>-BookingSupplementId is INITIAL.
lv_max = lv_max + 1.
<fs_mapped_bookingsuppl>-BookingSupplementId = lv_max.
endif.

endloop.
ENDLOOP.

ENDLOOP.

  ENDMETHOD.

ENDCLASS.

*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations

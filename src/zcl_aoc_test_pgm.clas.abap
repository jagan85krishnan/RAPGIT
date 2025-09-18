CLASS zcl_aoc_test_pgm DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_AOC_TEST_PGM IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  out->write( 'Hello all we are in AOC' ).

  ENDMETHOD.
ENDCLASS.

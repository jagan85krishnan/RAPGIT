*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations

*&-- Home
class zcl_home definition.
public section.
methods morning_breakfast RETURNING VALUE(r_val) type string.
methods left_home RETURNING VALUE(r_val) type string.
endclass.

class zcl_home IMPLEMENTATION.

method morning_breakfast.
r_val = 'Had light morning breakfast'.
endmethod.

method left_home.
r_val = 'Ready with backpack and left home'.
endmethod.

endclass.



*&-- Kathipara
class zcl_kathipara definition.
public section.
methods struck_traffic RETURNING VALUE(r_val) type string.
methods heading_office RETURNING VALUE(r_val) type string.
endclass.

class zcl_kathipara IMPLEMENTATION.

method struck_traffic.
r_val = 'Kathipara Junction, struck in traffic'.
ENDMETHOD.

method heading_office.
r_val = 'Traffic got cleared, heading to office'.
endmethod.

endclass.



*&-- Office
class zcl_office definition.
public section.
methods reached_office RETURNING VALUE(r_val) type string.
methods started_work RETURNING VALUE(r_val) type string.
endclass.

class zcl_office IMPLEMENTATION.

method reached_office.
r_val = 'Reached Office'.
endmethod.

method started_work.
r_val = 'Started to check my mails and slowly resumed work'.
endmethod.

endclass.

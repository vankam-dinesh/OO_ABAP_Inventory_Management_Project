
CLASS zcl_inventory_helper DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    METHODS calculate_reorder_level
      IMPORTING iv_stock TYPE i
      RETURNING VALUE(rv_flag) TYPE abap_bool.
ENDCLASS.

CLASS zcl_inventory_helper IMPLEMENTATION.
  METHOD calculate_reorder_level.
    IF iv_stock < 100.
      rv_flag = abap_true.
    ELSE.
      rv_flag = abap_false.
    ENDIF.
  ENDMETHOD.
ENDCLASS.

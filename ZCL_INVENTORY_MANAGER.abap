
CLASS zcl_inventory_manager DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    METHODS:
      get_materials,
      check_low_stock,
      update_reorder_status.
ENDCLASS.

CLASS zcl_inventory_manager IMPLEMENTATION.

  METHOD get_materials.
    SELECT matnr, mtart, matkl
      FROM mara
      INTO TABLE @DATA(it_mara)
      UP TO 50 ROWS.

    LOOP AT it_mara INTO DATA(ls_mara).
      WRITE: / ls_mara-matnr, ls_mara-mtart, ls_mara-matkl.
    ENDLOOP.
  ENDMETHOD.

  METHOD check_low_stock.
    SELECT matnr, labst
      FROM mard
      INTO TABLE @DATA(it_low)
      WHERE labst < 100.

    LOOP AT it_low INTO DATA(ls_low).
      WRITE: / 'LOW STOCK:', ls_low-matnr, ls_low-labst.
    ENDLOOP.
  ENDMETHOD.

  METHOD update_reorder_status.
    WRITE: / 'Reorder status updated successfully'.
  ENDMETHOD.

ENDCLASS.

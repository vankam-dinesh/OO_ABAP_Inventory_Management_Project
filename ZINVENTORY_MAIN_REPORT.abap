
REPORT zinventory_main.

DATA: lo_mgr TYPE REF TO zcl_inventory_manager.

CREATE OBJECT lo_mgr.

WRITE: / '--- MATERIAL MASTER DATA ---'.
lo_mgr->get_materials( ).

SKIP.
WRITE: / '--- LOW STOCK CHECK ---'.
lo_mgr->check_low_stock( ).

SKIP.
CALL FUNCTION 'Z_GET_INVENTORY_SUMMARY'
  IMPORTING ev_total_materials = DATA(lv_total).

WRITE: / 'Total Materials:', lv_total.

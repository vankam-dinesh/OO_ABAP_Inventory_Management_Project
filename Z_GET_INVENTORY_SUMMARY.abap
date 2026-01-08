
FUNCTION z_get_inventory_summary.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  EXPORTING
*"     VALUE(ev_total_materials) TYPE i
*"----------------------------------------------------------------------

  SELECT COUNT(*) INTO ev_total_materials FROM mara.

ENDFUNCTION.

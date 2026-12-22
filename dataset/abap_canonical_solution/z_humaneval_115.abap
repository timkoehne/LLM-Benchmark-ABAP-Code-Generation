CLASS z_humaneval_115 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES t_grid TYPE STANDARD TABLE OF int4_table WITH EMPTY KEY.

    CLASS-METHODS: max_fill
      IMPORTING
        VALUE(grid)     TYPE t_grid
        VALUE(capacity) TYPE i
      RETURNING
        VALUE(result)   TYPE i.
ENDCLASS.

CLASS z_humaneval_115 IMPLEMENTATION.
  METHOD max_fill.
    DATA: row_sum    TYPE i,
          buckets    TYPE i,
          grid_row   TYPE int4_table,
          cell_value TYPE i.

    result = 0.

    LOOP AT grid INTO grid_row.
      CLEAR row_sum.
      LOOP AT grid_row INTO cell_value.
        row_sum = row_sum + cell_value.
      ENDLOOP.

      IF row_sum > 0.
        buckets = row_sum DIV capacity.
        IF row_sum MOD capacity > 0.
          buckets = buckets + 1.
        ENDIF.
        result = result + buckets.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
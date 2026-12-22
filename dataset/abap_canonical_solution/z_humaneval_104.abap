CLASS z_humaneval_104 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    CLASS-METHODS: unique_digits
      IMPORTING
        VALUE(x)      TYPE int4_table
      RETURNING
        VALUE(result) TYPE int4_table.

  PRIVATE SECTION.

ENDCLASS.

CLASS z_humaneval_104 IMPLEMENTATION.

  METHOD unique_digits.
    DATA: lv_num_str   TYPE string,
          lv_digit     TYPE c LENGTH 1,
          lv_digit_int TYPE i,
          lv_has_even  TYPE abap_bool,
          lv_offset    TYPE i,
          wa_x         TYPE i.

    LOOP AT x INTO wa_x.
      lv_num_str = |{ wa_x }|.
      lv_has_even = abap_false.

      DO strlen( lv_num_str ) TIMES.
        lv_offset = sy-index - 1.
        lv_digit = lv_num_str+lv_offset(1).
        lv_digit_int = lv_digit - '0'.
        IF lv_digit_int MOD 2 = 0.
          lv_has_even = abap_true.
          EXIT.
        ENDIF.
      ENDDO.

      IF lv_has_even = abap_false.
        APPEND wa_x TO result.
      ENDIF.
    ENDLOOP.

    SORT result BY table_line ASCENDING.

  ENDMETHOD.

ENDCLASS.
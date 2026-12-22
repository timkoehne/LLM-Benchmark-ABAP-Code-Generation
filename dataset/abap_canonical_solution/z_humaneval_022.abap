CLASS z_humaneval_022 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    CLASS-METHODS: filter_integers
      IMPORTING
        values        TYPE string_table
      RETURNING
        VALUE(result) TYPE int4_table.

  PRIVATE SECTION.
ENDCLASS.

CLASS z_humaneval_022 IMPLEMENTATION.
  METHOD filter_integers.
    DATA: lv_int TYPE i.

    LOOP AT values INTO DATA(wa_value).
      TRY.
          lv_int = wa_value.
          IF wa_value CO '0123456789-+'.
            result = VALUE #( BASE result ( lv_int ) ).
          ENDIF.
        CATCH cx_sy_conversion_no_number.
          CONTINUE.
      ENDTRY.
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
CLASS z_humaneval_133 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES float_table TYPE STANDARD TABLE OF f WITH DEFAULT KEY.

    CLASS-METHODS: sum_squares
      IMPORTING lst           TYPE float_table
      RETURNING VALUE(result) TYPE i.

  PRIVATE SECTION.

ENDCLASS.

CLASS z_humaneval_133 IMPLEMENTATION.

  METHOD sum_squares.
    DATA: squared     TYPE i VALUE 0,
          ceiling_val TYPE i.

    LOOP AT lst INTO DATA(element).
      ceiling_val = ceil( element ).
      squared = squared + ( ceiling_val * ceiling_val ).
    ENDLOOP.

    result = squared.
  ENDMETHOD.

ENDCLASS.
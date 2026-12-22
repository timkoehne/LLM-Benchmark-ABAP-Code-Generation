CLASS lhc_z_humaneval_021 DEFINITION
  FOR TESTING
  DURATION SHORT
  RISK LEVEL HARMLESS
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    TYPES tt_numbers TYPE STANDARD TABLE OF decfloat34 WITH EMPTY KEY.
    TYPES: tt_result TYPE STANDARD TABLE OF f WITH NON-UNIQUE DEFAULT KEY.
    METHODS test_case_1 FOR TESTING.
    METHODS test_case_2 FOR TESTING.
    METHODS test_case_3 FOR TESTING.
    METHODS test_case_4 FOR TESTING.
    METHODS test_case_5 FOR TESTING.
    METHODS assert_float_equals
      IMPORTING
        VALUE(iv_actual)   TYPE f
        VALUE(iv_expected) TYPE f
        VALUE(iv_message)  TYPE string.
ENDCLASS.

CLASS lhc_z_humaneval_021 IMPLEMENTATION.

  METHOD test_case_1.
    DATA: lt_result   TYPE tt_result,
          lt_expected TYPE STANDARD TABLE OF f.

    lt_result = z_humaneval_021=>rescale_to_unit( numbers = CONV #( VALUE tt_numbers( ( CONV #( 2 ) ) ( CONV #( '49.9' ) ) ) ) ).
    lt_expected = VALUE #( ( CONV f( 0 ) ) ( CONV f( 1 ) ) ).

    cl_abap_unit_assert=>assert_equals(
      act = lines( lt_result )
      exp = lines( lt_expected )
      msg = 'Test case 1 failed: wrong number of rows' ).

    LOOP AT lt_result INTO DATA(result_entry).
      READ TABLE lt_expected INDEX sy-tabix INTO DATA(expected_value).
      me->assert_float_equals(
        iv_actual = result_entry
        iv_expected = expected_value
        iv_message = |Test case 1 failed at index { sy-tabix }| ).
    ENDLOOP.
  ENDMETHOD.

  METHOD test_case_2.
    DATA: lt_result   TYPE tt_result,
          lt_expected TYPE STANDARD TABLE OF f.

    lt_result = z_humaneval_021=>rescale_to_unit( numbers = CONV #( VALUE tt_numbers( ( CONV #( 100 ) ) ( CONV #( '49.9' ) ) ) ) ).
    lt_expected = VALUE #( ( CONV f( 1 ) ) ( CONV f( 0 ) ) ).

    cl_abap_unit_assert=>assert_equals(
      act = lines( lt_result )
      exp = lines( lt_expected )
      msg = 'Test case 2 failed: wrong number of rows' ).

    LOOP AT lt_result INTO DATA(result_entry).
      READ TABLE lt_expected INDEX sy-tabix INTO DATA(expected_value).
      me->assert_float_equals(
        iv_actual = result_entry
        iv_expected = expected_value
        iv_message = |Test case 2 failed at index { sy-tabix }| ).
    ENDLOOP.
  ENDMETHOD.

  METHOD test_case_3.
    DATA: lt_result   TYPE tt_result,
          lt_expected TYPE STANDARD TABLE OF f.

    lt_result = z_humaneval_021=>rescale_to_unit( numbers = CONV #( VALUE tt_numbers( ( CONV #( 1 ) ) ( CONV #( 2 ) ) ( CONV #( 3 ) ) ( CONV #( 4 ) ) ( CONV #( 5 ) ) ) ) ).
    lt_expected = VALUE #( ( CONV f( 0 ) ) ( CONV f( '0.25' ) ) ( CONV f( '0.5' ) ) ( CONV f( '0.75' ) ) ( CONV f( 1 ) ) ).

    cl_abap_unit_assert=>assert_equals(
      act = lines( lt_result )
      exp = lines( lt_expected )
      msg = 'Test case 3 failed: wrong number of rows' ).

    LOOP AT lt_result INTO DATA(result_entry).
      READ TABLE lt_expected INDEX sy-tabix INTO DATA(expected_value).
      me->assert_float_equals(
        iv_actual = result_entry
        iv_expected = expected_value
        iv_message = |Test case 3 failed at index { sy-tabix }| ).
    ENDLOOP.
  ENDMETHOD.

  METHOD test_case_4.
    DATA: lt_result   TYPE tt_result,
          lt_expected TYPE STANDARD TABLE OF f.

    lt_result = z_humaneval_021=>rescale_to_unit( numbers = CONV #( VALUE tt_numbers( ( CONV #( 2 ) ) ( CONV #( 1 ) ) ( CONV #( 5 ) ) ( CONV #( 3 ) ) ( CONV #( 4 ) ) ) ) ).
    lt_expected = VALUE #( ( CONV f( '0.25' ) ) ( CONV f( 0 ) ) ( CONV f( 1 ) ) ( CONV f( '0.5' ) ) ( CONV f( '0.75' ) ) ).

    cl_abap_unit_assert=>assert_equals(
      act = lines( lt_result )
      exp = lines( lt_expected )
      msg = 'Test case 4 failed: wrong number of rows' ).

    LOOP AT lt_result INTO DATA(result_entry).
      READ TABLE lt_expected INDEX sy-tabix INTO DATA(expected_value).
      me->assert_float_equals(
        iv_actual = result_entry
        iv_expected = expected_value
        iv_message = |Test case 4 failed at index { sy-tabix }| ).
    ENDLOOP.
  ENDMETHOD.

  METHOD test_case_5.
    DATA: lt_result   TYPE tt_result,
          lt_expected TYPE STANDARD TABLE OF f.

    lt_result = z_humaneval_021=>rescale_to_unit( numbers = CONV #( VALUE tt_numbers( ( CONV #( 12 ) ) ( CONV #( 11 ) ) ( CONV #( 15 ) ) ( CONV #( 13 ) ) ( CONV #( 14 ) ) ) ) ).
    lt_expected = VALUE #( ( CONV f( '0.25' ) ) ( CONV f( 0 ) ) ( CONV f( 1 ) ) ( CONV f( '0.5' ) ) ( CONV f( '0.75' ) ) ).

    cl_abap_unit_assert=>assert_equals(
      act = lines( lt_result )
      exp = lines( lt_expected )
      msg = 'Test case 5 failed: wrong number of rows' ).

    LOOP AT lt_result INTO DATA(result_entry).
      READ TABLE lt_expected INDEX sy-tabix INTO DATA(expected_value).
      me->assert_float_equals(
        iv_actual = result_entry
        iv_expected = expected_value
        iv_message = |Test case 5 failed at index { sy-tabix }| ).
    ENDLOOP.
  ENDMETHOD.

  METHOD assert_float_equals.
    DATA: lv_delta TYPE f VALUE '0.00001'.

    IF abs( iv_actual - iv_expected ) > lv_delta.
      cl_abap_unit_assert=>fail(
        msg = |{ iv_message }: Expected { iv_expected }, but got { iv_actual }| ).
    ENDIF.
  ENDMETHOD.

ENDCLASS.
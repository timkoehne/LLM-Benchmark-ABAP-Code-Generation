CLASS lhc_z_humaneval_020 DEFINITION
  FOR TESTING
  DURATION SHORT
  RISK LEVEL HARMLESS
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    TYPES tt_numbers TYPE STANDARD TABLE OF decfloat34 WITH EMPTY KEY.
    " Local type definitions
    TYPES: tt_result  TYPE STANDARD TABLE OF f WITH EMPTY KEY.

    METHODS:
      test_closest_pair_case_1 FOR TESTING RAISING cx_static_check,
      test_closest_pair_case_2 FOR TESTING RAISING cx_static_check,
      test_closest_pair_case_3 FOR TESTING RAISING cx_static_check,
      test_closest_pair_case_4 FOR TESTING RAISING cx_static_check,
      test_closest_pair_case_5 FOR TESTING RAISING cx_static_check.

  PRIVATE SECTION.
ENDCLASS.

CLASS lhc_z_humaneval_020 IMPLEMENTATION.

  METHOD test_closest_pair_case_1.
    DATA: result   TYPE tt_result,
          expected TYPE tt_result.

    CLEAR: result, expected.

    result = z_humaneval_020=>find_closest_elements( numbers = CONV #( VALUE tt_numbers( ( CONV #( '1.0' ) ) ( CONV #( '2.0' ) ) ( CONV #( '3.9' ) ) ) ) ).

    APPEND CONV f( '1.0' ) TO expected.
    APPEND CONV f( '2.0' ) TO expected.

    cl_abap_unit_assert=>assert_equals(
      act = result
      exp = expected
      msg = 'Test case 1 failed: Expected (1.0, 2.0)' ).
  ENDMETHOD.

  METHOD test_closest_pair_case_2.
    DATA: result   TYPE tt_result,
          expected TYPE tt_result.

    CLEAR: result, expected.

    result = z_humaneval_020=>find_closest_elements( numbers = CONV #( VALUE tt_numbers( ( CONV #( '1.0' ) ) ( CONV #( '5.0' ) ) ( CONV #( '5.9' ) ) ) ) ).

    APPEND CONV f( '5.0' ) TO expected.
    APPEND CONV f( '5.9' ) TO expected.

    cl_abap_unit_assert=>assert_equals(
      act = result
      exp = expected
      msg = 'Test case 2 failed: Expected (5.0, 5.9)' ).
  ENDMETHOD.

  METHOD test_closest_pair_case_3.
    DATA: result   TYPE tt_result,
          expected TYPE tt_result.

    CLEAR: result, expected.

    result = z_humaneval_020=>find_closest_elements( numbers = CONV #( VALUE tt_numbers( ( CONV #( '2.0' ) ) ( CONV #( '2.2' ) ) ) ) ).

    APPEND CONV f( '2.0' ) TO expected.
    APPEND CONV f( '2.2' ) TO expected.

    cl_abap_unit_assert=>assert_equals(
      act = result
      exp = expected
      msg = 'Test case 3 failed: Expected (2.0, 2.2)' ).
  ENDMETHOD.

  METHOD test_closest_pair_case_4.
    DATA: result   TYPE tt_result,
          expected TYPE tt_result.

    CLEAR: result, expected.

    result = z_humaneval_020=>find_closest_elements( numbers = CONV #( VALUE tt_numbers( ( CONV #( '1.0' ) ) ( CONV #( '2.0' ) ) ( CONV #( '3.0' ) ) ( CONV #( '4.0' ) ) ( CONV #( '5.0' ) ) ( CONV #( '2.2' ) ) ) ) ).

    APPEND CONV f( '2.0' ) TO expected.
    APPEND CONV f( '2.2' ) TO expected.

    cl_abap_unit_assert=>assert_equals(
      act = result
      exp = expected
      msg = 'Test case 4 failed: Expected (2.0, 2.2)' ).
  ENDMETHOD.

  METHOD test_closest_pair_case_5.
    DATA: result   TYPE tt_result,
          expected TYPE tt_result.

    CLEAR: result, expected.

    result = z_humaneval_020=>find_closest_elements( numbers = CONV #( VALUE tt_numbers( ( CONV #( '1.0' ) ) ( CONV #( '2.0' ) ) ( CONV #( '3.0' ) ) ( CONV #( '4.0' ) ) ( CONV #( '5.0' ) ) ( CONV #( '2.0' ) ) ) ) ).

    APPEND CONV f( '2.0' ) TO expected.
    APPEND CONV f( '2.0' ) TO expected.

    cl_abap_unit_assert=>assert_equals(
      act = result
      exp = expected
      msg = 'Test case 5 failed: Expected (2.0, 2.0)' ).
  ENDMETHOD.

ENDCLASS.
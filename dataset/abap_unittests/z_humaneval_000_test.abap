CLASS ltcl_test_has_close_elements DEFINITION FOR TESTING DURATION SHORT RISK LEVEL HARMLESS.
  PRIVATE SECTION.
    TYPES tt_numbers TYPE STANDARD TABLE OF decfloat34 WITH EMPTY KEY.
    METHODS: test_case_1 FOR TESTING,
      test_case_2 FOR TESTING,
      test_case_3 FOR TESTING,
      test_case_4 FOR TESTING,
      test_case_5 FOR TESTING,
      test_case_6 FOR TESTING,
      test_case_7 FOR TESTING.
ENDCLASS.

CLASS ltcl_test_has_close_elements IMPLEMENTATION.
  METHOD test_case_1.
    DATA result TYPE abap_bool.

    result = z_humaneval_000=>has_close_elements( numbers = CONV #( VALUE tt_numbers( ( CONV #( '1.0' ) ) ( CONV #( '2.0' ) ) ( CONV #( '3.9' ) ) ( CONV #( '4.0' ) ) ( CONV #( '5.0' ) ) ( CONV #( '2.2' ) ) ) ) threshold = '0.3' ).
    cl_abap_unit_assert=>assert_equals( act = result exp = abap_true ).
  ENDMETHOD.

  METHOD test_case_2.
    DATA result TYPE abap_bool.

    result = z_humaneval_000=>has_close_elements( numbers = CONV #( VALUE tt_numbers( ( CONV #( '1.0' ) ) ( CONV #( '2.0' ) ) ( CONV #( '3.9' ) ) ( CONV #( '4.0' ) ) ( CONV #( '5.0' ) ) ( CONV #( '2.2' ) ) ) ) threshold = '0.05' ).
    cl_abap_unit_assert=>assert_equals( act = result exp = abap_false ).
  ENDMETHOD.

  METHOD test_case_3.
    DATA result TYPE abap_bool.

    result = z_humaneval_000=>has_close_elements( numbers = CONV #( VALUE tt_numbers( ( CONV #( '1.0' ) ) ( CONV #( '2.0' ) ) ( CONV #( '5.9' ) ) ( CONV #( '4.0' ) ) ( CONV #( '5.0' ) ) ) ) threshold = '0.95' ).
    cl_abap_unit_assert=>assert_equals( act = result exp = abap_true ).
  ENDMETHOD.

  METHOD test_case_4.
    DATA result TYPE abap_bool.

    result = z_humaneval_000=>has_close_elements( numbers = CONV #( VALUE tt_numbers( ( CONV #( '1.0' ) ) ( CONV #( '2.0' ) ) ( CONV #( '5.9' ) ) ( CONV #( '4.0' ) ) ( CONV #( '5.0' ) ) ) ) threshold = '0.8' ).
    cl_abap_unit_assert=>assert_equals( act = result exp = abap_false ).
  ENDMETHOD.

  METHOD test_case_5.
    DATA result TYPE abap_bool.

    result = z_humaneval_000=>has_close_elements( numbers = CONV #( VALUE tt_numbers( ( CONV #( '1.0' ) ) ( CONV #( '2.0' ) ) ( CONV #( '3.0' ) ) ( CONV #( '4.0' ) ) ( CONV #( '5.0' ) ) ( CONV #( '2.0' ) ) ) ) threshold = '0.1' ).
    cl_abap_unit_assert=>assert_equals( act = result exp = abap_true ).
  ENDMETHOD.

  METHOD test_case_6.
    DATA result TYPE abap_bool.

    result = z_humaneval_000=>has_close_elements( numbers = CONV #( VALUE tt_numbers( ( CONV #( '1.1' ) ) ( CONV #( '2.2' ) ) ( CONV #( '3.1' ) ) ( CONV #( '4.1' ) ) ( CONV #( '5.1' ) ) ) ) threshold = '1.0' ).
    cl_abap_unit_assert=>assert_equals( act = result exp = abap_true ).
  ENDMETHOD.

  METHOD test_case_7.
    DATA result TYPE abap_bool.

    result = z_humaneval_000=>has_close_elements( numbers = CONV #( VALUE tt_numbers( ( CONV #( '1.1' ) ) ( CONV #( '2.2' ) ) ( CONV #( '3.1' ) ) ( CONV #( '4.1' ) ) ( CONV #( '5.1' ) ) ) ) threshold = '0.5' ).
    cl_abap_unit_assert=>assert_equals( act = result exp = abap_false ).
  ENDMETHOD.
ENDCLASS.
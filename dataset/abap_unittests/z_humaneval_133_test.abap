CLASS ltcl_test_sum_squares DEFINITION
  FOR TESTING
  DURATION SHORT
  RISK LEVEL HARMLESS.

  PRIVATE SECTION.
    TYPES tt_numbers TYPE STANDARD TABLE OF decfloat34 WITH EMPTY KEY.
    METHODS: test_case_1 FOR TESTING,
      test_case_2 FOR TESTING,
      test_case_3 FOR TESTING,
      test_case_4 FOR TESTING,
      test_case_5 FOR TESTING,
      test_case_6 FOR TESTING,
      test_case_7 FOR TESTING,
      test_case_8 FOR TESTING,
      test_case_9 FOR TESTING,
      test_case_10 FOR TESTING,
      test_case_11 FOR TESTING,
      test_case_12 FOR TESTING.

ENDCLASS.

CLASS ltcl_test_sum_squares IMPLEMENTATION.

  METHOD test_case_1.
    cl_abap_unit_assert=>assert_equals( act = z_humaneval_133=>sum_squares( CONV #( VALUE tt_numbers( ( CONV #( 1 ) ) ( CONV #( 2 ) ) ( CONV #( 3 ) ) ) ) ) exp = 14 ).
  ENDMETHOD.

  METHOD test_case_2.
    cl_abap_unit_assert=>assert_equals( act = z_humaneval_133=>sum_squares( CONV #( VALUE tt_numbers( ( CONV #( '1.0' ) ) ( CONV #( 2 ) ) ( CONV #( 3 ) ) ) ) ) exp = 14 ).
  ENDMETHOD.

  METHOD test_case_3.
    cl_abap_unit_assert=>assert_equals( act = z_humaneval_133=>sum_squares( CONV #( VALUE tt_numbers( ( CONV #( 1 ) ) ( CONV #( 3 ) ) ( CONV #( 5 ) ) ( CONV #( 7 ) ) ) ) ) exp = 84 ).
  ENDMETHOD.

  METHOD test_case_4.
    cl_abap_unit_assert=>assert_equals( act = z_humaneval_133=>sum_squares( CONV #( VALUE tt_numbers( ( CONV #( '1.4' ) ) ( CONV #( '4.2' ) ) ( CONV #( 0 ) ) ) ) ) exp = 29 ).
  ENDMETHOD.

  METHOD test_case_5.
    cl_abap_unit_assert=>assert_equals( act = z_humaneval_133=>sum_squares( CONV #( VALUE tt_numbers( ( CONV #( '-2.4' ) ) ( CONV #( 1 ) ) ( CONV #( 1 ) ) ) ) ) exp = 6 ).
  ENDMETHOD.

  METHOD test_case_6.
    cl_abap_unit_assert=>assert_equals( act = z_humaneval_133=>sum_squares( CONV #( VALUE tt_numbers( ( CONV #( 100 ) ) ( CONV #( 1 ) ) ( CONV #( 15 ) ) ( CONV #( 2 ) ) ) ) ) exp = 10230 ).
  ENDMETHOD.

  METHOD test_case_7.
    cl_abap_unit_assert=>assert_equals( act = z_humaneval_133=>sum_squares( CONV #( VALUE tt_numbers( ( CONV #( 10000 ) ) ( CONV #( 10000 ) ) ) ) ) exp = 200000000 ).
  ENDMETHOD.

  METHOD test_case_8.
    cl_abap_unit_assert=>assert_equals( act = z_humaneval_133=>sum_squares( CONV #( VALUE tt_numbers( ( CONV #( '-1.4' ) ) ( CONV #( '4.6' ) ) ( CONV #( '6.3' ) ) ) ) ) exp = 75 ).
  ENDMETHOD.

  METHOD test_case_9.
    cl_abap_unit_assert=>assert_equals( act = z_humaneval_133=>sum_squares( CONV #( VALUE tt_numbers( ( CONV #( '-1.4' ) ) ( CONV #( '17.9' ) ) ( CONV #( '18.9' ) ) ( CONV #( '19.9' ) ) ) ) ) exp = 1086 ).
  ENDMETHOD.

  METHOD test_case_10.
    cl_abap_unit_assert=>assert_equals( act = z_humaneval_133=>sum_squares( CONV #( VALUE tt_numbers( ( CONV #( 0 ) ) ) ) ) exp = 0 ).
  ENDMETHOD.

  METHOD test_case_11.
    cl_abap_unit_assert=>assert_equals( act = z_humaneval_133=>sum_squares( CONV #( VALUE tt_numbers( ( CONV #( -1 ) ) ) ) ) exp = 1 ).
  ENDMETHOD.

  METHOD test_case_12.
    cl_abap_unit_assert=>assert_equals( act = z_humaneval_133=>sum_squares( CONV #( VALUE tt_numbers( ( CONV #( -1 ) ) ( CONV #( 1 ) ) ( CONV #( 0 ) ) ) ) ) exp = 2 ).
  ENDMETHOD.

ENDCLASS.
CLASS ltcl_test_mad DEFINITION
  FOR TESTING
  DURATION SHORT
  RISK LEVEL HARMLESS.

  PRIVATE SECTION.
    TYPES tt_numbers TYPE STANDARD TABLE OF decfloat34 WITH EMPTY KEY.
    METHODS: test_case_1 FOR TESTING,
      test_case_2 FOR TESTING,
      test_case_3 FOR TESTING.
ENDCLASS.

CLASS ltcl_test_mad IMPLEMENTATION.
  METHOD test_case_1.
    DATA: result   TYPE f,
          expected TYPE f,
          diff     TYPE f.

    expected = 2 / 3.

    result = z_humaneval_004=>mean_absolute_deviation( CONV #( VALUE tt_numbers( ( CONV #( '1.0' ) ) ( CONV #( '2.0' ) ) ( CONV #( '3.0' ) ) ) ) ).
    diff = abs( result - expected ).

    cl_abap_unit_assert=>assert_true(
      act = COND #( WHEN diff < '0.000001' THEN abap_true ELSE abap_false )
      msg = 'Test case 1 failed'
    ).
  ENDMETHOD.

  METHOD test_case_2.
    DATA: result   TYPE f,
          expected TYPE f,
          diff     TYPE f.

    expected = '1.0'.

    result = z_humaneval_004=>mean_absolute_deviation( CONV #( VALUE tt_numbers( ( CONV #( '1.0' ) ) ( CONV #( '2.0' ) ) ( CONV #( '3.0' ) ) ( CONV #( '4.0' ) ) ) ) ).
    diff = abs( result - expected ).

    cl_abap_unit_assert=>assert_true(
      act = COND #( WHEN diff < '0.000001' THEN abap_true ELSE abap_false )
      msg = 'Test case 2 failed'
    ).
  ENDMETHOD.

  METHOD test_case_3.
    DATA: result   TYPE f,
          expected TYPE f,
          diff     TYPE f.

    expected = 6 / 5.

    result = z_humaneval_004=>mean_absolute_deviation( CONV #( VALUE tt_numbers( ( CONV #( '1.0' ) ) ( CONV #( '2.0' ) ) ( CONV #( '3.0' ) ) ( CONV #( '4.0' ) ) ( CONV #( '5.0' ) ) ) ) ).
    diff = abs( result - expected ).

    cl_abap_unit_assert=>assert_true(
      act = COND #( WHEN diff < '0.000001' THEN abap_true ELSE abap_false )
      msg = 'Test case 3 failed'
    ).
  ENDMETHOD.
ENDCLASS.
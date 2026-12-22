CLASS ltc_test_z_humaneval_108 DEFINITION
  FOR TESTING
  DURATION SHORT
  RISK LEVEL HARMLESS.

  PRIVATE SECTION.
    METHODS: test_empty_array FOR TESTING,
      test_negative_and_zero FOR TESTING,
      test_mixed_array_1 FOR TESTING,
      test_mixed_array_2 FOR TESTING,
      test_mixed_array_3 FOR TESTING,
      test_mixed_array_4 FOR TESTING,
      test_zero_and_one FOR TESTING,
      test_single_element FOR TESTING.

ENDCLASS.

CLASS ltc_test_z_humaneval_108 IMPLEMENTATION.

  METHOD test_empty_array.
    DATA lv_result TYPE i.

    lv_result = z_humaneval_108=>count_nums( CONV #( VALUE int4_table( ) ) ).
    cl_abap_unit_assert=>assert_equals( act = lv_result exp = 0 ).
  ENDMETHOD.

  METHOD test_negative_and_zero.
    DATA lv_result TYPE i.

    lv_result = z_humaneval_108=>count_nums( CONV #( VALUE int4_table( ( -1 ) ( -2 ) ( 0 ) ) ) ).
    cl_abap_unit_assert=>assert_equals( act = lv_result exp = 0 ).
  ENDMETHOD.

  METHOD test_mixed_array_1.
    DATA lv_result TYPE i.

    lv_result = z_humaneval_108=>count_nums( CONV #( VALUE int4_table( ( 1 ) ( 1 ) ( 2 ) ( -2 ) ( 3 ) ( 4 ) ( 5 ) ) ) ).
    cl_abap_unit_assert=>assert_equals( act = lv_result exp = 6 ).
  ENDMETHOD.

  METHOD test_mixed_array_2.
    DATA lv_result TYPE i.

    lv_result = z_humaneval_108=>count_nums( CONV #( VALUE int4_table( ( 1 ) ( 6 ) ( 9 ) ( -6 ) ( 0 ) ( 1 ) ( 5 ) ) ) ).
    cl_abap_unit_assert=>assert_equals( act = lv_result exp = 5 ).
  ENDMETHOD.

  METHOD test_mixed_array_3.
    DATA lv_result TYPE i.

    lv_result = z_humaneval_108=>count_nums( CONV #( VALUE int4_table( ( 1 ) ( 100 ) ( 98 ) ( -7 ) ( 1 ) ( -1 ) ) ) ).
    cl_abap_unit_assert=>assert_equals( act = lv_result exp = 4 ).
  ENDMETHOD.

  METHOD test_mixed_array_4.
    DATA lv_result TYPE i.

    lv_result = z_humaneval_108=>count_nums( CONV #( VALUE int4_table( ( 12 ) ( 23 ) ( 34 ) ( -45 ) ( -56 ) ( 0 ) ) ) ).
    cl_abap_unit_assert=>assert_equals( act = lv_result exp = 5 ).
  ENDMETHOD.

  METHOD test_zero_and_one.
    DATA lv_result TYPE i.

    lv_result = z_humaneval_108=>count_nums( CONV #( VALUE int4_table( ( 0 ) ( 1 ) ) ) ).
    cl_abap_unit_assert=>assert_equals( act = lv_result exp = 1 ).
  ENDMETHOD.

  METHOD test_single_element.
    DATA lv_result TYPE i.

    lv_result = z_humaneval_108=>count_nums( CONV #( VALUE int4_table( ( 1 ) ) ) ).
    cl_abap_unit_assert=>assert_equals( act = lv_result exp = 1 ).
  ENDMETHOD.

ENDCLASS.
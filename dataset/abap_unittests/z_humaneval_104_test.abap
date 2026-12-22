CLASS ltcl_test_unique_digits DEFINITION
  FOR TESTING
  DURATION SHORT
  RISK LEVEL HARMLESS.

  PRIVATE SECTION.
    METHODS: test_case_1 FOR TESTING,
      test_case_2 FOR TESTING,
      test_case_3 FOR TESTING,
      test_case_4 FOR TESTING.

ENDCLASS.

CLASS ltcl_test_unique_digits IMPLEMENTATION.

  METHOD test_case_1.
    DATA: lt_expected TYPE int4_table,
          lt_actual   TYPE int4_table.

    lt_expected = VALUE #( ( 1 ) ( 15 ) ( 33 ) ).

    lt_actual = z_humaneval_104=>unique_digits( CONV #( VALUE int4_table( ( 15 ) ( 33 ) ( 1422 ) ( 1 ) ) ) ).

    cl_abap_unit_assert=>assert_equals(
      act = lt_actual
      exp = lt_expected ).
  ENDMETHOD.

  METHOD test_case_2.
    DATA: lt_expected TYPE int4_table,
          lt_actual   TYPE int4_table.

    CLEAR lt_expected.

    lt_actual = z_humaneval_104=>unique_digits( CONV #( VALUE int4_table( ( 152 ) ( 323 ) ( 1422 ) ( 10 ) ) ) ).

    cl_abap_unit_assert=>assert_equals(
      act = lt_actual
      exp = lt_expected ).
  ENDMETHOD.

  METHOD test_case_3.
    DATA: lt_expected TYPE int4_table,
          lt_actual   TYPE int4_table.

    lt_expected = VALUE #( ( 111 ) ( 151 ) ).

    lt_actual = z_humaneval_104=>unique_digits( CONV #( VALUE int4_table( ( 12345 ) ( 2033 ) ( 111 ) ( 151 ) ) ) ).

    cl_abap_unit_assert=>assert_equals(
      act = lt_actual
      exp = lt_expected ).
  ENDMETHOD.

  METHOD test_case_4.
    DATA: lt_expected TYPE int4_table,
          lt_actual   TYPE int4_table.

    lt_expected = VALUE #( ( 31 ) ( 135 ) ).

    lt_actual = z_humaneval_104=>unique_digits( CONV #( VALUE int4_table( ( 135 ) ( 103 ) ( 31 ) ) ) ).

    cl_abap_unit_assert=>assert_equals(
      act = lt_actual
      exp = lt_expected ).
  ENDMETHOD.

ENDCLASS.
CLASS ltcl_test_filter_integers DEFINITION FOR TESTING DURATION SHORT RISK LEVEL HARMLESS.
  PRIVATE SECTION.
    METHODS: test_empty_list FOR TESTING,
      test_mixed_values FOR TESTING,
      test_multiple_integers FOR TESTING.
ENDCLASS.

CLASS ltcl_test_filter_integers IMPLEMENTATION.
  METHOD test_empty_list.
    DATA: lt_expected TYPE int4_table,
          lt_result   TYPE int4_table.

    lt_result = z_humaneval_022=>filter_integers( CONV #( VALUE string_table( ) ) ).

    cl_abap_unit_assert=>assert_equals(
      act = lt_result
      exp = lt_expected
    ).
  ENDMETHOD.

  METHOD test_mixed_values.
    DATA: lt_expected TYPE int4_table,
          lt_result   TYPE int4_table.

    lt_expected = VALUE #( ( 4 ) ( 9 ) ).

    lt_result = z_humaneval_022=>filter_integers( CONV #( VALUE string_table( ( `4` ) ( `{}` ) ( `[]` ) ( `23.2` ) ( `9` ) ( `adasd` ) ) ) ).

    cl_abap_unit_assert=>assert_equals(
      act = lt_result
      exp = lt_expected
    ).
  ENDMETHOD.

  METHOD test_multiple_integers.
    DATA: lt_expected TYPE int4_table,
          lt_result   TYPE int4_table.

    lt_expected = VALUE #( ( 3 ) ( 3 ) ( 3 ) ).

    lt_result = z_humaneval_022=>filter_integers( CONV #( VALUE string_table( ( `3` ) ( `c` ) ( `3` ) ( `3` ) ( `a` ) ( `b` ) ) ) ).

    cl_abap_unit_assert=>assert_equals(
      act = lt_result
      exp = lt_expected
    ).
  ENDMETHOD.
ENDCLASS.
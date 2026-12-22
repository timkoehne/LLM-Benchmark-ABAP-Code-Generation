CLASS ltcl_test_numerical_letter DEFINITION FOR TESTING DURATION SHORT RISK LEVEL HARMLESS.

  PRIVATE SECTION.
    TYPES tt_numbers TYPE STANDARD TABLE OF decfloat34 WITH EMPTY KEY.
    METHODS: test_mixed_grades FOR TESTING,
      test_single_d_plus FOR TESTING,
      test_single_d_minus FOR TESTING,
      test_single_e FOR TESTING,
      test_various_grades FOR TESTING,
      test_zero_and_d_minus FOR TESTING.

ENDCLASS.

CLASS ltcl_test_numerical_letter IMPLEMENTATION.

  METHOD test_mixed_grades.
    DATA: lt_expected TYPE string_table,
          lt_actual   TYPE string_table.

    lt_expected = VALUE #( ( |A+| ) ( |B| ) ( |C-| ) ( |C| ) ( |A-| ) ).

    lt_actual = z_humaneval_081=>numerical_letter_grade( CONV #( VALUE tt_numbers( ( CONV #( '4.0' ) ) ( CONV #( '3' ) ) ( CONV #( '1.7' ) ) ( CONV #( '2' ) ) ( CONV #( '3.5' ) ) ) ) ).

    cl_abap_unit_assert=>assert_equals( act = lt_actual exp = lt_expected ).
  ENDMETHOD.

  METHOD test_single_d_plus.
    DATA: lt_expected TYPE string_table,
          lt_actual   TYPE string_table.

    lt_expected = VALUE #( ( |D+| ) ).

    lt_actual = z_humaneval_081=>numerical_letter_grade( CONV #( VALUE tt_numbers( ( CONV #( '1.2' ) ) ) ) ).

    cl_abap_unit_assert=>assert_equals( act = lt_actual exp = lt_expected ).
  ENDMETHOD.

  METHOD test_single_d_minus.
    DATA: lt_expected TYPE string_table,
          lt_actual   TYPE string_table.

    lt_expected = VALUE #( ( |D-| ) ).

    lt_actual = z_humaneval_081=>numerical_letter_grade( CONV #( VALUE tt_numbers( ( CONV #( '0.5' ) ) ) ) ).

    cl_abap_unit_assert=>assert_equals( act = lt_actual exp = lt_expected ).
  ENDMETHOD.

  METHOD test_single_e.
    DATA: lt_expected TYPE string_table,
          lt_actual   TYPE string_table.

    lt_expected = VALUE #( ( |E| ) ).

    lt_actual = z_humaneval_081=>numerical_letter_grade( CONV #( VALUE tt_numbers( ( CONV #( '0.0' ) ) ) ) ).

    cl_abap_unit_assert=>assert_equals( act = lt_actual exp = lt_expected ).
  ENDMETHOD.

  METHOD test_various_grades.
    DATA: lt_expected TYPE string_table,
          lt_actual   TYPE string_table.

    lt_expected = VALUE #( ( |D| ) ( |D-| ) ( |C-| ) ( |B| ) ( |B+| ) ).

    lt_actual = z_humaneval_081=>numerical_letter_grade( CONV #( VALUE tt_numbers( ( CONV #( '1' ) ) ( CONV #( '0.3' ) ) ( CONV #( '1.5' ) ) ( CONV #( '2.8' ) ) ( CONV #( '3.3' ) ) ) ) ).

    cl_abap_unit_assert=>assert_equals( act = lt_actual exp = lt_expected ).
  ENDMETHOD.

  METHOD test_zero_and_d_minus.
    DATA: lt_expected TYPE string_table,
          lt_actual   TYPE string_table.

    lt_expected = VALUE #( ( |E| ) ( |D-| ) ).

    lt_actual = z_humaneval_081=>numerical_letter_grade( CONV #( VALUE tt_numbers( ( CONV #( '0' ) ) ( CONV #( '0.7' ) ) ) ) ).

    cl_abap_unit_assert=>assert_equals( act = lt_actual exp = lt_expected ).
  ENDMETHOD.

ENDCLASS.
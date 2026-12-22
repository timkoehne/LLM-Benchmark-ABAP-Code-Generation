CLASS ltcl_test_z_humaneval_032 DEFINITION FOR TESTING DURATION SHORT RISK LEVEL HARMLESS.

  PRIVATE SECTION.
    TYPES tt_float_table TYPE STANDARD TABLE OF f WITH DEFAULT KEY.

    DATA: coeffs TYPE tt_float_table.

    METHODS: setup,
      poly
        IMPORTING
          xs            TYPE tt_float_table
          x             TYPE f
        RETURNING
          VALUE(result) TYPE f,
      test_case_1 FOR TESTING,
      test_case_2 FOR TESTING,
      test_case_3 FOR TESTING,
      test_case_4 FOR TESTING,
      test_case_5 FOR TESTING,
      test_case_6 FOR TESTING,
      test_case_7 FOR TESTING,
      test_case_8 FOR TESTING,
      test_case_9 FOR TESTING,
      test_case_10 FOR TESTING.

ENDCLASS.

CLASS ltcl_test_z_humaneval_032 IMPLEMENTATION.

  METHOD setup.
    CLEAR coeffs.
  ENDMETHOD.

  METHOD poly.
    DATA: sum   TYPE f,
          power TYPE f,
          i     TYPE i.

    sum = 0.
    i = 0.

    LOOP AT xs INTO DATA(coeff).
      power = x ** i.
      sum = sum + coeff * power.
      i = i + 1.
    ENDLOOP.

    result = sum.
  ENDMETHOD.

  METHOD test_case_1.
    coeffs = VALUE #( ( CONV f( 1 ) ) ( CONV f( 2 ) ) ).
    DATA solution TYPE f.
    solution = z_humaneval_032=>find_zero( VALUE #( FOR coeff IN coeffs ( CONV #( coeff ) ) ) ).
    DATA(poly_result) = poly( xs = coeffs x = solution ).
    cl_abap_unit_assert=>assert_true( act = COND #( WHEN abs( poly_result ) < + '1E-4' THEN abap_true ELSE abap_false ) ).
  ENDMETHOD.

  METHOD test_case_2.
    coeffs = VALUE #( ( CONV f( -6 ) ) ( CONV f( 11 ) ) ( CONV f( -6 ) ) ( CONV f( 1 ) ) ).
    DATA solution TYPE f.
    solution = z_humaneval_032=>find_zero( VALUE #( FOR coeff IN coeffs ( CONV #( coeff ) ) ) ).
    DATA(poly_result) = poly( xs = coeffs x = solution ).
    cl_abap_unit_assert=>assert_true( act = COND #( WHEN abs( poly_result ) < + '1E-4' THEN abap_true ELSE abap_false ) ).
  ENDMETHOD.

  METHOD test_case_3.
    coeffs = VALUE #( ( CONV f( 3 ) ) ( CONV f( -2 ) ) ).
    DATA solution TYPE f.
    solution = z_humaneval_032=>find_zero( VALUE #( FOR coeff IN coeffs ( CONV #( coeff ) ) ) ).
    DATA(poly_result) = poly( xs = coeffs x = solution ).
    cl_abap_unit_assert=>assert_true( act = COND #( WHEN abs( poly_result ) < + '1E-4' THEN abap_true ELSE abap_false ) ).
  ENDMETHOD.

  METHOD test_case_4.
    coeffs = VALUE #( ( CONV f( -8 ) ) ( CONV f( 5 ) ) ( CONV f( 1 ) ) ( CONV f( -2 ) ) ).
    DATA solution TYPE f.
    solution = z_humaneval_032=>find_zero( VALUE #( FOR coeff IN coeffs ( CONV #( coeff ) ) ) ).
    DATA(poly_result) = poly( xs = coeffs x = solution ).
    cl_abap_unit_assert=>assert_true( act = COND #( WHEN abs( poly_result ) < + '1E-4' THEN abap_true ELSE abap_false ) ).
  ENDMETHOD.

  METHOD test_case_5.
    coeffs = VALUE #( ( CONV f( 7 ) ) ( CONV f( -3 ) ) ( CONV f( 4 ) ) ( CONV f( -1 ) ) ).
    DATA solution TYPE f.
    solution = z_humaneval_032=>find_zero( VALUE #( FOR coeff IN coeffs ( CONV #( coeff ) ) ) ).
    DATA(poly_result) = poly( xs = coeffs x = solution ).
    cl_abap_unit_assert=>assert_true( act = COND #( WHEN abs( poly_result ) < + '1E-4' THEN abap_true ELSE abap_false ) ).
  ENDMETHOD.

  METHOD test_case_6.
    coeffs = VALUE #( ( CONV f( -5 ) ) ( CONV f( 9 ) ) ( CONV f( -7 ) ) ( CONV f( 2 ) ) ( CONV f( 1 ) ) ( CONV f( -4 ) ) ).
    DATA solution TYPE f.
    solution = z_humaneval_032=>find_zero( VALUE #( FOR coeff IN coeffs ( CONV #( coeff ) ) ) ).
    DATA(poly_result) = poly( xs = coeffs x = solution ).
    cl_abap_unit_assert=>assert_true( act = COND #( WHEN abs( poly_result ) < + '1E-4' THEN abap_true ELSE abap_false ) ).
  ENDMETHOD.

  METHOD test_case_7.
    coeffs = VALUE #( ( CONV f( 4 ) ) ( CONV f( -8 ) ) ( CONV f( 6 ) ) ( CONV f( -2 ) ) ).
    DATA solution TYPE f.
    solution = z_humaneval_032=>find_zero( VALUE #( FOR coeff IN coeffs ( CONV #( coeff ) ) ) ).
    DATA(poly_result) = poly( xs = coeffs x = solution ).
    cl_abap_unit_assert=>assert_true( act = COND #( WHEN abs( poly_result ) < + '1E-4' THEN abap_true ELSE abap_false ) ).
  ENDMETHOD.

  METHOD test_case_8.
    coeffs = VALUE #( ( CONV f( -10 ) ) ( CONV f( 3 ) ) ( CONV f( 8 ) ) ( CONV f( -1 ) ) ( CONV f( 2 ) ) ( CONV f( -6 ) ) ).
    DATA solution TYPE f.
    solution = z_humaneval_032=>find_zero( VALUE #( FOR coeff IN coeffs ( CONV #( coeff ) ) ) ).
    DATA(poly_result) = poly( xs = coeffs x = solution ).
    cl_abap_unit_assert=>assert_true( act = COND #( WHEN abs( poly_result ) < + '1E-4' THEN abap_true ELSE abap_false ) ).
  ENDMETHOD.

  METHOD test_case_9.
    coeffs = VALUE #( ( CONV f( 2 ) ) ( CONV f( -5 ) ) ( CONV f( 3 ) ) ( CONV f( -1 ) ) ).
    DATA solution TYPE f.
    solution = z_humaneval_032=>find_zero( VALUE #( FOR coeff IN coeffs ( CONV #( coeff ) ) ) ).
    DATA(poly_result) = poly( xs = coeffs x = solution ).
    cl_abap_unit_assert=>assert_true( act = COND #( WHEN abs( poly_result ) < + '1E-4' THEN abap_true ELSE abap_false ) ).
  ENDMETHOD.

  METHOD test_case_10.
    coeffs = VALUE #( ( CONV f( -1 ) ) ( CONV f( 7 ) ) ( CONV f( -4 ) ) ( CONV f( 9 ) ) ( CONV f( -2 ) ) ( CONV f( 1 ) ) ).
    DATA solution TYPE f.
    solution = z_humaneval_032=>find_zero( VALUE #( FOR coeff IN coeffs ( CONV #( coeff ) ) ) ).
    DATA(poly_result) = poly( xs = coeffs x = solution ).
    cl_abap_unit_assert=>assert_true( act = COND #( WHEN abs( poly_result ) < + '1E-4' THEN abap_true ELSE abap_false ) ).
  ENDMETHOD.

ENDCLASS.
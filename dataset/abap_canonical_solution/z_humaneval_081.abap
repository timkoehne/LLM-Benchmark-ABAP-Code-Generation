CLASS z_humaneval_081 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    TYPES tt_grades TYPE STANDARD TABLE OF f WITH DEFAULT KEY.

    CLASS-METHODS: numerical_letter_grade
      IMPORTING
        grades               TYPE tt_grades
      RETURNING
        VALUE(letter_grades) TYPE string_table.

ENDCLASS.

CLASS z_humaneval_081 IMPLEMENTATION.

  METHOD numerical_letter_grade.
    DATA: lv_grade TYPE string.

    LOOP AT grades INTO DATA(lv_gpa).
      IF lv_gpa = '4.0'.
        lv_grade = 'A+'.
      ELSEIF lv_gpa > '3.7'.
        lv_grade = 'A'.
      ELSEIF lv_gpa > '3.3'.
        lv_grade = 'A-'.
      ELSEIF lv_gpa > '3.0'.
        lv_grade = 'B+'.
      ELSEIF lv_gpa > '2.7'.
        lv_grade = 'B'.
      ELSEIF lv_gpa > '2.3'.
        lv_grade = 'B-'.
      ELSEIF lv_gpa > '2.0'.
        lv_grade = 'C+'.
      ELSEIF lv_gpa > '1.7'.
        lv_grade = 'C'.
      ELSEIF lv_gpa > '1.3'.
        lv_grade = 'C-'.
      ELSEIF lv_gpa > '1.0'.
        lv_grade = 'D+'.
      ELSEIF lv_gpa > '0.7'.
        lv_grade = 'D'.
      ELSEIF lv_gpa > '0.0'.
        lv_grade = 'D-'.
      ELSE.
        lv_grade = 'E'.
      ENDIF.

      letter_grades = VALUE #( BASE letter_grades ( lv_grade ) ).
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.
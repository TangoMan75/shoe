Describe 'test__print_constants_case.sh'
  Include ./test__print_constants_case.sh
  It 'test_print_constants_should_print_first_line_of_multiline_description'
    When call __case_run__ test_print_constants_should_print_first_line_of_multiline_description
    The status should be success
  End

  It 'test_print_constants_fails_with_missing_argument'
    When call __case_run__ test_print_constants_fails_with_missing_argument
    The status should be success
  End

  It 'test_print_constants_fails_with_nonexistent_file'
    When call __case_run__ test_print_constants_fails_with_nonexistent_file
    The status should be success
  End

End

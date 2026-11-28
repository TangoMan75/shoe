Describe 'test__print_options_case.sh'
  Include ./test__print_options_case.sh
  It 'test_print_options_should_print_first_line_of_multiline_description'
    When call __case_run__ test_print_options_should_print_first_line_of_multiline_description
    The status should be success
  End

  It 'test_print_options_should_read_classic_and_inline_constraints'
    When call __case_run__ test_print_options_should_read_classic_and_inline_constraints
    The status should be success
  End

  It 'test_print_options_should_read_annotation_aliases'
    When call __case_run__ test_print_options_should_read_annotation_aliases
    The status should be success
  End

  It 'test_print_options_fails_with_missing_argument'
    When call __case_run__ test_print_options_fails_with_missing_argument
    The status should be success
  End

  It 'test_print_options_fails_with_nonexistent_file'
    When call __case_run__ test_print_options_fails_with_nonexistent_file
    The status should be success
  End

End

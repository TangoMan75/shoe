Describe 'test__print_flags_case.sh'
  Include ./test__print_flags_case.sh
  It 'test_print_flags_should_print_first_line_of_multiline_description'
    When call __case_run__ test_print_flags_should_print_first_line_of_multiline_description
    The status should be success
  End

  It 'test_print_flags_should_read_annotation_aliases'
    When call __case_run__ test_print_flags_should_read_annotation_aliases
    The status should be success
  End

  It 'test_print_flags_fails_with_missing_argument'
    When call __case_run__ test_print_flags_fails_with_missing_argument
    The status should be success
  End

  It 'test_print_flags_fails_with_nonexistent_file'
    When call __case_run__ test_print_flags_fails_with_nonexistent_file
    The status should be success
  End

End

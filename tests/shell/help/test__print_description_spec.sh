Describe 'test__print_description_case.sh'
  Include ./test__print_description_case.sh
  It 'test_print_description_should_print_formatted_description'
    When call __case_run__ test_print_description_should_print_formatted_description
    The status should be success
  End

  It 'test_print_description_should_wrap_long_lines'
    When call __case_run__ test_print_description_should_wrap_long_lines
    The status should be success
  End

End

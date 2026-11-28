Describe 'test__echo_secondary_case.sh'
  Include ./test__echo_secondary_case.sh
  It 'test_echo_secondary_should_return_text'
    When call __case_run__ test_echo_secondary_should_return_text
    The status should be success
  End

  It 'test_echo_functions_should_indent_text'
    When call __case_run__ test_echo_functions_should_indent_text
    The status should be success
  End

End

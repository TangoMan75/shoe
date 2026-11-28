Describe 'test__echo_primary_case.sh'
  Include ./test__echo_primary_case.sh
  It 'test_echo_primary_should_return_text'
    When call __case_run__ test_echo_primary_should_return_text
    The status should be success
  End

  It 'test_echo_functions_should_indent_text'
    When call __case_run__ test_echo_functions_should_indent_text
    The status should be success
  End

  It 'test_echo_functions_should_pad_text'
    When call __case_run__ test_echo_functions_should_pad_text
    The status should be success
  End

  It 'test_echo_functions_should_not_pad_text_longer_than_padding'
    When call __case_run__ test_echo_functions_should_not_pad_text_longer_than_padding
    The status should be success
  End

  It 'test_echo_functions_should_interpret_backslash_escapes'
    When call __case_run__ test_echo_functions_should_interpret_backslash_escapes
    The status should be success
  End

End

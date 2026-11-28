Describe 'test__echo_error_case.sh'
  Include ./test__echo_error_case.sh
  It 'test_echo_error_should_prefix_message_with_error'
    When call __case_run__ test_echo_error_should_prefix_message_with_error
    The status should be success
  End

  It 'test_echo_error_should_write_to_stderr'
    When call __case_run__ test_echo_error_should_write_to_stderr
    The status should be success
  End

End

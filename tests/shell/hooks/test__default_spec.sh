Describe 'test__default_case.sh'
  Include ./test__default_case.sh
  It 'test_default_should_call_help_with_empty_command'
    When call __case_run__ test_default_should_call_help_with_empty_command
    The status should be success
  End

End

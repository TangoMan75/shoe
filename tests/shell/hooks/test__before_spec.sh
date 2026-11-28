Describe 'test__before_case.sh'
  Include ./test__before_case.sh
  It 'test_before_should_check_required_commands'
    When call __case_run__ test_before_should_check_required_commands
    The status should be success
  End

End

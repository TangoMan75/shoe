Describe 'test_self_update_case.sh'
  Include ./test_self_update_case.sh
  It 'test_self_update_should_update_current_script'
    When call __case_run__ test_self_update_should_update_current_script
    The status should be success
  End

  It 'test_self_update_fails_without_update_tag'
    When call __case_run__ test_self_update_fails_without_update_tag
    The status should be success
  End

End

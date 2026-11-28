Describe 'test_self_uninstall_case.sh'
  Include ./test_self_uninstall_case.sh
  It 'test_self_uninstall_should_uninstall_current_script'
    When call __case_run__ test_self_uninstall_should_uninstall_current_script
    The status should be success
  End

End

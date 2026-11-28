Describe 'test__alert_primary_case.sh'
  Include ./test__alert_primary_case.sh
  It 'test_alert_primary_should_print_centered_banner'
    When call __case_run__ test_alert_primary_should_print_centered_banner
    The status should be success
  End

  It 'test_alert_should_handle_long_text'
    When call __case_run__ test_alert_should_handle_long_text
    The status should be success
  End

End

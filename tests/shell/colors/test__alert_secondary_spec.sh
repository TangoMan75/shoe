Describe 'test__alert_secondary_case.sh'
  Include ./test__alert_secondary_case.sh
  It 'test_alert_secondary_should_print_centered_banner'
    When call __case_run__ test_alert_secondary_should_print_centered_banner
    The status should be success
  End

End

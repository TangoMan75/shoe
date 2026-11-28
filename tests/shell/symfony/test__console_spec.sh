Describe 'test__console_case.sh'
  Include ./test__console_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_console_returns_symfony_console_when_cli_is_installed'
    When call __case_run__ test_console_returns_symfony_console_when_cli_is_installed
    The status should be success
  End

  It 'test_console_returns_app_console_when_present'
    When call __case_run__ test_console_returns_app_console_when_present
    The status should be success
  End

  It 'test_console_returns_bin_console_when_present'
    When call __case_run__ test_console_returns_bin_console_when_present
    The status should be success
  End

  It 'test_console_exits_when_no_console_is_found'
    When call __case_run__ test_console_exits_when_no_console_is_found
    The status should be success
  End

End

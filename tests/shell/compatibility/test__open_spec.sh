Describe 'test__open_case.sh'
  Include ./test__open_case.sh
  It 'test_open_returns_start_for_cygwin'
    When call __case_run__ test_open_returns_start_for_cygwin
    The status should be success
  End

  It 'test_open_returns_start_for_msys'
    When call __case_run__ test_open_returns_start_for_msys
    The status should be success
  End

  It 'test_open_returns_open_for_darwin'
    When call __case_run__ test_open_returns_open_for_darwin
    The status should be success
  End

  It 'test_open_returns_xdg_open_for_linux'
    When call __case_run__ test_open_returns_xdg_open_for_linux
    The status should be success
  End

  It 'test_open_fails_when_os_type_is_unknown'
    When call __case_run__ test_open_fails_when_os_type_is_unknown
    The status should be success
  End

  It 'test_open_fails_for_unhandled_os_type'
    When call __case_run__ test_open_fails_for_unhandled_os_type
    The status should be success
  End

End

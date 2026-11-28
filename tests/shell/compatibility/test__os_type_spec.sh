Describe 'test__os_type_case.sh'
  Include ./test__os_type_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_os_type_returns_linux_for_linux'
    When call __case_run__ test_os_type_returns_linux_for_linux
    The status should be success
  End

  It 'test_os_type_returns_darwin_for_darwin'
    When call __case_run__ test_os_type_returns_darwin_for_darwin
    The status should be success
  End

  It 'test_os_type_returns_bsd_for_freebsd'
    When call __case_run__ test_os_type_returns_bsd_for_freebsd
    The status should be success
  End

  It 'test_os_type_returns_bsd_for_openbsd'
    When call __case_run__ test_os_type_returns_bsd_for_openbsd
    The status should be success
  End

  It 'test_os_type_returns_cygwin_for_cygwin'
    When call __case_run__ test_os_type_returns_cygwin_for_cygwin
    The status should be success
  End

  It 'test_os_type_returns_msys_for_msys'
    When call __case_run__ test_os_type_returns_msys_for_msys
    The status should be success
  End

  It 'test_os_type_returns_msys_for_mingw'
    When call __case_run__ test_os_type_returns_msys_for_mingw
    The status should be success
  End

  It 'test_os_type_prefers_uname_over_ostype'
    When call __case_run__ test_os_type_prefers_uname_over_ostype
    The status should be success
  End

  It 'test_os_type_falls_back_to_ostype_for_linux'
    When call __case_run__ test_os_type_falls_back_to_ostype_for_linux
    The status should be success
  End

  It 'test_os_type_falls_back_to_ostype_for_darwin'
    When call __case_run__ test_os_type_falls_back_to_ostype_for_darwin
    The status should be success
  End

  It 'test_os_type_falls_back_to_ostype_for_freebsd'
    When call __case_run__ test_os_type_falls_back_to_ostype_for_freebsd
    The status should be success
  End

  It 'test_os_type_falls_back_to_ostype_for_msys'
    When call __case_run__ test_os_type_falls_back_to_ostype_for_msys
    The status should be success
  End

  It 'test_os_type_fails_for_unknown_system'
    When call __case_run__ test_os_type_fails_for_unknown_system
    The status should be success
  End

  It 'test_os_type_fails_without_uname_and_ostype'
    When call __case_run__ test_os_type_fails_without_uname_and_ostype
    The status should be success
  End

End

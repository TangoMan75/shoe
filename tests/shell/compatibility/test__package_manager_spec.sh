Describe 'test__package_manager_case.sh'
  Include ./test__package_manager_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_package_manager_returns_pkg_for_bsd'
    When call __case_run__ test_package_manager_returns_pkg_for_bsd
    The status should be success
  End

  It 'test_package_manager_returns_apt_cyg_for_cygwin'
    When call __case_run__ test_package_manager_returns_apt_cyg_for_cygwin
    The status should be success
  End

  It 'test_package_manager_returns_brew_for_darwin'
    When call __case_run__ test_package_manager_returns_brew_for_darwin
    The status should be success
  End

  It 'test_package_manager_returns_pacman_for_msys'
    When call __case_run__ test_package_manager_returns_pacman_for_msys
    The status should be success
  End

  It 'test_package_manager_returns_pkg_for_termux'
    When call __case_run__ test_package_manager_returns_pkg_for_termux
    The status should be success
  End

  It 'test_package_manager_returns_first_installed_manager'
    When call __case_run__ test_package_manager_returns_first_installed_manager
    The status should be success
  End

  It 'test_package_manager_returns_apk_when_available'
    When call __case_run__ test_package_manager_returns_apk_when_available
    The status should be success
  End

  It 'test_package_manager_prefers_a_native_manager_over_snap'
    When call __case_run__ test_package_manager_prefers_a_native_manager_over_snap
    The status should be success
  End

  It 'test_package_manager_falls_back_to_snap'
    When call __case_run__ test_package_manager_falls_back_to_snap
    The status should be success
  End

  It 'test_package_manager_prefers_snap_over_flatpak'
    When call __case_run__ test_package_manager_prefers_snap_over_flatpak
    The status should be success
  End

  It 'test_package_manager_fails_when_no_manager_is_installed'
    When call __case_run__ test_package_manager_fails_when_no_manager_is_installed
    The status should be success
  End

  It 'test_package_manager_fails_when_os_type_is_unknown'
    When call __case_run__ test_package_manager_fails_when_os_type_is_unknown
    The status should be success
  End

End

Describe 'test__list_installed_apks_case.sh'
  Include ./test__list_installed_apks_case.sh
  It 'test_list_installed_apks_should_list_packages'
    When call __case_run__ test_list_installed_apks_should_list_packages
    The status should be success
  End

  It 'test_list_installed_apks_fails_when_device_is_missing'
    When call __case_run__ test_list_installed_apks_fails_when_device_is_missing
    The status should be success
  End

End

Describe 'test__install_apk_case.sh'
  Include ./test__install_apk_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_install_apk_should_install_apk'
    When call __case_run__ test_install_apk_should_install_apk
    The status should be success
  End

  It 'test_install_apk_should_replace_application_when_forced'
    When call __case_run__ test_install_apk_should_replace_application_when_forced
    The status should be success
  End

  It 'test_install_apk_should_grant_all_permissions_only_on_request'
    When call __case_run__ test_install_apk_should_grant_all_permissions_only_on_request
    The status should be success
  End

  It 'test_install_apk_should_combine_force_and_grant_all'
    When call __case_run__ test_install_apk_should_combine_force_and_grant_all
    The status should be success
  End

  It 'test_install_apk_fails_when_install_command_fails'
    When call __case_run__ test_install_apk_fails_when_install_command_fails
    The status should be success
  End

  It 'test_install_apk_fails_when_device_is_missing'
    When call __case_run__ test_install_apk_fails_when_device_is_missing
    The status should be success
  End

  It 'test_install_apk_fails_with_missing_argument'
    When call __case_run__ test_install_apk_fails_with_missing_argument
    The status should be success
  End

  It 'test_install_apk_fails_with_nonexistent_file'
    When call __case_run__ test_install_apk_fails_with_nonexistent_file
    The status should be success
  End

End

Describe 'test__pwd_case.sh'
  Include ./test__pwd_case.sh
  After 'teardown'

  It 'test_pwd_returns_script_directory_when_not_installed_in_bin_folder'
    When call __case_run__ test_pwd_returns_script_directory_when_not_installed_in_bin_folder
    The status should be success
  End

  It 'test_pwd_returns_current_directory_when_script_is_in_usr_bin'
    When call __case_run__ test_pwd_returns_current_directory_when_script_is_in_usr_bin
    The status should be success
  End

  It 'test_pwd_returns_current_directory_when_script_is_in_usr_local_bin'
    When call __case_run__ test_pwd_returns_current_directory_when_script_is_in_usr_local_bin
    The status should be success
  End

  It 'test_pwd_returns_current_directory_when_script_is_in_local_bin'
    When call __case_run__ test_pwd_returns_current_directory_when_script_is_in_local_bin
    The status should be success
  End

End

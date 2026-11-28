Describe 'test__config_ssh_file_permissions_case.sh'
  Include ./test__config_ssh_file_permissions_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_config_ssh_file_permissions_fails_without_ssh_folder'
    When call __case_run__ test_config_ssh_file_permissions_fails_without_ssh_folder
    The status should be success
  End

End

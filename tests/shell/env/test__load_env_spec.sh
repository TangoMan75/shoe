Describe 'test__load_env_case.sh'
  Include ./test__load_env_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_load_env_should_export_variables'
    When call __case_run__ test_load_env_should_export_variables
    The status should be success
  End

  It 'test_load_env_fails_with_missing_file'
    When call __case_run__ test_load_env_fails_with_missing_file
    The status should be success
  End

End

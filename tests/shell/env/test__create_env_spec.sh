Describe 'test__create_env_case.sh'
  Include ./test__create_env_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_create_env_should_create_empty_file'
    When call __case_run__ test_create_env_should_create_empty_file
    The status should be success
  End

  It 'test_create_env_should_copy_template'
    When call __case_run__ test_create_env_should_copy_template
    The status should be success
  End

  It 'test_create_env_should_not_overwrite_existing_file'
    When call __case_run__ test_create_env_should_not_overwrite_existing_file
    The status should be success
  End

  It 'test_create_env_fails_with_missing_template'
    When call __case_run__ test_create_env_fails_with_missing_template
    The status should be success
  End

End

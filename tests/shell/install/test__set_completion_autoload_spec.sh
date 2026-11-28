Describe 'test__set_completion_autoload_case.sh'
  Include ./test__set_completion_autoload_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_set_completion_autoload_should_add_autoload_block'
    When call __case_run__ test_set_completion_autoload_should_add_autoload_block
    The status should be success
  End

  It 'test_set_completion_autoload_should_use_default_alias'
    When call __case_run__ test_set_completion_autoload_should_use_default_alias
    The status should be success
  End

  It 'test_set_completion_autoload_should_replace_existing_autoload_block'
    When call __case_run__ test_set_completion_autoload_should_replace_existing_autoload_block
    The status should be success
  End

  It 'test_set_completion_autoload_fails_with_missing_arguments'
    When call __case_run__ test_set_completion_autoload_fails_with_missing_arguments
    The status should be success
  End

  It 'test_set_completion_autoload_fails_with_missing_script'
    When call __case_run__ test_set_completion_autoload_fails_with_missing_script
    The status should be success
  End

  It 'test_set_completion_autoload_fails_with_nonexistent_config'
    When call __case_run__ test_set_completion_autoload_fails_with_nonexistent_config
    The status should be success
  End

  It 'test_set_completion_autoload_fails_with_nonexistent_script'
    When call __case_run__ test_set_completion_autoload_fails_with_nonexistent_script
    The status should be success
  End

  It 'test_set_completion_autoload_fails_with_too_many_arguments'
    When call __case_run__ test_set_completion_autoload_fails_with_too_many_arguments
    The status should be success
  End

End

Describe 'test__generate_autocomplete_case.sh'
  Include ./test__generate_autocomplete_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_generate_autocomplete_should_create_completion_file'
    When call __case_run__ test_generate_autocomplete_should_create_completion_file
    The status should be success
  End

  It 'test_generate_autocomplete_should_use_default_alias'
    When call __case_run__ test_generate_autocomplete_should_use_default_alias
    The status should be success
  End

  It 'test_generate_autocomplete_fails_with_missing_argument'
    When call __case_run__ test_generate_autocomplete_fails_with_missing_argument
    The status should be success
  End

  It 'test_generate_autocomplete_fails_with_nonexistent_file'
    When call __case_run__ test_generate_autocomplete_fails_with_nonexistent_file
    The status should be success
  End

  It 'test_generate_autocomplete_fails_with_too_many_arguments'
    When call __case_run__ test_generate_autocomplete_fails_with_too_many_arguments
    The status should be success
  End

End

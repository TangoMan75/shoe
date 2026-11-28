Describe 'test__get_comspec_case.sh'
  Include ./test__get_comspec_case.sh
  It 'test_get_comspec_should_return_public_commands_and_options'
    When call __case_run__ test_get_comspec_should_return_public_commands_and_options
    The status should be success
  End

  It 'test_get_comspec_fails_with_missing_argument'
    When call __case_run__ test_get_comspec_fails_with_missing_argument
    The status should be success
  End

  It 'test_get_comspec_fails_with_nonexistent_file'
    When call __case_run__ test_get_comspec_fails_with_nonexistent_file
    The status should be success
  End

  It 'test_get_comspec_fails_with_too_many_arguments'
    When call __case_run__ test_get_comspec_fails_with_too_many_arguments
    The status should be success
  End

End

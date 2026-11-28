Describe 'test__validate_case.sh'
  Include ./test__validate_case.sh
  After 'teardown'

  It 'test_validate_should_pass_with_matching_constraint'
    When call __case_run__ test_validate_should_pass_with_matching_constraint
    The status should be success
  End

  It 'test_validate_should_exit_with_error_for_invalid_value'
    When call __case_run__ test_validate_should_exit_with_error_for_invalid_value
    The status should be success
  End

  It 'test_validate_should_read_constraint_from_script_when_omitted'
    When call __case_run__ test_validate_should_read_constraint_from_script_when_omitted
    The status should be success
  End

  It 'test_validate_should_fail_on_constraint_read_from_script'
    When call __case_run__ test_validate_should_fail_on_constraint_read_from_script
    The status should be success
  End

  It 'test_validate_should_support_value_containing_equals_sign'
    When call __case_run__ test_validate_should_support_value_containing_equals_sign
    The status should be success
  End

  It 'test_validate_fails_with_missing_argument'
    When call __case_run__ test_validate_fails_with_missing_argument
    The status should be success
  End

  It 'test_validate_fails_with_too_many_arguments'
    When call __case_run__ test_validate_fails_with_too_many_arguments
    The status should be success
  End

End

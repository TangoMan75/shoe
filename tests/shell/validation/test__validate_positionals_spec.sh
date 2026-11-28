Describe 'test__validate_positionals_case.sh'
  Include ./test__validate_positionals_case.sh
  It 'test_validate_positionals_should_validate_a_matching_value'
    When call __case_run__ test_validate_positionals_should_validate_a_matching_value
    The status should be success
  End

  It 'test_validate_positionals_should_skip_a_parameter_without_constraint'
    When call __case_run__ test_validate_positionals_should_skip_a_parameter_without_constraint
    The status should be success
  End

  It 'test_validate_positionals_fails_with_extra_values'
    When call __case_run__ test_validate_positionals_fails_with_extra_values
    The status should be success
  End

  It 'test_validate_positionals_fails_when_required_parameter_is_missing'
    When call __case_run__ test_validate_positionals_fails_when_required_parameter_is_missing
    The status should be success
  End

  It 'test_validate_positionals_should_return_success_without_values'
    When call __case_run__ test_validate_positionals_should_return_success_without_values
    The status should be success
  End

  It 'test_validate_positionals_should_assign_values_to_named_variables'
    When call __case_run__ test_validate_positionals_should_assign_values_to_named_variables
    The status should be success
  End

  It 'test_validate_positionals_should_assign_default_values'
    When call __case_run__ test_validate_positionals_should_assign_default_values
    The status should be success
  End

  It 'test_validate_positionals_should_reset_a_parameter_without_value_or_default'
    When call __case_run__ test_validate_positionals_should_reset_a_parameter_without_value_or_default
    The status should be success
  End

  It 'test_validate_positionals_should_preserve_spaces_in_values'
    When call __case_run__ test_validate_positionals_should_preserve_spaces_in_values
    The status should be success
  End

  It 'test_validate_positionals_should_preserve_spaces_in_default_values'
    When call __case_run__ test_validate_positionals_should_preserve_spaces_in_default_values
    The status should be success
  End

  It 'test_validate_positionals_fails_with_missing_arguments'
    When call __case_run__ test_validate_positionals_fails_with_missing_arguments
    The status should be success
  End

  It 'test_validate_positionals_fails_with_missing_function_name'
    When call __case_run__ test_validate_positionals_fails_with_missing_function_name
    The status should be success
  End

End

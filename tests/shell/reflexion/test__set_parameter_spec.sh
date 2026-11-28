Describe 'test__set_parameter_case.sh'
  Include ./test__set_parameter_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_set_parameter_does_not_change_when_value_unchanged'
    When call __case_run__ test_set_parameter_does_not_change_when_value_unchanged
    The status should be success
  End

  It 'test_set_parameter_fails_for_nonexistent_key'
    When call __case_run__ test_set_parameter_fails_for_nonexistent_key
    The status should be success
  End

  It 'test_set_parameter_fails_with_missing_arguments'
    When call __case_run__ test_set_parameter_fails_with_missing_arguments
    The status should be success
  End

  It 'test_set_parameter_fails_with_missing_value'
    When call __case_run__ test_set_parameter_fails_with_missing_value
    The status should be success
  End

  It 'test_set_parameter_fails_with_nonexistent_file'
    When call __case_run__ test_set_parameter_fails_with_nonexistent_file
    The status should be success
  End

  It 'test_set_parameter_should_update_existing_variable'
    When call __case_run__ test_set_parameter_should_update_existing_variable
    The status should be success
  End

  It 'test_set_parameter_should_append_new_variable_with_force'
    When call __case_run__ test_set_parameter_should_append_new_variable_with_force
    The status should be success
  End

  It 'test_set_parameter_should_write_a_value_that_sources_inertly'
    When call __case_run__ test_set_parameter_should_write_a_value_that_sources_inertly
    The status should be success
  End

  It 'test_set_parameter_should_escape_embedded_single_quotes'
    When call __case_run__ test_set_parameter_should_escape_embedded_single_quotes
    The status should be success
  End

  It 'test_set_parameter_should_keep_a_quoted_value_idempotent'
    When call __case_run__ test_set_parameter_should_keep_a_quoted_value_idempotent
    The status should be success
  End

  It 'test_set_parameter_fails_when_variable_not_found'
    When call __case_run__ test_set_parameter_fails_when_variable_not_found
    The status should be success
  End

  It 'test_set_parameter_should_not_interpret_backslash_escapes'
    When call __case_run__ test_set_parameter_should_not_interpret_backslash_escapes
    The status should be success
  End

  It 'test_set_parameter_fails_with_invalid_parameter_name'
    When call __case_run__ test_set_parameter_fails_with_invalid_parameter_name
    The status should be success
  End

  It 'test_set_parameter_fails_with_missing_file'
    When call __case_run__ test_set_parameter_fails_with_missing_file
    The status should be success
  End

  It 'test_set_parameter_updates_an_indented_assignment'
    When call __case_run__ test_set_parameter_updates_an_indented_assignment
    The status should be success
  End

  It 'test_set_parameter_updates_an_exported_assignment'
    When call __case_run__ test_set_parameter_updates_an_exported_assignment
    The status should be success
  End

End

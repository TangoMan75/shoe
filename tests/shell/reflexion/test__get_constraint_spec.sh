Describe 'test__get_constraint_case.sh'
  Include ./test__get_constraint_case.sh
  It 'test_get_constraint_returns_regex_for_variable'
    When call __case_run__ test_get_constraint_returns_regex_for_variable
    The status should be success
  End

  It 'test_get_constraint_returns_regex_for_another_variable'
    When call __case_run__ test_get_constraint_returns_regex_for_another_variable
    The status should be success
  End

  It 'test_get_constraint_should_keep_a_regex_containing_spaces'
    When call __case_run__ test_get_constraint_should_keep_a_regex_containing_spaces
    The status should be success
  End

  It 'test_get_constraint_returns_empty_for_variable_without_constraint'
    When call __case_run__ test_get_constraint_returns_empty_for_variable_without_constraint
    The status should be success
  End

  It 'test_get_constraint_returns_empty_for_nonexistent_variable'
    When call __case_run__ test_get_constraint_returns_empty_for_nonexistent_variable
    The status should be success
  End

  It 'test_get_constraint_reads_constraint_tag_from_extended_block'
    When call __case_run__ test_get_constraint_reads_constraint_tag_from_extended_block
    The status should be success
  End

  It 'test_get_constraint_reads_classic_variable_tag'
    When call __case_run__ test_get_constraint_reads_classic_variable_tag
    The status should be success
  End

  It 'test_get_constraint_reads_inline_constraint'
    When call __case_run__ test_get_constraint_reads_inline_constraint
    The status should be success
  End

  It 'test_get_constraint_returns_empty_for_plain_description'
    When call __case_run__ test_get_constraint_returns_empty_for_plain_description
    The status should be success
  End

  It 'test_get_constraint_fails_with_missing_arguments'
    When call __case_run__ test_get_constraint_fails_with_missing_arguments
    The status should be success
  End

  It 'test_get_constraint_fails_with_missing_variable'
    When call __case_run__ test_get_constraint_fails_with_missing_variable
    The status should be success
  End

  It 'test_get_constraint_fails_with_nonexistent_file'
    When call __case_run__ test_get_constraint_fails_with_nonexistent_file
    The status should be success
  End

  It 'test_get_constraint_does_not_leak_between_named_entries'
    When call __case_run__ test_get_constraint_does_not_leak_between_named_entries
    The status should be success
  End

  It 'test_get_constraint_ignores_slashes_in_default_values'
    When call __case_run__ test_get_constraint_ignores_slashes_in_default_values
    The status should be success
  End

End

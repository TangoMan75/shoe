Describe 'test__sanitize_case.sh'
  Include ./test__sanitize_case.sh
  It 'test_sanitize_should_escape_backticks'
    When call __case_run__ test_sanitize_should_escape_backticks
    The status should be success
  End

  It 'test_sanitize_should_escape_multiple_backticks'
    When call __case_run__ test_sanitize_should_escape_multiple_backticks
    The status should be success
  End

  It 'test_sanitize_should_leave_string_without_backticks_unchanged'
    When call __case_run__ test_sanitize_should_leave_string_without_backticks_unchanged
    The status should be success
  End

  It 'test_sanitize_should_return_empty_string_for_empty_input'
    When call __case_run__ test_sanitize_should_return_empty_string_for_empty_input
    The status should be success
  End

  It 'test_sanitize_should_escape_dollar_signs'
    When call __case_run__ test_sanitize_should_escape_dollar_signs
    The status should be success
  End

  It 'test_sanitize_should_escape_double_quotes'
    When call __case_run__ test_sanitize_should_escape_double_quotes
    The status should be success
  End

  It 'test_sanitize_should_escape_backslashes_once'
    When call __case_run__ test_sanitize_should_escape_backslashes_once
    The status should be success
  End

  It 'test_sanitize_should_replace_newlines_with_spaces'
    When call __case_run__ test_sanitize_should_replace_newlines_with_spaces
    The status should be success
  End

  It 'test_sanitize_should_keep_a_command_substitution_inert_when_evaluated'
    When call __case_run__ test_sanitize_should_keep_a_command_substitution_inert_when_evaluated
    The status should be success
  End

End

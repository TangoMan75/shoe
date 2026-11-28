Describe 'test__is_valid_case.sh'
  Include ./test__is_valid_case.sh
  It 'test_is_valid_should_return_true_for_matching_pattern'
    When call __case_run__ test_is_valid_should_return_true_for_matching_pattern
    The status should be success
  End

  It 'test_is_valid_should_return_false_for_non_matching_pattern'
    When call __case_run__ test_is_valid_should_return_false_for_non_matching_pattern
    The status should be success
  End

  It 'test_is_valid_should_accept_pattern_without_delimiters'
    When call __case_run__ test_is_valid_should_accept_pattern_without_delimiters
    The status should be success
  End

  It 'test_is_valid_should_return_true_for_empty_pattern'
    When call __case_run__ test_is_valid_should_return_true_for_empty_pattern
    The status should be success
  End

  It 'test_is_valid_should_validate_email_like_pattern'
    When call __case_run__ test_is_valid_should_validate_email_like_pattern
    The status should be success
  End

  It 'test_is_valid_should_treat_a_leading_dash_pattern_as_data'
    When call __case_run__ test_is_valid_should_treat_a_leading_dash_pattern_as_data
    The status should be success
  End

  It 'test_is_valid_should_validate_every_line_of_a_multiline_value'
    When call __case_run__ test_is_valid_should_validate_every_line_of_a_multiline_value
    The status should be success
  End

  It 'test_is_valid_fails_with_missing_arguments'
    When call __case_run__ test_is_valid_fails_with_missing_arguments
    The status should be success
  End

  It 'test_is_valid_fails_with_missing_pattern'
    When call __case_run__ test_is_valid_fails_with_missing_pattern
    The status should be success
  End

  It 'test_is_valid_fails_with_too_many_arguments'
    When call __case_run__ test_is_valid_fails_with_too_many_arguments
    The status should be success
  End

End

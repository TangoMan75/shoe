Describe 'test__generate_random_string_case.sh'
  Include ./test__generate_random_string_case.sh
  It 'test_generate_random_string_should_return_requested_length'
    When call __case_run__ test_generate_random_string_should_return_requested_length
    The status should be success
  End

  It 'test_generate_random_string_should_return_alphanumeric_characters'
    When call __case_run__ test_generate_random_string_should_return_alphanumeric_characters
    The status should be success
  End

  It 'test_generate_random_string_fails_with_zero'
    When call __case_run__ test_generate_random_string_fails_with_zero
    The status should be success
  End

  It 'test_generate_random_string_fails_with_negative_length'
    When call __case_run__ test_generate_random_string_fails_with_negative_length
    The status should be success
  End

  It 'test_generate_random_string_fails_with_non_numeric_length'
    When call __case_run__ test_generate_random_string_fails_with_non_numeric_length
    The status should be success
  End

End

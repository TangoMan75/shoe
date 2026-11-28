Describe 'test__get_padding_case.sh'
  Include ./test__get_padding_case.sh
  It 'test_get_padding_returns_max_length_of_public_names'
    When call __case_run__ test_get_padding_returns_max_length_of_public_names
    The status should be success
  End

  It 'test_get_padding_returns_empty_for_no_qualifying_names'
    When call __case_run__ test_get_padding_returns_empty_for_no_qualifying_names
    The status should be success
  End

  It 'test_get_padding_fails_with_missing_argument'
    When call __case_run__ test_get_padding_fails_with_missing_argument
    The status should be success
  End

  It 'test_get_padding_fails_with_nonexistent_file'
    When call __case_run__ test_get_padding_fails_with_nonexistent_file
    The status should be success
  End

End

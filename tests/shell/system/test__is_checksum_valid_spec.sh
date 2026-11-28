Describe 'test__is_checksum_valid_case.sh'
  Include ./test__is_checksum_valid_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_is_checksum_valid_returns_true_for_matching_checksum'
    When call __case_run__ test_is_checksum_valid_returns_true_for_matching_checksum
    The status should be success
  End

  It 'test_is_checksum_valid_returns_true_for_uppercase_checksum'
    When call __case_run__ test_is_checksum_valid_returns_true_for_uppercase_checksum
    The status should be success
  End

  It 'test_is_checksum_valid_returns_false_for_non_matching_checksum'
    When call __case_run__ test_is_checksum_valid_returns_false_for_non_matching_checksum
    The status should be success
  End

  It 'test_is_checksum_valid_returns_false_for_truncated_checksum'
    When call __case_run__ test_is_checksum_valid_returns_false_for_truncated_checksum
    The status should be success
  End

  It 'test_is_checksum_valid_returns_false_for_regex_checksum'
    When call __case_run__ test_is_checksum_valid_returns_false_for_regex_checksum
    The status should be success
  End

  It 'test_is_checksum_valid_fails_with_missing_arguments'
    When call __case_run__ test_is_checksum_valid_fails_with_missing_arguments
    The status should be success
  End

  It 'test_is_checksum_valid_fails_with_missing_checksum'
    When call __case_run__ test_is_checksum_valid_fails_with_missing_checksum
    The status should be success
  End

  It 'test_is_checksum_valid_fails_with_nonexistent_file'
    When call __case_run__ test_is_checksum_valid_fails_with_nonexistent_file
    The status should be success
  End

  It 'test_is_checksum_valid_fails_with_too_many_arguments'
    When call __case_run__ test_is_checksum_valid_fails_with_too_many_arguments
    The status should be success
  End

End

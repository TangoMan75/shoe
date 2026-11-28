Describe 'test__get_flags_case.sh'
  Include ./test__get_flags_case.sh
  It 'test_get_flags_returns_public_flags'
    When call __case_run__ test_get_flags_returns_public_flags
    The status should be success
  End

  It 'test_get_flags_returns_empty_for_no_flags'
    When call __case_run__ test_get_flags_returns_empty_for_no_flags
    The status should be success
  End

  It 'test_get_flags_fails_with_missing_argument'
    When call __case_run__ test_get_flags_fails_with_missing_argument
    The status should be success
  End

  It 'test_get_flags_fails_with_nonexistent_file'
    When call __case_run__ test_get_flags_fails_with_nonexistent_file
    The status should be success
  End

End

Describe 'test__get_constants_case.sh'
  Include ./test__get_constants_case.sh
  It 'test_get_constants_returns_public_constants'
    When call __case_run__ test_get_constants_returns_public_constants
    The status should be success
  End

  It 'test_get_constants_returns_all_constants_when_private_true'
    When call __case_run__ test_get_constants_returns_all_constants_when_private_true
    The status should be success
  End

  It 'test_get_constants_returns_empty_for_no_constants'
    When call __case_run__ test_get_constants_returns_empty_for_no_constants
    The status should be success
  End

  It 'test_get_constants_fails_with_missing_argument'
    When call __case_run__ test_get_constants_fails_with_missing_argument
    The status should be success
  End

  It 'test_get_constants_fails_with_nonexistent_file'
    When call __case_run__ test_get_constants_fails_with_nonexistent_file
    The status should be success
  End

End

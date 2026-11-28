Describe 'test__own_case.sh'
  Include ./test__own_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_own_fails_with_missing_source'
    When call __case_run__ test_own_fails_with_missing_source
    The status should be success
  End

  It 'test_own_fails_with_invalid_source'
    When call __case_run__ test_own_fails_with_invalid_source
    The status should be success
  End

End

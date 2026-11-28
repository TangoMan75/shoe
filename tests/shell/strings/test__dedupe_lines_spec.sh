Describe 'test__dedupe_lines_case.sh'
  Include ./test__dedupe_lines_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_dedupe_lines_should_remove_matching_lines_from_target'
    When call __case_run__ test_dedupe_lines_should_remove_matching_lines_from_target
    The status should be success
  End

  It 'test_dedupe_lines_should_leave_target_unchanged_when_nothing_matches'
    When call __case_run__ test_dedupe_lines_should_leave_target_unchanged_when_nothing_matches
    The status should be success
  End

  It 'test_dedupe_lines_fails_with_missing_argument'
    When call __case_run__ test_dedupe_lines_fails_with_missing_argument
    The status should be success
  End

  It 'test_dedupe_lines_fails_with_missing_target'
    When call __case_run__ test_dedupe_lines_fails_with_missing_target
    The status should be success
  End

  It 'test_dedupe_lines_fails_with_nonexistent_source'
    When call __case_run__ test_dedupe_lines_fails_with_nonexistent_source
    The status should be success
  End

  It 'test_dedupe_lines_fails_with_nonexistent_target'
    When call __case_run__ test_dedupe_lines_fails_with_nonexistent_target
    The status should be success
  End

  It 'test_dedupe_lines_fails_with_too_many_arguments'
    When call __case_run__ test_dedupe_lines_fails_with_too_many_arguments
    The status should be success
  End

End

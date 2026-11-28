Describe 'test__collapse_blank_lines_case.sh'
  Include ./test__collapse_blank_lines_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_collapse_blank_lines_should_collapse_double_blank_lines'
    When call __case_run__ test_collapse_blank_lines_should_collapse_double_blank_lines
    The status should be success
  End

  It 'test_collapse_blank_lines_should_leave_single_blank_line_unchanged'
    When call __case_run__ test_collapse_blank_lines_should_leave_single_blank_line_unchanged
    The status should be success
  End

  It 'test_collapse_blank_lines_fails_with_missing_argument'
    When call __case_run__ test_collapse_blank_lines_fails_with_missing_argument
    The status should be success
  End

  It 'test_collapse_blank_lines_fails_with_nonexistent_file'
    When call __case_run__ test_collapse_blank_lines_fails_with_nonexistent_file
    The status should be success
  End

  It 'test_collapse_blank_lines_fails_with_too_many_arguments'
    When call __case_run__ test_collapse_blank_lines_fails_with_too_many_arguments
    The status should be success
  End

End

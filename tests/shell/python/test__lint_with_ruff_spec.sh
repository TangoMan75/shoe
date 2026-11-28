Describe 'test__lint_with_ruff_case.sh'
  Include ./test__lint_with_ruff_case.sh
  It 'test_lint_with_ruff_should_check_python_files'
    When call __case_run__ test_lint_with_ruff_should_check_python_files
    The status should be success
  End

  It 'test_lint_with_ruff_should_fix_python_files_with_short_flag'
    When call __case_run__ test_lint_with_ruff_should_fix_python_files_with_short_flag
    The status should be success
  End

  It 'test_lint_with_ruff_should_fix_python_files_with_long_flag'
    When call __case_run__ test_lint_with_ruff_should_fix_python_files_with_long_flag
    The status should be success
  End

End

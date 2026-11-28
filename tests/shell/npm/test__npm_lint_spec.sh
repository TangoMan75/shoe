Describe 'test__npm_lint_case.sh'
  Include ./test__npm_lint_case.sh
  It 'test_npm_lint_should_run_lint_script'
    When call __case_run__ test_npm_lint_should_run_lint_script
    The status should be success
  End

End

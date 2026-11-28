Describe 'test__sf_lint_case.sh'
  Include ./test__sf_lint_case.sh
  It 'test_sf_lint_should_run_all_linters'
    When call __case_run__ test_sf_lint_should_run_all_linters
    The status should be success
  End

End

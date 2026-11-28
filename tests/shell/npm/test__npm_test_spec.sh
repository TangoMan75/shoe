Describe 'test__npm_test_case.sh'
  Include ./test__npm_test_case.sh
  It 'test_npm_test_should_run_test_script'
    When call __case_run__ test_npm_test_should_run_test_script
    The status should be success
  End

End

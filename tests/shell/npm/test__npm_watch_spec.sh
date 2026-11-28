Describe 'test__npm_watch_case.sh'
  Include ./test__npm_watch_case.sh
  It 'test_npm_watch_should_run_watch_script'
    When call __case_run__ test_npm_watch_should_run_watch_script
    The status should be success
  End

End

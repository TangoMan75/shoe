Describe 'test__get_commit_pull_request_case.sh'
  Include ./test__get_commit_pull_request_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_get_commit_pull_request_should_return_number'
    When call __case_run__ test_get_commit_pull_request_should_return_number
    The status should be success
  End

End

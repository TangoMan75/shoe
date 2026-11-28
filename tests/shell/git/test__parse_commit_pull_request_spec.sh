Describe 'test__parse_commit_pull_request_case.sh'
  Include ./test__parse_commit_pull_request_case.sh
  It 'test_parse_commit_pull_request_should_return_number'
    When call __case_run__ test_parse_commit_pull_request_should_return_number
    The status should be success
  End

  It 'test_parse_commit_pull_request_should_return_empty_without_pull_request'
    When call __case_run__ test_parse_commit_pull_request_should_return_empty_without_pull_request
    The status should be success
  End

End

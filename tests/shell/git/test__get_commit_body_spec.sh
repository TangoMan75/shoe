Describe 'test__get_commit_body_case.sh'
  Include ./test__get_commit_body_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_get_commit_body_should_return_trimmed_body'
    When call __case_run__ test_get_commit_body_should_return_trimmed_body
    The status should be success
  End

End

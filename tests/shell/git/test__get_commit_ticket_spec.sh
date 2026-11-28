Describe 'test__get_commit_ticket_case.sh'
  Include ./test__get_commit_ticket_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_get_commit_ticket_should_prefer_branch_ticket'
    When call __case_run__ test_get_commit_ticket_should_prefer_branch_ticket
    The status should be success
  End

  It 'test_get_commit_ticket_should_fallback_to_commit_ticket'
    When call __case_run__ test_get_commit_ticket_should_fallback_to_commit_ticket
    The status should be success
  End

End

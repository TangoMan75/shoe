Describe 'test__get_branch_ticket_case.sh'
  Include ./test__get_branch_ticket_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_get_branch_ticket_should_return_ticket'
    When call __case_run__ test_get_branch_ticket_should_return_ticket
    The status should be success
  End

End

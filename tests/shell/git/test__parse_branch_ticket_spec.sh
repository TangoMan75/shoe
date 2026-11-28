Describe 'test__parse_branch_ticket_case.sh'
  Include ./test__parse_branch_ticket_case.sh
  It 'test_parse_branch_ticket_should_return_ticket'
    When call __case_run__ test_parse_branch_ticket_should_return_ticket
    The status should be success
  End

  It 'test_parse_branch_ticket_should_return_empty_without_ticket'
    When call __case_run__ test_parse_branch_ticket_should_return_empty_without_ticket
    The status should be success
  End

End

Describe 'test__print_jira_url_case.sh'
  Include ./test__print_jira_url_case.sh
  It 'test_script_execution_should_return_expected_status_code'
    When call __case_run__ test_script_execution_should_return_expected_status_code
    The status should be success
  End

  It 'test_print_jira_url_should_print_ticket_url'
    When call __case_run__ test_print_jira_url_should_print_ticket_url
    The status should be success
  End

End

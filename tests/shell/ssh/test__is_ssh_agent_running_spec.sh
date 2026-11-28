Describe 'test__is_ssh_agent_running_case.sh'
  Include ./test__is_ssh_agent_running_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_is_ssh_agent_running_should_return_false_without_socket'
    When call __case_run__ test_is_ssh_agent_running_should_return_false_without_socket
    The status should be success
  End

  It 'test_is_ssh_agent_running_should_return_false_for_missing_socket'
    When call __case_run__ test_is_ssh_agent_running_should_return_false_for_missing_socket
    The status should be success
  End

End

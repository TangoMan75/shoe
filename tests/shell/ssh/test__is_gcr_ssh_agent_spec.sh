Describe 'test__is_gcr_ssh_agent_case.sh'
  Include ./test__is_gcr_ssh_agent_case.sh
  It 'test_is_gcr_ssh_agent_should_return_true_for_gcr_socket'
    When call __case_run__ test_is_gcr_ssh_agent_should_return_true_for_gcr_socket
    The status should be success
  End

  It 'test_is_gcr_ssh_agent_should_return_false_for_other_socket'
    When call __case_run__ test_is_gcr_ssh_agent_should_return_false_for_other_socket
    The status should be success
  End

End

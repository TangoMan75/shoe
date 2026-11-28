Describe 'test__docker_exec_case.sh'
  Include ./test__docker_exec_case.sh
  It 'test_docker_exec_should_execute_command_in_container'
    When call __case_run__ test_docker_exec_should_execute_command_in_container
    The status should be success
  End

  It 'test_docker_exec_should_execute_command_as_given_user'
    When call __case_run__ test_docker_exec_should_execute_command_as_given_user
    The status should be success
  End

  It 'test_docker_exec_fails_with_missing_arguments'
    When call __case_run__ test_docker_exec_fails_with_missing_arguments
    The status should be success
  End

  It 'test_docker_exec_fails_with_too_many_arguments'
    When call __case_run__ test_docker_exec_fails_with_too_many_arguments
    The status should be success
  End

End

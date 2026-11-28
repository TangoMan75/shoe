Describe 'test__docker_compose_stop_case.sh'
  Include ./test__docker_compose_stop_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_docker_compose_stop_should_stop_without_file'
    When call __case_run__ test_docker_compose_stop_should_stop_without_file
    The status should be success
  End

  It 'test_docker_compose_stop_should_stop_with_given_file'
    When call __case_run__ test_docker_compose_stop_should_stop_with_given_file
    The status should be success
  End

  It 'test_docker_compose_stop_fails_with_nonexistent_file'
    When call __case_run__ test_docker_compose_stop_fails_with_nonexistent_file
    The status should be success
  End

  It 'test_docker_compose_stop_fails_with_too_many_arguments'
    When call __case_run__ test_docker_compose_stop_fails_with_too_many_arguments
    The status should be success
  End

End

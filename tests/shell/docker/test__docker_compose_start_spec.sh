Describe 'test__docker_compose_start_case.sh'
  Include ./test__docker_compose_start_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_docker_compose_start_should_start_without_file'
    When call __case_run__ test_docker_compose_start_should_start_without_file
    The status should be success
  End

  It 'test_docker_compose_start_should_start_with_compose_file'
    When call __case_run__ test_docker_compose_start_should_start_with_compose_file
    The status should be success
  End

  It 'test_docker_compose_start_should_start_with_compose_and_env_files'
    When call __case_run__ test_docker_compose_start_should_start_with_compose_and_env_files
    The status should be success
  End

  It 'test_docker_compose_start_fails_with_nonexistent_compose_file'
    When call __case_run__ test_docker_compose_start_fails_with_nonexistent_compose_file
    The status should be success
  End

  It 'test_docker_compose_start_fails_with_nonexistent_env_file'
    When call __case_run__ test_docker_compose_start_fails_with_nonexistent_env_file
    The status should be success
  End

  It 'test_docker_compose_start_fails_with_too_many_arguments'
    When call __case_run__ test_docker_compose_start_fails_with_too_many_arguments
    The status should be success
  End

End

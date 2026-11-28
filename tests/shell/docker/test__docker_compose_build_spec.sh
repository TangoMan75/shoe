Describe 'test__docker_compose_build_case.sh'
  Include ./test__docker_compose_build_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_docker_compose_build_should_build_without_file'
    When call __case_run__ test_docker_compose_build_should_build_without_file
    The status should be success
  End

  It 'test_docker_compose_build_should_build_with_given_file'
    When call __case_run__ test_docker_compose_build_should_build_with_given_file
    The status should be success
  End

  It 'test_docker_compose_build_fails_with_nonexistent_file'
    When call __case_run__ test_docker_compose_build_fails_with_nonexistent_file
    The status should be success
  End

  It 'test_docker_compose_build_fails_with_too_many_arguments'
    When call __case_run__ test_docker_compose_build_fails_with_too_many_arguments
    The status should be success
  End

End

Describe 'test__docker_run_whoami_case.sh'
  Include ./test__docker_run_whoami_case.sh
  It 'test_docker_run_whoami_should_run_whoami_container'
    When call __case_run__ test_docker_run_whoami_should_run_whoami_container
    The status should be success
  End

  It 'test_docker_run_whoami_fails_with_arguments'
    When call __case_run__ test_docker_run_whoami_fails_with_arguments
    The status should be success
  End

End

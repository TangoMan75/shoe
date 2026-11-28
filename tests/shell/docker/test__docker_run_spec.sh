Describe 'test__docker_run_case.sh'
  Include ./test__docker_run_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_docker_run_should_run_container'
    When call __case_run__ test_docker_run_should_run_container
    The status should be success
  End

  It 'test_docker_run_should_mount_volume_when_folder_is_provided'
    When call __case_run__ test_docker_run_should_mount_volume_when_folder_is_provided
    The status should be success
  End

  It 'test_docker_run_fails_with_missing_arguments'
    When call __case_run__ test_docker_run_fails_with_missing_arguments
    The status should be success
  End

  It 'test_docker_run_fails_with_nonexistent_volume'
    When call __case_run__ test_docker_run_fails_with_nonexistent_volume
    The status should be success
  End

  It 'test_docker_run_fails_with_too_many_arguments'
    When call __case_run__ test_docker_run_fails_with_too_many_arguments
    The status should be success
  End

End

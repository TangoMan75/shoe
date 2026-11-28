Describe 'test__docker_rm_case.sh'
  Include ./test__docker_rm_case.sh
  It 'test_docker_rm_should_remove_container'
    When call __case_run__ test_docker_rm_should_remove_container
    The status should be success
  End

  It 'test_docker_rm_fails_with_missing_argument'
    When call __case_run__ test_docker_rm_fails_with_missing_argument
    The status should be success
  End

  It 'test_docker_rm_fails_with_too_many_arguments'
    When call __case_run__ test_docker_rm_fails_with_too_many_arguments
    The status should be success
  End

End

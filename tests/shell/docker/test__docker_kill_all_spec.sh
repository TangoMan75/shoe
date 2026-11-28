Describe 'test__docker_kill_all_case.sh'
  Include ./test__docker_kill_all_case.sh
  It 'test_docker_kill_all_should_kill_all_containers'
    When call __case_run__ test_docker_kill_all_should_kill_all_containers
    The status should be success
  End

End

Describe 'test__docker_status_case.sh'
  Include ./test__docker_status_case.sh
  It 'test_docker_status_should_print_container_infos'
    When call __case_run__ test_docker_status_should_print_container_infos
    The status should be success
  End

End

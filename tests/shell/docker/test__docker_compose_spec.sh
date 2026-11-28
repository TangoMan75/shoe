Describe 'test__docker_compose_case.sh'
  Include ./test__docker_compose_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_docker_compose_returns_plugin_when_available'
    When call __case_run__ test_docker_compose_returns_plugin_when_available
    The status should be success
  End

  It 'test_docker_compose_returns_standalone_binary_as_fallback'
    When call __case_run__ test_docker_compose_returns_standalone_binary_as_fallback
    The status should be success
  End

  It 'test_docker_compose_exits_when_no_compose_is_available'
    When call __case_run__ test_docker_compose_exits_when_no_compose_is_available
    The status should be success
  End

End

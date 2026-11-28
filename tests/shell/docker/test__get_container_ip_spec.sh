Describe 'test__get_container_ip_case.sh'
  Include ./test__get_container_ip_case.sh
  It 'test_get_container_ip_should_return_container_ip'
    When call __case_run__ test_get_container_ip_should_return_container_ip
    The status should be success
  End

  It 'test_get_container_ip_fails_when_container_is_not_running'
    When call __case_run__ test_get_container_ip_fails_when_container_is_not_running
    The status should be success
  End

  It 'test_get_container_ip_returns_localhost_when_ip_is_empty'
    When call __case_run__ test_get_container_ip_returns_localhost_when_ip_is_empty
    The status should be success
  End

  It 'test_get_container_ip_fails_with_missing_argument'
    When call __case_run__ test_get_container_ip_fails_with_missing_argument
    The status should be success
  End

End

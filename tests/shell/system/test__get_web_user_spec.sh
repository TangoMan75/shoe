Describe 'test__get_web_user_case.sh'
  Include ./test__get_web_user_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_get_web_user_should_return_web_server_user'
    When call __case_run__ test_get_web_user_should_return_web_server_user
    The status should be success
  End

  It 'test_get_web_user_should_fallback_to_www_data'
    When call __case_run__ test_get_web_user_should_fallback_to_www_data
    The status should be success
  End

End

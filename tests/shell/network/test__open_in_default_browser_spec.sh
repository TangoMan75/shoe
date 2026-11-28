Describe 'test__open_in_default_browser_case.sh'
  Include ./test__open_in_default_browser_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_open_in_default_browser_should_use_default_values'
    When call __case_run__ test_open_in_default_browser_should_use_default_values
    The status should be success
  End

  It 'test_open_in_default_browser_should_open_given_url'
    When call __case_run__ test_open_in_default_browser_should_open_given_url
    The status should be success
  End

  It 'test_open_in_default_browser_fails_with_too_many_arguments'
    When call __case_run__ test_open_in_default_browser_fails_with_too_many_arguments
    The status should be success
  End

End

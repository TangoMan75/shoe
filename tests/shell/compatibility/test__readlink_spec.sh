Describe 'test__readlink_case.sh'
  Include ./test__readlink_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_readlink_returns_realpath'
    Skip if 'case skip' __case_is_skipped__ 'test_readlink_returns_realpath'
    When call __case_run__ test_readlink_returns_realpath
    The status should be success
  End

  It 'test_readlink_returns_greadlink_with_follow'
    Skip if 'case skip' __case_is_skipped__ 'test_readlink_returns_greadlink_with_follow'
    When call __case_run__ test_readlink_returns_greadlink_with_follow
    The status should be success
  End

  It 'test_readlink_returns_readlink_with_follow'
    Skip if 'case skip' __case_is_skipped__ 'test_readlink_returns_readlink_with_follow'
    When call __case_run__ test_readlink_returns_readlink_with_follow
    The status should be success
  End

  It 'test_readlink_fails_when_readlink_has_no_follow_support'
    Skip if 'case skip' __case_is_skipped__ 'test_readlink_fails_when_readlink_has_no_follow_support'
    When call __case_run__ test_readlink_fails_when_readlink_has_no_follow_support
    The status should be success
  End

  It 'test_readlink_fails_when_no_command_found'
    Skip if 'case skip' __case_is_skipped__ 'test_readlink_fails_when_no_command_found'
    When call __case_run__ test_readlink_fails_when_no_command_found
    The status should be success
  End

End

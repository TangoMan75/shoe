Describe 'test__phpunit_case.sh'
  Include ./test__phpunit_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_phpunit_returns_vendor_binary_when_present'
    When call __case_run__ test_phpunit_returns_vendor_binary_when_present
    The status should be success
  End

  It 'test_phpunit_returns_simple_phpunit_when_present'
    When call __case_run__ test_phpunit_returns_simple_phpunit_when_present
    The status should be success
  End

  It 'test_phpunit_returns_bridge_binary_when_present'
    When call __case_run__ test_phpunit_returns_bridge_binary_when_present
    The status should be success
  End

  It 'test_phpunit_returns_bin_phpunit_when_present'
    When call __case_run__ test_phpunit_returns_bin_phpunit_when_present
    The status should be success
  End

  It 'test_phpunit_fails_when_no_binary_is_found'
    When call __case_run__ test_phpunit_fails_when_no_binary_is_found
    The status should be success
  End

End

Describe 'test__sf_security_case.sh'
  Include ./test__sf_security_case.sh
  It 'test_sf_security_should_use_symfony_when_installed'
    When call __case_run__ test_sf_security_should_use_symfony_when_installed
    The status should be success
  End

  It 'test_sf_security_should_fallback_to_composer_audit'
    When call __case_run__ test_sf_security_should_fallback_to_composer_audit
    The status should be success
  End

  It 'test_sf_security_fails_when_no_tool_is_available'
    When call __case_run__ test_sf_security_fails_when_no_tool_is_available
    The status should be success
  End

End

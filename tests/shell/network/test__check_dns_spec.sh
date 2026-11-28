Describe 'test__check_dns_case.sh'
  Include ./test__check_dns_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_check_dns_should_query_default_record_type'
    When call __case_run__ test_check_dns_should_query_default_record_type
    The status should be success
  End

  It 'test_check_dns_should_query_given_record_type'
    When call __case_run__ test_check_dns_should_query_given_record_type
    The status should be success
  End

  It 'test_check_dns_fails_with_missing_domain'
    When call __case_run__ test_check_dns_fails_with_missing_domain
    The status should be success
  End

End

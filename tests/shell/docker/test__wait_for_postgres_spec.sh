Describe 'test__wait_for_postgres_case.sh'
  Include ./test__wait_for_postgres_case.sh
  It 'test_wait_for_postgres_should_wait_until_database_is_ready'
    When call __case_run__ test_wait_for_postgres_should_wait_until_database_is_ready
    The status should be success
  End

  It 'test_wait_for_postgres_should_use_username_when_provided'
    When call __case_run__ test_wait_for_postgres_should_use_username_when_provided
    The status should be success
  End

  It 'test_wait_for_postgres_fails_with_missing_argument'
    When call __case_run__ test_wait_for_postgres_fails_with_missing_argument
    The status should be success
  End

  It 'test_wait_for_postgres_fails_with_too_many_arguments'
    When call __case_run__ test_wait_for_postgres_fails_with_too_many_arguments
    The status should be success
  End

End

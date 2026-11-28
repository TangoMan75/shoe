Describe 'test__db_create_case.sh'
  Include ./test__db_create_case.sh
  It 'test_db_create_should_create_database'
    When call __case_run__ test_db_create_should_create_database
    The status should be success
  End

  It 'test_db_create_fails_with_missing_argument'
    When call __case_run__ test_db_create_fails_with_missing_argument
    The status should be success
  End

  It 'test_db_create_fails_with_too_many_arguments'
    When call __case_run__ test_db_create_fails_with_too_many_arguments
    The status should be success
  End

End

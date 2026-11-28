Describe 'test__db_query_case.sh'
  Include ./test__db_query_case.sh
  It 'test_db_query_should_execute_sql'
    When call __case_run__ test_db_query_should_execute_sql
    The status should be success
  End

  It 'test_db_query_fails_with_missing_argument'
    When call __case_run__ test_db_query_fails_with_missing_argument
    The status should be success
  End

End

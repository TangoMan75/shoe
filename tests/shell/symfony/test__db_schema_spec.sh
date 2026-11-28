Describe 'test__db_schema_case.sh'
  Include ./test__db_schema_case.sh
  It 'test_db_schema_should_create_schema'
    When call __case_run__ test_db_schema_should_create_schema
    The status should be success
  End

  It 'test_db_schema_fails_with_missing_argument'
    When call __case_run__ test_db_schema_fails_with_missing_argument
    The status should be success
  End

End

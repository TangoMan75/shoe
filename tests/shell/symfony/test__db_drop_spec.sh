Describe 'test__db_drop_case.sh'
  Include ./test__db_drop_case.sh
  It 'test_db_drop_should_drop_database'
    When call __case_run__ test_db_drop_should_drop_database
    The status should be success
  End

  It 'test_db_drop_fails_with_missing_argument'
    When call __case_run__ test_db_drop_fails_with_missing_argument
    The status should be success
  End

End

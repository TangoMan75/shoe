Describe 'test__parse_commit_type_case.sh'
  Include ./test__parse_commit_type_case.sh
  It 'test_parse_commit_type_should_return_type'
    When call __case_run__ test_parse_commit_type_should_return_type
    The status should be success
  End

  It 'test_parse_commit_type_should_return_empty_for_non_conventional_message'
    When call __case_run__ test_parse_commit_type_should_return_empty_for_non_conventional_message
    The status should be success
  End

End

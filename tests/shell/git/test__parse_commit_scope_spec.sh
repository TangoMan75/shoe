Describe 'test__parse_commit_scope_case.sh'
  Include ./test__parse_commit_scope_case.sh
  It 'test_parse_commit_scope_should_return_scope'
    When call __case_run__ test_parse_commit_scope_should_return_scope
    The status should be success
  End

  It 'test_parse_commit_scope_should_return_empty_without_scope'
    When call __case_run__ test_parse_commit_scope_should_return_empty_without_scope
    The status should be success
  End

End

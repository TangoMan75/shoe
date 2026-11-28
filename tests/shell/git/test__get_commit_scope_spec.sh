Describe 'test__get_commit_scope_case.sh'
  Include ./test__get_commit_scope_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_get_commit_scope_should_return_scope'
    When call __case_run__ test_get_commit_scope_should_return_scope
    The status should be success
  End

End

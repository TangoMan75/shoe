Describe 'test__get_commit_type_case.sh'
  Include ./test__get_commit_type_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_get_commit_type_should_prefer_branch_type'
    When call __case_run__ test_get_commit_type_should_prefer_branch_type
    The status should be success
  End

  It 'test_get_commit_type_should_fallback_to_commit_type'
    When call __case_run__ test_get_commit_type_should_fallback_to_commit_type
    The status should be success
  End

End

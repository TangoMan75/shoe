Describe 'test__get_branch_type_case.sh'
  Include ./test__get_branch_type_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_get_branch_type_should_return_type'
    When call __case_run__ test_get_branch_type_should_return_type
    The status should be success
  End

End

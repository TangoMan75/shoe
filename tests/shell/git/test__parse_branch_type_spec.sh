Describe 'test__parse_branch_type_case.sh'
  Include ./test__parse_branch_type_case.sh
  It 'test_parse_branch_type_should_return_type'
    When call __case_run__ test_parse_branch_type_should_return_type
    The status should be success
  End

  It 'test_parse_branch_type_should_return_empty_for_unconventional_branch'
    When call __case_run__ test_parse_branch_type_should_return_empty_for_unconventional_branch
    The status should be success
  End

End

Describe 'test__parse_branch_subject_case.sh'
  Include ./test__parse_branch_subject_case.sh
  It 'test_parse_branch_subject_should_remove_type_and_ticket'
    When call __case_run__ test_parse_branch_subject_should_remove_type_and_ticket
    The status should be success
  End

  It 'test_parse_branch_subject_should_return_branch_without_type'
    When call __case_run__ test_parse_branch_subject_should_return_branch_without_type
    The status should be success
  End

  It 'test_parse_branch_subject_should_return_unconventional_branch_unchanged'
    When call __case_run__ test_parse_branch_subject_should_return_unconventional_branch_unchanged
    The status should be success
  End

End

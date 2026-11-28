Describe 'test__format_branch_subject_case.sh'
  Include ./test__format_branch_subject_case.sh
  It 'test_format_branch_subject_should_remove_type_and_ticket'
    When call __case_run__ test_format_branch_subject_should_remove_type_and_ticket
    The status should be success
  End

  It 'test_format_branch_subject_should_lowercase_and_replace_special_characters'
    When call __case_run__ test_format_branch_subject_should_lowercase_and_replace_special_characters
    The status should be success
  End

  It 'test_format_branch_subject_should_remove_trailing_underscores'
    When call __case_run__ test_format_branch_subject_should_remove_trailing_underscores
    The status should be success
  End

End

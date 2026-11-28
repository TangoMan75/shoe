Describe 'test__parse_commit_subject_case.sh'
  Include ./test__parse_commit_subject_case.sh
  It 'test_parse_commit_subject_should_remove_type_scope_ticket_and_pull_request'
    When call __case_run__ test_parse_commit_subject_should_remove_type_scope_ticket_and_pull_request
    The status should be success
  End

  It 'test_parse_commit_subject_should_keep_subject_without_annotations'
    When call __case_run__ test_parse_commit_subject_should_keep_subject_without_annotations
    The status should be success
  End

End

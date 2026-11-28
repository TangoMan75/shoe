Describe 'test__format_commit_subject_case.sh'
  Include ./test__format_commit_subject_case.sh
  It 'test_format_commit_subject_should_remove_annotations'
    When call __case_run__ test_format_commit_subject_should_remove_annotations
    The status should be success
  End

  It 'test_format_commit_subject_should_squeeze_spaces'
    When call __case_run__ test_format_commit_subject_should_squeeze_spaces
    The status should be success
  End

End

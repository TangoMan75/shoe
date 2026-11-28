Describe 'test__get_branch_subject_case.sh'
  Include ./test__get_branch_subject_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_get_branch_subject_should_return_subject'
    When call __case_run__ test_get_branch_subject_should_return_subject
    The status should be success
  End

End

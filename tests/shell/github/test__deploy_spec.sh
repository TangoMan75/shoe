Describe 'test__deploy_case.sh'
  Include ./test__deploy_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_deploy_should_push_source_folder_to_gh_pages'
    When call __case_run__ test_deploy_should_push_source_folder_to_gh_pages
    The status should be success
  End

  It 'test_deploy_fails_with_missing_argument'
    When call __case_run__ test_deploy_fails_with_missing_argument
    The status should be success
  End

  It 'test_deploy_fails_with_nonexistent_folder'
    When call __case_run__ test_deploy_fails_with_nonexistent_folder
    The status should be success
  End

  It 'test_deploy_fails_with_too_many_arguments'
    When call __case_run__ test_deploy_fails_with_too_many_arguments
    The status should be success
  End

  It 'test_deploy_fails_outside_git_repository'
    When call __case_run__ test_deploy_fails_outside_git_repository
    The status should be success
  End

  It 'test_deploy_fails_when_the_subtree_split_yields_nothing'
    When call __case_run__ test_deploy_fails_when_the_subtree_split_yields_nothing
    The status should be success
  End

End

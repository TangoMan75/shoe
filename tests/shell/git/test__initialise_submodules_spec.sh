Describe 'test__initialise_submodules_case.sh'
  Include ./test__initialise_submodules_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_initialise_submodules_should_update_submodules'
    When call __case_run__ test_initialise_submodules_should_update_submodules
    The status should be success
  End

  It 'test_initialise_submodules_fails_outside_git_repository'
    When call __case_run__ test_initialise_submodules_fails_outside_git_repository
    The status should be success
  End

End

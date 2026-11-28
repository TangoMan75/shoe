Describe 'test__npm_build_case.sh'
  Include ./test__npm_build_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_npm_build_should_build_to_destination_folder'
    When call __case_run__ test_npm_build_should_build_to_destination_folder
    The status should be success
  End

  It 'test_npm_build_should_remove_destination_folder'
    When call __case_run__ test_npm_build_should_remove_destination_folder
    The status should be success
  End

  It 'test_npm_build_fails_with_missing_argument'
    When call __case_run__ test_npm_build_fails_with_missing_argument
    The status should be success
  End

  It 'test_npm_build_fails_with_nonexistent_folder'
    When call __case_run__ test_npm_build_fails_with_nonexistent_folder
    The status should be success
  End

  It 'test_npm_build_fails_with_too_many_arguments'
    When call __case_run__ test_npm_build_fails_with_too_many_arguments
    The status should be success
  End

End

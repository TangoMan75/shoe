Describe 'test__sf_test_case.sh'
  Include ./test__sf_test_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_sf_test_should_run_all_tests_without_file'
    When call __case_run__ test_sf_test_should_run_all_tests_without_file
    The status should be success
  End

  It 'test_sf_test_should_run_given_test_file'
    When call __case_run__ test_sf_test_should_run_given_test_file
    The status should be success
  End

  It 'test_sf_test_fails_with_nonexistent_file'
    When call __case_run__ test_sf_test_fails_with_nonexistent_file
    The status should be success
  End

  It 'test_sf_test_fails_with_too_many_arguments'
    When call __case_run__ test_sf_test_fails_with_too_many_arguments
    The status should be success
  End

End

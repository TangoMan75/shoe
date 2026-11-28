Describe 'test__find_container_name_case.sh'
  Include ./test__find_container_name_case.sh
  It 'test_find_container_name_should_return_first_matching_container'
    When call __case_run__ test_find_container_name_should_return_first_matching_container
    The status should be success
  End

  It 'test_find_container_name_fails_with_missing_argument'
    When call __case_run__ test_find_container_name_fails_with_missing_argument
    The status should be success
  End

  It 'test_find_container_name_fails_with_too_many_arguments'
    When call __case_run__ test_find_container_name_fails_with_too_many_arguments
    The status should be success
  End

End

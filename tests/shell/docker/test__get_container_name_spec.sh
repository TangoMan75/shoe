Describe 'test__get_container_name_case.sh'
  Include ./test__get_container_name_case.sh
  It 'test_get_container_name_should_return_container_name'
    When call __case_run__ test_get_container_name_should_return_container_name
    The status should be success
  End

  It 'test_get_container_name_fails_with_missing_argument'
    When call __case_run__ test_get_container_name_fails_with_missing_argument
    The status should be success
  End

End

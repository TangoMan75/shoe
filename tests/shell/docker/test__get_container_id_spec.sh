Describe 'test__get_container_id_case.sh'
  Include ./test__get_container_id_case.sh
  It 'test_get_container_id_should_return_truncated_id_by_default'
    When call __case_run__ test_get_container_id_should_return_truncated_id_by_default
    The status should be success
  End

  It 'test_get_container_id_should_return_full_id_when_truncate_is_false'
    When call __case_run__ test_get_container_id_should_return_full_id_when_truncate_is_false
    The status should be success
  End

  It 'test_get_container_id_fails_with_missing_argument'
    When call __case_run__ test_get_container_id_fails_with_missing_argument
    The status should be success
  End

End

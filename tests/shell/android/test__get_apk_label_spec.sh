Describe 'test__get_apk_label_case.sh'
  Include ./test__get_apk_label_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_get_apk_label_should_return_application_label'
    When call __case_run__ test_get_apk_label_should_return_application_label
    The status should be success
  End

  It 'test_get_apk_label_fails_with_missing_argument'
    When call __case_run__ test_get_apk_label_fails_with_missing_argument
    The status should be success
  End

  It 'test_get_apk_label_fails_with_nonexistent_file'
    When call __case_run__ test_get_apk_label_fails_with_nonexistent_file
    The status should be success
  End

End

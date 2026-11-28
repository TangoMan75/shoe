Describe 'test__get_file_extension_case.sh'
  Include ./test__get_file_extension_case.sh
  It 'test_get_file_extension_should_return_last_extension'
    When call __case_run__ test_get_file_extension_should_return_last_extension
    The status should be success
  End

  It 'test_get_file_extension_should_return_simple_extension'
    When call __case_run__ test_get_file_extension_should_return_simple_extension
    The status should be success
  End

  It 'test_get_file_extension_should_return_dotfile_extension'
    When call __case_run__ test_get_file_extension_should_return_dotfile_extension
    The status should be success
  End

  It 'test_get_file_extension_should_fail_for_file_without_extension'
    When call __case_run__ test_get_file_extension_should_fail_for_file_without_extension
    The status should be success
  End

  It 'test_get_file_extension_fails_with_missing_argument'
    When call __case_run__ test_get_file_extension_fails_with_missing_argument
    The status should be success
  End

  It 'test_get_file_extension_fails_with_too_many_arguments'
    When call __case_run__ test_get_file_extension_fails_with_too_many_arguments
    The status should be success
  End

End

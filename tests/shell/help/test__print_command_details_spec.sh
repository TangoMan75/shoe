Describe 'test__print_command_details_case.sh'
  Include ./test__print_command_details_case.sh
  It 'test_should_print_command_details'
    When call __case_run__ test_should_print_command_details
    The status should be success
  End

  It 'test_should_omit_empty_sections'
    When call __case_run__ test_should_omit_empty_sections
    The status should be success
  End

  It 'test_should_fail_with_missing_arguments'
    When call __case_run__ test_should_fail_with_missing_arguments
    The status should be success
  End

  It 'test_should_fail_with_missing_command_name'
    When call __case_run__ test_should_fail_with_missing_command_name
    The status should be success
  End

  It 'test_should_fail_with_missing_annotations'
    When call __case_run__ test_should_fail_with_missing_annotations
    The status should be success
  End

  It 'test_should_fail_with_nonexistent_file'
    When call __case_run__ test_should_fail_with_nonexistent_file
    The status should be success
  End

  It 'test_should_fail_with_too_many_arguments'
    When call __case_run__ test_should_fail_with_too_many_arguments
    The status should be success
  End

End

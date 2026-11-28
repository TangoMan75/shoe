Describe 'test__help_case.sh'
  Include ./test__help_case.sh
  It 'test_help_should_print_full_script_help'
    When call __case_run__ test_help_should_print_full_script_help
    The status should be success
  End

  It 'test_help_should_print_command_details_when_annotations_are_found'
    When call __case_run__ test_help_should_print_command_details_when_annotations_are_found
    The status should be success
  End

  It 'test_help_reports_an_unknown_command'
    When call __case_run__ test_help_reports_an_unknown_command
    The status should be success
  End

  It 'test_help_fails_with_missing_argument'
    When call __case_run__ test_help_fails_with_missing_argument
    The status should be success
  End

  It 'test_help_fails_with_nonexistent_file'
    When call __case_run__ test_help_fails_with_nonexistent_file
    The status should be success
  End

  It 'test_help_fails_with_too_many_arguments'
    When call __case_run__ test_help_fails_with_too_many_arguments
    The status should be success
  End

End

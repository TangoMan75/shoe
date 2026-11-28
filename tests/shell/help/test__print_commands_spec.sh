Describe 'test__print_commands_case.sh'
  Include ./test__print_commands_case.sh
  It 'test_print_commands_should_list_public_annotated_commands'
    When call __case_run__ test_print_commands_should_list_public_annotated_commands
    The status should be success
  End

  It 'test_print_commands_should_never_leak_a_private_function'
    When call __case_run__ test_print_commands_should_never_leak_a_private_function
    The status should be success
  End

  It 'test_print_commands_fails_with_missing_argument'
    When call __case_run__ test_print_commands_fails_with_missing_argument
    The status should be success
  End

  It 'test_print_commands_fails_with_nonexistent_file'
    When call __case_run__ test_print_commands_fails_with_nonexistent_file
    The status should be success
  End

  It 'test_print_commands_fails_with_too_many_arguments'
    When call __case_run__ test_print_commands_fails_with_too_many_arguments
    The status should be success
  End

End

Describe 'test__generate_makefile_case.sh'
  Include ./test__generate_makefile_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_generate_makefile_should_create_makefile'
    When call __case_run__ test_generate_makefile_should_create_makefile
    The status should be success
  End

  It 'test_generate_makefile_should_write_header_and_phony_targets'
    When call __case_run__ test_generate_makefile_should_write_header_and_phony_targets
    The status should be success
  End

  It 'test_generate_makefile_should_write_command_rules'
    When call __case_run__ test_generate_makefile_should_write_command_rules
    The status should be success
  End

  It 'test_generate_makefile_should_not_write_private_rules'
    When call __case_run__ test_generate_makefile_should_not_write_private_rules
    The status should be success
  End

  It 'test_generate_makefile_should_use_default_output_file_name'
    When call __case_run__ test_generate_makefile_should_use_default_output_file_name
    The status should be success
  End

  It 'test_generate_makefile_fails_with_missing_argument'
    When call __case_run__ test_generate_makefile_fails_with_missing_argument
    The status should be success
  End

  It 'test_generate_makefile_fails_with_too_many_arguments'
    When call __case_run__ test_generate_makefile_fails_with_too_many_arguments
    The status should be success
  End

  It 'test_generate_makefile_fails_with_nonexistent_file'
    When call __case_run__ test_generate_makefile_fails_with_nonexistent_file
    The status should be success
  End

  It 'test_generate_makefile_fails_with_non_shell_file'
    When call __case_run__ test_generate_makefile_fails_with_non_shell_file
    The status should be success
  End

  It 'test_generate_makefile_fails_with_nonexistent_destination'
    When call __case_run__ test_generate_makefile_fails_with_nonexistent_destination
    The status should be success
  End

End

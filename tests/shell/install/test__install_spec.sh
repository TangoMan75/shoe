Describe 'test__install_case.sh'
  Include ./test__install_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_install_should_symlink_script_and_generate_autocomplete'
    When call __case_run__ test_install_should_symlink_script_and_generate_autocomplete
    The status should be success
  End

  It 'test_install_should_copy_script_and_generate_global_autocomplete'
    When call __case_run__ test_install_should_copy_script_and_generate_global_autocomplete
    The status should be success
  End

  It 'test_install_fails_with_missing_argument'
    When call __case_run__ test_install_fails_with_missing_argument
    The status should be success
  End

  It 'test_install_fails_with_nonexistent_file'
    When call __case_run__ test_install_fails_with_nonexistent_file
    The status should be success
  End

  It 'test_install_fails_with_too_many_arguments'
    When call __case_run__ test_install_fails_with_too_many_arguments
    The status should be success
  End

End

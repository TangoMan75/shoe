Describe 'test__symlink_install_case.sh'
  Include ./test__symlink_install_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_symlink_install_should_symlink_script_with_default_alias'
    When call __case_run__ test_symlink_install_should_symlink_script_with_default_alias
    The status should be success
  End

  It 'test_symlink_install_should_symlink_script_with_given_alias'
    When call __case_run__ test_symlink_install_should_symlink_script_with_given_alias
    The status should be success
  End

  It 'test_symlink_install_should_reject_an_alias_with_a_path_separator'
    When call __case_run__ test_symlink_install_should_reject_an_alias_with_a_path_separator
    The status should be success
  End

  It 'test_symlink_install_fails_with_missing_argument'
    When call __case_run__ test_symlink_install_fails_with_missing_argument
    The status should be success
  End

  It 'test_symlink_install_fails_with_nonexistent_file'
    When call __case_run__ test_symlink_install_fails_with_nonexistent_file
    The status should be success
  End

  It 'test_symlink_install_fails_with_too_many_arguments'
    When call __case_run__ test_symlink_install_fails_with_too_many_arguments
    The status should be success
  End

End

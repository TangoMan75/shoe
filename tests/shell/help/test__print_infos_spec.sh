Describe 'test__print_infos_case.sh'
  Include ./test__print_infos_case.sh
  It 'test_print_infos_should_print_author_version_and_link'
    When call __case_run__ test_print_infos_should_print_author_version_and_link
    The status should be success
  End

  It 'test_print_infos_fails_with_missing_argument'
    When call __case_run__ test_print_infos_fails_with_missing_argument
    The status should be success
  End

  It 'test_print_infos_fails_with_nonexistent_file'
    When call __case_run__ test_print_infos_fails_with_nonexistent_file
    The status should be success
  End

  It 'test_print_infos_fails_with_too_many_arguments'
    When call __case_run__ test_print_infos_fails_with_too_many_arguments
    The status should be success
  End

End

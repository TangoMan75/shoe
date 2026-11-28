Describe 'test__get_options_case.sh'
  Include ./test__get_options_case.sh
  It 'test_get_options_returns_public_options'
    When call __case_run__ test_get_options_returns_public_options
    The status should be success
  End

  It 'test_get_options_returns_private_options_only_when_flag_true'
    When call __case_run__ test_get_options_returns_private_options_only_when_flag_true
    The status should be success
  End

  It 'test_get_options_returns_empty_for_no_options'
    When call __case_run__ test_get_options_returns_empty_for_no_options
    The status should be success
  End

  It 'test_get_options_fails_with_missing_argument'
    When call __case_run__ test_get_options_fails_with_missing_argument
    The status should be success
  End

  It 'test_get_options_fails_with_nonexistent_file'
    When call __case_run__ test_get_options_fails_with_nonexistent_file
    The status should be success
  End

End

Describe 'test__trim_case.sh'
  Include ./test__trim_case.sh
  It 'test_trim_should_remove_leading_and_trailing_spaces'
    When call __case_run__ test_trim_should_remove_leading_and_trailing_spaces
    The status should be success
  End

  It 'test_trim_should_squeeze_repeated_spaces'
    When call __case_run__ test_trim_should_squeeze_repeated_spaces
    The status should be success
  End

  It 'test_trim_should_keep_single_spaces'
    When call __case_run__ test_trim_should_keep_single_spaces
    The status should be success
  End

  It 'test_trim_should_return_empty_string_for_empty_input'
    When call __case_run__ test_trim_should_return_empty_string_for_empty_input
    The status should be success
  End

  It 'test_trim_should_not_alter_tabs'
    When call __case_run__ test_trim_should_not_alter_tabs
    The status should be success
  End

End

Describe 'test__get_shoedoc_description_case.sh'
  Include ./test__get_shoedoc_description_case.sh
  It 'test_should_return_empty_for_no_description'
    When call __case_run__ test_should_return_empty_for_no_description
    The status should be success
  End

  It 'test_should_return_description_lines'
    When call __case_run__ test_should_return_description_lines
    The status should be success
  End

  It 'test_get_shoedoc_description_fails_with_missing_argument'
    When call __case_run__ test_get_shoedoc_description_fails_with_missing_argument
    The status should be success
  End

End

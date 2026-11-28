Describe 'test__get_shoedoc_case.sh'
  Include ./test__get_shoedoc_case.sh
  It 'test_should_return_expected_string'
    When call __case_run__ test_should_return_expected_string
    The status should be success
  End

  It 'test_get_shoedoc_fails_with_missing_argument'
    When call __case_run__ test_get_shoedoc_fails_with_missing_argument
    The status should be success
  End

End

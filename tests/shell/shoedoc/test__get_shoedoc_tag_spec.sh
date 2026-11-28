Describe 'test__get_shoedoc_tag_case.sh'
  Include ./test__get_shoedoc_tag_case.sh
  It 'test_should_return_tag_value'
    When call __case_run__ test_should_return_tag_value
    The status should be success
  End

  It 'test_should_return_empty_for_missing_tag'
    When call __case_run__ test_should_return_empty_for_missing_tag
    The status should be success
  End

  It 'test_get_shoedoc_tag_fails_with_missing_argument'
    When call __case_run__ test_get_shoedoc_tag_fails_with_missing_argument
    The status should be success
  End

End

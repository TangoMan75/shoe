Describe 'test__get_shoedoc_title_case.sh'
  Include ./test__get_shoedoc_title_case.sh
  It 'test_should_return_title'
    When call __case_run__ test_should_return_title
    The status should be success
  End

  It 'test_should_skip_tags'
    When call __case_run__ test_should_skip_tags
    The status should be success
  End

  It 'test_get_shoedoc_title_fails_with_missing_argument'
    When call __case_run__ test_get_shoedoc_title_fails_with_missing_argument
    The status should be success
  End

End

Describe 'test__format_type_case.sh'
  Include ./test__format_type_case.sh
  It 'test_format_type_should_lowercase_and_underscore_special_characters'
    When call __case_run__ test_format_type_should_lowercase_and_underscore_special_characters
    The status should be success
  End

  It 'test_format_type_should_remove_trailing_underscores'
    When call __case_run__ test_format_type_should_remove_trailing_underscores
    The status should be success
  End

End

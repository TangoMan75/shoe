Describe 'test__format_ticket_case.sh'
  Include ./test__format_ticket_case.sh
  It 'test_format_ticket_should_uppercase_and_remove_special_characters'
    When call __case_run__ test_format_ticket_should_uppercase_and_remove_special_characters
    The status should be success
  End

End

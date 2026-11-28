Describe 'test__validate_alias_case.sh'
  Include ./test__validate_alias_case.sh
  It 'test_validate_alias_should_accept_a_plain_name'
    When call __case_run__ test_validate_alias_should_accept_a_plain_name
    The status should be success
  End

  It 'test_validate_alias_should_accept_dots_and_dashes_after_the_first_character'
    When call __case_run__ test_validate_alias_should_accept_dots_and_dashes_after_the_first_character
    The status should be success
  End

  It 'test_validate_alias_should_reject_a_slash'
    When call __case_run__ test_validate_alias_should_reject_a_slash
    The status should be success
  End

  It 'test_validate_alias_should_reject_a_hidden_name'
    When call __case_run__ test_validate_alias_should_reject_a_hidden_name
    The status should be success
  End

  It 'test_validate_alias_should_reject_a_parent_reference'
    When call __case_run__ test_validate_alias_should_reject_a_parent_reference
    The status should be success
  End

  It 'test_validate_alias_should_reject_an_empty_name'
    When call __case_run__ test_validate_alias_should_reject_an_empty_name
    The status should be success
  End

  It 'test_validate_alias_fails_with_missing_arguments'
    When call __case_run__ test_validate_alias_fails_with_missing_arguments
    The status should be success
  End

  It 'test_validate_alias_fails_with_too_many_arguments'
    When call __case_run__ test_validate_alias_fails_with_too_many_arguments
    The status should be success
  End

End

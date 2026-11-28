Describe 'test__yes_no_case.sh'
  Include ./test__yes_no_case.sh
  It 'test_yes_no_should_accept_yes_variations'
    When call __case_run__ test_yes_no_should_accept_yes_variations
    The status should be success
  End

  It 'test_yes_no_should_reject_non_yes_inputs'
    When call __case_run__ test_yes_no_should_reject_non_yes_inputs
    The status should be success
  End

  It 'test_yes_no_should_use_default_question'
    When call __case_run__ test_yes_no_should_use_default_question
    The status should be success
  End

  It 'test_yes_no_should_use_custom_question'
    When call __case_run__ test_yes_no_should_use_custom_question
    The status should be success
  End

End

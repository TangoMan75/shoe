Describe 'test__select_case.sh'
  Include ./test__select_case.sh
  It 'test_select_should_return_selected_choice'
    When call __case_run__ test_select_should_return_selected_choice
    The status should be success
  End

  It 'test_select_should_return_first_choice'
    When call __case_run__ test_select_should_return_first_choice
    The status should be success
  End

  It 'test_select_should_repeat_until_selection_is_valid'
    When call __case_run__ test_select_should_repeat_until_selection_is_valid
    The status should be success
  End

  It 'test_select_should_handle_single_choice'
    When call __case_run__ test_select_should_handle_single_choice
    The status should be success
  End

  It 'test_select_fails_with_missing_argument'
    When call __case_run__ test_select_fails_with_missing_argument
    The status should be success
  End

  It 'test_select_should_return_a_choice_containing_spaces'
    When call __case_run__ test_select_should_return_a_choice_containing_spaces
    The status should be success
  End

  It 'test_select_should_reask_on_non_numeric_input'
    When call __case_run__ test_select_should_reask_on_non_numeric_input
    The status should be success
  End

End

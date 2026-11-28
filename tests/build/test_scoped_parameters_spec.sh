Describe 'test_scoped_parameters_case.sh'
  Include ./test_scoped_parameters_case.sh
  BeforeAll 'setup_suite'
  AfterAll 'teardown_suite'

  It 'test_global_options_should_apply_to_every_command'
    When call __case_run__ test_global_options_should_apply_to_every_command
    The status should be success
  End

  It 'test_command_option_should_apply_to_its_command'
    When call __case_run__ test_command_option_should_apply_to_its_command
    The status should be success
  End

  It 'test_command_option_should_default_to_annotation_value'
    When call __case_run__ test_command_option_should_default_to_annotation_value
    The status should be success
  End

  It 'test_command_option_should_accept_short_alias'
    When call __case_run__ test_command_option_should_accept_short_alias
    The status should be success
  End

  It 'test_command_option_should_be_rejected_for_another_command'
    When call __case_run__ test_command_option_should_be_rejected_for_another_command
    The status should be success
  End

  It 'test_command_option_should_be_rejected_without_command'
    When call __case_run__ test_command_option_should_be_rejected_without_command
    The status should be success
  End

  It 'test_command_option_should_work_before_command'
    When call __case_run__ test_command_option_should_work_before_command
    The status should be success
  End

  It 'test_command_option_value_should_not_be_parsed_as_command'
    When call __case_run__ test_command_option_value_should_not_be_parsed_as_command
    The status should be success
  End

  It 'test_commands_with_same_option_name_should_bind_per_command'
    When call __case_run__ test_commands_with_same_option_name_should_bind_per_command
    The status should be success
  End

  It 'test_commands_with_same_flag_name_should_bind_per_command'
    When call __case_run__ test_commands_with_same_flag_name_should_bind_per_command
    The status should be success
  End

  It 'test_multiple_commands_should_fail_with_expected_error_message'
    When call __case_run__ test_multiple_commands_should_fail_with_expected_error_message
    The status should be success
  End

  It 'test_search_option_should_accept_short_alias'
    When call __case_run__ test_search_option_should_accept_short_alias
    The status should be success
  End

  It 'test_global_option_should_accept_implicit_shorthand'
    When call __case_run__ test_global_option_should_accept_implicit_shorthand
    The status should be success
  End

  It 'test_command_option_should_validate_against_annotation_constraint'
    When call __case_run__ test_command_option_should_validate_against_annotation_constraint
    The status should be success
  End

  It 'test_global_flag_should_apply_to_every_command'
    When call __case_run__ test_global_flag_should_apply_to_every_command
    The status should be success
  End

  It 'test_global_flag_should_accept_implicit_shorthand'
    When call __case_run__ test_global_flag_should_accept_implicit_shorthand
    The status should be success
  End

  It 'test_command_flag_should_apply_to_its_command'
    When call __case_run__ test_command_flag_should_apply_to_its_command
    The status should be success
  End

  It 'test_command_flag_should_accept_short_alias'
    When call __case_run__ test_command_flag_should_accept_short_alias
    The status should be success
  End

  It 'test_command_flag_should_be_rejected_for_another_command'
    When call __case_run__ test_command_flag_should_be_rejected_for_another_command
    The status should be success
  End

  It 'test_command_help_should_list_only_command_specific_parameters'
    When call __case_run__ test_command_help_should_list_only_command_specific_parameters
    The status should be success
  End

  It 'test_search_help_should_list_only_search_parameters'
    When call __case_run__ test_search_help_should_list_only_search_parameters
    The status should be success
  End

  It 'test_unknown_option_should_fail_with_expected_error_message'
    When call __case_run__ test_unknown_option_should_fail_with_expected_error_message
    The status should be success
  End

  It 'test_unknown_command_should_fail_with_expected_error_message'
    When call __case_run__ test_unknown_command_should_fail_with_expected_error_message
    The status should be success
  End

  It 'test_command_shorthand_should_fail'
    When call __case_run__ test_command_shorthand_should_fail
    The status should be success
  End

  It 'test_option_should_fail_when_value_is_missing'
    When call __case_run__ test_option_should_fail_when_value_is_missing
    The status should be success
  End

End

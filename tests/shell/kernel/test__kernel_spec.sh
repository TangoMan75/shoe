Describe 'test__kernel_case.sh'
  Include ./test__kernel_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_kernel_should_dispatch_known_command'
    When call __case_run__ test_kernel_should_dispatch_known_command
    The status should be success
  End

  It 'test_kernel_should_bind_positional_parameters_to_the_command'
    When call __case_run__ test_kernel_should_bind_positional_parameters_to_the_command
    The status should be success
  End

  It 'test_kernel_should_preserve_empty_positional_parameters'
    When call __case_run__ test_kernel_should_preserve_empty_positional_parameters
    The status should be success
  End

  It 'test_kernel_should_apply_parameter_defaults'
    When call __case_run__ test_kernel_should_apply_parameter_defaults
    The status should be success
  End

  It 'test_kernel_should_call_the_command_without_positional_parameters'
    When call __case_run__ test_kernel_should_call_the_command_without_positional_parameters
    The status should be success
  End

  It 'test_kernel_should_parse_command_options_before_the_command'
    When call __case_run__ test_kernel_should_parse_command_options_before_the_command
    The status should be success
  End

  It 'test_kernel_should_parse_command_options_after_the_command'
    When call __case_run__ test_kernel_should_parse_command_options_after_the_command
    The status should be success
  End

  It 'test_kernel_should_bind_command_options'
    When call __case_run__ test_kernel_should_bind_command_options
    The status should be success
  End

  It 'test_kernel_should_not_split_control_characters_in_arguments'
    When call __case_run__ test_kernel_should_not_split_control_characters_in_arguments
    The status should be success
  End

  It 'test_kernel_should_bind_command_flags'
    When call __case_run__ test_kernel_should_bind_command_flags
    The status should be success
  End

  It 'test_kernel_should_attach_leading_options_to_the_command'
    When call __case_run__ test_kernel_should_attach_leading_options_to_the_command
    The status should be success
  End

  It 'test_kernel_should_reject_multiple_commands'
    When call __case_run__ test_kernel_should_reject_multiple_commands
    The status should be success
  End

  It 'test_kernel_should_reject_a_command_option_for_another_command'
    When call __case_run__ test_kernel_should_reject_a_command_option_for_another_command
    The status should be success
  End

  It 'test_kernel_should_validate_positional_parameters'
    When call __case_run__ test_kernel_should_validate_positional_parameters
    The status should be success
  End

  It 'test_kernel_should_reject_a_positional_before_any_command'
    When call __case_run__ test_kernel_should_reject_a_positional_before_any_command
    The status should be success
  End

  It 'test_kernel_should_dispatch_help_before_the_command'
    When call __case_run__ test_kernel_should_dispatch_help_before_the_command
    The status should be success
  End

  It 'test_kernel_should_pass_an_unknown_help_target_to_help'
    When call __case_run__ test_kernel_should_pass_an_unknown_help_target_to_help
    The status should be success
  End

  It 'test_kernel_should_return_the_help_status'
    When call __case_run__ test_kernel_should_return_the_help_status
    The status should be success
  End

  It 'test_kernel_should_skip_the_after_hook_when_binding_fails'
    When call __case_run__ test_kernel_should_skip_the_after_hook_when_binding_fails
    The status should be success
  End

  It 'test_kernel_should_skip_the_after_hook_when_the_command_fails'
    When call __case_run__ test_kernel_should_skip_the_after_hook_when_the_command_fails
    The status should be success
  End

  It 'test_kernel_should_stop_option_parsing_after_double_dash'
    When call __case_run__ test_kernel_should_stop_option_parsing_after_double_dash
    The status should be success
  End

  It 'test_kernel_should_bind_global_flags_and_options'
    When call __case_run__ test_kernel_should_bind_global_flags_and_options
    The status should be success
  End

  It 'test_kernel_should_reject_an_ambiguous_global_flag'
    When call __case_run__ test_kernel_should_reject_an_ambiguous_global_flag
    The status should be success
  End

  It 'test_kernel_should_reject_an_ambiguous_global_option'
    When call __case_run__ test_kernel_should_reject_an_ambiguous_global_option
    The status should be success
  End

End

Describe 'test__medium_kernel_case.sh'
  Include ./test__medium_kernel_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_medium_kernel_should_dispatch_known_command'
    When call __case_run__ test_medium_kernel_should_dispatch_known_command
    The status should be success
  End

  It 'test_medium_kernel_should_call_default_without_argument'
    When call __case_run__ test_medium_kernel_should_call_default_without_argument
    The status should be success
  End

  It 'test_medium_kernel_should_call_default_when_only_a_global_flag_is_given'
    When call __case_run__ test_medium_kernel_should_call_default_when_only_a_global_flag_is_given
    The status should be success
  End

  It 'test_medium_kernel_should_reject_an_unknown_command'
    When call __case_run__ test_medium_kernel_should_reject_an_unknown_command
    The status should be success
  End

  It 'test_medium_kernel_should_reject_multiple_commands'
    When call __case_run__ test_medium_kernel_should_reject_multiple_commands
    The status should be success
  End

  It 'test_medium_kernel_should_reject_positional_parameters'
    When call __case_run__ test_medium_kernel_should_reject_positional_parameters
    The status should be success
  End

  It 'test_medium_kernel_should_reject_command_flags'
    When call __case_run__ test_medium_kernel_should_reject_command_flags
    The status should be success
  End

  It 'test_medium_kernel_should_reject_command_options'
    When call __case_run__ test_medium_kernel_should_reject_command_options
    The status should be success
  End

  It 'test_medium_kernel_should_apply_a_global_flag_before_the_command'
    When call __case_run__ test_medium_kernel_should_apply_a_global_flag_before_the_command
    The status should be success
  End

  It 'test_medium_kernel_should_apply_a_global_flag_after_the_command'
    When call __case_run__ test_medium_kernel_should_apply_a_global_flag_after_the_command
    The status should be success
  End

  It 'test_medium_kernel_should_apply_a_global_option_before_the_command'
    When call __case_run__ test_medium_kernel_should_apply_a_global_option_before_the_command
    The status should be success
  End

  It 'test_medium_kernel_should_apply_a_global_option_after_the_command'
    When call __case_run__ test_medium_kernel_should_apply_a_global_option_after_the_command
    The status should be success
  End

  It 'test_medium_kernel_should_let_a_global_option_consume_a_command_name'
    When call __case_run__ test_medium_kernel_should_let_a_global_option_consume_a_command_name
    The status should be success
  End

  It 'test_medium_kernel_should_require_a_value_for_a_global_option'
    When call __case_run__ test_medium_kernel_should_require_a_value_for_a_global_option
    The status should be success
  End

  It 'test_medium_kernel_should_reject_an_invalid_global_option_value'
    When call __case_run__ test_medium_kernel_should_reject_an_invalid_global_option_value
    The status should be success
  End

  It 'test_medium_kernel_should_dispatch_help_without_a_target'
    When call __case_run__ test_medium_kernel_should_dispatch_help_without_a_target
    The status should be success
  End

  It 'test_medium_kernel_should_reject_a_help_target'
    When call __case_run__ test_medium_kernel_should_reject_a_help_target
    The status should be success
  End

  It 'test_medium_kernel_should_reject_an_unknown_help_target'
    When call __case_run__ test_medium_kernel_should_reject_an_unknown_help_target
    The status should be success
  End

  It 'test_medium_kernel_should_return_the_help_status'
    When call __case_run__ test_medium_kernel_should_return_the_help_status
    The status should be success
  End

  It 'test_medium_kernel_should_skip_the_after_hook_when_the_command_fails'
    When call __case_run__ test_medium_kernel_should_skip_the_after_hook_when_the_command_fails
    The status should be success
  End

  It 'test_medium_kernel_should_stop_option_parsing_after_double_dash'
    When call __case_run__ test_medium_kernel_should_stop_option_parsing_after_double_dash
    The status should be success
  End

End

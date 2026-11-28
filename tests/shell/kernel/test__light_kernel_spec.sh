Describe 'test__light_kernel_case.sh'
  Include ./test__light_kernel_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_light_kernel_should_dispatch_known_command'
    When call __case_run__ test_light_kernel_should_dispatch_known_command
    The status should be success
  End

  It 'test_light_kernel_should_reject_multiple_commands'
    When call __case_run__ test_light_kernel_should_reject_multiple_commands
    The status should be success
  End

  It 'test_light_kernel_should_reject_positional_parameters'
    When call __case_run__ test_light_kernel_should_reject_positional_parameters
    The status should be success
  End

  It 'test_light_kernel_should_reject_an_unknown_command'
    When call __case_run__ test_light_kernel_should_reject_an_unknown_command
    The status should be success
  End

  It 'test_light_kernel_should_dispatch_help_command'
    When call __case_run__ test_light_kernel_should_dispatch_help_command
    The status should be success
  End

  It 'test_light_kernel_should_call_default_when_no_argument_is_given'
    When call __case_run__ test_light_kernel_should_call_default_when_no_argument_is_given
    The status should be success
  End

  It 'test_light_kernel_should_call_before_and_after_hooks'
    When call __case_run__ test_light_kernel_should_call_before_and_after_hooks
    The status should be success
  End

  It 'test_light_kernel_should_skip_the_after_hook_when_the_command_fails'
    When call __case_run__ test_light_kernel_should_skip_the_after_hook_when_the_command_fails
    The status should be success
  End

End

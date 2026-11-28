Describe 'test__list_adapters_case.sh'
  Include ./test__list_adapters_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_list_adapters_should_list_adapters_with_ip'
    When call __case_run__ test_list_adapters_should_list_adapters_with_ip
    The status should be success
  End

  It 'test_list_adapters_should_print_command_when_verbose'
    When call __case_run__ test_list_adapters_should_print_command_when_verbose
    The status should be success
  End

End

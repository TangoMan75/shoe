Describe 'test__list_ssh_identities_case.sh'
  Include ./test__list_ssh_identities_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_list_ssh_identities_should_run_ssh_add'
    When call __case_run__ test_list_ssh_identities_should_run_ssh_add
    The status should be success
  End

End

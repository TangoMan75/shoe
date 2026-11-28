Describe 'test__ssh_add_all_identities_case.sh'
  Include ./test__ssh_add_all_identities_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_ssh_add_all_identities_should_add_matching_private_keys'
    When call __case_run__ test_ssh_add_all_identities_should_add_matching_private_keys
    The status should be success
  End

  It 'test_ssh_add_all_identities_should_skip_orphan_public_keys'
    When call __case_run__ test_ssh_add_all_identities_should_skip_orphan_public_keys
    The status should be success
  End

End

Describe 'test__list_github_case.sh'
  Include ./test__list_github_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_list_github_should_list_repositories'
    When call __case_run__ test_list_github_should_list_repositories
    The status should be success
  End

  It 'test_list_github_should_print_command_when_verbose'
    When call __case_run__ test_list_github_should_print_command_when_verbose
    The status should be success
  End

  It 'test_list_github_fails_without_owner'
    When call __case_run__ test_list_github_fails_without_owner
    The status should be success
  End

  It 'test_list_github_fails_with_too_many_arguments'
    When call __case_run__ test_list_github_fails_with_too_many_arguments
    The status should be success
  End

  It 'test_list_github_fails_when_curl_is_missing'
    When call __case_run__ test_list_github_fails_when_curl_is_missing
    The status should be success
  End

  It 'test_list_github_fails_when_jq_is_missing'
    When call __case_run__ test_list_github_fails_when_jq_is_missing
    The status should be success
  End

End

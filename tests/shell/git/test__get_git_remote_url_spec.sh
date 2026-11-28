Describe 'test__get_git_remote_url_case.sh'
  Include ./test__get_git_remote_url_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_get_git_remote_url_should_convert_scp_like_ssh_url'
    When call __case_run__ test_get_git_remote_url_should_convert_scp_like_ssh_url
    The status should be success
  End

  It 'test_get_git_remote_url_should_convert_ssh_url'
    When call __case_run__ test_get_git_remote_url_should_convert_ssh_url
    The status should be success
  End

  It 'test_get_git_remote_url_should_keep_https_url'
    When call __case_run__ test_get_git_remote_url_should_keep_https_url
    The status should be success
  End

  It 'test_get_git_remote_url_fails_with_missing_remote'
    When call __case_run__ test_get_git_remote_url_fails_with_missing_remote
    The status should be success
  End

End

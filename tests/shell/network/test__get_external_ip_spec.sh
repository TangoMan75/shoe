Describe 'test__get_external_ip_case.sh'
  Include ./test__get_external_ip_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_get_external_ip_should_return_ip_with_curl'
    When call __case_run__ test_get_external_ip_should_return_ip_with_curl
    The status should be success
  End

  It 'test_get_external_ip_should_return_ip_with_wget_when_curl_is_missing'
    When call __case_run__ test_get_external_ip_should_return_ip_with_wget_when_curl_is_missing
    The status should be success
  End

  It 'test_get_external_ip_fails_without_downloader'
    When call __case_run__ test_get_external_ip_fails_without_downloader
    The status should be success
  End

End

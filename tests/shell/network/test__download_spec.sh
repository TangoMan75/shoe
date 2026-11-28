Describe 'test__download_case.sh'
  Include ./test__download_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_download_should_download_file_with_curl'
    When call __case_run__ test_download_should_download_file_with_curl
    The status should be success
  End

  It 'test_download_should_create_destination_folder'
    When call __case_run__ test_download_should_create_destination_folder
    The status should be success
  End

  It 'test_download_should_fallback_to_wget'
    When call __case_run__ test_download_should_fallback_to_wget
    The status should be success
  End

  It 'test_download_fails_when_no_downloader_is_available'
    When call __case_run__ test_download_fails_when_no_downloader_is_available
    The status should be success
  End

  It 'test_download_fails_when_downloaded_file_is_empty'
    When call __case_run__ test_download_fails_when_downloaded_file_is_empty
    The status should be success
  End

  It 'test_download_fails_when_downloaded_file_is_html_error_page'
    When call __case_run__ test_download_fails_when_downloaded_file_is_html_error_page
    The status should be success
  End

  It 'test_download_fails_with_missing_argument'
    When call __case_run__ test_download_fails_with_missing_argument
    The status should be success
  End

  It 'test_download_fails_with_missing_destination'
    When call __case_run__ test_download_fails_with_missing_destination
    The status should be success
  End

  It 'test_download_fails_with_too_many_arguments'
    When call __case_run__ test_download_fails_with_too_many_arguments
    The status should be success
  End

End

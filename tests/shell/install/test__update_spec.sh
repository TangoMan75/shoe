Describe 'test__update_case.sh'
  Include ./test__update_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_update_should_download_then_reinstall_script'
    When call __case_run__ test_update_should_download_then_reinstall_script
    The status should be success
  End

  It 'test_update_should_preserve_the_script_mode'
    When call __case_run__ test_update_should_preserve_the_script_mode
    The status should be success
  End

  It 'test_update_should_keep_the_script_when_the_download_fails'
    When call __case_run__ test_update_should_keep_the_script_when_the_download_fails
    The status should be success
  End

  It 'test_update_should_keep_the_script_when_the_download_is_empty'
    When call __case_run__ test_update_should_keep_the_script_when_the_download_is_empty
    The status should be success
  End

  It 'test_update_fails_when_no_downloader_is_available'
    When call __case_run__ test_update_fails_when_no_downloader_is_available
    The status should be success
  End

  It 'test_update_fails_with_missing_arguments'
    When call __case_run__ test_update_fails_with_missing_arguments
    The status should be success
  End

  It 'test_update_fails_with_nonexistent_file'
    When call __case_run__ test_update_fails_with_nonexistent_file
    The status should be success
  End

  It 'test_update_fails_with_too_many_arguments'
    When call __case_run__ test_update_fails_with_too_many_arguments
    The status should be success
  End

End

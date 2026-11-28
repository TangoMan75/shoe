Describe 'test__extract_case.sh'
  Include ./test__extract_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_extract_should_extract_tar_gz_archive'
    When call __case_run__ test_extract_should_extract_tar_gz_archive
    The status should be success
  End

  It 'test_extract_should_extract_zip_archive'
    When call __case_run__ test_extract_should_extract_zip_archive
    The status should be success
  End

  It 'test_extract_should_report_unsupported_archive_format'
    When call __case_run__ test_extract_should_report_unsupported_archive_format
    The status should be success
  End

  It 'test_extract_fails_with_missing_argument'
    When call __case_run__ test_extract_fails_with_missing_argument
    The status should be success
  End

  It 'test_extract_fails_with_nonexistent_file'
    When call __case_run__ test_extract_fails_with_nonexistent_file
    The status should be success
  End

  It 'test_extract_fails_with_too_many_arguments'
    When call __case_run__ test_extract_fails_with_too_many_arguments
    The status should be success
  End

End

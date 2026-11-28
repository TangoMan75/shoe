Describe 'test__compress_case.sh'
  Include ./test__compress_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_compress_should_create_archive'
    When call __case_run__ test_compress_should_create_archive
    The status should be success
  End

  It 'test_compress_recursive_should_create_one_archive_per_folder'
    When call __case_run__ test_compress_recursive_should_create_one_archive_per_folder
    The status should be success
  End

End

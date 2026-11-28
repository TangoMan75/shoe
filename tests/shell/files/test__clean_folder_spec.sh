Describe 'test__clean_folder_case.sh'
  Include ./test__clean_folder_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_clean_folder_should_remove_junk_files_and_folders'
    When call __case_run__ test_clean_folder_should_remove_junk_files_and_folders
    The status should be success
  End

End

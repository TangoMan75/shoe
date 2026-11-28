Describe 'test__move_case.sh'
  Include ./test__move_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_move_should_move_file_and_create_destination_folder'
    When call __case_run__ test_move_should_move_file_and_create_destination_folder
    The status should be success
  End

  It 'test_move_should_merge_folder_into_existing_destination_and_remove_source'
    When call __case_run__ test_move_should_merge_folder_into_existing_destination_and_remove_source
    The status should be success
  End

  It 'test_move_should_keep_dotfiles_when_merging_folders'
    When call __case_run__ test_move_should_keep_dotfiles_when_merging_folders
    The status should be success
  End

  It 'test_move_should_refuse_to_move_a_folder_into_itself'
    When call __case_run__ test_move_should_refuse_to_move_a_folder_into_itself
    The status should be success
  End

  It 'test_move_should_refuse_to_move_a_folder_into_its_own_child'
    When call __case_run__ test_move_should_refuse_to_move_a_folder_into_its_own_child
    The status should be success
  End

  It 'test_move_fails_with_missing_arguments'
    When call __case_run__ test_move_fails_with_missing_arguments
    The status should be success
  End

  It 'test_move_fails_with_missing_destination'
    When call __case_run__ test_move_fails_with_missing_destination
    The status should be success
  End

  It 'test_move_fails_with_nonexistent_source'
    When call __case_run__ test_move_fails_with_nonexistent_source
    The status should be success
  End

  It 'test_move_fails_with_too_many_arguments'
    When call __case_run__ test_move_fails_with_too_many_arguments
    The status should be success
  End

End

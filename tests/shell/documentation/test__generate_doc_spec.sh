Describe 'test__generate_doc_case.sh'
  Include ./test__generate_doc_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_generate_doc_should_create_markdown_file'
    When call __case_run__ test_generate_doc_should_create_markdown_file
    The status should be success
  End

  It 'test_generate_doc_should_write_script_title_and_description'
    When call __case_run__ test_generate_doc_should_write_script_title_and_description
    The status should be success
  End

  It 'test_generate_doc_should_document_public_functions_only_by_default'
    When call __case_run__ test_generate_doc_should_document_public_functions_only_by_default
    The status should be success
  End

  It 'test_generate_doc_should_document_private_functions_when_requested'
    When call __case_run__ test_generate_doc_should_document_private_functions_when_requested
    The status should be success
  End

  It 'test_generate_doc_should_use_default_output_file_name'
    When call __case_run__ test_generate_doc_should_use_default_output_file_name
    The status should be success
  End

  It 'test_generate_doc_fails_with_missing_argument'
    When call __case_run__ test_generate_doc_fails_with_missing_argument
    The status should be success
  End

  It 'test_generate_doc_fails_with_too_many_arguments'
    When call __case_run__ test_generate_doc_fails_with_too_many_arguments
    The status should be success
  End

  It 'test_generate_doc_fails_with_nonexistent_file'
    When call __case_run__ test_generate_doc_fails_with_nonexistent_file
    The status should be success
  End

  It 'test_generate_doc_fails_with_non_shell_file'
    When call __case_run__ test_generate_doc_fails_with_non_shell_file
    The status should be success
  End

  It 'test_generate_doc_fails_with_nonexistent_destination'
    When call __case_run__ test_generate_doc_fails_with_nonexistent_destination
    The status should be success
  End

End

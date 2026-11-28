Describe 'test__mktemp_case.sh'
  Include ./test__mktemp_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_mktemp_creates_a_file_in_tmpdir'
    When call __case_run__ test_mktemp_creates_a_file_in_tmpdir
    The status should be success
  End

  It 'test_mktemp_creates_a_file_with_default_prefix'
    When call __case_run__ test_mktemp_creates_a_file_with_default_prefix
    The status should be success
  End

  It 'test_mktemp_creates_a_file_in_the_given_directory'
    When call __case_run__ test_mktemp_creates_a_file_in_the_given_directory
    The status should be success
  End

  It 'test_mktemp_passes_a_complete_template_through'
    When call __case_run__ test_mktemp_passes_a_complete_template_through
    The status should be success
  End

  It 'test_mktemp_fails_with_too_many_arguments'
    When call __case_run__ test_mktemp_fails_with_too_many_arguments
    The status should be success
  End

  It 'test_mktemp_fails_with_an_invalid_directory'
    When call __case_run__ test_mktemp_fails_with_an_invalid_directory
    The status should be success
  End

End

Describe 'test__sed_i_case.sh'
  Include ./test__sed_i_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_sed_i_uses_gnu_syntax_on_linux'
    When call __case_run__ test_sed_i_uses_gnu_syntax_on_linux
    The status should be success
  End

  It 'test_sed_i_uses_gnu_syntax_on_darwin_with_gnu_sed'
    When call __case_run__ test_sed_i_uses_gnu_syntax_on_darwin_with_gnu_sed
    The status should be success
  End

  It 'test_sed_i_uses_bsd_empty_suffix_on_darwin_with_bsd_sed'
    When call __case_run__ test_sed_i_uses_bsd_empty_suffix_on_darwin_with_bsd_sed
    The status should be success
  End

  It 'test_sed_i_fails_with_missing_arguments'
    When call __case_run__ test_sed_i_fails_with_missing_arguments
    The status should be success
  End

  It 'test_sed_i_fails_with_nonexistent_file'
    When call __case_run__ test_sed_i_fails_with_nonexistent_file
    The status should be success
  End

  It 'test_sed_i_should_edit_the_file_in_place'
    When call __case_run__ test_sed_i_should_edit_the_file_in_place
    The status should be success
  End

End

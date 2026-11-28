Describe 'test__is_cygwin_case.sh'
  Include ./test__is_cygwin_case.sh
  It 'test_is_cygwin_returns_true_for_cygwin'
    When call __case_run__ test_is_cygwin_returns_true_for_cygwin
    The status should be success
  End

  It 'test_is_cygwin_returns_false_for_linux'
    When call __case_run__ test_is_cygwin_returns_false_for_linux
    The status should be success
  End

End

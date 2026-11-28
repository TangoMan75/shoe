Describe 'test__is_bsd_case.sh'
  Include ./test__is_bsd_case.sh
  It 'test_is_bsd_returns_true_for_freebsd'
    When call __case_run__ test_is_bsd_returns_true_for_freebsd
    The status should be success
  End

  It 'test_is_bsd_returns_false_for_linux'
    When call __case_run__ test_is_bsd_returns_false_for_linux
    The status should be success
  End

End

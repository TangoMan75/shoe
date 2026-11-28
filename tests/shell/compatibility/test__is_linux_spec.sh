Describe 'test__is_linux_case.sh'
  Include ./test__is_linux_case.sh
  It 'test_is_linux_returns_true_for_linux'
    When call __case_run__ test_is_linux_returns_true_for_linux
    The status should be success
  End

  It 'test_is_linux_returns_false_for_darwin'
    When call __case_run__ test_is_linux_returns_false_for_darwin
    The status should be success
  End

End

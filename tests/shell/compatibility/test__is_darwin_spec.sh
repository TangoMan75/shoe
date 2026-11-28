Describe 'test__is_darwin_case.sh'
  Include ./test__is_darwin_case.sh
  It 'test_is_darwin_returns_true_for_darwin'
    When call __case_run__ test_is_darwin_returns_true_for_darwin
    The status should be success
  End

  It 'test_is_darwin_returns_false_for_linux'
    When call __case_run__ test_is_darwin_returns_false_for_linux
    The status should be success
  End

End

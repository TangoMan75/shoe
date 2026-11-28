Describe 'test__is_msys_case.sh'
  Include ./test__is_msys_case.sh
  It 'test_is_msys_returns_true_for_msys'
    When call __case_run__ test_is_msys_returns_true_for_msys
    The status should be success
  End

  It 'test_is_msys_returns_true_for_mingw'
    When call __case_run__ test_is_msys_returns_true_for_mingw
    The status should be success
  End

  It 'test_is_msys_returns_false_for_linux'
    When call __case_run__ test_is_msys_returns_false_for_linux
    The status should be success
  End

End

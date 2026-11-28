Describe 'test__is_android_case.sh'
  Include ./test__is_android_case.sh
  It 'test_is_android_returns_true_with_android_data'
    When call __case_run__ test_is_android_returns_true_with_android_data
    The status should be success
  End

  It 'test_is_android_returns_true_with_android_root'
    When call __case_run__ test_is_android_returns_true_with_android_root
    The status should be success
  End

  It 'test_is_android_returns_true_for_uname_o_android'
    When call __case_run__ test_is_android_returns_true_for_uname_o_android
    The status should be success
  End

  It 'test_is_android_returns_false_for_desktop_linux'
    When call __case_run__ test_is_android_returns_false_for_desktop_linux
    The status should be success
  End

End

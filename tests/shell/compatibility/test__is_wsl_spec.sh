Describe 'test__is_wsl_case.sh'
  Include ./test__is_wsl_case.sh
  After 'teardown'

  It 'test_is_wsl_returns_true_with_distro_name'
    When call __case_run__ test_is_wsl_returns_true_with_distro_name
    The status should be success
  End

  It 'test_is_wsl_returns_true_with_interop'
    When call __case_run__ test_is_wsl_returns_true_with_interop
    The status should be success
  End

  It 'test_is_wsl_returns_false_without_markers'
    When call __case_run__ test_is_wsl_returns_false_without_markers
    The status should be success
  End

End

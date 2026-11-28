Describe 'test__clipboard_case.sh'
  Include ./test__clipboard_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_clipboard_returns_pbcopy'
    When call __case_run__ test_clipboard_returns_pbcopy
    The status should be success
  End

  It 'test_clipboard_returns_wl_copy'
    When call __case_run__ test_clipboard_returns_wl_copy
    The status should be success
  End

  It 'test_clipboard_returns_xclip_with_selection'
    When call __case_run__ test_clipboard_returns_xclip_with_selection
    The status should be success
  End

  It 'test_clipboard_returns_xsel_with_clipboard'
    When call __case_run__ test_clipboard_returns_xsel_with_clipboard
    The status should be success
  End

  It 'test_clipboard_returns_clip'
    When call __case_run__ test_clipboard_returns_clip
    The status should be success
  End

  It 'test_clipboard_fails_when_no_command_found'
    When call __case_run__ test_clipboard_fails_when_no_command_found
    The status should be success
  End

End

Describe 'test__is_gnome_case.sh'
  Include ./test__is_gnome_case.sh
  It 'test_is_gnome_returns_true_for_gnome_desktop'
    When call __case_run__ test_is_gnome_returns_true_for_gnome_desktop
    The status should be success
  End

  It 'test_is_gnome_returns_false_for_other_desktop'
    When call __case_run__ test_is_gnome_returns_false_for_other_desktop
    The status should be success
  End

  It 'test_is_gnome_returns_false_when_desktop_is_unset'
    When call __case_run__ test_is_gnome_returns_false_when_desktop_is_unset
    The status should be success
  End

End

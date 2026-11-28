Describe 'test__list_ides_case.sh'
  Include ./test__list_ides_case.sh
  After 'teardown'

  It 'test_list_ides_should_return_nothing_when_no_ide_is_installed'
    When call __case_run__ test_list_ides_should_return_nothing_when_no_ide_is_installed
    The status should be success
  End

  It 'test_list_ides_should_list_installed_ides_in_expected_order'
    When call __case_run__ test_list_ides_should_list_installed_ides_in_expected_order
    The status should be success
  End

  It 'test_list_ides_should_detect_all_supported_ides'
    When call __case_run__ test_list_ides_should_detect_all_supported_ides
    The status should be success
  End

End

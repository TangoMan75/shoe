Describe 'test__get_package_name_case.sh'
  Include ./test__get_package_name_case.sh
  It 'test_get_package_name_should_map_android_tools'
    When call __case_run__ test_get_package_name_should_map_android_tools
    The status should be success
  End

  It 'test_get_package_name_should_map_snap'
    When call __case_run__ test_get_package_name_should_map_snap
    The status should be success
  End

  It 'test_get_package_name_should_map_apache_utils'
    When call __case_run__ test_get_package_name_should_map_apache_utils
    The status should be success
  End

  It 'test_get_package_name_should_map_nss_tools'
    When call __case_run__ test_get_package_name_should_map_nss_tools
    The status should be success
  End

  It 'test_get_package_name_should_map_net_tools'
    When call __case_run__ test_get_package_name_should_map_net_tools
    The status should be success
  End

  It 'test_get_package_name_should_return_input_when_unknown'
    When call __case_run__ test_get_package_name_should_return_input_when_unknown
    The status should be success
  End

  It 'test_get_package_name_fails_with_missing_argument'
    When call __case_run__ test_get_package_name_fails_with_missing_argument
    The status should be success
  End

  It 'test_get_package_name_fails_with_too_many_arguments'
    When call __case_run__ test_get_package_name_fails_with_too_many_arguments
    The status should be success
  End

End

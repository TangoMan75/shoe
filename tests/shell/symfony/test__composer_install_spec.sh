Describe 'test__composer_install_case.sh'
  Include ./test__composer_install_case.sh
  It 'test_composer_install_should_install_dependencies'
    When call __case_run__ test_composer_install_should_install_dependencies
    The status should be success
  End

End

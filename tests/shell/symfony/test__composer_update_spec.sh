Describe 'test__composer_update_case.sh'
  Include ./test__composer_update_case.sh
  It 'test_composer_update_should_update_dependencies'
    When call __case_run__ test_composer_update_should_update_dependencies
    The status should be success
  End

End

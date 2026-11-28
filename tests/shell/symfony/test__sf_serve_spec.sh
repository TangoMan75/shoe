Describe 'test__sf_serve_case.sh'
  Include ./test__sf_serve_case.sh
  It 'test_sf_serve_should_start_local_server'
    When call __case_run__ test_sf_serve_should_start_local_server
    The status should be success
  End

End

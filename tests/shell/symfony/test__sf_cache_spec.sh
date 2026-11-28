Describe 'test__sf_cache_case.sh'
  Include ./test__sf_cache_case.sh
  It 'test_sf_cache_should_clear_and_warmup_cache'
    When call __case_run__ test_sf_cache_should_clear_and_warmup_cache
    The status should be success
  End

  It 'test_sf_cache_fails_with_missing_argument'
    When call __case_run__ test_sf_cache_fails_with_missing_argument
    The status should be success
  End

End

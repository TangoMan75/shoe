# shellcheck shell=sh

Describe '_get_web_user'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/system/_get_web_user.sh"

    Context 'when ps reports a web server process'
        Before 'setup_stubs'
        After 'teardown_stubs'

        It 'returns the apache user'
            stub ps 'printf "apache2 apache2\n"'
            When call _get_web_user
            The output should equal 'apache2'
            The status should be success
        End

        It 'returns the nginx user'
            stub ps 'printf "www-data nginx\n"'
            When call _get_web_user
            The output should equal 'www-data'
        End

        It 'ignores root owned processes'
            stub ps 'printf "root nginx\nwww-data nginx\n"'
            When call _get_web_user
            The output should equal 'www-data'
        End
    End

    Context 'when no web server process is found'
        Before 'setup_stubs'
        After 'teardown_stubs'

        It 'falls back to www-data'
            stub ps 'printf "root systemd\nmatthias bash\n"'
            When call _get_web_user
            The output should equal 'www-data'
            The status should be success
        End
    End

    Context 'when ps is not available'
        Before 'setup_stubs'
        Before 'set_path "${__stub_dir__}"'
        After 'teardown_stubs'

        It 'falls back to www-data'
            When call _get_web_user
            The output should equal 'www-data'
            The status should be success
        End
    End
End

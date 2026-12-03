# shellcheck shell=sh

Describe '_console'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/symfony/_console.sh"

    setup_project() {
        old_pwd="$(pwd)"
        old_path="${PATH}"
        work="$(temp_dir)"
        project="${work}/project"
        mkdir -p "${project}"
        cd "${project}" || return 1
        setup_stubs
    }

    teardown_project() {
        set_path "${old_path}"
        cd "${old_pwd}" || true
        teardown_stubs
        rm -rf "${work}"
    }

    Before 'setup_project'
    After 'teardown_project'

    Context 'when the symfony binary is installed'
        It 'returns the symfony console command'
            mkdir -p "${work}/bin"
            printf '#!/bin/sh\nexit 0\n' > "${work}/bin/symfony"
            chmod +x "${work}/bin/symfony"
            set_path "${work}/bin:${old_path}"

            When call _console
            The output should equal 'symfony console'
            The status should be success
        End
    End

    Context 'when no symfony binary is installed'
        It 'returns the legacy app console when present'
            mkdir -p ./app
            : > ./app/console
            set_path "${__stub_dir__}"

            When call _console
            The output should equal './app/console'
            The status should be success
        End

        It 'returns the bin console when present'
            mkdir -p ./bin
            : > ./bin/console
            set_path "${__stub_dir__}"

            When call _console
            The output should equal './bin/console'
            The status should be success
        End

        It 'prefers the legacy app console'
            mkdir -p ./app ./bin
            : > ./app/console
            : > ./bin/console
            set_path "${__stub_dir__}"

            When call _console
            The output should equal './app/console'
            The status should be success
        End

        It 'fails when no console is found'
            set_path "${__stub_dir__}"

            When call _console
            The status should be failure
            The error should include 'symfony console not found'
        End
    End
End

# shellcheck shell=sh
#
# Smoke test for the generated scripts committed in build/.
#
# It only relies on POSIX shell features so it can run on BusyBox-w32
# (see the windows-busybox-w32 job in .github/workflows/ci.yml). It never
# builds anything: it checks the files that are already committed and runs
# their help command.

Describe 'generated build scripts'
    Describe 'build/shoe.sh'
        Skip if 'build/shoe.sh is not built' \
            [ ! -f "${SHELLSPEC_PROJECT_ROOT}/build/shoe.sh" ]

        It 'is executable'
            # Git does not keep the executable bit on Windows checkouts.
            Skip if 'executable bits are not reported on Windows' \
                [ "${OS:-}" = 'Windows_NT' ]
            The path "${SHELLSPEC_PROJECT_ROOT}/build/shoe.sh" \
                should be executable
        End

        It 'prints its help'
            # Run without arguments: the default hook prints the help without
            # resolving a command, so no optional utility has to be installed.
            # BusyBox-w32 exposes bare applet names that _is_installed cannot
            # resolve, and this smoke test must run on that platform.
            When run sh "${SHELLSPEC_PROJECT_ROOT}/build/shoe.sh"
            The status should be success
            The output should include 'TangoMan Shoe'
        End
    End

    Describe 'build/entrypoint.sh'
        Skip if 'build/entrypoint.sh is not built' \
            [ ! -f "${SHELLSPEC_PROJECT_ROOT}/build/entrypoint.sh" ]

        It 'is executable'
            Skip if 'executable bits are not reported on Windows' \
                [ "${OS:-}" = 'Windows_NT' ]
            The path "${SHELLSPEC_PROJECT_ROOT}/build/entrypoint.sh" \
                should be executable
        End

        It 'prints its help'
            # See the comment in the build/shoe.sh example.
            When run sh "${SHELLSPEC_PROJECT_ROOT}/build/entrypoint.sh"
            The status should be success
            The output should include 'TangoMan Entrypoint'
        End
    End

    Describe 'build/demo.sh'
        Skip if 'build/demo.sh is not built' \
            [ ! -f "${SHELLSPEC_PROJECT_ROOT}/build/demo.sh" ]

        It 'is executable'
            Skip if 'executable bits are not reported on Windows' \
                [ "${OS:-}" = 'Windows_NT' ]
            The path "${SHELLSPEC_PROJECT_ROOT}/build/demo.sh" \
                should be executable
        End
    End
End

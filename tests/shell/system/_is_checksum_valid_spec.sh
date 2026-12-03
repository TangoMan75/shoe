# shellcheck shell=sh

Describe '_is_checksum_valid'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/system/_is_checksum_valid.sh"

    # The sha256sum dependency is exercised by the last context.
    Before '_check_installed() { return 0; }'

    __valid_sum__='0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef'

    Context 'with a stubbed sha256sum'
        Before 'sha256sum() { printf "%s  %s\n" "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef" "$1"; }'

        Before 'tmp_file="$(mktemp)"'
        After 'rm -f "${tmp_file}"'

        It 'accepts a matching lowercase checksum'
            When call _is_checksum_valid "${tmp_file}" "${__valid_sum__}"
            The status should be success
        End

        It 'accepts a matching uppercase checksum'
            When call _is_checksum_valid "${tmp_file}" '0123456789ABCDEF0123456789ABCDEF0123456789ABCDEF0123456789ABCDEF'
            The status should be success
        End

        It 'rejects a non matching checksum'
            When call _is_checksum_valid "${tmp_file}" 'fedcba9876543210fedcba9876543210fedcba9876543210fedcba9876543210'
            The status should be failure
            The output should equal ''
        End

        It 'rejects a truncated checksum'
            When call _is_checksum_valid "${tmp_file}" '0123456789abcdef'
            The status should be failure
            The error should equal 'error: _is_checksum_valid: checksum must be 64 characters'
        End

        It 'rejects a checksum containing a regular expression'
            When call _is_checksum_valid "${tmp_file}" '.'
            The status should be failure
            The error should equal 'error: _is_checksum_valid: invalid checksum "."'
        End

        It 'rejects a checksum containing non hexadecimal characters'
            When call _is_checksum_valid "${tmp_file}" 'zzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz'
            The status should be failure
            The error should include 'invalid checksum'
        End
    End

    Context 'when the file cannot be hashed'
        Before 'sha256sum() { :; }'
        Before 'tmp_file="$(mktemp)"'
        After 'rm -f "${tmp_file}"'

        It 'fails'
            When call _is_checksum_valid "${tmp_file}" "${__valid_sum__}"
            The status should be failure
            The error should include 'could not hash'
        End
    End

    Context 'with the real sha256sum'
        Before 'tmp_file="$(mktemp)"'
        Before 'printf "content" > "${tmp_file}"'
        After 'rm -f "${tmp_file}"'

        It 'accepts the genuine checksum of the file'
            # OpenBSD ships sha256 instead of sha256sum.
            Skip if 'sha256sum is not available' \
                [ -z "$(command -v sha256sum 2>/dev/null)" ]

            tmp_sum="$(sha256sum "${tmp_file}" | awk '{print $1}')"
            When call _is_checksum_valid "${tmp_file}" "${tmp_sum}"
            The status should be success
        End
    End

    Context 'with invalid arguments'
        Before 'tmp_file="$(mktemp)"'
        After 'rm -f "${tmp_file}"'

        It 'fails without arguments'
            When call _is_checksum_valid
            The status should be failure
            The error should equal 'error: _is_checksum_valid: some mandatory parameter is missing'
        End

        It 'fails without a checksum'
            When call _is_checksum_valid "${tmp_file}"
            The status should be failure
            The error should equal 'error: _is_checksum_valid: some mandatory parameter is missing'
        End

        It 'fails with too many arguments'
            When call _is_checksum_valid a b c
            The status should be failure
            The error should equal 'error: _is_checksum_valid: too many arguments (3)'
        End

        It 'fails when the file does not exist'
            When call _is_checksum_valid 'nonexistent.txt' "${__valid_sum__}"
            The status should be failure
            The error should equal 'error: _is_checksum_valid: "nonexistent.txt" file not found'
        End
    End
End

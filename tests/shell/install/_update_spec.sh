# shellcheck shell=sh

Describe '_update'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/install/_update.sh"

    script_mode() {
        stat -c '%a' "$1" 2>/dev/null || stat -f '%Lp' "$1"
    }

    setup_update_env() {
        work="$(temp_dir)"
        record="${work}/record"
        script="${work}/myscript.sh"
        printf '#!/bin/sh\noriginal\n' > "${script}"
        # realpath only succeeds on a path that exists: BSD and macOS
        # realpath fails on a missing file, while GNU realpath tolerates a
        # missing last component.
        script_real="$(realpath "${script}")"
        : > "${record}"

        _is_installed() { return 1; }
        _install() { printf 'install:%s:%s:%s\n' "$1" "$2" "$3" >> "${record}"; }
        _uninstall() { printf 'uninstall:%s:%s\n' "$1" "$2" >> "${record}"; }
        curl() { printf '#!/bin/sh\nnew content\n'; }
        wget() { printf '#!/bin/sh\nnew content\n' > "$2"; }
    }

    teardown_update_env() {
        rm -rf "${work}"
    }

    Before 'setup_update_env'
    After 'teardown_update_env'

    Context 'with curl available'
        Before '_is_installed() { [ "$1" = "curl" ]; }'

        It 'downloads the new version, then uninstalls and reinstalls the script'
            When call _update "${script}" 'https://example.com/myscript.sh'
            The status should be success
            The contents of file "${script}" should equal '#!/bin/sh
new content'
            The line 1 of contents of file "${record}" should equal "uninstall:${script_real}:myscript"
            The line 2 of contents of file "${record}" should equal "install:${script_real}:myscript:false"
            The output should include 'curl -fsSL'
        End

        It 'passes the alias and the global flag to install'
            When call _update "${script}" 'https://example.com/myscript.sh' 'my-alias' 'true'
            The status should be success
            The line 1 of contents of file "${record}" should equal "uninstall:${script_real}:my-alias"
            The line 2 of contents of file "${record}" should equal "install:${script_real}:my-alias:true"
            The output should include 'curl -fsSL'
        End

        It 'preserves the script mode'
            # File modes are not reported on Windows.
            Skip if 'file modes are not reported' is_windows

            chmod 750 "${script}"
            _update "${script}" 'https://example.com/myscript.sh' >/dev/null 2>&1

            When call script_mode "${script}"
            The output should equal '750'
        End

        It 'keeps the script when the download fails'
            curl() { return 22; }

            When call _update "${script}" 'https://example.com/myscript.sh'
            The status should be failure
            The error should include '_update: could not download'
            The contents of file "${script}" should equal '#!/bin/sh
original'
            The contents of file "${record}" should equal ''
            The output should include 'curl -fsSL'
        End

        It 'keeps the script when the download is empty'
            curl() { :; }

            When call _update "${script}" 'https://example.com/myscript.sh'
            The status should be failure
            The error should include '_update: downloaded file is empty'
            The output should include 'curl -fsSL'
            The contents of file "${script}" should equal '#!/bin/sh
original'
        End

        It 'keeps the script when the download is not a shell script'
            curl() { printf '<html>error</html>\n'; }

            When call _update "${script}" 'https://example.com/myscript.sh'
            The status should be failure
            The error should include '_update: downloaded file is not a shell script'
            The output should include 'curl -fsSL'
            The contents of file "${script}" should equal '#!/bin/sh
original'
        End
    End

    Context 'with only wget available'
        Before '_is_installed() { [ "$1" = "wget" ]; }'

        It 'downloads the new version with wget'
            When call _update "${script}" 'https://example.com/myscript.sh'
            The status should be success
            The contents of file "${script}" should equal '#!/bin/sh
new content'
            The output should include 'wget -qO'
        End
    End

    Context 'without any downloader'
        It 'fails and mentions curl'
            When call _update "${script}" 'https://example.com/myscript.sh'
            The status should be failure
            The error should include 'requires curl'
            The contents of file "${script}" should equal '#!/bin/sh
original'
        End
    End

    Context 'with invalid parameters'
        It 'fails without arguments'
            When call _update
            The status should be failure
            The error should include '_update: some mandatory parameter is missing'
        End

        It 'fails without a URL'
            When call _update "${script}"
            The status should be failure
            The error should include '_update: some mandatory parameter is missing'
        End

        It 'fails with too many arguments'
            When call _update "${script}" 'url' 'a' 'b' 'c'
            The status should be failure
            The error should include '_update: too many arguments (5)'
        End

        It 'fails when the file does not exist'
            When call _update 'nonexistent.sh' 'https://example.com/myscript.sh'
            The status should be failure
            The error should include '_update: "nonexistent.sh" file not found'
        End
    End
End

# shellcheck shell=sh

# The header runs "set -e" as soon as it is sourced, so it cannot be
# Included in a spec. Each example assembles a temporary script from it
# and runs the result in a subprocess instead.

Describe 'header'
    Before 'create_work_dir'
    After 'remove_work_dir'

    create_work_dir() {
        __work_dir__="$(temp_dir)" || return 1

        __toplevel_script__="${__work_dir__}/toplevel.sh"
        {
            cat "${SRC_DIR}/shell/header.sh"
            printf '%s\n' 'printf "%s\n" "$0"'
        } > "${__toplevel_script__}"

        __function_script__="${__work_dir__}/function.sh"
        {
            cat "${SRC_DIR}/shell/header.sh"
            printf '%s\n' \
                'command_path() { printf "%s\n" "$0"; }' \
                'command_path'
        } > "${__function_script__}"

        __behaviour_script__="${__work_dir__}/behaviour.sh"
        {
            cat "${SRC_DIR}/shell/header.sh"
            printf '%s\n' \
                "list='a b c'" \
                'for item in $list; do printf "%s|" "$item"; done' \
                'printf "%s\n" *.shoe_nomatch'
        } > "${__behaviour_script__}"

        chmod +x "${__toplevel_script__}" "${__function_script__}" \
            "${__behaviour_script__}"
    }

    remove_work_dir() {
        rm -rf "${__work_dir__}"
    }

    zsh_missing() {
        [ -z "$(command -v zsh)" ]
    }

    It 'keeps the invoked script path at the top level'
        When run sh "${__toplevel_script__}"
        The output should equal "${__toplevel_script__}"
        The status should be success
    End

    It 'keeps the invoked script path inside a function'
        When run sh "${__function_script__}"
        The output should equal "${__function_script__}"
        The status should be success
    End

    It 'restores POSIX sh behaviour under zsh'
        Skip if 'zsh is not installed' zsh_missing

        When run zsh "${__behaviour_script__}"
        The output should equal 'a|b|c|*.shoe_nomatch'
        The status should be success
    End
End

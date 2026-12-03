# shellcheck shell=sh
#
# Shared ShellSpec helpers for the TangoMan Shoe unit test suite.
#
# Every spec includes the source file it covers with an absolute path
# built from SHELLSPEC_PROJECT_ROOT, so the suite can run from anywhere:
#
#     Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_trim.sh"
#
# The colour constants are empty when stdout is not a terminal, which is
# always the case under ShellSpec, so output assertions compare plain text.
#
# The suite runs on Linux, macOS, the BSDs, Alpine and Git Bash on Windows,
# with dash, bash, zsh, ksh, mksh, lksh, posh, yash and BusyBox. A few
# platform rules follow from that, and each helper below documents the one
# it applies:
#
#   - realpath only succeeds on an existing path: create a file or folder
#     before resolving it (temp_dir does it for temporary folders).
#   - the _echo_* helpers print with printf %b, which drops a backslash it
#     does not know in shells such as OpenBSD ksh, so user data that may
#     contain one has to be escaped first.
#   - GNU regular expression extensions ("\?") are literals in BSD grep.
#   - Git Bash copies the target of ln -s and the copy cannot find its
#     runtime libraries, so commands are exposed through wrapper scripts.
#   - yash has no "[" or "echo" builtin and resolves both through PATH,
#     unlike the other shells: a restricted PATH must keep that plumbing
#     reachable, or the shell itself, and ShellSpec's reporter, break.
#   - macOS login shells read ~/.profile and ~/.zshrc, never ~/.bashrc,
#     so code that picks a bash configuration file must special-case Darwin.

# zsh applies its own defaults to code written for sh. Every generated shoe
# script restores POSIX behaviour in its header, so the specs do the same:
# without it, options such as SH_WORD_SPLIT and the ":r" parameter modifier
# behave differently from the shell the sources target.
if [ -n "${ZSH_VERSION:-}" ]; then
    emulate -R sh
fi

PROJECT_ROOT="${SHELLSPEC_PROJECT_ROOT}"
SRC_DIR="${PROJECT_ROOT}/src"
FIXTURES_DIR="${PROJECT_ROOT}/tests/fixtures"

# Print the absolute path of a file stored in tests/fixtures.
fixture_path() {
    printf '%s/%s' "${FIXTURES_DIR}" "$1"
}

# Strip ANSI colour sequences from a string so assertions stay readable.
_remove_colors() {
    printf '%s' "$1" \
        | sed -e 's/\033\[[0-9;]*[A-Za-z]//g' -e 's/\\033\[[0-9;]*[A-Za-z]//g'
}

# Clear the shell command cache after PATH changes. zsh, ksh and mksh keep a
# hash table that is not always refreshed, which would keep resolving a
# command that the current PATH no longer contains.
refresh_command_hash() {
    if [ -n "${ZSH_VERSION:-}" ]; then
        rehash
    else
        hash -r 2>/dev/null || :
    fi
}

# Set PATH, export it and clear the command cache in one step.
#
#     set_path "${__stub_dir__}"
set_path() {
    PATH="$1"
    export PATH
    refresh_command_hash
}

# True when the suite runs inside Git Bash on Windows, where symbolic
# links, file modes and the root user do not behave like on Unix.
is_windows() {
    [ "${OS:-}" = 'Windows_NT' ]
}

# True when the suite runs on macOS, where the login shells read
# ~/.profile and ~/.zshrc but never ~/.bashrc.
is_darwin() {
    [ "$(uname -s 2>/dev/null)" = 'Darwin' ]
}

# Resolve a command name to an absolute path. Some shells (mksh, ksh)
# return a bare name from "command -v" for commands found in PATH.
_resolve_command_path() {
    __resolved__="$(command -v "$1" 2>/dev/null)" || return 1

    case "${__resolved__}" in
        */*)
            printf '%s' "${__resolved__}"

            return 0
            ;;
    esac

    __saved_ifs__="${IFS}"
    IFS=':'
    for __dir__ in ${PATH}; do
        if [ -x "${__dir__}/$1" ]; then
            printf '%s' "${__dir__}/$1"
            IFS="${__saved_ifs__}"

            return 0
        fi
    done
    IFS="${__saved_ifs__}"

    return 1
}

# Print the canonical path of a new temporary directory.
#
# The code under test resolves its paths with realpath, while the system
# temporary folder may itself be a symbolic link (macOS stores TMPDIR
# under /private). Creating the directory before resolving it gives the
# canonical path that the assertions can compare with.
#
#     work="$(temp_dir)"
temp_dir() {
    __temp_dir__="$(mktemp -d)" || return 1
    realpath "${__temp_dir__}"
}

# Create an isolated directory of command stubs and put it first in PATH.
# The directory also exposes the shell plumbing needed by the framework
# (printf, basename, sed, awk and friends): mksh, ksh and yash resolve some
# of them through PATH, so a restricted PATH would otherwise break error
# reporting. yash has no "[" or "echo" builtin and ShellSpec itself needs
# them, so a spec that replaces PATH with the stub directory alone would
# otherwise hang. Commands under test are deliberately not exposed.
# Call it from a Before hook, and teardown_stubs from an After hook.
setup_stubs() {
    __stub_saved_path__="${PATH}"
    __stub_dir__="$(temp_dir)" || return 1

    for __command__ in '[' awk basename cat chmod cp cut dirname echo find \
        grep head ln mkdir mktemp od printf rm sed sort tar test tr uniq \
        wc; do
        expose_command "${__command__}" "${__stub_dir__}" || continue
    done

    PATH="${__stub_dir__}:${PATH}"
    export PATH
    refresh_command_hash
}

# Expose the command $1 found in PATH as an executable named $1 in the
# directory $2.
#
# A wrapper script is used instead of a symbolic link: Git Bash on Windows
# copies the target of a symbolic link, and the copy cannot find the runtime
# libraries of the original executable.
expose_command() {
    __expose_path__="$(_resolve_command_path "$1")" || return 1

    printf '#!/bin/sh\nexec "%s" "$@"\n' "${__expose_path__}" \
        > "$2/$1" || return 1
    chmod +x "$2/$1"
}

# Remove the stub directory created by setup_stubs and restore PATH.
teardown_stubs() {
    # PATH is restored first: the shell itself needs the plumbing commands
    # ("[" in yash) to run the rest of the hook once the stub directory, and
    # the commands it holds, are gone.
    if [ -n "${__stub_saved_path__:-}" ]; then
        PATH="${__stub_saved_path__}"
        export PATH
        refresh_command_hash
    fi

    if [ -n "${__stub_dir__:-}" ]; then
        rm -rf "${__stub_dir__}"
    fi
}

# Create an executable command stub.
#
#     stub git 'echo "feat/FOO-01/bar"'
#
# The body runs with the arguments the subject passed to the command.
stub() {
    if [ -z "${__stub_dir__:-}" ]; then
        printf 'stub: call setup_stubs first\n' >&2

        return 1
    fi

    # Replace the wrapper script that expose_command may have written for
    # the same name before writing the stub.
    rm -f "${__stub_dir__}/$1"
    printf '#!/bin/sh\n%s\n' "$2" > "${__stub_dir__}/$1"
    chmod +x "${__stub_dir__}/$1"
    refresh_command_hash
}

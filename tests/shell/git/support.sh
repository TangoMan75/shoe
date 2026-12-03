# shellcheck shell=sh
#
# Shared fixtures for the git specs: throw-away repositories, directories
# outside any repository, and restricted PATHs used to simulate missing
# commands. Every setup helper is paired with a teardown helper meant to be
# called from Before/After hooks.
#
#     Before 'spec_setup_repo'
#     After 'spec_teardown_repo'

# Create a repository on the "main" branch, add one conventional commit and
# a "feat/BAR-02/feature-branch" branch, then move into it.
spec_setup_repo() {
    __spec_original_dir__="$(pwd)"
    __spec_repo_dir__="$(temp_dir)"
    cd "${__spec_repo_dir__}" || return 1
    git init -q . || return 1
    git checkout -q -b main || return 1
    git config user.email 'test@example.com'
    git config user.name 'Test'
    git commit -q --allow-empty \
        -m 'feat(scope): Subject (FOO-01) (#4321)' || return 1
    git branch 'feat/BAR-02/feature-branch'
}

# Move back to the original directory and delete the repository.
spec_teardown_repo() {
    cd "${__spec_original_dir__}" || return 1
    rm -rf "${__spec_repo_dir__}"
}

# Move into an empty directory that is not inside any git repository.
spec_setup_outside_repo() {
    __spec_original_dir__="$(pwd)"
    __spec_outside_dir__="$(temp_dir)"
    cd "${__spec_outside_dir__}" || return 1
}

# Move back to the original directory and delete the empty directory.
spec_teardown_outside_repo() {
    cd "${__spec_original_dir__}" || return 1
    rm -rf "${__spec_outside_dir__}"
}

# Restrict PATH to a fresh directory exposing only each named command,
# through expose_command. Commands that are not named become unreachable,
# which simulates a missing dependency without touching the real system.
spec_setup_limited_path() {
    __spec_saved_path__="${PATH}"
    __spec_tool_dir__="$(temp_dir)"
    # Expose the shell plumbing the framework needs to report errors, then
    # the requested commands. yash resolves "[" and "echo" through PATH.
    for __spec_tool__ in '[' awk basename echo grep printf sed test "$@"; do
        expose_command "${__spec_tool__}" "${__spec_tool_dir__}" || continue
    done
    PATH="${__spec_tool_dir__}"
    export PATH
    refresh_command_hash
}

# Restore PATH and delete the restricted directory.
spec_teardown_limited_path() {
    PATH="${__spec_saved_path__}"
    export PATH
    refresh_command_hash
    rm -rf "${__spec_tool_dir__}"
}

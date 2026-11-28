![GH language](https://img.shields.io/github/languages/top/TangoMan75/shoe)
[![GH release](https://img.shields.io/github/v/release/TangoMan75/shoe)](https://github.com/TangoMan75/shoe/releases)
![GH license](https://img.shields.io/github/license/TangoMan75/shoe)
![GH stars](https://img.shields.io/github/stars/TangoMan75/shoe)
[![CI Status](https://github.com/TangoMan75/shoe/workflows/CI/badge.svg)](https://github.com/TangoMan75/shoe/actions/workflows/ci.yml)
![Visitors](https://api.visitorbadge.io/api/visitors?path=https%3A%2F%2Fgithub.com%2FTangoMan75%2Fshoe&labelColor=%23697689&countColor=%2337d67a&style=flat)

👞 TangoMan Shoe Shell Microframework
=====================================

The Most Portable Task Runner
-----------------------------

A Lightweight script boilerplate for POSIX systems that aim to simplify your shell scripting workflow with self-documenting shell scripts and robust argument validation.
Just prefix a comment with two pound signs (##) on the line above any function or variable to generate helpful documentation using the "help" command.

![shoe](./doc/images/shoe.gif)

🎯 Features
-----------

**TangoMan Shoe Shell Microframework** provides the following features:

1. **⚡ Shell Script Boilerplate:**

Use **TangoMan Shoe Shell Microframework** as a starting point for your own _shell scripts_, benefiting from its modular structure and best practices.

2. **⚡ Semantic Output Coloring:**

**TangoMan Shoe Shell Microframework** includes a suite of visually appealing and semantically meaningful color functions.
You can print `primary`, `secondary`, `success`, `danger`, `warning`, `info`, `muted`, `light` and `dark` text with **indentation** and **padding** in **any** POSIX terminal.

3. **⚡ Easy Annotation:**

**TangoMan Shoe Shell Microframework** provides an intuitive annotation system of classic `@`-prefixed tags that enables parameter validation and automatic documentation generation.

4. **⚡ Self-Documenting Shell Scripts:**

Prefix a comment with two pound signs (`##`) on the line above any _function_ or _variable_, the `help` command will generate documentation on the fly.

5. **⚡ Automatic Function-to-Command Conversion:**

Define your _functions_ as usual, they are automatically available as _commands_ at runtime, making your scripting more intuitive.

6. **⚡ Automatic Variable-to-Option Conversion:**

Define your global _variables_ as usual, they are converted as _options_ at runtime.

7. **⚡ Runtime Parameter Validation:**

Append a regular expression (eg: `/^a-zA-Z$/`) at the end of any _option_'s annotation, it will provide automatic validation at runtime.

8. **⚡ Automatic Boolean-to-Flag Conversion:**

Set a global variable to `false`, it creates a _flag_ for simple on/off settings.

9. **⚡ Automatic Option and Flag Shorthand:**

Short aliases for options and flags are automatically created from the first letter of their name.

10. **⚡ POSIX Shell Compatibility:**

**TangoMan Shoe Shell Microframework** is POSIX-first: the framework and generated scripts target `#!/bin/sh`. A small set of documented, compatibility-checked exceptions (see [Portability](#-portability)) covers commands that POSIX does not specify, so your scripts run in virtually any environment, including containers and Android-based systems.

11. **⚡ MacOS Compatibility Layer:**

**TangoMan Shoe Shell Microframework** provides optional compatibility functions, since some _shell_ commands syntax can vary between _Mac_ and _Linux_ (eg: `sed`).

12. **⚡ Global Installation With Autocomplete:**

Install and use your custom command across your system, **TangoMan Shoe Shell Microframework** will dump and load the appropriate _comspec_ in your `sh`, `bash` or `zsh` terminal.

13. **⚡ Extract Markdown Documentation Directly From Script Source:**

Automate the generation of comprehensive Markdown documentation from a single source of truth.
**TangoMan Shoe Shell Microframework** extracts information from the script annotations to generate documentation, it will never become outdated !

14. **⚡ Automate Makefile Creation:**

By extracting information from your shell scripts, it automatically generates Makefiles, complete with build rules and help messages.

15. **⚡ Shellcheck Validation:**

**TangoMan Shoe Shell Microframework** codebase is 100% shellcheck validated, it will not trigger any warnings or errors in your CI/CD pipeline.

16. **⚡ Unit Test Coverage:**

**TangoMan Shoe Shell Microframework** codebase is thoroughly covered with _ShellSpec_ tests, ensuring code quality and reliability.

17. **⚡ Command Grouping:**

Prefix a comment with three pound signs (`###`) to organize related commands into categories for better help output.

18. **⚡ Shoemaker Developement Tool:**

Use `shoemaker.py` tool to lint classic `@`-tag Shoedoc annotations, split a script file into its namespaced components and matching _".shoe"_ recipe, build a script from a _".shoe"_ recipe file, generate _Makefile_ or _Markdown_ documentation from a shoe script.

19. **⚡ Code Snippets:**

In addition, **TangoMan Shoe Shell Microframework** includes a library of reusable code snippets that cover common use cases, saving you time and effort.

📑 Documentation
----------------

1. Full Shoe documentation can be found here: [./doc/shoe.md](./doc/shoe.md)
2. Documentation for `shoemaker.py` is available with `python3 shoemaker.py --help` and per command with `python3 shoemaker.py <command> --help`.
3. Documentation for `entrypoint.sh` can be found here: [./doc/entrypoint.md](./doc/entrypoint.md)
4. The complete Shoedoc tag vocabulary can be found here: [./VOCABULARY.md](./VOCABULARY.md)

### 🧪 Full Example

[`recipes/demo`](./recipes/demo) is a complete example that demonstrates global options, flags, hooks, private helpers, prompts and generated command help.

```bash
./entrypoint.sh build # generate the scripts in ./build
sh build/demo.sh hello "TangoMan" --verbose # Print "Hello TangoMan !"
sh build/demo.sh colors --verbose # Output a color test in the terminal
sh build/demo.sh fizzbuzz --verbose --limit 15 # Print the FizzBuzz sequence
sh build/demo.sh fibonacci --verbose --count 20 # Print the Fibonacci sequence
```

### 📝 Annotations

Prefix a comment with two pound signs (##) on the line above any function or variable to generate helpful documentation using the `help` command.

`help` prints commands in the order they appear in the script. Pass a command name (`help <command>`) to print its detailed documentation: description, usage, examples, assumed variables, standard streams, flags and options.

Shoedoc uses classic `@`-prefixed tags, one tag per line:

```bash
## Print a personalized greeting
##
## Greets the given recipient.
##
## @namespace src/shell/hello
## @requires printf
## @param {str} <who> (default:"World") The recipient's name.
## @option {int} <count> [-c|--count] (default:1) The repetition count.
## @flag <prefix> [-p|--prefix] Prefix output with a line number.
hello() {
    printf 'Hello, %s !\n' "${who}"
}
```

Parameters declared with `@param` in a function block become named variables: the kernel assigns the caller value, or the declared default when no value is given, and the command runs with empty positional parameters. Options and flags declared with `@option` or `@flag` in a function block apply only to that command. Their default values and constraints are read at runtime:

```bash
## Add a bookmark
##
## @option {str} <name> [-n|--name] /^[A-Za-z0-9._-]+$/ (default:"") Bookmark name
## @option {str} <url> [-u|--url] /^https?:\/\/[^[:space:]]+$/ (default:"") Bookmark URL
## @flag <force> [-f|--force] Skip confirmation prompts
add() {
    # ...
}
```

Options and flags declared as global variables remain available to every command.

Only one command may run per invocation. Its options and flags are bound before it runs. Options placed after the command apply to it, and options placed before the command also apply to it. File-level options and flags remain global. `help <command>` uses the following command name as the help target, while any other second command name fails with an `only one command at a time` error.

Every entry name is a shell variable bound by the kernel at runtime. A block therefore cannot declare the same name twice: an `@param <who>` and an `@option <who>` would overwrite the same variable, and so would two entries carrying the same name within one entry type. Different command blocks may reuse a name, because each command is rebound before it runs. The linter reports duplicate names across `@param`, `@option`, `@flag`, `@constant` and `@variable` entries inside one block.

Point the linter at a folder to check every `.sh` file recursively, or at a single file to check only that script. The linter validates the tags, rejects entry names shared by params, options, flags, constants or variables, and `--fix` repairs missing namespaces, `@requires` and `@depends` entries, splits `@depends` entries onto separate lines, and reorders tags. Legacy JSON annotation envelopes are no longer parsed: the linter flags them so they can be rewritten as classic tags. See the [Shoedoc vocabulary](./VOCABULARY.md) for every tag and token.

### 📝 Sections

Group commands by categories by dividing them with a comment prefixed with three pound signs (###).

### 📝 Docbloc

Change displayed title and description by editing docblock infos at the top of the actual file.

```bash
## Script Title
##
## Place here script description.
##
## @author  "Your Name" <your@email.com>
## @version 0.1.0
## @license MIT
## @link    https://your.website.com
## @update  https://raw.githubusercontent.com/<USERNAME>/<REPOSITORY>/refs/heads/main/<SCRIPT>.sh
```

🔥 Script Execution
-------------------

### 🔥 Commands and Aliases

Commands are invoked by their full function name; there is no automatic command shorthand.

Options and flags automatically receive a short alias based on the first letter of their name.
Only the first occurrence of each letter can be used as a shorthand, based on the order they appear in the script.
An explicit alias declared in a function annotation (`[-w|--who]`) takes precedence over the automatic one.

```bash
$ sh shoe.sh hello --who TangoMan
# is the same as
$ sh shoe.sh hello -w TangoMan

$ sh shoe.sh h
# fails: "h" is not a valid command
```

🔥 Constants
------------

Any uppercase variable is considered a constant withing the framework, they cannot be directly modified from the command line but will be displayed in the `help` output.

🔥 Private Elements
-------------------

Elements prefixed with an underscore are considered private.
This means they are not visible in the `help` output and cannot be accessed or invoked from the command line.

```bash
#--------------------------------------------------
# Place your options after this line
#--------------------------------------------------

## Greeting recipient name /^[a-zA-Z-]+$/
who="World"

## Repetition count
count=1

#--------------------------------------------------
# Place your flags after this line
#--------------------------------------------------

# (any variable set to "false" will convert to a flag at runtime)
## Example Flag
flag=false

#--------------------------------------------------
# Place your private constants after this line
#--------------------------------------------------

## This constant is private (it will not de displayed in the "help" output)
_PRIVATE="I'm a private constant"

#--------------------------------------------------
# Place your global variables after this line
#--------------------------------------------------

## This variable is private (it will not de displayed in the "help" output)
_global_variable="I'm a global variable"

#--------------------------------------------------
# Place your functions after this line
#--------------------------------------------------

## Greets a specified recipient a given number of times
hello() {
    # the recipient's name is provided with the "--who" option
    # the repetition count is provided with the "--count" option

    loop=0
    while [ "${loop}" -lt "${count}" ]; do
        echo "Hello ${who} !"
        loop=$((loop+1))
    done
}

## Prints flag status
flag_test() {
    if [ "${flag}" = true ]; then
        echo "Flag is on"

        return 0
    fi

    echo "Flag is off"
}

#--------------------------------------------------
# Place your private functions after this line
#--------------------------------------------------

# Private functions are prefixed with underscore, they cannot be called from the command line and will not appear in the help section.
_private() {
    echo "I'm private"
}
```

The example above will generate this result:

![example](./doc/images/example.png)

🔎 Validation
-------------

### ⚠️ Errors Messages

If you provide an unrecognized command, the script will display an error message like this:
![error_command](./doc/images/error_command.png)

Similarly, an invalid option will trigger an error message:
![error_option](./doc/images/error_option.png)

Illegal arguments will also result in an error message:
![error_validation](./doc/images/error_validation.png)

🔌 Portability
--------------

The framework and generated scripts target POSIX `sh`. The commands below are not specified by POSIX; each use is isolated and works on the listed platforms.

|        Command        |                            Where                            |                          Platforms                          |
|-----------------------|-------------------------------------------------------------|-------------------------------------------------------------|
| `realpath`            | `src/shell/files`, `src/shell/install`, `src/shell/network` | GNU coreutils, BusyBox, macOS, POSIX.1-2024                 |
| `mktemp`              | `compatibility/_mktemp.sh`, temporary files                 | GNU coreutils, BusyBox (a template is always passed), macOS |
| `sed -i`              | `compatibility/_sed_i.sh`                                   | GNU sed, BSD/macOS sed                                      |
| `tar -z`              | `files/_compress.sh`, `files/_extract.sh`                   | GNU tar, BSD tar, BusyBox tar                               |
| `setfacl`             | `system/_set_web_permissions.sh`                            | Linux with the `acl` package                                |
| `stat -c` / `stat -f` | `reflexion/_set_parameter.sh`                               | GNU coreutils, BusyBox, macOS                               |

Everything else (`find` with `-exec`, `cp -R -p`, `grep`, `awk`, `sed`, `printf`, `sort`) uses POSIX options and syntax.

The test suite runs the generated scripts and unit tests with `bash`, `dash`, BusyBox `ash`, OpenBSD `ksh` (`loksh`/`oksh`), `mksh`, `lksh`, `posh`, `yash` and `zsh` on Linux; `sh` on FreeBSD and NetBSD; `ksh` on OpenBSD; `sh`, `bash` and `zsh` on macOS; and BusyBox-w32 on Windows. Legacy shells (`bash` 2.03, `bosh`, `ksh88`, `ksh93s` and GWSH) are not supported.

🐛 Limitations
--------------

### 🐛 Function names

⚠️ Function names should not not contain dashes.

### 🐛 Repetition

⚠️ Only one command may run per invocation. Passing the same command several times fails with an `only one command at a time` error instead of running it repeatedly.

```bash
$ sh shoe.sh hello hello hello
# error: only one command at a time
```

### 🐛 Flags

⚠️ Last flag or option will overwrite variable value.

```bash
$ sh shoe.sh hello --who foo --who bar
```
The command above will return :
```
Hello bar !
```

🤔 Why not simply use Make ?
----------------------------

While _GNU Make_ is a powerful build tool, it's not primarily designed for general-purpose scripting :

1. Its **specialized syntax** for defining dependencies and build rules can be **less intuitive and flexible** compared to plain _Shell scripting_.
2. Additionally, _GNU Make_ may **not be universally available across all _Linux_ distributions**, particularly in _Android_-based systems or minimal _Docker_ containers like _Alpine_ or _Busybox_.
3. Also, a **lack of dedicated linting and unit testing tools** for _Makefiles_ can hinder code quality and maintainability.
4. Finally _Makefile_'s **parameter handling** approach is inconvenient, often requiring the use of environment variables.

**TangoMan Shoe Shell Microframework** fills this gap by providing a lightweight, Posix-compatible alternative that's easy to set up, lint, test and use.

📚 Coding Conventions
---------------------

### 📜 Style Guide

**TangoMan Shoe Shell Microframework** adheres to the Google Shell Style Guide, promoting consistent and readable scripts.
You can find the guide here: [https://google.github.io/styleguide/shellguide.html](https://google.github.io/styleguide/shellguide.html)

### 🌐 Variable scope

POSIX shell has no variable scope limitations.
To mitigate potential name collisions, variables in kernel use dunder syntax (double underscores).
Ideally, to avoid variable-related issues entirely within Shoe private functions, it's recommended to use positional arguments.
This involves assigning values to positional parameters using the `set` command (eg: `set -- "$1" "$2" "$3"`).

### 🔢 Positional arguments

To maintain a consistent developper experience, required arguments, particularly file paths, should be specified first.
Optional arguments can be added after these.

💻 Dependencies
---------------

**TangoMan Shoe Shell Microframework** requires the following dependencies:

- Awk
- Sed
- Shell (ash supported)
- Docker (dev)
- ShellSpec (dev)
- Shellcheck (dev)

🤝 Contributing
---------------

Thank you for your interrest in contributing to **TangoMan Shoe Shell Microframework**.

Please review the [code of conduct](./CODE_OF_CONDUCT.md) and [contribution guidelines](./CONTRIBUTING.md) before starting to work on any features.

If you want to open an issue, please check first if it was not [reported already](https://github.com/TangoMan75/shoe/issues) before creating a new one.

📜 License
----------

Copyright (c) 2026 &quot;Matthias Morin&quot; &lt;mat@tangoman.io&gt;

[![License](https://img.shields.io/badge/Licence-MIT-green.svg)](LICENSE)
Distributed under the MIT license.

If you like **TangoMan Shoe Shell Microframework** please star, follow or tweet:

[![GitHub stars](https://img.shields.io/github/stars/TangoMan75/shoe?style=social)](https://github.com/TangoMan75/shoe/stargazers)
[![GitHub followers](https://img.shields.io/github/followers/TangoMan75?style=social)](https://github.com/TangoMan75)
[![Twitter](https://img.shields.io/twitter/url?style=social&url=https%3A%2F%2Fgithub.com%2FTangoMan75%2Fshoe)](https://twitter.com/intent/tweet?text=Wow:&url=https%3A%2F%2Fgithub.com%2FTangoMan75%2Fshoe)

... And check my other cool projects.

🙏 Acknowledgements
-------------------

- This script was inspired by **Peter Forret** [bashew](https://github.com/pforret/bashew)
- [ShellSpec](https://shellspec.info/): full-featured BDD unit testing framework for all POSIX shells (used for CI/CD)
- [shellcheck](https://github.com/koalaman/shellcheck): a static analysis tool for shell scripts (used for CI/CD)

👋 Let's Build Your Next Project Together !
-------------------------------------------

Looking for an experienced Full-Stack Partner ?

🚀 I get your **web applications** off the ground with **PHP** and **JavaScript**

[![tangoman.io](https://img.shields.io/badge/✉️%20Get%20in%20touch%20now%20!-FD9400?style=for-the-badge)](https://tangoman.io)
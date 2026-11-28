#!/bin/sh

# This file is part of TangoMan Shoe package.
#
# This file is distributed under to the MIT license.
#
# Copyright (c) 2026 "Matthias Morin" <mat@tangoman.io>
#
# Permission is hereby granted, free of charge, to any person obtaining a copy
# of this software and associated documentation files (the "Software"), to deal
# in the Software without restriction, including without limitation the rights
# to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
# copies of the Software, and to permit persons to whom the Software is
# furnished to do so, subject to the following conditions:
#
# The above copyright notice and this permission notice shall be included in all
# copies or substantial portions of the Software.
#
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
# SOFTWARE.
#
# Source code is available here: https://github.com/TangoMan75/shoe

## Keep the utilities needed by the framework in a stub PATH directory
##
## Some tests empty PATH to simulate a missing command. `printf` and `[`
## may be external utilities (ksh, yash), unlike in bash and dash where
## they are builtins, so they are symlinked into the stub directory.
##
## @param {dir} <STUB_DIR> (required) The stub directory to populate.
_stub_path() {
    for __utility__ in printf '['; do
        __utility_path__="$(command -v "${__utility__}" 2>/dev/null)" \
            || continue
        case "${__utility_path__}" in
            /*) ln -s "${__utility_path__}" "$1/${__utility__}" \
                2>/dev/null || true ;;
        esac
    done
}

# Copyright © 2026 zsh-syntax-highlighting contributors. All rights reserved.
# See the file "COPYING.md" for details.
# SPDX-License-Identifier: BSD-3-Clause

if [[ $OSTYPE == msys ]]; then
  skip_test='Cannot chmod +x in msys2'
else
  mkdir sub
  touch tool
  chmod +x tool
  cd sub

  # A widget changes directory without editing the command line (#1011).
  BUFFER='./tool'
  CURSOR=$#BUFFER
  WIDGET=zle-line-pre-redraw
  _zsh_highlight
  region_highlight=()
  cd ..

  expected_region_highlight=(
    "1 6 command" # ./tool
  )
fi

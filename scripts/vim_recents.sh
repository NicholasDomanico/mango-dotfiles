#!/bin/bash

if [[ "$#" -ne 0 ]]; then
    file=$(echo "$1" | grep -oP '(?<=>).*(?=</span>)')
    coproc ( setsid -f kitty --title nvim -- nvim "$file" 1>/dev/null 2>&1 )
fi

mapfile -t oldfiles < <(nvim --headless -u NONE -c 'lua for _, f in ipairs(vim.v.oldfiles) do if vim.uv.fs_stat(f) then io.write(f .. "\n") end end' -c 'qall!')

for path in "${oldfiles[@]:0:50}"; do
  path2=$(echo "$path" | sed 's/\ $//')
  name="${path##*/}"
  echo -en "\0markup-rows\x1ftrue\n"
  echo -en "$name&#10;<span size='xx-small' alpha='60%'>$path2</span>\n"

done



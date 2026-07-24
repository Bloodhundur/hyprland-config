#!/usr/bin/bash

mkdir -p ~/.local/share/fonts/

ls fonts/

cp fonts/JetBrainsMonoNerdFont-Regular.ttf ~/.local/share/fonts/

fc-cache -f -v

echo done

#!/usr/bin/env bash

ca65 -g ./src/main.s -o ./build/main.o
ld65 -C nes.cfg ./build/main.o -o ./build/project.nes -m ./build/project.map --dbgfile ./build/project.dbg
cmd.exe /c start C:/Users/davet/Desktop/Mesen.exe //wsl.localhost/Ubuntu/home/dave/project-n/build/project.nes > /dev/null 2>&1
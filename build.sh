#!/bin/sh
# game.html(게임 본문)을 GitHub Pages용 index.html로 감싸요.
{
  printf '<!doctype html>\n<html lang="ko">\n<head>\n<meta charset="utf-8">\n<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">\n'
  sed -n '1,/<\/style>/p' game.html
  printf '</head>\n<body>\n'
  sed -n '/<\/style>/,$p' game.html | tail -n +2
  printf '</body>\n</html>\n'
} > index.html

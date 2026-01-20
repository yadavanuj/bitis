@echo off
setlocal enabledelayedexpansion

echo ================================
echo Building EPUB...
echo ================================

set OUTPUT=dist\book.epub
set FILES=

for /f "usebackq delims=" %%i in ("build\files.txt") do (
  if not "%%i"=="" (
    set FILES=!FILES! %%i
  )
)

if not exist dist (
  mkdir dist
)

pandoc %FILES% ^
  --from markdown ^
  --to epub ^
  --output %OUTPUT% ^
  --toc ^
  --number-sections

echo ================================
echo EPUB generated: %OUTPUT%
echo ================================

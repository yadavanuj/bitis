@echo off
setlocal enabledelayedexpansion

echo ================================
echo Building PDF...
echo ================================

set OUTPUT=dist\book.pdf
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
  --to pdf ^
  --output %OUTPUT% ^
  --toc ^
  --number-sections ^
  --top-level-division=chapter ^
  --no-highlight ^
  --pdf-engine=xelatex ^
  --template build\template.tex

echo ================================
echo PDF generated: %OUTPUT%
echo ================================

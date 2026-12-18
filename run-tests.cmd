@echo off
cd /d "%~dp0"
call gradlew.bat test --console=plain > test.log 2>&1
call gradlew.bat run --args="eval" --console=plain -q > eval.log 2>&1
echo done> done.flag

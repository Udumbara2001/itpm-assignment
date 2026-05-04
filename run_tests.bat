@echo off
python test_automation.py --excel "Assignment 1 - Test cases.xlsx" --url "https://tmrtools.com/" --wait-ms 10000 --type-delay-ms 80 --slow-mo-ms 200 --save-every 1 --keep-open --input-col "Input" --expected-col "Expected output"
pause

@echo off
chcp 65001 >nul
rem Запуск з кореня проєкту: scripts\lab9\run-simulator.cmd
if "%HOURLY_RATE%"=="" set HOURLY_RATE=40
if "%OVERLOAD_COEFF%"=="" set OVERLOAD_COEFF=1.3
if "%DISCOUNT_RATE%"=="" set DISCOUNT_RATE=0.01
java -Dstdout.encoding=UTF-8 src\main\java\lab9\FinancialSimulator.java docs\lab9\report.json docs\lab9
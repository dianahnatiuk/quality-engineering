#!/usr/bin/env bash
# Запуск з кореня проєкту: ./scripts/lab9/run-simulator.sh
export HOURLY_RATE="${HOURLY_RATE:-40}"
export OVERLOAD_COEFF="${OVERLOAD_COEFF:-1.3}"
export DISCOUNT_RATE="${DISCOUNT_RATE:-0.01}"
java -Dstdout.encoding=UTF-8 src/main/java/lab9/FinancialSimulator.java docs/lab9/report.json docs/lab9
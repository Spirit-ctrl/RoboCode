#!/usr/bin/env bash

# -------------------------------
# MIU --- Mass Install Utility
# -------------------------------

PACKAGES=("vlc" "gimp" "git" "code" "htop")
LOG_FILE="install.log"



# Проверка запуска от root
if [[ $EUID -ne 0 ]]; then
    echo "Ошибка: скрипт должен быть запущен с правами root."
    echo "Перезапустите: sudo ./install.sh"
    exit 1
fi
clear
echo "========================================"
echo "  Утилита массовой установки ПО (Linux)"
echo "========================================"
echo "Будут установлены следующие программы:"



for pkg in "${PACKAGES[@]}"; do
    echo " - $pkg"
done
echo
read -rp "Продолжить установку? (Y/N): " confirm
if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
    echo "Установка отменена."
    exit 0
fi
echo "Начинаю установку..."
echo "--- Лог установки ---" > "$LOG_FILE"



for pkg in "${PACKAGES[@]}"; do
    echo
    echo ">>> Проверка: $pkg"



    # Проверка уже установленного пакета
    if dpkg -l | grep -q "^ii  $pkg "; then
        echo " - Уже установлено, пропуск."
        echo "[SKIP] $pkg уже установлено" >> "$LOG_FILE"
        continue
    fi
    # Попытка установки
    echo " - Устанавливаю $pkg ..."
    if apt-get install -y "$pkg" >> "$LOG_FILE" 2>&1; then
        echo "Успешно установлено."
        echo "[OK] $pkg успешно установлено" >> "$LOG_FILE"
    else
        echo "Ошибка установки! Продолжаю..."
        echo "[ERROR] ошибка установки $pkg" >> "$LOG_FILE"
    fi
done




echo
echo "Готово! Отчёт в файле: $LOG_FILE"

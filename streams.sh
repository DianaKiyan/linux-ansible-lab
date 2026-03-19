#!/bin/bash
echo "Введіть шлях до директорії фбо файлу для перевірки (наприклад, /etc або /fake):"
# 1. Standart Input (stdin): читаємо введення з клавіатури
read TARGET_PATH
# 2. Виконуємо команду ls.
# Standart Output (stdout):успішний результат записуємо у  success.log (> or 1>)
# Standart Error (stderr):помилки перенаправляємо у  error.log (2>)
ls -la "$TARGET_PATH" > success.log 2> error.log
# 3.Перевіряємо код повернення останньої команди ($?)
if [ $? -eq 0 ]; then 
    echo "Команда виконана успішно (код 0) ! Результат збережено у success.log"
else
#Виводимо повідомлення про помилку у стандартний потік помилок (>&2)
echo "Сталася помилка (код не 0) ! Деталі збережено у error.log" >&2
fi

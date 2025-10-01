#!/bin/bash
# Установка зависимостей
sudo apt update && sudo apt install -y git python3-full python3-venv

# Клонируем Sherlock (если ещё не скачан)
if [ ! -d "sherlock" ]; then
  git clone https://github.com/sherlock-project/sherlock.git
fi

cd sherlock

# Создаём виртуальное окружение
python3 -m venv venv

# Активируем окружение
source venv/bin/activate

# Ставим зависимости
pip install --upgrade pip
pip install -r requirements.txt

echo "✅ Sherlock установлен!"
echo "Запускать так: source venv/bin/activate && python sherlock <username>"

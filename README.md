# MIU (Linux)

Прототип утилиты массовой установки открытого ПО для Linux.

##  Возможности

- Установка нескольких популярных программ по одному действию.
- Логирование ошибок и результатов установки.

##  Используемые пакеты (по умолчанию)

- VLC
- GIMP
- Git
- Visual Studio Code (package: `code`)
- Htop

Список можно изменить в начале файла `install.sh`.

##  Установка и запуск

```bash
git clone https://github.com/your-user/install-tool.git
cd install-tool
chmod +x install.sh
sudo ./install.sh
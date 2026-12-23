# ОкоБот 0.1.0 · Проверка подключения

Для новой Ubuntu 24.04 x86_64 с systemd. Вводите отдельный токен BotFather и собственный числовой Telegram ID на сервере. Не используйте токен работающего бота.

Команды /start, /admin и /status открывают проверку подключения только владельцу в личном чате. Поиск и импорт отсутствуют. Это предварительная сборка без проверки на реальном VPS.

Из каталога с архивом от root выполните

```bash
mkdir -m 700 /opt/okobot &&
echo "c947272813e4e1c16e693df2708570fa72ee1188939211d23ae39eaba093ca46  OkoBot-0.1.0.tar.gz" | sha256sum -c - &&
tar xzf OkoBot-0.1.0.tar.gz -C /opt/okobot &&
bash /opt/okobot/install.sh
```

Установщик запускает Docker и Docker Compose в фоне через systemd. Журнал установки доступен через `journalctl -fu okobot-install`. Статус служб проверяется командой `cd /opt/okobot && docker compose ps`.

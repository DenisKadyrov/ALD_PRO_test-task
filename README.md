# ALD Pro: Salt state для создания `/etc/cron.d/test_cron`

## Описание

Решение выполнено на `Salt`, так как этот способ ближе всего к тематике ALD Pro и централизованному применению настроек через групповые политики.

- запуск каждые 5 минут;
- запись времени запуска в файл `/tmp/runtime.txt`.

## Содержимое создаваемого cron-файла

```cron
SHELL=/bin/bash
PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

*/5 * * * * root /bin/date '+\%Y-\%m-\%d \%H:\%M:\%S' >> /tmp/runtime.txt
```

## Применение

Из каталога репозитория:

```bash
sudo salt-call --local --file-root="$(pwd)/salt" state.apply test_cron
```

Или через `highstate`:

```bash
sudo salt-call --local --file-root="$(pwd)/salt" state.highstate
```

## Проверка результата

Убедиться, что файл создан:

```bash
cat /etc/cron.d/test_cron
```

Проверить появление отметок времени:

```bash
tail -f /tmp/runtime.txt
```


# shellwing in ru. Each message is found by its English, the
# comment above it; scripts/i18n.py keeps this file in step with the code.

# shellwing saves the files you download from your hosts in this folder.
te769830e = shellwing сохраняет в эту папку файлы, которые вы скачиваете с хостов.

# Allow
t546d19d2 = Разрешить

# unknown client
t2b53b71c = неизвестный клиент

# over stdio
t33a24392 = через stdio

# over HTTP
tca59252d = через HTTP

# {n} call refused: no token, or one not known | {n} calls refused: no token, or one not known
t5601443e =
    { $n ->
        [one] { $n } вызов отклонён: без токена или с неизвестным
        [few] { $n } вызова отклонено: без токена или с неизвестным
        [many] { $n } вызовов отклонено: без токена или с неизвестным
       *[other] { $n } вызова отклонено: без токена или с неизвестным
    }

# token not known
tea390748 = токен неизвестен

# waiting for you
t49268f5c = ждёт вас

# running
t147eb74c = выполняется

# exit 0
tf83c441d = код выхода 0

# exit {code}
te0c7c2fc = код выхода { $code }

# ended by a signal
t450a0cd5 = завершено сигналом

# did not run
tf05d1c4a = не выполнено

# stopped
t6ee2f34e = остановлено

# may still run on its host
t7962a4e6 = может ещё работать на хосте

# refused by you
t2fd484b3 = отклонено вами

# All
t75afe364 = Все

# Waiting for you
te8233afc = Ждут вас

# Running
t452925ec = Выполняются

# Failed
t5579c3d4 = С ошибкой

# No AI client has run a command yet.
td29d28d8 = Ни один AI-клиент ещё не выполнил команду.

# Nothing here.
ta7006e9a = Здесь ничего нет.

# Stop all AI
tddf9c9cc = Остановить весь AI

# {size} of {most} MB kept on this computer
te9de4c17 = { $size } из { $most } МБ хранится на этом компьютере

# Show in folder
t63890d31 = Показать в папке

# Clear…
t725be072 = Очистить…

# Clear activity
t80bab37b = Очистить активность

# Cancel
t35afca3b = Отмена

# Clear AI activity?
t1d96272a = Очистить активность AI?

# The commands AI ran and what they printed go, from this computer too. Those running or waiting for you stay.
t812504dc = Команды, которые запускал AI, и их вывод исчезнут, в том числе с этого компьютера. Выполняющиеся и ждущие вашего решения останутся.

# {place} · from {from} to {to}
tc55cf2fb = { $place } · с { $from } до { $to }

# A client called shellwing with no token, or with one shellwing does not know: most often a client removed in Settings › AI whose config still has its old token, or a session started before its client was added again. Copy the client's config into it again and start it again, or take shellwing out of its config. Refused calls are kept here once a minute at most.
ta15d479a = Клиент вызвал shellwing без токена или с токеном, которого shellwing не знает: чаще всего это клиент, удалённый в Настройки › AI, в конфигурации которого остался старый токен, или сеанс, начатый до того, как клиента добавили снова. Скопируйте конфигурацию клиента в него заново и перезапустите его либо уберите shellwing из его конфигурации. Отклонённые вызовы записываются здесь не чаще раза в минуту.

# {client} · {host} · started {when} · {job}
tafbed557 = { $client } · { $host } · начато в { $when } · { $job }

# The snippet {name}
t6e8860fa = Сниппет { $name }

# {client} wants to reach {host}, and {shows} shows a host key not in known_hosts. Trust it only if it is that host's key, as its owner gave it to you: it is kept in known_hosts, and what waits for it goes on.
t8595135e = { $client } хочет подключиться к { $host }, и { $shows } показывает ключ хоста, которого нет в known_hosts. Доверяйте ему, только если это ключ этого хоста, полученный от его владельца: он сохранится в known_hosts, и то, что его ждёт, продолжится.

# {client} wants to read your pane on {host}: the text programs printed, and what you typed at the prompt. Allowed, it may read it for {n} minutes; it types nothing.
taeedb0b4 = { $client } хочет прочитать вашу панель на { $host }: текст, который выводили программы, и то, что вы набирали в приглашении. Если разрешить, он сможет читать её { $n } минут; он ничего не набирает.

# {client} wants to run this on {host} with sudo's password. It waits for you every time: type the password, which {client} never sees.
tb61899bb = { $client } хочет выполнить это на { $host } с паролем sudo. Он каждый раз ждёт вас: введите пароль, { $client } его никогда не увидит.

# {client} suggests this snippet for {host}. It waits for you: where risky ones wait, every snippet suggested does. Added, it is typed without Enter, for you to read before it runs.
tccc5ba87 = { $client } предлагает этот сниппет для { $host }. Он ждёт вас: в режиме «Спрашивать о рискованных» ждёт каждое предложение. После добавления он вводится без Enter, чтобы вы прочитали его перед выполнением.

# {client} wants to add this to the notes about {host}. It waits for you: where risky ones wait, every addition to a note does.
tf83dfd33 = { $client } хочет добавить это в заметки о { $host }. Добавление ждёт вас: в режиме «Спрашивать о рискованных» ждёт каждое добавление в заметку.

# {client} wants to run this snippet on {host}, with the environments {envs}. It waits for you every time: their values go in, though {client} never sees them, and what it prints goes back.
tc50e2e47 = { $client } хочет выполнить этот сниппет на { $host } с окружениями { $envs }. Он каждый раз ждёт вас: их значения передаются, хотя { $client } их никогда не видит, а вывод возвращается к нему.

# {client} wants to run this snippet on {host}. It waits for you every time: it is typed without Enter, to be read first.
t67420739 = { $client } хочет выполнить этот сниппет на { $host }. Он каждый раз ждёт вас: он вводится без Enter, чтобы его сначала прочитали.

# {client} wants to copy this between this computer and {host}. It waits for you: where risky ones wait, every copy does.
tadb87f1e = { $client } хочет скопировать это между этим компьютером и { $host }. Копирование ждёт вас: в режиме «Спрашивать о рискованных» ждёт каждая копия.

# {client} wants to write this on {host}. It waits for you: where risky ones wait, every write does.
t2b63bd77 = { $client } хочет записать это на { $host }. Запись ждёт вас: в режиме «Спрашивать о рискованных» ждёт каждая запись.

# {client} wants to run this on {host}. It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t4a3d83a5 = { $client } хочет выполнить это на { $host }. Команда ждёт вас: shellwing не может понять, что она запускает, — её программа берётся из переменной, другой команды или конвейера.

# {client} wants to run this on {host}. It waits for you: its grant asks for every command.
t2a306810 = { $client } хочет выполнить это на { $host }. Команда ждёт вас: предоставленный доступ требует подтверждать каждую команду.

# {client} wants to run this on {host}. It waits for you: it has {words}, from the risky list.
t85e6d49e = { $client } хочет выполнить это на { $host }. Команда ждёт вас: в ней есть { $words } из списка рискованных.

# Trust and go on
tc457169b = Доверять и продолжить

# Refuse it
tbea0b112 = Отклонить

# Add it
t6cac0f01 = Добавить

# Remember it for {n} minute | Remember it for {n} minutes
t4f9d0788 =
    { $n ->
        [one] Запомнить на { $n } минуту
        [few] Запомнить на { $n } минуты
        [many] Запомнить на { $n } минут
       *[other] Запомнить на { $n } минуты
    }

# Run it
t72430853 = Выполнить

# Use the saved password
ta3f63985 = Использовать сохранённый пароль

# Allow for 15 minutes
t6bdfbaf4 = Разрешить на 15 минут

# Run it, and this command again this session
t2efebee7 = Выполнить, и эту команду снова в этом сеансе

# Stop
t4b7f7705 = Остановить

# Copy output
t64749f61 = Копировать вывод

# connected over stdio and HTTP
t97b6d512 = подключено через stdio и HTTP

# connected over HTTP
td155a9e6 = подключено через HTTP

# connected over stdio
tbe5f3c4f = подключено через stdio

# Not connected yet: Claude Code reads its MCP servers when a session starts. Start a new session, or run /mcp in an open one and reconnect shellwing.
tafc1b3da = Ещё не подключено: Claude Code читает свои MCP-серверы при начале сеанса. Начните новый сеанс или выполните /mcp в открытом и переподключите shellwing.

# Not connected yet: a client reads its MCP servers when it starts. Start it again once this config is in.
t46c09cc3 = Ещё не подключено: клиент читает свои MCP-серверы при запуске. Перезапустите его, когда эта конфигурация будет на месте.

# Not connected yet: {client} reads its MCP servers when it starts. Start it again once this config is in.
t2551707a = Ещё не подключено: { $client } читает свои MCP-серверы при запуске. Перезапустите его, когда эта конфигурация будет на месте.

# Add this to {file}:
t314ece69 = Добавьте это в { $file }:

# Add this to {file}, then press refresh in Customize › MCPs:
tca9c40e7 = Добавьте это в { $file }, затем нажмите обновить в Customize › MCPs:

# Run this once in a terminal:
t2a18fdaf = Выполните это один раз в терминале:

# In Claude Desktop, Settings › Developer › Edit Config, add this to claude_desktop_config.json:
td57f67eb = В Claude Desktop, Settings › Developer › Edit Config, добавьте это в claude_desktop_config.json:

# In Cline, MCP Servers › Configure, add this to cline_mcp_settings.json:
t0ff991db = В Cline, MCP Servers › Configure, добавьте это в cline_mcp_settings.json:

# A client that starts its MCP server itself, over stdio:
td4ff0be4 = Клиент, который сам запускает свой MCP-сервер, через stdio:

# A client that takes an MCP server's address, over Streamable HTTP:
t5f0eb008 = Клиент, который принимает адрес MCP-сервера, через Streamable HTTP:

# Port {port} is used by another shellwing (its config: {config}): AI clients cannot reach this one over HTTP.
tb0328ba4 = Порт { $port } занят другим shellwing (его конфигурация: { $config }): AI-клиенты не могут подключиться к этому по HTTP.

# Port {port} is used by another program: AI clients cannot reach shellwing over HTTP.
t82d31e03 = Порт { $port } занят другой программой: AI-клиенты не могут подключиться к shellwing по HTTP.

# AI clients cannot reach shellwing over HTTP, on port {port}: {why}
t559ddcef = AI-клиенты не могут подключиться к shellwing по HTTP на порту { $port }: { $why }

# Run freely
t77cb7aab = Выполнять свободно

# Commands run at once. Each is kept in AI activity, as it runs.
t1bfe0ae2 = Команды выполняются сразу. Каждая сохраняется на вкладке «Активность AI» по ходу выполнения.

# Ask for risky ones
td43721d0 = Спрашивать о рискованных

# A command with words from the list below waits for you; the rest run.
t846e6005 = Команда со словами из списка ниже ждёт вас; остальные выполняются.

# Ask every time
t26ab736e = Спрашивать каждый раз

# Each command waits until you allow it, or allow it for the session.
tdcef213b = Каждая команда ждёт, пока вы её не разрешите: один раз или на весь сеанс.

# Find a host
t5f515591 = Найдите хост

# A command with these words waits
t1678b953 = Команда с этими словами ждёт

# Try a command: sudo rm -f -r /srv/old
teae21d5e = Проверить команду: sudo rm -f -r /srv/old

# Local folders
t285839dd = Локальные папки

# none: it copies no file to or from this computer
tffc89e05 = нет: он не копирует файлы на этот компьютер и с него

# Add folder…
t85f0d8d4 = Добавить папку…

# Let the AI client use this folder
tf5add2cf = Разрешить AI-клиенту эту папку

# AI clients
ta302119f = AI-клиенты

# Agents that reach your hosts through shellwing, over MCP. They never see a key, a password or a passphrase: shellwing signs in for them.
t6c56bef3 = Агенты, которые подключаются к вашим хостам через shellwing по MCP. Они никогда не видят ни ключа, ни пароля, ни парольной фразы: shellwing входит за них.

# Add client
td53111fb = Добавить клиент

# Which client?
t278d359e = Какой клиент?

# No client yet: Add client lets one in.
t6815a21c = Клиентов пока нет: «Добавить клиент» впускает новый.

# token …{end}
t4a145d1b = токен …{ $end }

# its config changed: copy it again
t7717ce5b = его конфигурация изменилась: скопируйте её снова

# paused
t0a1997cb = приостановлен

# last seen {when}
ta3577b28 = последнее подключение · { $when }

# not connected
tb83f675d = не подключено

# Resume
t454d1d8a = Возобновить

# Pause
t44f9bf2d = Приостановить

# Config
t6a12e0e7 = Конфигурация

# Remove
t21a5901d = Удалить

# Pause stops a client for now, and keeps its token and the hosts given it. Remove takes its token back.
t00a3399a = Приостановка останавливает клиента на время и сохраняет его токен и предоставленные ему хосты. Удаление отзывает его токен.

# (the token shown when it was added)
t9375386f = (токен, показанный при добавлении)

# Connection
t09ea4ff9 = Подключение

# Started by the client (stdio)
t382762d3 = Запускается клиентом (stdio)

# Over HTTP, shellwing has to be open when the client starts: if it is not, the client has no shellwing tools until it reconnects. Started by the client (stdio), it always has them, and is told to open shellwing.
t18e68d3c = Через HTTP shellwing должен быть открыт, когда клиент запускается: иначе у клиента нет инструментов shellwing, пока он не переподключится. Запускаемый клиентом (stdio), он имеет их всегда, и ему предлагают открыть shellwing.

# The HTTP endpoint is off: no client reaches it until it is on.
t4fd418c8 = HTTP-endpoint выключен: ни один клиент не подключится к нему, пока он не включён.

# Turn it on
t931c2d84 = Включить

# Copy
t658f3664 = Копировать

# The token shows this once: shellwing keeps only its hash. Remove takes it back.
t6ebf1609 = Токен показывается только сейчас: shellwing хранит лишь его хеш. «Удалить» отзывает его.

# The token is not kept, only its hash: to see one again, remove the client and add it again.
tf69e6847 = Сам токен не хранится, только его хеш: чтобы снова увидеть токен, удалите клиент и добавьте его заново.

# Listening at {url}
td11f0ae6 = Слушает на { $url }

# Off: AI clients reach shellwing over stdio only.
ta723113b = Выкл.: AI-клиенты подключаются к shellwing только через stdio.

# Starting…
t73727cef = Запуск…

# HTTP endpoint
t47bbeda2 = HTTP-endpoint

# For a client that takes a URL, or that runs where shellwing cannot be started (WSL, a container): MCP over HTTP, at this computer's 127.0.0.1. Each client still needs its token.
tedf80962 = Для клиента, который принимает URL или работает там, где shellwing не запустить (WSL, контейнер): MCP по HTTP, на 127.0.0.1 этого компьютера. Каждому клиенту по-прежнему нужен свой токен.

# Off
t0dc6b4aa = Выкл.

# On
t60e47df0 = Вкл.

# Try again
t213e90fa = Повторить

# Use another port
t2f3ad9d6 = Использовать другой порт

# Port
te2c53cc6 = Порт

# Use it
t1e77da81 = Использовать

# A port from 1024 to 65535.
tfd235465 = Порт от 1024 до 65535.

# On a computer shared with others, use stdio: any program here can reach a port, while only you can open stdio's socket.
t0658f1b7 = На компьютере, которым пользуются и другие, используйте stdio: любая программа здесь может подключиться к порту, а сокет stdio можете открыть только вы.

# Port {port} is in use: it was not kept.
ta354086e = Порт { $port } занят: он не сохранён.

# {given} of {most} hosts on Free
t6f4267ba = { $given } из { $most } хостов на Free

# Hosts given
t1ef9da69 = Предоставленные хосты

# A client reaches only these. Its commands run in the background, on a connection of their own, and each is kept in AI activity.
t396f69c1 = Клиенту доступны только эти хосты. Его команды выполняются в фоне, по отдельному подключению, и каждая сохраняется на вкладке «Активность AI».

# AI activity
t07e2f764 = Активность AI

# Take every one back
tb3911aec = Отозвать все

# Give hosts…
t30b956e9 = Предоставить хосты…

# No host is given to an AI client.
t654696aa = Ни один хост не предоставлен AI-клиенту.

# {n} host | {n} hosts
t2489674e =
    { $n ->
        [one] { $n } хост
        [few] { $n } хоста
        [many] { $n } хостов
       *[other] { $n } хоста
    }

# {n} paused | {n} paused
t7fb84985 =
    { $n ->
        [one] приостановлено: { $n }
        [few] приостановлено: { $n }
        [many] приостановлено: { $n }
       *[other] приостановлено: { $n }
    }

# Client paused
te9192f58 = Клиент приостановлен

# Take all back
t4a2d0a34 = Отозвать все

# in the background
t04874b67 = в фоне

# through a tab
t6bca7a6e = через вкладку

# reads files
te3f10929 = читает файлы

# writes files
t0a7257de = записывает файлы

# reads notes
tf5190423 = читает заметки

# adds to notes
tc82ac79b = дополняет заметки

# uses snippets
ta3eb0945 = использует сниппеты

# while shellwing stays open
t938960ff = пока shellwing открыт

# until taken back
tba10b16b = до отзыва

# ended
t1a30bf3b = завершён

# for {n} min more
t955674cd = ещё { $n } мин

# Paused
tde281feb = Приостановлен

# Take back
t0650c681 = Отозвать

# Clear group
tc2447199 = Снять выбор с группы

# Select all
t6af21072 = Выбрать все

# given already
t0912be5e = уже предоставлен

# No host chosen yet.
t99637c8e = Хосты ещё не выбраны.

# {n} host chosen | {n} hosts chosen
tf9b0b9a0 =
    { $n ->
        [one] Выбран { $n } хост
        [few] Выбрано { $n } хоста
        [many] Выбрано { $n } хостов
       *[other] Выбрано { $n } хоста
    }

# Clear
t04a57fc2 = Сбросить

# Keep the time left: {n} min
t3825b051 = Сохранить оставшееся время: { $n } мин

# Until I take it back
taacfb8db = Пока я не отзову

# While shellwing stays open
tdb1d179f = Пока shellwing открыт

# 1 hour
t0c43fb4a = 1 час

# 8 hours
t63affd14 = 8 часов

# Save
t4d2d5d68 = Сохранить

# Give access
te96c4c6e = Предоставить доступ

# Give access to {n} host | Give access to {n} hosts
t58ec7fe6 =
    { $n ->
        [one] Предоставить доступ к { $n } хосту
        [few] Предоставить доступ к { $n } хостам
        [many] Предоставить доступ к { $n } хостам
       *[other] Предоставить доступ к { $n } хоста
    }

# Hosts
tcf9aefb4 = Хосты

# To
t41f59644 = Кому

# For
t0f7e1b30 = Срок

# How
t644e442d = Способ

# In the background
t206da987 = В фоне

# On a connection of its own, with no tab. Each command and its output are in AI activity.
t4353fb5e = По отдельному подключению, без вкладки. Каждая команда и её вывод сохраняются на вкладке «Активность AI».

# Through a tab
tfe61838e = Через вкладку

# Typed into a tab to the host, in its shell, where you see it; a tab opens if none is. A password the host asks for there is yours to type.
ta797f7de = Команды вводятся во вкладку с этим хостом, в его оболочку, у вас на виду; если такой вкладки нет, она открывается. Пароль, который хост там запросит, вводите вы сами.

# It may
t5c846351 = Разрешено

# Run commands
t65b79874 = Выполнять команды

# and see what they print
tef4e221a = и видеть их вывод

# Read files
te1736866 = Читать файлы

# list folders and read files, over SFTP
tf3b3e2e7 = просматривать папки и читать файлы по SFTP

# Write files
tc9796e43 = Записывать файлы

# over SFTP; where risky ones wait, every write waits for you
t2d9c8c34 = по SFTP; в режиме «Спрашивать о рискованных» каждая запись ждёт вас

# Read notes
t199095f4 = Читать заметки

# the notes about the host, but never a sensitive one
t422cccaf = заметки об этом хосте, но никогда — конфиденциальные

# Add to notes
tb80fd9c4 = Дополнять заметки

# a new note about the host, or more at the end of one; never changes what is there
tb972781e = новая заметка об этом хосте или продолжение в конце заметки; написанное не меняется

# Use snippets
t7dbb24e6 = Использовать сниппеты

# list the snippets offered for the host, and run one where it may run commands
t7b7c08af = просматривать сниппеты для этого хоста и выполнять их там, где разрешены команды

# Commands
t971550f3 = Команды

# Given to {client} already: {hosts}. Giving them again replaces what they had; to change one alone, click it under Hosts given.
tbe5d1d91 = Уже предоставлены { $client }: { $hosts }. Повторное предоставление заменит прежние настройки; чтобы изменить только один, нажмите на него в разделе «Предоставленные хосты».

# It never sees a key, a password or a passphrase: a host that would ask for one is refused, and one whose key is not known yet waits for you to trust it. A host's output can carry words meant to steer an agent: give hosts to one you trust with them.
t37801a34 = Он никогда не видит ни ключа, ни пароля, ни парольной фразы: хост, который запросил бы их, отклоняется, а хост, ключ которого ещё неизвестен, ждёт, пока вы ему не доверитесь. Вывод хоста может содержать слова, рассчитанные на то, чтобы управлять агентом: предоставляйте хосты только клиенту, которому доверяете их.

# {given} of {most} hosts on Free: take one back, or get Plus to give AI as many as you like.
td4cda0c4 = { $given } из { $most } хостов на Free: отзовите один или перейдите на Plus, чтобы предоставлять AI сколько угодно хостов.

# Subscribe
t006ab0a3 = Оформить подписку

# Buy Plus
tafc5ca81 = Купить Plus

# When AI runs a command
tc94fc353 = Когда AI выполняет команду

# For hosts given from now on; each can be set apart in the table above. Every command is kept in AI activity, whichever this is.
t608375b2 = Для хостов, предоставленных с этого момента; для каждого можно задать своё в таблице выше. Каждая команда сохраняется на вкладке «Активность AI», что бы здесь ни было выбрано.

# Risky: a command with any of these, a line each, waits for you
te371b0dd = Рискованные: команда с любым из этих слов (по одному на строку) ждёт вас

# The usual list
tcc58d242 = Обычный список

# Lines of the usual list this one does not have: a click puts one in where the cursor is in the list, or at its end.
t99899f7d = Строки обычного списка, которых нет в этом: щелчок вставляет строку туда, где стоит курсор в списке, или в его конец.

# Add them
t2ad0d606 = Добавить их

# It runs at once where risky ones wait: no line of the list is in it.
t3bec247c = Там, где рискованные команды ждут, она выполнится сразу: в ней нет ни одной строки списка.

# It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t8810b528 = Команда ждёт вас: shellwing не может понять, что она запускает, — её программа берётся из переменной, другой команды или конвейера.

# It waits for you: it has {words}, from the risky list.
tf2b709df = Команда ждёт вас: в ней есть { $words } из списка рискованных.

# Kept on this computer, as plain text, in parts of {part} MB: what each command printed, its first 64 KB. When they are more than this, the oldest part goes. AI activity shows the last 1000, and clears them all.
tc60b799b = Хранится на этом компьютере открытым текстом, частями по { $part } МБ: вывод каждой команды, его первые 64 КБ. Когда больше этого, удаляется самая старая часть. Активность AI показывает последние 1000 и очищает всё.

# At least {least} MB: {mb} MB is kept until then.
t4a3240e4 = Не меньше { $least } МБ: пока остаётся { $mb } МБ.

# sudo's password
t056c2757 = Пароль sudo

# An agent's command that needs sudo's password waits for you to type it, every time; it never sees it. Allowed, it may be kept for that agent on that host this long, at most {most} minutes; 0: never kept.
t1f477160 = Команда агента, которой нужен пароль sudo, каждый раз ждёт, пока вы его введёте; агент его никогда не видит. Разрешённый пароль можно запомнить для этого агента на этом хосте на это время, не более { $most } минут; 0 — никогда не запоминать.

# minutes
tadbcc5ee = минут

# unlock its windows
t7c69953e = разблокировать свои окна

# Confirm it is you to unlock shellwing.
t31ace1f1 = Подтвердите, что это вы, чтобы разблокировать shellwing.

# Checking…
t87f62cb7 = Проверка…

# Not confirmed: shellwing stays locked.
t1db04c44 = Не подтверждено: shellwing остаётся заблокированным.

# That is not the password.
t06b4bdb7 = Это не тот пароль.

# Cannot confirm it is you: {e}
t0a90c137 = Не удаётся подтвердить, что это вы: { $e }

# Windows Hello or your Windows password unlocks it.
tfe68d2e0 = Его разблокирует Windows Hello или ваш пароль Windows.

# Touch ID or your Mac's password unlocks it.
tdd855245 = Его разблокирует Touch ID или пароль вашего Mac.

# Your login password unlocks it.
t8eeb5228 = Его разблокирует ваш пароль для входа в систему.

# Unlock
t9c799975 = Разблокировать

# Quit shellwing
t8857c967 = Выйти из shellwing

# shellwing is locked
t665c7b6c = shellwing заблокирован

# Your login password
t2348e42c = Ваш пароль для входа в систему

# shellwing is locked: unlock it in its main window.
tf4ae07e3 = shellwing заблокирован: разблокируйте его в его главном окне.

# {what} is not in the App Store's shellwing.
t26a3e825 = { $what } нет в shellwing из App Store.

# The local terminal
t3c0a6ff9 = Локального терминала

# Daylight
t29cc3b47 = Дневной

# Paper
tfea8bfd9 = Бумага

# Soft gray
t6d3b9d7c = Мягкий серый

# High contrast
tdc2a9fd1 = Высокий контраст

# Mist
td071b28c = Туман

# Sage
t5152348d = Шалфей

# Lavender
t40f6ad0e = Лаванда

# Sand
t3e40cd83 = Песок

# Dusk
t44655688 = Сумерки

# Neutral
te9330778 = Нейтральные

# Graphite
tcc5f9dad = Графит

# Midnight
tfc321421 = Полночь

# Slate
t9637e38e = Сланец

# Dim
t35691dd9 = Приглушённый

# Deep sea
t372a2e54 = Глубокое море

# Espresso
t77f4d515 = Эспрессо

# Forest
t953ca480 = Лес

# Plum
t1d8d478b = Слива

# An edit of {remote} was not written back to the server; the file is kept as {path}.
t62769e5b = Изменение { $remote } не записано на сервер; файл сохранён как { $path }.

# {n} edited file was not written back to the server; it is kept in Downloads: {files}. | {n} edited files were not written back to the server; they are kept in Downloads: {files}.
td8a345bd =
    { $n ->
        [one] { $n } изменённый файл не записан на сервер; он сохранён в Downloads: { $files }.
        [few] { $n } изменённых файла не записаны на сервер; они сохранены в Downloads: { $files }.
        [many] { $n } изменённых файлов не записаны на сервер; они сохранены в Downloads: { $files }.
       *[other] { $n } изменённого файла не записаны на сервер; они сохранены в Downloads: { $files }.
    }

# no editor command
tbf2a5d3a = нет команды редактора

# no text editor found
t6256b3da = текстовый редактор не найден

# Name
t0fe07306 = Имя

# The connection ended.
tc85117e2 = Соединение завершено.

# The connection ended while writing back.
t424caf2a = Соединение завершилось во время записи на сервер.

# Not connected.
tc9ec8929 = Нет подключения.

# Cannot make a folder to edit in: {err}
t4d82727e = Не удалось создать папку для редактирования: { $err }

# the text editor
t91cdab0c = текстовый редактор

# Cannot start {who}: {e}
tc39185d1 = Не удалось запустить { $who }: { $e }

# Not connected: written back once it is.
t8345869d = Нет подключения: файл будет записан после подключения.

# Not written back: {e}
t6b172035 = Не записано на сервер: { $e }

# Cannot move it to Downloads: {e}
t33407575 = Не удалось переместить в Downloads: { $e }

# not written back to the server: discard your changes?
t1adcdad0 = не записано на сервер: отменить изменения?

# opening…
t185c4e41 = открытие…

# in the editor; each save is written back
tcf8122af = в редакторе; каждое сохранение записывается на сервер

# written back at {t}
t4a0a44e2 = записано на сервер в { $t }

# writing back…
ta2088cca = запись на сервер…

# changed on the server since you opened it
tf8056821 = изменён на сервере после открытия

# not on the server; moved to Downloads as {name}
tbc889b90 = нет на сервере; перемещён в Downloads как { $name }

# Open
t538b10e9 = Открыть

# Discard
t1e706c21 = Отменить изменения

# Keep in Downloads
t3052af2e = Оставить в Downloads

# Show
t29742e5c = Показать

# Overwrite
t78ff0e92 = Перезаписать

# Retry
t8036af59 = Повторить

# Upload
t826f7f7c = Загрузить

# Not deleted: {err}
t74196840 = Не удалено: { $err }

# Edit in text editor
td8d39fb8 = Изменить в текстовом редакторе

# Edit in {editor}
te44cd57b = Изменить в { $editor }

# Open with default app
t5ef80ec5 = Открыть в приложении по умолчанию

# Download
t6964bb19 = Скачать

# Download As…
t955e4fd1 = Скачать как…

# New folder…
t4f4860f1 = Новая папка…

# Upload…
tb19d9b38 = Загрузить…

# Refresh
t0815aad4 = Обновить

# Copy path
tf165cb2b = Копировать путь

# Rename…
t8628af0d = Переименовать…

# Delete…
t2fed07aa = Удалить…

# link
t0ddb0669 = ссылка

# {percent}% · {rate}/s
td8a3a0d4 = { $percent }% · { $rate }/с

# starting…
t1a0ebe8f = запуск…

# already there
te2f6c72d = уже существует

# Merge
t8b725bc7 = Объединить

# Replace
te4d54f63 = Заменить

# Skip
tc197c7e2 = Пропустить

# done · {size}
t38ca2d3b = готово · { $size }

# Files
te71d1b30 = Файлы

# Home
t52f50eae = Домой

# New folder
t1926d127 = Новая папка

# Rename {old}
t2a3708da = Переименовать { $old }

# Enter to save · Esc to cancel
t9abaa44e = Enter — сохранить · Esc — отмена

# Delete the folder {name} and everything in it?
t219d4be7 = Удалить папку { $name } и всё её содержимое?

# Delete {name}?
t4397aaa4 = Удалить { $name }?

# Delete
t5797ea6a = Удалить

# Opening SFTP…
t6c4d75a4 = Открытие SFTP…

# Loading…
tc4e2f181 = Загрузка…

# Empty folder.
t56515154 = Папка пуста.

# Right-click a file or folder for its actions; drop files here to upload them.
t1377d961 = Щёлкните файл или папку правой кнопкой, чтобы открыть действия; перетащите файлы сюда, чтобы загрузить их.

# Production
t89cb4f3a = Production

# A name is needed.
tad1c356c = Нужно имя.

# Another group has this name.
tc0f2f206 = Другая группа уже называется так.

# There is no config directory to save in.
t24dff34a = Нет каталога конфигурации для сохранения.

# This group cannot be found in hosts.toml.
tbc9872ca = Эта группа не найдена в hosts.toml.

# New group
tb7b3f75a = Новая группа

# Group in hosts.toml
tfc009326 = Группа в hosts.toml

# Not saved yet
t8662a2eb = Ещё не сохранено

# Same as the app
tf3e994b9 = Как в приложении

# Theme for its hosts
t9d045818 = Тема для её хостов

# None
t304ff7fb = Нет

# Certificates from
te7ecc3f7 = Сертификаты от

# No hosts yet. Choose this group in a host's editor.
t73e08796 = Хостов пока нет. Выберите эту группу в редакторе хоста.

# Choose the group in a host's editor to put the host in it.
t880fbefc = Чтобы добавить хост в группу, выберите её в редакторе хоста.

# {n} host: {names} | {n} hosts: {names}
t79084a5c =
    { $n ->
        [one] { $n } хост: { $names }
        [few] { $n } хоста: { $names }
        [many] { $n } хостов: { $names }
       *[other] { $n } хоста: { $names }
    }

# Group
t0574902c = Группа

# Color
te5b43cf8 = Цвет

# A host's own theme wins over its group's.
tad991bdd = Собственная тема хоста важнее темы его группы.

# Its hosts sign in with a certificate from this organization on your shellwing server, good for a few hours. Its admins choose the accounts you may log in as.
t441237fe = Его хосты входят по сертификату этой организации на вашем сервере shellwing, действующему несколько часов. Её администраторы выбирают учётные записи, под которыми вы можете входить.

# Delete {title}?
ta14ea5b3 = Удалить { $title }?

# Delete {title}? Its {n} host stay. | Delete {title}? Its {n} hosts stay.
t7eb2e426 =
    { $n ->
        [one] Удалить { $title }? Её { $n } хост останется.
        [few] Удалить { $title }? Её { $n } хоста останутся.
        [many] Удалить { $title }? Её { $n } хостов останутся.
       *[other] Удалить { $title }? Её { $n } хоста останутся.
    }

# Automatic
t616a6784 = Автоматически

# Key file
t6ed7c612 = Файл ключа

# Password
t2cc30838 = Пароль

# Agent only
t80e1a754 = Только агент

# optional
t49c5d8f9 = необязательно

# 10.0.0.5 or host.example.com
t685963cf = 10.0.0.5 или host.example.com

# your login name
t62d0236a = ваше имя для входа

# a host here, an ssh alias, or user@host
tdcf5544b = хост из списка, алиас ssh или user@host

# Staging
tcb81d7c6 = Staging

# Search icons
t024abc2b = Искать значки

# Another host has this name.
te27e50cd = Другой хост уже называется так.

# No spaces.
t02933ecd = Без пробелов.

# Another host uses this.
t946bf8e8 = Это уже использует другой хост.

# An address is needed.
t140a0aeb = Нужен адрес.

# 1 to 65535.
t1bbc0d91 = От 1 до 65535.

# Choose a key.
t6e8ece2a = Выберите ключ.

# Seconds, 0 to 3600 (0: none).
tc0567af7 = Секунды, от 0 до 3600 (0: нет).

# A host cannot jump through itself.
t272071b9 = Хост не может быть промежуточным для самого себя.

# Jump hosts or a command: one of them, not both.
t1a129586 = Промежуточные хосты или команда: что-то одно, не оба сразу.

# new key
t2aaac45a = новый ключ

# the vault is not open
t97a4b927 = хранилище не открыто

# No key made: {e}
t4e14e42b = Ключ не создан: { $e }

# A full path, such as /root/.ssh/id_ed25519.
ta80b048d = Полный путь, например /root/.ssh/id_ed25519.

# Its passphrase
t279e8bbb = Его парольная фраза

# That passphrase does not open it.
t05c6a9c1 = Эта парольная фраза не подходит.

# {path} is not an OpenSSH private key.
te16bf944 = { $path } не является закрытым ключом OpenSSH.

# Not copied: {e}
t03370a6b = Не скопировано: { $e }

# Waiting for the password…
tc4be2aeb = Ожидание пароля…

# Add to the vault
t236cfbb2 = Добавить в хранилище

# Read as administrator
t44c7c72e = Прочитать от имени администратора

# Key file, read as administrator
t023daf07 = Файл ключа, прочитанный от имени администратора

# The system asks for an administrator's password, once. The key then goes into the vault as one of your own: from then on your vault keeps it, not the file's owner, and it syncs to your other devices.
tfd88dc14 = Система один раз спросит пароль администратора. Затем ключ попадёт в хранилище как ваш собственный: с этого момента его хранит ваше хранилище, а не владелец файла, и он синхронизируется с другими вашими устройствами.

# This host cannot be found in hosts.toml.
ta0e18527 = Этот хост не найден в hosts.toml.

# You may connect to the hosts of {name}, not change them.
t90a5554d = Вы можете подключаться к хостам { $name }, но не изменять их.

# This host's collection is no longer synced here.
tdd3d6aa3 = Коллекция этого хоста здесь больше не синхронизируется.

# {name} copy
t0d616a81 = { $name } копия

# Choose
t73c66160 = Выбрать

# Chosen here: the host is not asked which system it runs.
tcef39ba0 = Выбран здесь: хост не спрашивают, какая на нём система.

# Automatic: {system}
td31d5fc9 = Автоматически: { $system }

# Seen on the host, which is asked again at most once a day.
tfafb596b = Сообщено хостом; его спрашивают снова не чаще раза в день.

# The host would not say which system it runs. It is asked again at most once a day.
t65649443 = Хост не сообщил, какая на нём система. Его спрашивают снова не чаще раза в день.

# Shows the system the host runs, once it has connected.
t1cc0e6ad = Показывает систему хоста после подключения к нему.

# Icon
t68e6cb10 = Значок

# Change
ta1de2fdd = Изменить

# Systems
t39f411dd = Системы

# Cloud
tc0821b1e = Облако

# Themes
tbf419633 = Темы

# No icon matches.
t23c804ac = Нет подходящих значков.

# host name
t8465975e = имя хоста

# Reaches
t9a71395c = Доступ к

# Key
tcd1ac90c = Ключ

# Through
t2e38a41a = Через

# Forwards
t5567756b = Пробросы

# It could not be read.
t54886f1b = Не удалось прочитать.

# From ~/.ssh/config
t85f5968b = Из ~/.ssh/config

# Host from ~/.ssh/config
t6a7dc843 = Хост из ~/.ssh/config

# shellwing reads this file but never writes to it. Edit it in your editor, or make a copy here to add a group, a theme, forwards or a saved password.
t509e342f = shellwing читает этот файл, но никогда не пишет в него. Измените его в своём редакторе или сделайте копию здесь, чтобы добавить группу, тему, пробросы или сохранённый пароль.

# Open config file
t54ea8995 = Открыть файл конфигурации

# Copy to my hosts
t72c32fa6 = Копировать в мои хосты

# New host
t5c18d08d = Новый хост

# Saved in hosts.toml
teae7befe = Сохранено в hosts.toml

# Alias for the command line
ted5013c8 = Алиас для командной строки

# Address
t700560f3 = Адрес

# User
te0a63e12 = Пользователь

# Sign in
t744be623 = Вход

# {name} · in the vault · {kind}
tbf1c044e = { $name } · в хранилище · { $kind }

# Choose a key
t32d1fb40 = Выберите ключ

# {name}   in the vault · {kind}
ta6d50f9b = { $name }   в хранилище · { $kind }

# Another key file…
t6f4497c1 = Другой файл ключа…

# Key file as administrator…
t7c2b0195 = Файл ключа от имени администратора…

# + Generate a key for this host
ta1a39e38 = + Создать ключ для этого хоста

# + Generate a key for {host}
t2065d130 = + Создать ключ для { $host }

# the host
t39dac2c6 = хост

# {name} is new: {host} does not have it yet. Saving and installing signs in once another way (a password, say), then adds it.
t7ecf0d6d = { $name } — новый ключ: на { $host } его ещё нет. «Сохранить и установить» один раз войдёт другим способом (например, по паролю), а затем добавит его.

# Save and install on {host}
t1707b1d3 = Сохранить и установить на { $host }

# This key is in your own vault: the others with access to {name} cannot sign in with it. Choose a key file they have, a password, or the organization's certificates.
t123028f6 = Этот ключ хранится в вашем собственном хранилище: остальные, у кого есть доступ к { $name }, не смогут войти с ним. Выберите файл ключа, который у них есть, пароль или сертификаты организации.

# Tries the agent, then your keys in ~/.ssh and the vault, then asks for a password, like ssh.
t786a9bff = Пробует агент, затем ваши ключи в ~/.ssh и хранилище, затем запрашивает пароль, как ssh.

# Kept in the vault: no passphrase to ask for.
t74ee0f69 = Хранится в хранилище: парольная фраза не запрашивается.

# Passphrase: asked for when needed, and can be saved in the vault.
tbdfc0bf6 = Парольная фраза: запрашивается при необходимости, можно сохранить в хранилище.

# Asked for when connecting, and can be saved in the vault.
ta6140863 = Запрашивается при подключении, можно сохранить в хранилище.

# Uses the keys in your ssh-agent.
t3a4ba988 = Использует ключи из вашего ssh-agent.

# {name} (from the group)
t5d454f47 = { $name } (из группы)

# Same as the group
t046bf19d = Как в группе

# A certificate from the organization is tried first, before the way above.
t07c38387 = Сначала пробуется сертификат организации, до способа выше.

# + Add jump
t3f09cb93 = + Добавить промежуточный хост

# Route
td7d630be = Маршрут

# Jump through, in order
tfc8a9b1f = Через промежуточные хосты, по порядку

# Enter adds what you typed · Esc stops adding
ta13c2c20 = Enter добавляет введённое · Esc завершает добавление

# Or through a command
t7ba76a07 = Или через команду

# Its input and output carry the connection, as ssh's ProxyCommand: %h, %p, %r and %n are the host, port, user and name. It runs on computers, not phones.
t011a46a2 = Её ввод и вывод несут соединение, как ProxyCommand в ssh: %h, %p, %r и %n — это хост, порт, пользователь и имя. Работает на компьютерах, не на телефонах.

# + Add forward
tcfdf6ef4 = + Добавить проброс

# Port forwarding
tb033f949 = Проброс портов

# Set up every time this host connects.
t0d74aaf9 = Настраивается при каждом подключении этого хоста.

# Sync
t89a71bba = Синхронизация

# Keep on this device only
t20b0191f = Только на этом устройстве

# Not synced: other devices do not see this host.
t657130a6 = Не синхронизируется: другие устройства не видят этот хост.

# Synced with your other devices when sync is on.
tb80f1c8f = Синхронизируется с другими вашими устройствами, когда синхронизация включена.

# {n} (this host only)
tb6562d26 = { $n } (только этот хост)

# Organize
t6ddb17ec = Организация

# My hosts
tcb6506f0 = Мои хосты

# Saved in
tf3fe99c3 = Сохранить в

# Everybody with access to the collection sees it, end-to-end encrypted.
t4152ce3a = Его видят все, у кого есть доступ к коллекции; сквозное шифрование.

# Only you see it, on your devices.
t6f22a0a3 = Его видите только вы, на своих устройствах.

# Saving moves it from {from} to {to}: it is deleted for everybody with access to {from}.
t4c0827d7 = При сохранении он переместится из { $from } в { $to } и будет удалён у всех, у кого есть доступ к { $from }.

# Saving moves it from {from} to {to}.
taf4375c8 = При сохранении он переместится из { $from } в { $to }.

# In the collection {name}: everybody with access to it sees it.
t98d877a2 = В коллекции { $name }: его видят все, у кого есть к ней доступ.

# Tags
t76bda0c0 = Теги

# + New group…
t9d11ac85 = + Новая группа…

# New group's name
t2e4cb82f = Имя новой группы

# Made when you save this host.
taf695c2c = Создаётся при сохранении этого хоста.

# Shown on the tab and the pane border
t090fc8f1 = Показывается на вкладке и рамке панели

# Favorite: listed first in the host list
t527b0c5e = Избранное: первым в списке хостов

# Terminal
t93c562d1 = Терминал

# Theme
t4eaf7c92 = Тема

# Run after connecting
t2b3c50ce = Выполнить после подключения

# Typed into the shell once it is ready, after every connect and reconnect.
t2ac048fc = Вводится в оболочку, когда она готова, после каждого подключения и переподключения.

# App setting
t4e528c40 = Настройка приложения

# Ask
t7cfd61b2 = Спрашивать

# Accept new
ta6e1de9b = Принимать новые

# Strict
t6d561894 = Строго

# Always
tad4bbd04 = Всегда

# Never
tb2ff2b29 = Никогда

# none
tada7afdb = нет

# {s} s
te78896af = { $s } с

# Advanced
t60f3de7b = Дополнительно

# Unknown host key
t57114866 = Неизвестный ключ хоста

# The app's setting is {app_key} now. A changed key is always refused.
t6669805b = Сейчас в приложении: { $app_key }. Изменённый ключ всегда отклоняется.

# Session log
t54c8d181 = Журнал сеанса

# Always: each session is logged to a file from its start. Never: not even when the app logs every session. The app logs {logs} now.
t9ccf92c6 = Всегда: каждый сеанс записывается в файл с самого начала. Никогда: даже если приложение ведёт журнал всех сеансов. Сейчас приложение ведёт журнал: { $logs }.

# every session
t4dbfb628 = каждого сеанса

# Keepalive
t3d5b35a9 = Keepalive

# Seconds between checks; 0: none. Empty: the app's setting ({app_alive}).
t66f5835d = Секунды между проверками; 0: нет. Пусто: настройка приложения ({ $app_alive }).

# Forward my agent to this host
t80664148 = Пробрасывать мой агент на этот хост

# While you are connected, whoever is root on this host can sign in elsewhere with your keys too. Only for hosts you trust.
t741afb89 = Пока вы подключены, любой с правами root на этом хосте тоже может входить в другие системы с вашими ключами. Только для доверенных хостов.

# From this host you could then git push or ssh further with the keys on this computer; they are never copied there.
t01f5f399 = С этого хоста можно будет делать git push или ssh дальше с ключами этого компьютера; они никогда туда не копируются.

# X11 windows
td33b1f40 = Окна X11

# As ~/.ssh/config
tff363503 = Как в ~/.ssh/config

# Untrusted
tb69519d9 = Без доверия

# Trusted
t102c70dc = С доверием

# Lets programs on the host open windows here, on an X server. Untrusted ones are kept from your other windows and keyboard; trusted ones are not, so only for hosts you trust.
t07477a92 = Позволяет программам на хосте открывать окна здесь, на X-сервере. Программы без доверия изолированы от других ваших окон и клавиатуры; с доверием — нет, поэтому только для хостов, которым вы доверяете.

# Some fields need a look.
teaa35f1a = Проверьте некоторые поля.

# Delete {title} for everybody with access to {collection}?
t29fd2554 = Удалить { $title } для всех, у кого есть доступ к коллекции { $collection }?

# Delete {title} from hosts.toml?
t596a83da = Удалить { $title } из hosts.toml?

# Duplicate
tfc330336 = Дублировать

# Save and connect
t83731197 = Сохранить и подключиться

# Command palette
td54729b1 = Палитра команд

# New tab
td3a5555a = Новая вкладка

# Close the pane
tc4b0686e = Закрыть панель

# Split right
t7c661b21 = Разделить вправо

# Split down
t8ebf2909 = Разделить вниз

# Pane to the left
tbf1cdf5c = Панель слева

# Pane to the right
tddc060a9 = Панель справа

# Pane above
t842141d6 = Панель сверху

# Pane below
t46005f86 = Панель снизу

# Next tab
tb7610e87 = Следующая вкладка

# Previous tab
t2908a747 = Предыдущая вкладка

# Go to tab 1–9
t412f3292 = Перейти на вкладку 1–9

# Every tab, by host
td3226d58 = Все вкладки, по хостам

# Host list
t2c78c1d9 = Список хостов

# Find in the pane
t9dcfe91c = Найти в панели

# Type in every pane
t5938c30b = Вводить во все панели

# Settings
t4b058728 = Настройки

# Next theme
t9f747e2d = Следующая тема

# Previous theme
t4c4139ed = Предыдущая тема

# Quit
tc7b3d356 = Выйти

# Paste
tb34a0288 = Вставить

# Larger text
t0acf4d25 = Увеличить текст

# Smaller text
t3c9ae792 = Уменьшить текст

# Text at its set size
tfd1aa132 = Текст заданного размера

# Scroll up a page
t3904cd21 = Прокрутить на страницу вверх

# Scroll down a page
t6cd6ecda = Прокрутить на страницу вниз

# Back to the bottom
t8f497cc3 = Вернуться вниз

# {key} alone is for typing: hold Cmd, Ctrl or Option with it.
ta81ce4ca = { $key } без модификаторов — это ввод текста: удерживайте вместе с ней Cmd, Ctrl или Option.

# {key} alone is for typing: hold Ctrl or Alt with it.
t834f7024 = { $key } без модификаторов — это ввод текста: удерживайте вместе с ней Ctrl или Alt.

# {key} belongs to the system: it never reaches Shellwing.
tcf75feb6 = { $key } принадлежит системе и никогда не доходит до Shellwing.

# {key} is {what}, which cannot be changed.
t01906ac3 = { $key } — это «{ $what }»; изменить нельзя.

# config.toml, [shortcuts]: no shortcut is named `{name}`.
t331b3467 = config.toml, [shortcuts]: сочетания клавиш с именем `{ $name }` нет.

# config.toml, [shortcuts] {name}: `{key}`: {error}
tb915b010 = config.toml, [shortcuts] { $name }: `{ $key }`: { $error }

# config.toml, [shortcuts] {name}: {why}
t71adda1f = config.toml, [shortcuts] { $name }: { $why }

# config.toml, [shortcuts]: `{key}` is given to both {kept} and {lost}; {kept} keeps it.
te833da37 = config.toml, [shortcuts]: `{ $key }` используется и в { $kept }, и в { $lost }; остаётся за { $kept }.

# config.toml, [shortcuts] {name}: `{key}` does not fit; only go_to_tab takes `digit` (1 to 9), and it takes nothing else.
ta357f31b = config.toml, [shortcuts] { $name }: `{ $key }` не подходит; `digit` (от 1 до 9) принимает только go_to_tab, и ничего другого он не принимает.

# Import
t573e0af4 = Импорт

# No hosts in it.
tbb05fee9 = В нём нет хостов.

# Looking for other SSH apps…
tb71f4415 = Поиск других SSH-приложений…

# No other SSH app with hosts was found here.
tecba4271 = Других SSH-приложений с хостами здесь не найдено.

# Import hosts
t956d1e67 = Импорт хостов

# Found on this computer
td811df9d = Найдено на этом компьютере

# Or a file another app exported
t9e7f0266 = Или файл, экспортированный другим приложением

# Choose a file or folder…
t379a2c2c = Выбрать файл или папку…

# PuTTY or KiTTY .reg, MobaXterm .mxtsessions, SecureCRT's XML or Sessions folder, Xshell .xts or Sessions folder, Tabby's config.yaml, an ssh config, or CSV with a header.
tf846074b = .reg из PuTTY или KiTTY, .mxtsessions из MobaXterm, XML или папка Sessions из SecureCRT, .xts или папка Sessions из Xshell, config.yaml из Tabby, файл ssh config или CSV с заголовком.

# Passwords are not imported: a host asks for its own the first time, and offers to keep it in the vault.
t1b7a0685 = Пароли не импортируются: при первом подключении хост спросит пароль и предложит сохранить его в хранилище.

# Import from {app}
tb591e273 = Импорт из { $app }

# {n} host checked, of {total}. | {n} hosts checked, of {total}.
t18f6360c =
    { $n ->
        [one] Отмечен { $n } хост из { $total }.
        [few] Отмечено { $n } хоста из { $total }.
        [many] Отмечено { $n } хостов из { $total }.
       *[other] Отмечено { $n } хоста из { $total }.
    }

# {was} here is another host: named apart.
t3dd0ab4e = Здесь уже есть другой хост { $was }: назван иначе.

# Already here as {name}.
t536acaec = Уже есть здесь как { $name }.

# Added: other hosts go through it.
te8d2ba16 = Добавлен: через него подключаются другие хосты.

# No group
t2721e1c1 = Без группы

# {n} left out | {n} left out
t1e072c4b =
    { $n ->
        [one] Пропущен { $n }
        [few] Пропущено { $n }
        [many] Пропущено { $n }
       *[other] Пропущено { $n }
    }

# This is not a file hosts can be imported from.
tad56c9e9 = Из этого файла нельзя импортировать хосты.

# {app} keeps this file encrypted, so it cannot be read here.
t63a77bb5 = { $app } хранит этот файл в зашифрованном виде, поэтому здесь его не прочитать.

# Cannot read it: {e}
t4fd94e68 = Не удаётся прочитать: { $e }

# Its key is PuTTY's .ppk: convert it with puttygen (OpenSSH format) to sign in with it.
t484769a7 = Его ключ — .ppk из PuTTY: чтобы входить с ним, преобразуйте его в формат OpenSSH через puttygen.

# Its key {name} is in {app}'s own store: export it there, then add it under Keys.
t09682d64 = Его ключ { $name } хранится в собственном хранилище { $app }: экспортируйте его там, затем добавьте в разделе «Ключи».

# Its jump host {name} is not among the hosts: left out.
t00d9e5b4 = Его промежуточный хост { $name } не входит в список хостов: пропущен.

# {name}: not SSH ({protocol})
te0c47344 = { $name }: не SSH ({ $protocol })

# {name}: no address
t9f701d25 = { $name }: нет адреса

# Reading…
t6aad8485 = Чтение…

# Back
tc2954bc2 = Назад

# Import {n} host | Import {n} hosts
t040b2da6 =
    { $n ->
        [one] Импортировать { $n } хост
        [few] Импортировать { $n } хоста
        [many] Импортировать { $n } хостов
       *[other] Импортировать { $n } хоста
    }

# Hide the password
te44ecfcb = Скрыть пароль

# Show the password
t6d746fd8 = Показать пароль

# Not read: the password was not given.
tf6b727a9 = Не прочитано: пароль не введён.

# Not read: the system did not allow it.
t0def7028 = Не прочитано: система не разрешила.

# This system cannot ask for an administrator's password.
t8f851e9c = Эта система не может запросить пароль администратора.

# Not read: {why}
t9133669c = Не прочитано: { $why }

# Ed25519 (recommended)
t7294b934 = Ed25519 (рекомендуется)

# A name, to tell your keys apart
t6c2bbece = Имя, чтобы различать ключи

# Copied the public key.
t66ef7116 = Открытый ключ скопирован.

# Not renamed: {e}
t836adf69 = Не переименовано: { $e }

# Servers that have its public key will not let it in from here any more, from any of your devices.
tf9cc53bc = Серверы с его открытым ключом больше не впустят с ним отсюда ни с одного из ваших устройств.

# {hosts} sign in with it: they will try the other ways (the agent, ~/.ssh, a password) instead. Servers that have its public key keep it until you remove it there.
t20cb489a = { $hosts } входят с ним: вместо этого они попробуют другие способы (агент, ~/.ssh, пароль). Серверы с его открытым ключом хранят его, пока вы не удалите его там.

# Deleted {name}.
t0c7abd07 = { $name } удалён.

# Not deleted: {e}
t12e9b880 = Не удалено: { $e }

# The two passphrases differ.
teb0402b1 = Парольные фразы не совпадают.

# the key is not in the vault
t7ab0b044 = ключа нет в хранилище

# the key does not read
t25447ed3 = ключ не читается

# Written to {path} and its .pub.
td30d7d74 = Записано в { $path } и его .pub.

# Not written: {e}
t3ccd278a = Не записано: { $e }

# Cannot read {path}: {e}
t7b24cd24 = Не удалось прочитать { $path }: { $e }

# Saved the passphrase of {file_name}: it is not asked for again.
t181d393f = Парольная фраза { $file_name } сохранена: больше не запрашивается.

# Not saved: {e}
ta9354472 = Не сохранено: { $e }

# {name} is in the vault now, and syncs to your other devices.
td3d8b162 = { $name } теперь в хранилище и синхронизируется с другими вашими устройствами.

# {name} is in the ssh-agent now, until it stops.
tf6d081d4 = { $name } теперь в ssh-agent, до его остановки.

# Not added: {e}
t6ff07db9 = Не добавлено: { $e }

# {name} is out of the ssh-agent.
t5ed55b5e = { $name } удалён из ssh-agent.

# Not removed: {e}
t7b4feb23 = Не удалено: { $e }

# The key is not in the vault.
t16ca2ffe = Ключа нет в хранилище.

# Forgot the passphrase of {path}: it is asked for again.
t4b242af5 = Парольная фраза { $path } забыта: она будет запрашиваться снова.

# Not forgotten: {e}
t0e3fb3a1 = Не забыто: { $e }

# not used by a host yet
t7a67a5ad = пока не используется хостами

# used by {one}
tefe52e8f = используется: { $one }

# used by {a}, {b}
t72e17f0a = используется: { $a }, { $b }

# used by {n} host | used by {n} hosts
tb629858a =
    { $n ->
        [one] используется { $n } хостом
        [few] используется { $n } хостами
        [many] используется { $n } хостами
       *[other] используется { $n } хоста
    }

# Copy public key
tccf653ee = Копировать открытый ключ

# Install on…
t0dfc84df = Установить на…

# no passphrase
ta9025922 = нет парольной фразы

# passphrase saved in the vault
t2c083e8e = парольная фраза сохранена в хранилище

# passphrase
t643fc8a5 = парольная фраза

# also in the vault
t867e5d66 = также в хранилище

# the same key as {path}
t0e1c7d80 = тот же ключ, что и { $path }

# the same key as {name} in the vault
tdfa4ba60 = тот же ключ, что и { $name } в хранилище

# only in the agent
t3c2bc198 = только в агенте

# the agent's key
t7e7cc13c = ключ агента

# (no comment)
t786863d8 = (без комментария)

# Export to file…
t7b929ace = Экспорт в файл…

# A passphrase, or none
t79f95085 = Парольная фраза или пусто

# The passphrase again
tc3b3d2cc = Парольная фраза ещё раз

# Remove from ssh-agent
td745f8e9 = Удалить из ssh-agent

# Add to ssh-agent
t44341cdb = Добавить в ssh-agent

# Copy to vault
t7ac5f049 = Копировать в хранилище

# Save its passphrase…
tf91e6d9a = Сохранить парольную фразу…

# Forget its saved passphrase
tc70cfa3b = Забыть сохранённую парольную фразу

# Generate a key
t1824e4f6 = Создать ключ

# Only for you, to tell your keys apart.
te5c40fac = Только для вас, чтобы различать ключи.

# Type
td155d06d = Тип

# Ed25519 is short, fast and taken by OpenSSH 6.5 and later. RSA for very old servers.
t4146388b = Ed25519 — короткий, быстрый, поддерживается OpenSSH 6.5 и новее. RSA — для очень старых серверов.

# Comment
t984f9ffe = Комментарий

# Written at the end of the public key: what a server's authorized_keys shows.
t2a1f71fd = Записывается в конце открытого ключа: то, что показывает authorized_keys на сервере.

# Kept in the vault, encrypted, and synced to your other devices, so it needs no passphrase. To use it with ssh or git too, export it to a file, with a passphrase if you like.
t504dc243 = Хранится в хранилище в зашифрованном виде и синхронизируется с другими вашими устройствами, поэтому парольная фраза не нужна. Чтобы использовать его также с ssh или git, экспортируйте его в файл, при желании с парольной фразой.

# Generating…
t12235a6b = Создание…

# Generate
tc75562b2 = Создать

# {name} is ready
t17060a6b = { $name } готов

# A server lets this key in once its public key is in the server's ~/.ssh/authorized_keys. Install it on a host from here, or copy it into a web console (GitHub, GitLab, a cloud provider).
tb989d6aa = Сервер впускает с этим ключом, когда его открытый ключ есть в ~/.ssh/authorized_keys на сервере. Установите его на хост отсюда или скопируйте в веб-консоль (GitHub, GitLab, облачный провайдер).

# Public key
t9981f45f = Открытый ключ

# Done
t8dd31791 = Готово

# Install on a host…
ta8313af0 = Установить на хост…

# Import a key file as administrator
t74d1b96b = Импорт файла ключа от имени администратора

# Rename the key
t2c552c07 = Переименовать ключ

# Rename
tc80631f3 = Переименовать

# Export {name}
t78124df8 = Экспорт { $name }

# Written as an OpenSSH key file, for ssh, git and other tools, with its .pub beside it. A passphrase locks the file; the key in the vault stays as it is.
teb4d5edb = Записывается как файл ключа OpenSSH для ssh, git и других инструментов, рядом с его .pub. Парольная фраза защищает файл; ключ в хранилище не меняется.

# Passphrase
t191a2dc5 = Парольная фраза

# Again
t58fb56ef = Ещё раз

# Choose where…
t65990425 = Выбрать место…

# Unlock {path}
ta8940d72 = Разблокировать { $path }

# This key file has a passphrase. Type it to copy the key into the vault, where it needs none; the file stays as it is.
tc1aba63d = У этого файла ключа есть парольная фраза. Введите её, чтобы скопировать ключ в хранилище, где она не нужна; файл не меняется.

# This key file has a passphrase. Type it to hand the key to the ssh-agent; the file stays as it is.
td51093f3 = У этого файла ключа есть парольная фраза. Введите её, чтобы передать ключ в ssh-agent; файл не меняется.

# Save the passphrase of {path}
ta6e38b23 = Сохранить парольную фразу { $path }

# Kept in the vault, encrypted, and synced: shellwing then signs in with this key without asking, here and on your other devices.
tf45d84f1 = Хранится в хранилище в зашифрованном виде и синхронизируется: shellwing будет входить с этим ключом без запроса, здесь и на других ваших устройствах.

# Asking the agent…
tabb2eee4 = Запрос к агенту…

# No agent, or it holds no keys.
tcad7e01e = Агента нет, или в нём нет ключей.

# Keys
t602b32ed = Ключи

# Import key file…
t68acce01 = Импортировать файл ключа…

# As administrator…
t51b1ff28 = От имени администратора…

# Generate key…
t0d000853 = Создать ключ…

# Keys for signing in to servers. Keys you generate or import here are kept in the vault, encrypted, and sync to your other devices.
t9da1da72 = Ключи для входа на серверы. Ключи, созданные или импортированные здесь, хранятся в хранилище в зашифрованном виде и синхронизируются с другими вашими устройствами.

# The vault cannot be read: {p}
t650c9448 = Не удалось прочитать хранилище: { $p }

# In the vault
ta13ebcfd = В хранилище

# synced · used only by shellwing
t0714e99d = синхронизируются · используются только shellwing

# None yet: generate one, or copy one of your key files here.
t95a0c0ba = Пока нет: создайте ключ или скопируйте сюда один из своих файлов ключей.

# In ~/.ssh
t6420c141 = В ~/.ssh

# key files on this computer, shared with ssh and git
t77dbc96f = файлы ключей на этом компьютере, общие с ssh и git

# No key files.
t4c7991a8 = Нет файлов ключей.

# In ssh-agent
t98288f7c = В ssh-agent

# offered first when connecting
tc83ab408 = предлагаются первыми при подключении

# Hosts set to Automatic try the agent, then ~/.ssh, then the vault, then ask for a password.
t0d28103e = Хосты с режимом «Автоматически» пробуют агент, затем ~/.ssh, затем хранилище, затем запрашивают пароль.

# Find a host, or type one to find hashed lines
te7877ac6 = Найдите хост или введите его, чтобы найти хешированные строки

# Cannot read known_hosts: {e}
t57b65f0a = Не удалось прочитать known_hosts: { $e }

# Removed line {line}: the next connection to it asks about its key. The file as it was is known_hosts.old.
tcea0bcc6 = Строка { $line } удалена: при следующем подключении будет запрошено подтверждение ключа. Прежний файл сохранён как known_hosts.old.

# No hosts yet: each one you trust is added here.
t72b46d71 = Хостов пока нет: сюда добавляется каждый хост, которому вы доверяете.

# None matches.
tc9b5b29c = Совпадений нет.

# a hashed name
t87a3980c = хешированное имя

# {typed} (hashed)
t63339ce3 = { $typed } (хешировано)

# {names} and {hashed} hashed
ta6fa2480 = { $names } и хешированных: { $hashed }

# revoked
tb4e706f5 = отозван

# certificate authority
t5299ff65 = центр сертификации

# {fingerprint} · line {line}
t25339948 = { $fingerprint } · строка { $line }

# Known hosts
tc951355f = Известные хосты

# Open known_hosts
t61ed7186 = Открыть known_hosts

# The servers you trust, and their keys, from {path}: the same file ssh reads. A server showing another key is refused, and its pane says what changed. Removing one makes the next connection ask about it again.
tfb280692 = Серверы, которым вы доверяете, и их ключи из { $path } — того же файла, что читает ssh. Сервер с другим ключом отклоняется, а его панель показывает, что изменилось. После удаления сервера следующее подключение снова спросит о нём.

# {n} key | {n} keys
tc219ff12 =
    { $n ->
        [one] { $n } ключ
        [few] { $n } ключа
        [many] { $n } ключей
       *[other] { $n } ключа
    }

# Snippet library
t1212f75d = Библиотека сниппетов

# Its tool (PostgreSQL)
tff6e50ee = Инструмент (PostgreSQL)

# Its task (Backup)
t301e1817 = Задача (Резервное копирование)

# Both (PostgreSQL · Backup)
t116d70a6 = Оба (PostgreSQL · Резервное копирование)

# Find a command: a tool, a task, a word…
tc13a8368 = Найдите команду: инструмент, задачу, слово…

# The vault is locked: unlock it in the main window.
te327c98e = Хранилище заблокировано: разблокируйте его в главном окне.

# {n} snippet added: run it from the palette. | {n} snippets added: run them from the palette.
t10cc86d5 =
    { $n ->
        [one] Добавлен { $n } сниппет — запускайте из палитры.
        [few] Добавлено { $n } сниппета — запускайте из палитры.
        [many] Добавлено { $n } сниппетов — запускайте из палитры.
       *[other] Добавлено { $n } сниппета — запускайте из палитры.
    }

# Every task
t27417099 = Все задачи

# Not added yet
t18e34a9e = Ещё не добавленные

# Every tool
t72ff8f76 = Все инструменты

# Added
tb35c3185 = Добавленные

# Nothing here: try other words, or every task.
ta46c06a7 = Ничего не найдено: попробуйте другие слова или все задачи.

# Pick the {n} not added yet | Pick all {n} not added yet
tb7c21d1f =
    { $n ->
        [one] Выбрать все ещё не добавленные: { $n }
        [few] Выбрать все ещё не добавленные: { $n }
        [many] Выбрать все ещё не добавленные: { $n }
       *[other] Выбрать все ещё не добавленные: { $n }
    }

# Pick the {n} shown | Pick all {n} shown
tbaef77d7 =
    { $n ->
        [one] Выбрать все показанные: { $n }
        [few] Выбрать все показанные: { $n }
        [many] Выбрать все показанные: { $n }
       *[other] Выбрать все показанные: { $n }
    }

# Makes changes
te471188d = Вносит изменения

# Added ✓
t27d1ed36 = Добавлено ✓

# Added ×{n}
t9e411fdf = Добавлено ×{ $n }

# Click a command to see it, and adjust it before adding. Tick those to add.
t72e679a1 = Нажмите на команду, чтобы посмотреть её и настроить перед добавлением. Отметьте те, что нужно добавить.

# Docs ↗
tffd1857b = Документация ↗

# Options
t353e0d45 = Параметры

# Run with sudo
tf1d67ebb = Запускать через sudo

# it needs root
t992a8383 = нужен root

# Runs
t9a5f395b = Где выполняется

# On the host
t1842b6cb = На хосте

# In a Docker container: asks which
te04a8531 = В контейнере Docker: спросит, в каком

# The files it reads or writes are the container's.
t33082a7c = Файлы, которые она читает или пишет, — это файлы контейнера.

# None: it asks, or goes without
tfc99399b = Нет: программа спросит пароль или обойдётся без него

# It reads {var}: give it an environment that has it.
t1a1c7252 = Читает { $var }: выберите окружение, в котором есть { $var }.

# has {var}
t4d81af7a = есть { $var }

# None yet: add one in Settings › Environments.
t769ef9f6 = Пока нет: добавьте в Настройки › Окружения.

# Asked when it runs: {names}. Once added, it is yours: edit it in its window.
tfc64bf52 = Спрашивается при запуске: { $names }. После добавления он ваш: меняйте его в окне сниппета.

# It makes changes: added, it is typed and waits for you to press Enter.
t4d1e2e14 = Вносит изменения: после добавления команда только вводится и ждёт, пока вы нажмёте Enter.

# In your snippets once. | In your snippets {n} times.
t028f555a =
    { $n ->
        [one] { $n } раз в ваших сниппетах.
        [few] { $n } раза в ваших сниппетах.
        [many] { $n } раз в ваших сниппетах.
       *[other] { $n } раза в ваших сниппетах.
    }

# {n} picked | {n} picked
tf375b5ad =
    { $n ->
        [one] Выбрано: { $n }
        [few] Выбрано: { $n }
        [many] Выбрано: { $n }
       *[other] Выбрано: { $n }
    }

# Tick the commands to add; each becomes a snippet of your own.
t71ce4a51 = Отметьте команды для добавления: каждая станет вашим сниппетом.

# Add {n} to my snippets | Add {n} to my snippets
t9489b24d =
    { $n ->
        [one] Добавить { $n } в мои сниппеты
        [few] Добавить { $n } в мои сниппеты
        [many] Добавить { $n } в мои сниппеты
       *[other] Добавить { $n } в мои сниппеты
    }

# Add to my snippets
tacccc61d = Добавить в мои сниппеты

# File under
t7be2ad59 = Категория

# No config directory to save to.
ta5f37ee4 = Нет каталога конфигурации для сохранения.

# Theme `{want}` not found; using the default.
t1cda442a = Тема `{ $want }` не найдена; используется тема по умолчанию.

# {host} sets its own theme in hosts.toml; change it there.
tec1b7d01 = { $host } задаёт свою тему в hosts.toml; измените её там.

# Theme `{id}` not found.
tbae3cb18 = Тема `{ $id }` не найдена.

# Blue and slate
t35054fdd = Синий и сланцевый

# Purple and pink
t6bae17ce = Фиолетовый и розовый

# Green and teal
tfc91f0a1 = Зелёный и бирюзовый

# Warm
t04a11b58 = Тёплые

# Gradient
t993c73c5 = Градиент

# Gradient, light
td685ec1b = Градиент, светлые

# Light, cool
tf5e42e16 = Светлые, холодные

# Light, warm
tdd571ace = Светлые, тёплые

# Your themes
tb2e83d5c = Ваши темы

# About shellwing
t884dc61f = О программе shellwing

# Settings…
t64d0d0b4 = Настройки…

# Services
t63b30055 = Службы

# Hide shellwing
t0b646e04 = Скрыть shellwing

# Hide Others
tb1ea29d0 = Скрыть остальные

# Show All
ta23c130f = Показать все

# Edit
tc2c76cb1 = Изменить

# Cut
t58e25863 = Вырезать

# Select All
tcd7e3b12 = Выбрать все

# Window
te78631fd = Окно

# Minimize
tf0ffec5d = Свернуть

# Zoom
t62399752 = Изменить масштаб

# Help
tb89df01a = Справка

# shellwing Website
t2900a847 = Сайт shellwing

# Image from {host}
t4b45629c = Изображение с { $host }

# Loading the image…
t457184d7 = Загрузка изображения…

# Image not synced yet
tf2f8e6ad = Изображение ещё не синхронизировано

# The image cannot be shown
teac0ac18 = Не удаётся показать изображение

# The pasted image
t10124f90 = Вставленное изображение

# {name} is too large to be an image here.
t6bd6209b = { $name } слишком велико для изображения здесь.

# {name} cannot be read: {e}
teff3eb8d = Не удаётся прочитать { $name }: { $e }

# {name} is not an image that can be read.
t53d0e31f = { $name } — не изображение, которое можно прочитать.

# {name} is too large an image ({width} × {height}).
tad4a609d = { $name } — слишком большое изображение ({ $width } × { $height }).

# {host} is on a private network: its image was not downloaded.
tf2d8cf64 = { $host } находится в частной сети: его изображение не загружено.

# {name} could not be downloaded: {e}
t66ad539b = Не удалось загрузить { $name }: { $e }

# New note
t788c7123 = Новая заметка

# Title
t24d471a9 = Заголовок

# No category
t44662d06 = Без категории

# Write here; Markdown shows as you type.
t117b6c23 = Пишите здесь; Markdown виден по мере ввода.

# Copy Image
tf77eb889 = Копировать изображение

# Save Image As…
t4504c6b5 = Сохранить изображение как…

# It is not in the vault any more.
td11af590 = Его больше нет в хранилище.

# Images show in Markdown notes; this note is plain text.
tb31ba949 = Изображения показываются в заметках Markdown; эта заметка — обычный текст.

# Images go in while the note is edited.
t6f2c9191 = Изображения добавляются, пока заметка редактируется.

# shellwing downloads them from {hosts}, which learn your address. They are then kept in the vault, encrypted, and the links in the note are replaced.
t4f35c5e2 = shellwing загружает их с { $hosts }, и эти серверы узнают ваш адрес. Затем изображения хранятся в хранилище в зашифрованном виде, а ссылки в заметке заменяются.

# Some come over plain http: they could be altered on the way.
tfe0055bd = Некоторые приходят по обычному http: их могли изменить по пути.

# Download the note's image from the web? | Download the note's {n} images from the web?
t81c8cf06 =
    { $n ->
        [one] Загрузить из интернета { $n } изображение заметки?
        [few] Загрузить из интернета { $n } изображения заметки?
        [many] Загрузить из интернета { $n } изображений заметки?
       *[other] Загрузить из интернета { $n } изображения заметки?
    }

# Export
te86349d3 = Экспортировать

# Export the note?
t3fc8daf1 = Экспортировать заметку?

# The note and its images are written as files, not encrypted: anyone who can read the folder can read them.
t599b6331 = Заметка и её изображения записываются файлами без шифрования: их прочтёт любой, кто может читать папку.

# Exported without an image not synced yet. | Exported without {n} images not synced yet.
t9b7fcb65 =
    { $n ->
        [one] Экспортировано без { $n } ещё не синхронизированного изображения.
        [few] Экспортировано без { $n } ещё не синхронизированных изображений.
        [many] Экспортировано без { $n } ещё не синхронизированных изображений.
       *[other] Экспортировано без { $n } ещё не синхронизированного изображения.
    }

# Not exported: {e}
t9d93dffa = Не экспортировано: { $e }

# Insert
t0f317948 = Вставить

# this note
t4545c373 = эту заметку

# It goes from the vault, and from your other devices once they sync.
t3c6666da = Он будет удалён из хранилища и с других ваших устройств после синхронизации.

# The vault's passphrase
tb66334ea = Парольная фраза хранилища

# Wrong passphrase.
t2ebec270 = Неверная парольная фраза.

# For a host ▾
tfa622581 = Для хоста ▾

# No hosts yet.
t71734b03 = Хостов пока нет.

# Saving…
tbd79b37d = Сохранение…

# Saved
t8a6979e4 = Сохранено

# Plain text
tb7fc0ade = Обычный текст

# Preview
tfdda4cf7 = Предпросмотр

# Sensitive
tf603feef = Конфиденциально

# Show to AI
t2c763301 = Показывать AI

# Download Image | Download {n} Images
t2594894c =
    { $n ->
        [one] Загрузить { $n } изображение
        [few] Загрузить { $n } изображения
        [many] Загрузить { $n } изображений
       *[other] Загрузить { $n } изображения
    }

# Export…
tc8865b2d = Экспортировать…

# Sensitive: its text shows once it is you.
tb81fab1b = Конфиденциально: текст покажется, когда вы подтвердите, что это вы.

# Show the text
t0ff690fe = Показать текст

# Confirm it is you in the system's prompt…
t3ab56316 = Подтвердите, что это вы, в окне системы…

# No passphrase guards the vault, so anyone at this device can show it.
t41e36c52 = Хранилище не защищено парольной фразой, поэтому показать его может любой, кто сидит за этим устройством.

# Insert into {pane}
t3d5eaffc = Вставить в { $pane }

# No shell to insert into
t825e7370 = Нет оболочки для вставки

# Insert Image…
t012e861b = Вставить изображение…

# Copy as Markdown
t944799cd = Копировать как Markdown

# Turn into
t10726570 = Превратить в

# Text
t3e142d5e = Текст

# Heading 1
ta590c41a = Заголовок 1

# Heading 2
ta490c287 = Заголовок 2

# Heading 3
ta390c0f4 = Заголовок 3

# Bulleted list
t1721be78 = Маркированный список

# Numbered list
t910847bb = Нумерованный список

# To-do
t082e6fd6 = Задача

# Quote
t5abe5677 = Цитата

# Callout
t10591ec3 = Выноска

# Code block
t3026e515 = Блок кода

# Insert row above
t2f1931cd = Вставить строку выше

# Insert row below
t870e8f41 = Вставить строку ниже

# Duplicate row
te898fcce = Дублировать строку

# Insert column left
tb49d3fc3 = Вставить столбец слева

# Insert column right
t60f12dcc = Вставить столбец справа

# Align left
tbdd22217 = По левому краю

# Align center
t76127b0f = По центру

# Align right
t1a76ce88 = По правому краю

# Grid style
t531d1674 = Сетка

# Striped style
t10b52f0d = Полосы

# Header style
te7eb6c45 = С заголовком

# Minimal style
t70f1e7d5 = Минимальный

# Delete row
t33de1b52 = Удалить строку

# Delete column
tea682d34 = Удалить столбец

# Delete table
t29ccb392 = Удалить таблицу

# Untitled note
t4ce277c4 = Заметка без названия

# Recent
t50e888fe = Недавние

# Snippets
t648fcbf7 = Сниппеты

# Environments
t273b1ccb = Окружения

# Config files
t16261310 = Файлы конфигурации

# Notes
t0ff01b6a = Заметки

# Actions
te65fb504 = Действия

# Find a host, or type user@host
t18f005c7 = Найдите хост или введите user@host

# Find a saved password or passphrase
t8452d3bc = Найдите сохранённый пароль или парольную фразу

# Find a theme
ta5e61028 = Найдите тему

# Connect
tdb89a899 = Подключиться

# Connect to {typed}
t51c5c888 = Подключиться к { $typed }

# a new address; a Host block in ~/.ssh/config applies
t69b58e6c = новый адрес; применяется блок Host из ~/.ssh/config

# {n} more in the snippet library… | {n} more in the snippet library…
t51d15edf =
    { $n ->
        [one] ещё { $n } в библиотеке сниппетов…
        [few] ещё { $n } в библиотеке сниппетов…
        [many] ещё { $n } в библиотеке сниппетов…
       *[other] ещё { $n } в библиотеке сниппетов…
    }

# Enter again to forget
t850e9777 = Enter ещё раз, чтобы забыть

# Nothing matches.
tf8e003c3 = Совпадений нет.

# ↑↓ move   Tab next group   Enter go to   {new_tab} new tab   Esc close   type > for actions only
tb494b680 = ↑↓ выбор   Tab следующая группа   Enter перейти   { $new_tab } новая вкладка   Esc закрыть   > только действия

# ↑↓ preview   Enter keep   Esc go back
t60259b3c = ↑↓ просмотр   Enter оставить   Esc назад

# ↑↓ move   Enter twice forget   Esc close   secrets are never shown
tbc202ae0 = ↑↓ выбор   Enter дважды — забыть   Esc закрыть   секреты не показываются

# Enter copies   Esc close
t39061ccf = Enter копирует   Esc закрыть

# Enter answers   Esc cancels
tbfdc091c = Enter отвечает   Esc отменяет

# ↑↓ move   Enter choose   Esc cancel
te39c67c2 = ↑↓ выбор   Enter выбрать   Esc отмена

# Find hosts
t1f19b271 = Найдите хосты

# sudo password
t6f1147fd = Пароль sudo

# Run on hosts
t20ee87e4 = Выполнить на хостах

# Choose at least one host.
t98a361a0 = Выберите хотя бы один хост.

# Type a command or a script first.
tc08b2b46 = Сначала введите команду или скрипт.

# The script is larger than {kb} KB.
t3c583c57 = Скрипт больше { $kb } KB.

# none chosen
t23b63bc7 = ничего не выбрано

# {picked} of {all}
tb6c0f13d = { $picked } из { $all }

# No hosts yet: add one in the host list.
tb1cb1380 = Хостов пока нет: добавьте хост в списке хостов.

# chosen
t88efc3c3 = выбран

# from #!
te59619bf = из #!

# default
t933b5bde = по умолчанию

# Command or script
t9263b49e = Команда или скрипт

# Open file…
teb1476db = Открыть файл…

# From a snippet…
t5b2e9f81 = Из сниппета…

# From the first line
t4eea1d86 = По первой строке

# No snippets yet.
ta1f34f58 = Сниппетов пока нет.

# At most
tc4220f87 = Не более

# at once
t73078e59 = одновременно

# Give up after
t72dfc173 = Прервать через

# seconds
t66b6cdea = секунд

# One host first, the rest when you say
t2dc320ca = Сначала один хост, остальные — по вашей команде

# Cmd+Enter runs
tc5c50a00 = Cmd+Enter — выполнить

# Ctrl+Enter runs
t1e0dc7f1 = Ctrl+Enter — выполнить

# Run
t8d57e66a = Выполнить

# Run on {n} host | Run on {n} hosts
t9f3562b2 =
    { $n ->
        [one] Выполнить на { $n } хосте
        [few] Выполнить на { $n } хостах
        [many] Выполнить на { $n } хостах
       *[other] Выполнить на { $n } хоста
    }

# Run it on {first} first, then the other {n}?
tdeeed76d = Выполнить сначала на { $first }, затем на остальных ({ $n })?

# Run it on {n} host? | Run it on {n} hosts?
t15434ee6 =
    { $n ->
        [one] Выполнить на { $n } хосте?
        [few] Выполнить на { $n } хостах?
        [many] Выполнить на { $n } хостах?
       *[other] Выполнить на { $n } хоста?
    }

# {interpreter}, {n} line | {interpreter}, {n} lines
t8077e5da =
    { $n ->
        [one] { $interpreter }, { $n } строка
        [few] { $interpreter }, { $n } строки
        [many] { $interpreter }, { $n } строк
       *[other] { $interpreter }, { $n } строки
    }

# signing in to {n} of {all}…
t6d7d8e5a = вход на { $n } из { $all }…

# {n} of {all} signed in
t11ab0d58 = вход выполнен на { $n } из { $all }

# at most {n} at once
td03e9105 = не более { $n } одновременно

# Signing in: asked now, once
t41418846 = Вход: спрашивается сейчас, один раз

# {target}'s password, again: that one was refused
t39e81801 = Пароль { $target } ещё раз: тот был отклонён

# {target}'s password
t8989af6d = Пароль { $target }

# The passphrase of {key}
tb9a076ee = Парольная фраза { $key }

# A host key never seen before: {algorithm} {fingerprint}
t064ebede = Ранее не встречавшийся ключ хоста: { $algorithm } { $fingerprint }

# Leave it out
taaff8ec9 = Пропустить

# Trust it
tf80adc72 = Доверять

# OK
t85e4b82f = OK

# {host} is left out: {why}
ta0fb8060 = { $host } пропущен: { $why }

# sudo password, for every host
tf9f4ad8f = Пароль sudo для всех хостов

# The same on every host
t09beea56 = Один и тот же на всех хостах

# The script uses sudo: the password goes to each host with it, for sudo there to read, never on a command line, in a file or in what is shown. It is forgotten once the run starts.
t893beb5f = Скрипт использует sudo: пароль передаётся каждому хосту вместе с ним, чтобы его прочитал sudo на хосте, и никогда не попадает в командную строку, в файл или в то, что показывается. Он забывается, как только запуск начнётся.

# Run on {host}
t53629f2b = Выполнить на { $host }

# started {when}
t0addf546 = начато в { $when }

# ran at {when}
tc1949fbd = выполнено в { $when }

# Again on the {n} that failed | Again on the {n} that failed
t40c7552d =
    { $n ->
        [one] Снова на { $n } хосте с ошибкой
        [few] Снова на { $n } хостах с ошибкой
        [many] Снова на { $n } хостах с ошибкой
       *[other] Снова на { $n } хоста с ошибкой
    }

# Run again
t7e879b86 = Выполнить снова

# {n} ok
t230daddb = { $n } успешно

# {n} failed
t747c50a8 = { $n } с ошибкой

# {n} to go
t9b6bf176 = { $n } осталось

# {n} stopped
td3275eca = { $n } остановлено

# By output
t58a5f0b1 = По выводу

# By host
ta32dd06e = По хостам

# The first host is done. The other {n} wait for you.
tdc76953e = Первый хост готов. Остальные ({ $n }) ждут вас.

# Run on the other {n} | Run on the other {n}
t4cc1f343 =
    { $n ->
        [one] Выполнить на остальных ({ $n })
        [few] Выполнить на остальных ({ $n })
        [many] Выполнить на остальных ({ $n })
       *[other] Выполнить на остальных ({ $n })
    }

# Still going
t1099eee7 = Ещё выполняется

# Stopped before they ended
t0c0b45b9 = Остановлены до завершения

# It printed more than {mb} MB: the rest is not kept.
t3b5e54ea = Выведено больше { $mb } MB: остальное не сохраняется.

# Open a tab
t85019429 = Открыть вкладку

# Given up on after {s} seconds.
tf245d128 = Прервано через { $s } с.

# sudo did not take the password
tb2c3fb01 = sudo не принял пароль

# sudo asked for a password
t31a388e9 = sudo запросил пароль

# did not connect
t7efff279 = не подключено

# given up on
t4eec5298 = прервано

# signing in
t727e0a33 = вход

# asks something
tf96d1b57 = что-то спрашивает

# signed in
t1a42c214 = вход выполнен

# left out
t73aeedd4 = пропущено

# waiting
teeda06a8 = ожидание

# sudo refused
tdd8b1f54 = sudo отказал

# sudo takes no askpass
teac38fc7 = sudo не принимает askpass

# An old sudo-rs: the password cannot reach it. The host's classic sudo takes it.
tb15d7c10 = Старый sudo-rs: пароль не может до него дойти. Классический sudo хоста его принимает.

# What each host says shows here, grouped by output.
taede9a2c = Здесь появится то, что выведет каждый хост, с группировкой по выводу.

# It runs as ssh host 'command' would, with no terminal, read whole before it starts, so nothing in it reads the rest of it. sudo's password is asked once, before it runs; anything else that asks (a y/n) gets no answer.
t82319ee2 = Выполняется так же, как ssh host 'command': без терминала и целиком считывается до запуска, поэтому ничто в нём не читает его остаток. Пароль sudo запрашивается один раз, до запуска; всё остальное, что спрашивает (y/n), ответа не получит.

# About
t58e096de = О программе

# © {year} HivePaaS. The shellwing name and logo are trademarks of HivePaaS.
ta956e96f = © { $year } HivePaaS. Название и логотип shellwing — товарные знаки HivePaaS.

# A native SSH client for Linux, macOS and Windows.
t182e3bec = Нативный SSH-клиент для Linux, macOS и Windows.

# Version {version} · {os} {arch}
t6bead5ae = Версия { $version } · { $os } { $arch }

# Copy version info
t3d37483c = Скопировать сведения о версии

# Copied: {info}
t183c7f9f = Скопировано: { $info }

# Updates
t483075a5 = Обновления

# The App Store keeps shellwing up to date.
tdd0bcfd9 = App Store поддерживает shellwing в актуальном состоянии.

# Rate shellwing
t6ed327fe = Оценить shellwing

# This build has no release keys, so it cannot tell of updates.
t378182cb = В этой сборке нет ключей выпуска, поэтому она не может сообщать об обновлениях.

# shellwing {version} is ready
t3f4cfe3f = shellwing { $version } готов

# It is installed when you quit, or now with Restart.
t6fecac86 = Он установится при выходе или сейчас — кнопкой «Перезапустить».

# Restart now
t54001a7c = Перезапустить сейчас

# shellwing {version}
tfc977e10 = shellwing { $version }

# Looking for a newer version…
tf1905fe9 = Поиск новой версии…

# shellwing {version} is out
t5b33836c = Вышел shellwing { $version }

# Run these in a terminal. They check the download against the signed list of releases, and sudo asks for your password.
t98b9753c = Выполните эти команды в терминале. Они сверяют загруженный файл с подписанным списком выпусков, а sudo запросит ваш пароль.

# Copied.
t53842cb1 = Скопировано.

# Open in a local terminal
t556d080c = Открыть в локальном терминале

# Skip this version
t2c33d756 = Пропустить эту версию

# How to update
t3603428f = Как обновить

# Download and install
t1a99173f = Скачать и установить

# {by} updates it: {command}
tdf2cab9c = Обновляется через { $by }: { $command }

# {by} updates it.
t84b27295 = Обновляется через { $by }.

# It is downloaded and checked, then installed when you quit.
tb46c0678 = Он скачивается и проверяется, а устанавливается при выходе.

# Download the package for your system, and install it with {tool}.
tb4036d6e = Скачайте пакет для своей системы и установите его с помощью { $tool }.

# Download it, and install it in place of this one.
t39312eae = Скачайте её и установите вместо текущей.

# The download failed: {why}
t5e96c075 = Не удалось скачать: { $why }

# The last look failed: {why}
td122a092 = Последняя проверка не удалась: { $why }

# Up to date (looked {when}).
t4665ef60 = Обновлений нет (проверено { $when }).

# Not looked yet.
t5a3ba058 = Ещё не проверялось.

# This is a beta: you are told of newer betas, and of the release that follows them.
t1d6a96bc = Это бета-версия: вы узнаете о новых бета-версиях и о стабильной версии, которая за ними последует.

# This is a release: you are told of newer releases, not of betas.
t9d2d8250 = Это стабильная версия: вы узнаете о новых стабильных версиях, но не о бета-версиях.

# Check now
t4f0e0677 = Проверить сейчас

# Look for updates once a day
tcc27ace1 = Проверять обновления раз в день

# It reads the list of releases from GitHub, and believes it only when its signatures verify. Nothing is downloaded or installed without you.
t258cdfd9 = Список выпусков читается с GitHub и принимается, только если его подписи верны. Без вас ничего не скачивается и не устанавливается.

# Visit shellwing.app
t1d2ed540 = Перейти на shellwing.app

# Report a problem
t7b1728e7 = Сообщить о проблеме

# Release notes
tc52ab62f = Примечания к выпуску

# Open source
ta04619ce = Открытый исходный код

# shellwing is free and open source, under the GPL-3.0-or-later license. Read the code, build it yourself, report a problem or send a fix.
tcde8081b = shellwing — свободная программа с открытым исходным кодом под лицензией GPL-3.0-or-later. Читайте код, собирайте его сами, сообщайте о проблемах или присылайте исправления.

# A native HTTP(S) debugging proxy that keeps up with big sessions.
t86e5ad3e = Нативный отладочный HTTP(S)-прокси, который справляется с большими сессиями.

# See, pause and change every request your apps make: mobile and desktop apps, servers and AI agents.
tb382bdc2 = Смотрите, приостанавливайте и меняйте каждый запрос ваших приложений: мобильных и настольных, серверов и ИИ-агентов.

# Visit tracewing.app
t4668641f = Перейти на tracewing.app

# A file archiver that puts every core to work and opens archives safely.
t5d2a9fa0 = Архиватор, который задействует все ядра и безопасно открывает архивы.

# ZIP, 7z, RAR, tar and more, on macOS, Windows and Linux.
tc05c7ec9 = ZIP, 7z, RAR, tar и другие форматы, на macOS, Windows и Linux.

# Visit packwing.app
t11cbc28f = Перейти на packwing.app

# From the same author
te0bcddcb = От того же автора

# Open source · Apache-2.0
tf33a768c = Открытый код · Apache-2.0

# A self-hosted platform for your apps, built on Docker Swarm
t92f3d8ce = Self-hosted платформа для ваших приложений на базе Docker Swarm

# On your servers
te5da903f = На ваших серверах

# Deploy from Git or a Docker image, with domains and automatic TLS, logs, metrics and scaling across a cluster.
t1671a837 = Развёртывание из Git или Docker-образа, с доменами и автоматическим TLS, логами, метриками и масштабированием по кластеру.

# On your own computer
t75086b1c = На вашем компьютере

# Install it on your own computer in place of Docker Desktop or Portainer, and still get full app management on top.
te7416212 = Установите его на свой компьютер вместо Docker Desktop или Portainer и получите вдобавок полноценное управление приложениями.

# 300+ one-click apps
t6a770b0a = 300+ приложений в один клик

# Deploy on push
tb0bfc3e9 = Деплой при каждом push

# Pull request previews
t4e4180fc = Превью для pull request

# Automatic TLS
t9e9776ed = Автоматический TLS

# Live logs and metrics
tebe3a172 = Логи и метрики в реальном времени

# Functions
t69d796ee = Функции

# Visit hivepaas.com
t0632975a = Перейти на hivepaas.com

# You might also like HivePaaS, from the same author: an open-source, self-hosted alternative to Heroku, Render and Coolify.
t1f5d9e97 = Возможно, вам будет интересен HivePaaS от того же автора: self-hosted альтернатива Heroku, Render и Coolify с открытым исходным кодом.

# Press a digit from 1 to 9 with the keys to hold, such as {example}: the digit picks the tab.
t78f1fce3 = Нажмите цифру от 1 до 9 вместе с удерживаемыми клавишами, например { $example }: цифра выбирает вкладку.

# Reset
t0ac8a560 = Сбросить

# Every shortcut back to its own keys?
t0990da9d = Вернуть всем сочетаниям клавиш значения по умолчанию?

# Reset all
t3c3d9373 = Сбросить все

# Keyboard
t27d1a714 = Клавиатура

# Window shortcuts never reach the remote host. Click a key to change it and press the new one (Esc stops); + gives a shortcut one more key, × takes one away. They are kept in config.toml, under [shortcuts].
t1bbd6fbd = Сочетания клавиш окна никогда не доходят до удалённого хоста. Щёлкните по клавише, чтобы изменить её, и нажмите новую (Esc — отмена); + добавляет сочетанию ещё одну клавишу, × убирает одну. Они хранятся в config.toml, в разделе [shortcuts].

# In a pane, cannot be changed
t8cb028d3 = В панели, нельзя изменить

# Use it anyway
t52386b1a = Всё равно использовать

# Swap
te519d36e = Поменять

# {key} is {what}'s. Swap: {what} gets {old}.
t6f1711d7 = { $key } уже используется в «{ $what }». Поменять: «{ $what }» получит { $old }.

# Move it here
t8c848ead = Перенести сюда

# {key} is {what}'s. Move it here: {what} loses it.
t010b909d = { $key } уже используется в «{ $what }». Перенести сюда: «{ $what }» останется без { $key }.

# Programs in the terminal use {key} (as Ctrl+R searches the shell's history, Alt+B goes back a word): taken here, they never get it.
t13aa6dfa = Программы в терминале используют { $key } (Ctrl+R ищет в истории оболочки, Alt+B переходит на слово назад): если назначить здесь, { $key } до них больше не дойдёт.

# Press keys…
t2b545ab4 = Нажмите клавиши…

# License
t38e70ee4 = Лицензия

# Plus, monthly, from the App Store
tbaef90af = Plus, на месяц, из App Store

# Plus, yearly, from the App Store
t0c9b32d6 = Plus, на год, из App Store

# Renews {day}
t83e9c94f = Продлится { $day }

# Ends {day}
t34a7f3d3 = Закончится { $day }

# Current
tb3d0c37a = Действует

# Your subscription
t28aa1e33 = Ваша подписка

# Manage Subscription
t11820d57 = Управлять подпиской

# Your other devices
t347df3d7 = Другие ваши устройства

# Link the subscription to an account on the portal, in your browser: its key then works in shellwing on your other devices, and renews with the subscription. Only the App Store's record of the subscription is sent.
tde84d8f9 = Свяжите подписку с аккаунтом на портале в браузере: её ключ будет работать в shellwing на других ваших устройствах и продлеваться вместе с подпиской. Отправляется только запись App Store о подписке.

# Use Plus on your other devices
tecf0e2cd = Plus на других устройствах

# Not linked: {why}
taa104503 = Не связано: { $why }

# {yearly} a year, or {monthly} a month
t4341aaa0 = { $yearly } в год или { $monthly } в месяц

# Not sold in your country's App Store
t589a9b3c = Не продаётся в App Store вашей страны

# Subscribe for a year
tbd520104 = Подписаться на год

# Subscribe for a month
tf3cf4d6d = Подписаться на месяц

# Waiting for approval: Plus is yours once it is given.
t1916aaf7 = Ждёт одобрения: Plus станет вашим, как только его одобрят.

# The App Store found no subscription of yours to restore.
ta4460358 = App Store не нашёл ваших подписок для восстановления.

# The App Store said: {why}
t63db2287 = App Store ответил: { $why }

# Plans
t88c56053 = Тарифы

# Coming soon
t91ee7fb9 = Скоро

# Restore Purchases
t8ade61c5 = Восстановить покупки

# Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your iPhone counts here too.
t92e6e85d = Оплачивается через ваш аккаунт Apple и продлевается, пока вы не отмените её в App Store. Plus, купленный на iPhone, действует и здесь.

# shellwing {plan}, a trial
tba91ceb2 = shellwing { $plan }, пробный период

# shellwing {plan}
t1473b1a3 = shellwing { $plan }

# Your key
tef1ffe45 = Ваш ключ

# Issued to
t44ef5cad = Владелец

# Valid
td2661011 = Срок действия

# Seats
t8f706321 = Места

# Manage subscription
ta4d53e37 = Управлять подпиской

# Asking for a newer key…
t4f3129ec = Запрашиваем более новый ключ…

# The last refresh failed: {why}
t983c8222 = Последнее обновление не удалось: { $why }

# Ask for a newer key once a day
te0f1a844 = Запрашивать более новый ключ раз в день

# It sends the key alone to the portal it came from, so that a renewal, a change of plan or a cancel reaches this device within a day. Off, the key lasts to its end.
tea0c1e7d = Отправляет только ключ на портал, откуда он получен, чтобы продление, смена тарифа или отмена доходили до этого устройства в течение дня. Если выключено, ключ действует до конца своего срока.

# $1.99 a month, or $19.99 a year
t2b071dec = $1.99 в месяц или $19.99 в год

# Or try it free for 14 days, once, from the same page.
tc858f7b6 = Или попробуйте бесплатно 14 дней, один раз, на той же странице.

# Enter a key
tcff591bd = Ввести ключ

# The key was emailed to you, and is on your account's page. Paste it whole: line breaks do not matter. It stays on this device: each of yours takes it once.
td0b781e2 = Ключ пришёл вам по электронной почте, и он есть на странице вашей учётной записи. Вставьте его целиком: переносы строк не важны. Он остаётся на этом устройстве: каждое ваше устройство получает его один раз.

# Activate
t3b8f0190 = Активировать

# Open the vault to keep a key on this device.
t72582353 = Откройте хранилище, чтобы сохранить ключ на этом устройстве.

# Paste your license key first.
t3a7a91f5 = Сначала вставьте лицензионный ключ.

# General
t5561fd0b = Общие

# Appearance
t31018b9f = Внешний вид

# SSH and security
t699a801a = SSH и безопасность

# Vault
td432914f = Хранилище

# AI
t23d5135f = AI

# Off Apple devices, iCloud asks more: you sign in to your Apple ID in the browser, with its password and code, and again whenever Apple ends the sign-in. It syncs slower than on a Mac or iPhone, and a first sync of a big vault takes minutes.
t607f81d5 = Вне устройств Apple iCloud требует больше: вы входите в Apple ID в браузере, с паролем и кодом, и снова каждый раз, когда Apple завершает вход. Синхронизация медленнее, чем на Mac или iPhone, а первая синхронизация большого хранилища занимает минуты.

# Its password (an app password, where it has them)
t22e462e2 = Его пароль (пароль приложения, если они есть)

# none: the top of the bucket
t863402f7 = нет: корень бакета

# Its secret
t5709e2db = Его секрет

# https://github.com/you/vault.git, or git@github.com:you/vault.git
t367f2cde = https://github.com/you/vault.git или git@github.com:you/vault.git

# its default
t7a9ad2ec = по умолчанию

# one that may push there
t4399d721 = такой, которому разрешён push туда

# none: git signs in as it does for you
ta76cffea = нет: git входит так же, как у вас

# any (Gitea: yours)
t97f35ca8 = любой (Gitea: ваш)

# The address the browser shows
te5cbb3fd = Адрес, который показывает браузер

# choose a folder
tcaf5dc69 = выберите папку

# Fill in the server's address.
tce72be65 = Укажите адрес сервера.

# The address starts with https://.
t2ed84724 = Адрес начинается с https://.

# Fill in the address, the user and the password.
t164fba4d = Укажите адрес, пользователя и пароль.

# Fill in the endpoint, the bucket, the access key and its secret.
t03a28947 = Укажите endpoint, бакет, ключ доступа и его секрет.

# The endpoint starts with https://.
t64b883b1 = Endpoint начинается с https://.

# Fill in the repository's address.
t5a34e5a8 = Укажите адрес репозитория.

# The git built into shellwing reaches a repository over HTTPS: its https:// address.
tc591a707 = Встроенный в shellwing git подключается к репозиторию по HTTPS: по его адресу https://.

# Fill in a token: the git built into shellwing signs in with one.
tbeeaf8d8 = Укажите токен: встроенный в shellwing git входит с ним.

# {shell} (yours)
tb016dc00 = { $shell } (ваша)

# e.g. code -n, or /path/to/editor --flag
t455dc834 = например, code -n или /path/to/editor --flag

# Paste your license key
t3c4da5cf = Вставьте лицензионный ключ

# Keep logs here
t18df5c77 = Хранить журналы здесь

# Cannot sign in: {e}
tf98212fb = Не удалось войти: { $e }

# That is another Apple ID than the one this vault syncs with: sign in with that one.
t313429f3 = Это другой Apple ID, а не тот, с которым синхронизируется это хранилище: войдите с ним.

# No iCloud sign-in in that: paste the whole address the browser shows after signing in.
tbe35dd99 = В этом нет входа в iCloud: вставьте весь адрес, который браузер показывает после входа.

# If the browser did not come back to shellwing after you signed in, copy the address it shows and paste it here.
t7822a154 = Если после входа браузер не вернулся в shellwing, скопируйте адрес, который он показывает, и вставьте его сюда.

# git {version} is installed: Connect again.
t92082827 = git { $version } установлен: подключитесь снова.

# When Apple's installer is done, Connect again.
t2a710b03 = Когда установщик Apple завершит работу, подключитесь снова.

# git was not installed: {e}
t7a63a93e = git не установлен: { $e }

# Default ({font})
ta4f51a30 = По умолчанию ({ $font })

# Default (the system's)
te8f5418b = По умолчанию (системный)

# Font
ta77a5eb0 = Шрифт

# App text
t3b9aa6d3 = Текст приложения

# Tabs, the host list, the palette, panels and this page.
t494aba4f = Вкладки, список хостов, палитра, панели и эта страница.

# Size
ta6478e7c = Размер

# Given
t6aa6fc16 = Доступ дан

# Not given
t36c438c3 = Доступа нет

# Forget
t6e3fab8c = Забыть

# Forgotten: shellwing asks for it again at its next start.
t1e7b87f0 = Забыто: shellwing снова спросит при следующем запуске.

# Give access…
t2944867e = Дать доступ…

# Folders
t542fed8a = Папки

# The App Store's shellwing reaches only the folders you give it, and keeps them from one start to the next.
t7b03139b = shellwing из App Store видит только те папки, которые вы ему дали, и помнит их между запусками.

# Downloads
t539307de = Загрузки

# The system's
t520575b7 = Системный

# Custom…
ta391dade = Другой…

# The file's path is added at the end. Enter saves.
tdd20b80e = Путь к файлу добавляется в конце. Enter сохраняет.

# As the system ({language})
t4956cc50 = Как в системе ({ $language })

# Language
t9a73db9b = Язык

# shellwing's own words: menus, Settings, questions and notices. What the terminal shows is the server's. This device's own: it does not sync.
t74b71048 = Собственные тексты shellwing: меню, Настройки, вопросы и уведомления. То, что показывает терминал, — от сервера. Только для этого устройства: не синхронизируется.

# Text editor for remote files
tdc31a941 = Текстовый редактор для удалённых файлов

# Edit in text editor, in the Files panel, opens a copy with it and writes the file back each time you save. The system's is the desktop's app for plain text.
t3110b5e8 = «Изменить в текстовом редакторе» в панели «Файлы» открывает в нём копию и записывает файл на сервер при каждом сохранении. Системный — приложение рабочего стола для простого текста.

# Open the last tabs at start
tf7087aa7 = Открывать последние вкладки при запуске

# When shellwing starts without a host, it opens the tabs and splits it had.
t2b27326b = Если shellwing запускается без хоста, он открывает прежние вкладки и разделения.

# Hosts from another app
tffafddac = Хосты из другого приложения

# PuTTY, KiTTY, MobaXterm, SecureCRT, Xshell, Tabby, ~/.ssh/config or a CSV file: their hosts, groups, jump hosts and forwards, shown first to choose from. Passwords are not imported.
tdd2c4842 = PuTTY, KiTTY, MobaXterm, SecureCRT, Xshell, Tabby, ~/.ssh/config или CSV-файл: их хосты, группы, промежуточные хосты и переадресации сначала показываются для выбора. Пароли не импортируются.

# Import…
tecc08160 = Импорт…

# These settings, for this device. Edits in the file apply at once.
ta0344de9 = Эти настройки, для этого устройства. Изменения в файле применяются сразу.

# Hosts and groups. Synced. No secrets.
t4f70346f = Хосты и группы. Синхронизируется. Без секретов.

# Your own themes.
t69ba4c4a = Ваши собственные темы.

# Passwords and passphrases, encrypted.
te7f92b47 = Пароли и парольные фразы в зашифрованном виде.

# System keychain
t6e83d178 = Системная связка ключей

# The vault's unlock key.
tdda85be9 = Ключ разблокировки хранилища.

# Where settings live
tf63ebef5 = Где хранятся настройки

# Open folder
t713a842f = Открыть папку

# System
t8f3184bc = Системный

# Dark
t45570065 = Тёмный

# Light
t8ad2f8cf = Светлый

# Block
tbd074002 = Блок

# Bar
tdbbc7dba = Черта

# Underline
t9a85011f = Подчёркивание

# When scrolling
t3d08a81e = При прокрутке

# Terminal text
t77332e04 = Текст терминала

# Line height
t64697aa2 = Высота строки

# Cursor
t558a502f = Курсор

# Scrollbar
ta18bd919 = Полоса прокрутки

# Padding at the sides
tb8eb2bd4 = Отступы по бокам

# Top and bottom
t56cbbc10 = Сверху и снизу

# Mode
t534e7732 = Режим

# The system is light now.
t50316f27 = Сейчас в системе светлый режим.

# The system is dark now.
t03050ee1 = Сейчас в системе тёмный режим.

# App colors
tfb1bbe48 = Цвета приложения

# The app's own: the title bar, the host list, panels and menus. The terminal takes its theme's.
t04d02208 = Собственные цвета приложения: заголовок окна, список хостов, панели и меню. Терминал берёт цвета своей темы.

# Terminal theme, light
t7d52a2a4 = Тема терминала, светлая

# Terminal theme, dark
tf112a1cc = Тема терминала, тёмная

# The terminal's, while the app is light; the dark mode keeps its own. A host can have its own in its editor.
t0b71dd99 = Тема терминала, пока приложение светлое; у тёмного режима своя. У хоста может быть своя в его редакторе.

# The terminal's, while the app is dark; the light mode keeps its own. A host can have its own in its editor.
te0303bcd = Тема терминала, пока приложение тёмное; у светлого режима своя. У хоста может быть своя в его редакторе.

# Open themes folder
t64678e0b = Открыть папку тем

# A .toml file there is a theme of your own.
t39d886ba = Файл .toml в ней — ваша собственная тема.

# The app's accent from the theme
t44bdb829 = Акцентный цвет приложения из темы

# The logo, what is chosen and the main buttons take the theme's accent color, in place of the app's blue. One too close to the app's background is not taken.
tb5bd008b = Логотип, выбранные элементы и основные кнопки получают акцентный цвет темы вместо синего цвета приложения. Слишком близкий к фону приложения цвет не используется.

# {k} k
t450902df = { $k } тыс.

# Reconnect
tcf289b06 = Переподключиться

# Close
tcd86acc3 = Закрыть

# Scrollback
tc94c2be7 = Прокрутка

# Lines kept per pane, now {lines}. More uses more memory; new tabs get it.
tc5513217 = Строк на панель, сейчас { $lines }. Больше — больше памяти; применяется к новым вкладкам.

# When a connection drops
ted68d834 = При обрыве соединения

# Reconnect tries again by itself, waiting longer each time. After exit, Enter connects again.
t0b750ede = «Переподключиться» повторяет попытки сам, каждый раз ожидая дольше. После выхода Enter подключает снова.

# Local shell
tef7cec6a = Локальная оболочка

# The App Store's shellwing has no local terminal: macOS keeps it in a sandbox, where a shell would not see this Mac's files. The shellwing downloaded from shellwing.app has one.
tba8e7b20 = В shellwing из App Store нет локального терминала: macOS держит его в песочнице, где оболочка не видела бы файлов этого Mac. В shellwing, скачанном с shellwing.app, он есть.

# Not in the App Store's shellwing
tabc20fb7 = Нет в shellwing из App Store

# What a local terminal runs (This computer, in the host list), with its arguments. Empty: your own shell. Enter saves; new local tabs get it.
t235223ca = Что запускает локальный терминал («Этот компьютер» в списке хостов), с аргументами. Пусто: ваша оболочка. Enter сохраняет; применяется к новым локальным вкладкам.

# Raw
ta689aa91 = Сырой

# Change…
t16f90b63 = Изменить…

# Use the default
tb4d20336 = По умолчанию

# Session logs
t6a227ff6 = Журналы сеансов

# Log every session
t31c190d6 = Вести журнал каждого сеанса

# From its start, to a file of its own. A host can say otherwise in its editor, and Start Logging in a pane's menu logs it from then on.
t8375a4d9 = С самого начала, в отдельный файл. Хост может задать иное в своём редакторе, а «Начать журнал» в меню панели ведёт журнал с этого момента.

# Format
tffb0ff72 = Формат

# Text: the lines as they were left, colors gone; what full-screen programs (vim, htop) draw is left out. Raw: every byte as it came, which cat or less -R shows in color.
taebfec38 = Текст: строки в итоговом виде, без цветов; то, что рисуют полноэкранные программы (vim, htop), не попадает. Сырой: каждый байт как пришёл, cat или less -R покажут его в цвете.

# The time on each line
t2324a143 = Время в каждой строке

# Each line of a text log starts with the date and time it was written.
taf5ab76c = Каждая строка текстового журнала начинается с даты и времени записи.

# Folder
t06357afd = Папка

# Logs go to {folder}. Only you can read them: they hold whatever the sessions showed.
t6395d795 = Журналы сохраняются в { $folder }. Читать их можете только вы: в них всё, что показывали сеансы.

# No folder for logs: choose one.
tc4affc27 = Нет папки для журналов: выберите её.

# Found. Its keys are tried first.
tc1d15743 = Найден. Его ключи пробуются первыми.

# Not found (SSH_AUTH_SOCK is not set).
tb9e9f472 = Не найден (SSH_AUTH_SOCK не задан).

# Refuse
t9bcada35 = Отклонять

# Unknown host keys
t2534790f = Неизвестные ключи хостов

# Ask shows the fingerprint and sends nothing until you accept it. Accept new records it and goes on; Refuse turns it away. A changed key is always refused. A host can have its own in its editor.
t2abc37ff = «Спрашивать» показывает отпечаток и ничего не отправляет, пока вы его не примете. «Принимать новые» записывает его и продолжает; «Отклонять» отказывает. Изменённый ключ всегда отклоняется. У хоста может быть своя настройка в его редакторе.

# A check every so often, so idle connections are not dropped and dead ones are noticed after 3 misses. Now {now}. A host's own (or its ServerAliveInterval) wins.
t1b853e51 = Периодическая проверка, чтобы простаивающие соединения не разрывались, а мёртвые обнаруживались после 3 пропусков. Сейчас: { $now }. Настройка хоста (или его ServerAliveInterval) важнее.

# off
tab3a8a0a = выкл.

# known_hosts file
t2e38efc6 = Файл known_hosts

# Shared with ssh. shellwing adds the keys you trust.
t43d70395 = Общий с ssh. shellwing добавляет ключи, которым вы доверяете.

# ssh config file
t70767f0d = Файл конфигурации ssh

# Read only. Its hosts show in the host list.
tc5c7d789 = Только чтение. Его хосты показываются в списке хостов.

# Agent
tf5a4f646 = Агент

# Keys in ssh-agent (Pageant or the OpenSSH agent on Windows).
t28b5b26a = Ключи в ssh-agent (Pageant или агент OpenSSH в Windows).

# Sync settings too
ta578f67d = Синхронизировать и настройки

# The look (dark or light, themes, fonts), the terminal's and SSH's defaults, and logging. Each device keeps its own sync folder, log folder, local shell, editor and keyboard shortcuts.
t27d3016a = Внешний вид (тёмный или светлый режим, темы, шрифты), параметры по умолчанию терминала и SSH, журналы. У каждого устройства свои папка синхронизации, папка журналов, локальная оболочка, редактор и сочетания клавиш.

# Let a passphrase join new devices
t6906cf2c = Подключать новые устройства по парольной фразе

# A new device that syncs the same place types it instead of the recovery key or being approved here. It is kept there, sealed by the passphrase: anyone who can read the place can try to guess it, so it has to be hard to guess.
t637858c5 = Новое устройство, синхронизирующееся с тем же местом, вводит её вместо ключа восстановления или подтверждения здесь. Она хранится там, запечатанная парольной фразой: любой, кто может читать это место, может попытаться её подобрать, поэтому она должна быть сложной.

# Hosts kept on this device only (in their editor) stay out of it.
t06079f7b = Хосты, оставленные только на этом устройстве (в их редакторе), сюда не попадают.

# Where to sync
taa6d7944 = Куда синхронизировать

# When it syncs
t4849994e = При синхронизации

# Or a place of your own
t7b88a644 = Или своё место

# Hosts, saved passwords, keys and snippets travel through a folder another app syncs (iCloud Drive, Syncthing, Dropbox), a WebDAV server, S3-compatible storage or Git. Everything there is encrypted with your recovery key; the server never sees a secret.
t99dee6c8 = Хосты, сохранённые пароли, ключи и сниппеты передаются через папку, которую синхронизирует другое приложение (iCloud Drive, Syncthing, Dropbox), сервер WebDAV, S3-совместимое хранилище или Git. Всё там зашифровано вашим ключом восстановления; сервер никогда не видит секретов.

# With {shown}
tabf6bc68 = С { $shown }

# Sign in to iCloud again
t1bb0a9e4 = Войти в iCloud снова

# Show the recovery key
t16f62979 = Показать ключ восстановления

# Stop syncing
t59fdbd70 = Остановить синхронизацию

# Your place
t63cb5f41 = Ваше место

# A folder
te84ceb50 = Папка

# S3-compatible
tdfb04144 = S3-совместимое

# shellwing server
t5fee1d8d = Сервер shellwing

# Sign in to iCloud
tdce120f8 = Войти в iCloud

# Use iCloud
tffdd46ac = Использовать iCloud

# Sign in with Google
t5f146018 = Войти через Google

# Sign in with Microsoft
t6f1ccc7d = Войти через Microsoft

# Sign in with Dropbox
t3d35f56b = Войти через Dropbox

# iCloud Drive, Syncthing, a Dropbox or OneDrive folder, a network share.
tc7eed334 = iCloud Drive, Syncthing, папка Dropbox или OneDrive, сетевая папка.

# Choose a folder…
t6268d49f = Выбрать папку…

# Nextcloud, ownCloud, Synology, Koofr, Fastmail: the address of a folder there.
t5f763441 = Nextcloud, ownCloud, Synology, Koofr, Fastmail: адрес папки там.

# AWS S3, Cloudflare R2, Backblaze B2, MinIO, Wasabi: a bucket, and a key that can read and write it.
t179167f5 = AWS S3, Cloudflare R2, Backblaze B2, MinIO, Wasabi: бакет и ключ с правами чтения и записи.

# Endpoint
t27e7d69c = Endpoint

# Region (if it asks for one)
t23e4c7d3 = Регион (если требуется)

# Bucket
te34e3557 = Бакет

# Folder in the bucket
t4c3f6707 = Папка в бакете

# Access key
t837b43b8 = Ключ доступа

# Secret key
t47252d7a = Секретный ключ

# A hidden folder of shellwing's own in your Google account's Drive: you sign in in the browser, on each device with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t1497df80 = Скрытая папка только для shellwing на Диске вашего аккаунта Google: вход выполняется в браузере, на каждом устройстве с одним и тем же аккаунтом. shellwing больше ничего не видит на вашем Диске, а то, что он там хранит, зашифровано.

# On the phones too: Android and iPhone.
t1edf3b7f = Также на телефонах: Android и iPhone.

# A folder of shellwing's own in your OneDrive, Apps › shellwing: you sign in in the browser, on each device with the same Microsoft account. shellwing sees nothing else in your OneDrive, and what it keeps there is encrypted.
t0b6ce2b1 = Папка только для shellwing в вашем OneDrive, Apps › shellwing: вход выполняется в браузере, на каждом устройстве с одной и той же учётной записью Microsoft. shellwing больше ничего не видит в вашем OneDrive, а то, что он там хранит, зашифровано.

# A personal Microsoft account; work and school accounts are not supported yet.
t494d4ea3 = Личная учётная запись Microsoft; рабочие и учебные учётные записи пока не поддерживаются.

# A folder of shellwing's own in your Dropbox, Apps › shellwing: you sign in in the browser, on each device with the same Dropbox account. shellwing sees nothing else in your Dropbox, and what it keeps there is encrypted.
tb2cb90fd = Папка только для shellwing в вашем Dropbox, Apps › shellwing: вход выполняется в браузере, на каждом устройстве с одной и той же учётной записью Dropbox. shellwing больше ничего не видит в вашем Dropbox, а то, что он там хранит, зашифровано.

# shellwing's own storage in your iCloud, reached through Apple's web service: your Macs, iPhones and iPads signed in to the same Apple ID sync there too. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted.
t7bc8c95e = Собственное хранилище shellwing в вашем iCloud, доступное через веб-сервис Apple: ваши Mac, iPhone и iPad с одним и тем же Apple ID тоже синхронизируются там. shellwing не видит ничего другого в вашем iCloud, а то, что он там хранит, зашифровано.

# shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. Windows and Linux reach it too, signing in in the browser.
t2589344a = Собственное хранилище shellwing в вашем iCloud: ваши Mac, iPhone и iPad с одним и тем же Apple ID синхронизируются там. shellwing не видит ничего другого в вашем iCloud, а то, что он там хранит, зашифровано. Windows и Linux тоже могут к нему подключаться, со входом в браузере.

# A shellwing server your company or you run: you sign in in the browser. It keeps your data encrypted and never has your keys.
t16c496e4 = Сервер shellwing, который работает у вас или в вашей компании: вход выполняется в браузере. Данные хранятся зашифрованными, а ваших ключей у сервера нет.

# This computer's git ({version})
t3d37179d = Git этого компьютера ({ $version })

# This computer's git
t9fe8b3ac = Git этого компьютера

# Built into shellwing
tf9b92fd6 = Встроенный в shellwing

# A private repository on GitHub, GitLab, Gitea or your own server. Each change is a commit.
t71022442 = Приватный репозиторий на GitHub, GitLab, Gitea или вашем сервере. Каждое изменение — коммит.

# Git keeps every version: images in notes stay in the repository's history, encrypted, even after they are removed, so it only grows.
t7d448954 = Git хранит все версии: изображения из заметок остаются в истории репозитория в зашифрованном виде даже после удаления, поэтому он только растёт.

# Git
tb6b5540b = Git

# shellwing's own git: over HTTPS, signed in with a token. The system's git is not used, even where there is one, nor its sign-ins and SSH keys.
t1f77937d = Собственный git shellwing: по HTTPS, вход по токену. Системный git не используется, даже если он есть, как и его данные для входа и ключи SSH.

# It signs in as it does for you: its credential manager, your SSH keys and agent.
tc7858704 = Он входит так же, как у вас: менеджер учётных данных, ваши ключи SSH и агент.

# Repository
te763c8b5 = Репозиторий

# Branch
ta3e27665 = Ветка

# Token
t3a355bd2 = Токен

# Token (if git cannot sign in by itself)
t7919b94b = Токен (если git не может войти сам)

# The token's user
tb1ad1226 = Пользователь токена

# The password, secret key or token stays on this device, in the vault; other devices sign in with their own.
t2527393b = Пароль, секретный ключ или токен остаётся на этом устройстве, в хранилище; другие устройства входят со своими.

# Installing git…
t77685894 = Установка git…

# Sign in in your browser, then come back here.
t53007abd = Войдите в браузере и вернитесь сюда.

# Session logs need Plus: on Free, no session is logged, whatever is set here. Logs written before stay.
t0f6a434c = Для журналов сеансов нужен Plus: на Free ни один сеанс не записывается, что бы здесь ни было указано. Уже записанные журналы сохраняются.

# See the plans
td4a315e7 = Посмотреть тарифы

# Syncing through {service} needs Plus. Free syncs through a folder, WebDAV, S3, Git or a shellwing server.
tc5d1e980 = Для синхронизации через { $service } нужен Plus. На Free синхронизация идёт через папку, WebDAV, S3, Git или сервер shellwing.

# macOS installs it with Apple's Command Line Tools, in a dialog of its own.
t4d2669ba = macOS устанавливает его вместе с Command Line Tools от Apple в отдельном окне.

# Install git…
te826846c = Установить git…

# Windows installs it with winget, and asks to allow it.
t1f4d87c1 = Windows устанавливает его через winget и запрашивает разрешение.

# Download git
te5143d09 = Скачать git

# Install it in a terminal, then Connect again:
t6e62c13a = Установите его в терминале, затем подключитесь снова:

# Install a newer git (git-scm.com), then Connect again.
t9a84a209 = Установите более новый git (git-scm.com), затем подключитесь снова.

# None saved yet.
t0c60ecfc = Пока ничего не сохранено.

# {n} saved. | {n} saved.
t2764bcb7 =
    { $n ->
        [one] Сохранено: { $n }.
        [few] Сохранено: { $n }.
        [many] Сохранено: { $n }.
       *[other] Сохранено: { $n }.
    }

# The vault is not open.
t3636924b = Хранилище не открыто.

# Locked: its passphrase or recovery key opens it.
t351c2ed0 = Заблокировано: открывается парольной фразой или ключом восстановления.

# Not open.
tcd6d61d0 = Не открыто.

# In the system keychain, and kept by a passphrase too.
tc986f88d = В системной связке ключей, а также защищено парольной фразой.

# Kept by its passphrase: typed when shellwing starts.
t31c62b2e = Защищено парольной фразой: вводится при запуске shellwing.

# In the system keychain.
te1cb09c0 = В системной связке ключей.

# Open, but nothing keeps its key: set a passphrase.
teba6e9a1 = Открыто, но его ключ ничем не защищён: задайте парольную фразу.

# Unlock…
tc671ed6b = Разблокировать…

# Change the passphrase…
t9653b30a = Изменить парольную фразу…

# Set a passphrase…
tc40202f8 = Задать парольную фразу…

# Lock now
t1aa78686 = Заблокировать

# Ask for it at every start
t1535bdfc = Запрашивать при каждом запуске

# Remove the passphrase
tc153db4a = Удалить парольную фразу

# Keep it in the system keychain
tc01bbcf0 = Хранить в системной связке ключей

# {m} min
t7eebb6a4 = { $m } мин

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until Touch ID or your Mac's password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
ta9231ed4 = При запуске shellwing, а также если столько времени не нажимать клавиши и не щёлкать, его окна скрываются, пока Touch ID или пароль вашего Mac не подтвердит, что это вы. Лёгкая защита на случай незаблокированного экрана: сеансы продолжают работать в фоне.

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until Windows Hello or your Windows password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
t34186d03 = При запуске shellwing, а также если столько времени не нажимать клавиши и не щёлкать, его окна скрываются, пока Windows Hello или ваш пароль Windows не подтвердит, что это вы. Лёгкая защита на случай незаблокированного экрана: сеансы продолжают работать в фоне.

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until your login password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
teb40e26b = При запуске shellwing, а также если столько времени не нажимать клавиши и не щёлкать, его окна скрываются, пока ваш пароль для входа в систему не подтвердит, что это вы. Лёгкая защита на случай незаблокированного экрана: сеансы продолжают работать в фоне.

# Lock shellwing when away
t7ad7e7d1 = Блокировать shellwing в ваше отсутствие

# Saved passwords and passphrases
t4b07c4a2 = Сохранённые пароли и парольные фразы

# Offered for saving after you type one that works, and tried before asking next time. Kept in vault.db, encrypted.
ta9eeda13 = Предлагается сохранить после ввода рабочего значения и пробуется перед запросом в следующий раз. Хранятся в vault.db в зашифрованном виде.

# Manage…
t4f2e18b6 = Управление…

# The vault's key
td09ac71d = Ключ хранилища

# What opens vault.db. A passphrase keeps it where there is no system keychain (or as well as one); the recovery key always opens it, if the passphrase is forgotten or the keychain loses it.
t6a54a5a7 = То, что открывает vault.db. Парольная фраза хранит его там, где нет системной связки ключей (или вместе с ней); ключ восстановления открывает его всегда, если парольная фраза забыта или связка ключей его потеряла.

# From shellwing.app
te789423d = Из shellwing.app

# Copies the hosts, settings and vault of the shellwing downloaded from shellwing.app on this Mac: they take the place of what is here when shellwing starts again, and what is here is kept beside them. shellwing.app keeps its own.
t6052b22d = Копирует хосты, настройки и хранилище shellwing, скачанного с shellwing.app на этом Mac: при следующем запуске shellwing они заменят то, что есть здесь, а то, что есть здесь, сохранится рядом. В shellwing.app всё останется.

# Use the vault from shellwing.app…
t070f28a3 = Взять хранилище из shellwing.app…

# When the vault is locked, {name} opens it, as its passphrase does (which still works). The fingers enrolled now: adding one stops it, until it is turned on again. Needs a signed build of shellwing.
t056f7fb9 = Когда хранилище заблокировано, { $name } открывает его, как и парольная фраза (она по-прежнему работает). Только отпечатки, зарегистрированные сейчас: добавление нового отключает функцию, пока её не включат снова. Нужна подписанная сборка shellwing.

# When the vault is locked, {name} (a fingerprint, the face or this device's PIN) opens it, as its passphrase does (which still works). The key is kept by this device's security chip.
t0baa8f35 = Когда хранилище заблокировано, { $name } (отпечаток пальца, лицо или PIN-код этого устройства) открывает его, как и парольная фраза (она по-прежнему работает). Ключ хранится в чипе безопасности этого устройства.

# Unlock with {name}
t7c964cc4 = Разблокировать с { $name }

# Lock when idle
ta18da274 = Блокировать при бездействии

# After this long without a key pressed or a click, the vault locks until its passphrase is typed. Only while the system keychain does not hold its key: each start asks for the passphrase then.
tf6c5f76d = Если столько времени не нажимать клавиши и не щёлкать, хранилище блокируется до ввода парольной фразы. Только пока системная связка ключей не хранит его ключ: тогда каждый запуск запрашивает парольную фразу.

# Open config.toml
t07a52335 = Открыть config.toml

# Filter by name, tag or address
t84bd523e = Фильтр по имени, тегу или адресу

# connected
t54eed4d0 = подключено

# connecting
t5fb60aa7 = подключение

# connection lost
te76d62e9 = соединение потеряно

# could not connect
t87553579 = не удалось подключиться

# closed
tebee50c5 = закрыто

# One command, many hosts
t05dcb762 = Одна команда — много хостов

# What AI clients run
t81fb801a = Что выполняют AI-клиенты

# ACTIONS
t62d7de84 = ДЕЙСТВИЯ

# Cmd+click to add or take away
t36133970 = Cmd+click — добавить или убрать

# Ctrl+click to add or take away
t47785603 = Ctrl+click — добавить или убрать

# Give to AI…
ta74a1e27 = Предоставить AI…

# Run on the {n} host of {group} | Run on the {n} hosts of {group}
t4ecd858a =
    { $n ->
        [one] Выполнить на { $n } хосте группы { $group }
        [few] Выполнить на { $n } хостах группы { $group }
        [many] Выполнить на { $n } хостах группы { $group }
       *[other] Выполнить на { $n } хоста группы { $group }
    }

# No hosts yet
ta58f36ff = Хостов пока нет

# No host matches.
t2a8f8871 = Нет подходящих хостов.

# No hosts yet. Add one, or Host blocks to ~/.ssh/config.
tbbe50baa = Хостов пока нет. Добавьте хост или блоки Host в ~/.ssh/config.

# Import hosts from another app…
tb00d665f = Импорт хостов из другого приложения…

# Give access to ~/.ssh…
te934cb9e = Дать доступ к ~/.ssh…

# + Host
t0e963f08 = + Хост

# + Group
t9585c651 = + Группа

# HOSTS
t0d325d34 = ХОСТЫ

# New snippet
tff3f7838 = Новый сниппет

# What it does, to find it in the palette
td9b8e02f = Что он делает, чтобы найти его в палитре

# A name and a command are needed.
t7f4c69bb = Нужны имя и команда.

# this snippet
t155d1e08 = этот сниппет

# Every host
t77846bfe = Все хосты

# A group ▾
tcd864ec5 = Группа ▾

# One host ▾
t1864f915 = Один хост ▾

# Offered for
tbafebe63 = Доступен для

# No groups yet: make one in the host list.
t31c54e54 = Групп пока нет: создайте её в списке хостов.

# The palette lists it in panes of those hosts only.
t66336218 = Палитра показывает его только в панелях этих хостов.

# (deleted)
tb7bba50b = (удалено)

# + Add
ta0ef59dd = + Добавить

# Environments it needs
tebd9fda9 = Нужные окружения

# {n} variable | {n} variables
te4598f62 =
    { $n ->
        [one] { $n } переменная
        [few] { $n } переменные
        [many] { $n } переменных
       *[other] { $n } переменной
    }

# It runs in a subshell that has their variables; they go when it ends.
td5ccd9da = Выполняется в подоболочке с их переменными; они исчезают, когда она завершается.

# Values
t8d4d225b = Значения

# from the pane's host
t0607dcd8 = из хоста панели

# asked when it runs
t8ee70b94 = спрашивается при запуске

# {{host}}, {{user}} and {{address}} are filled in; any other {{name}} is asked for when it runs.
t482910da = {"{{"}host{"}}"}, {"{{"}user{"}}"} и {"{{"}address{"}}"} подставляются; любое другое {"{{"}name{"}}"} запрашивается при запуске.

# Run it: press Enter after typing it
t32122ee4 = Выполнять: нажимать Enter после ввода

# Off: it is typed, and waits for you to read it.
t2ccc04b4 = Выключено: команда только вводится и ждёт, пока вы её прочитаете.

# {n} line | {n} lines
t5c4bb67a =
    { $n ->
        [one] { $n } строка
        [few] { $n } строки
        [many] { $n } строк
       *[other] { $n } строки
    }

# Run in {pane}
t27e0e0f9 = Выполнить в { $pane }

# Connect a tab in the main window to run it there.
tc580324f = Подключите вкладку в главном окне, чтобы выполнить там.

# {n} byte | {n} bytes
te8f231ba =
    { $n ->
        [one] { $n } байт
        [few] { $n } байта
        [many] { $n } байт
       *[other] { $n } байта
    }

# {n} MB
t3258fa2a = { $n } МБ

# {n} KB
te253ff0c = { $n } КБ

# The file's text
t7fb1322b = Текст файла

# What it is, such as kube prod
t2c4b7067 = Что это, например kube prod

# It is not text, or longer than {max} KB: replace it from a file instead.
t70f95162 = Это не текст или больше { $max } КБ: замените его из файла.

# Where it goes: a path from / or from ~/, such as ~/.kube/config.
t2b706ff4 = Куда он попадёт: путь, начинающийся с / или с ~/, например ~/.kube/config.

# Where it goes: a file's path, not a folder's.
t0038f509 = Куда он попадёт: путь к файлу, а не к папке.

# Permissions: three octal digits, such as 600.
t5dde13fd = Права доступа: три восьмеричные цифры, например 600.

# {size}, not text
t5956f56a = { $size }, не текст

# Edit…
t8e7efcd7 = Изменить…

# It goes from the vault, and from your other devices once they sync. Where it was placed, it stays.
t9903435f = Он будет удалён из хранилища и с других ваших устройств после синхронизации. Там, где он уже размещён, он остаётся.

# Choose a file…
t28a576c9 = Выбрать файл…

# {file}: {size}, kept as it is
t9e564235 = { $file }: { $size }, взят как есть

# Content
tc1679f62 = Содержимое

# Text up to {edited} is edited here; any file up to {max} can be taken from this computer.
t992520da = Текст до { $edited } редактируется здесь; любой файл до { $max } можно взять с этого компьютера.

# Until the tab closes
t5ad5ff54 = До закрытия вкладки

# To stay
t89fb6375 = Насовсем

# When placed
t82fcea82 = При размещении

# What placing it offers first, for Enter: taken away when the tab closes, or left on the host.
t9867bbe6 = Что размещение предлагает первым, для Enter: удаляется при закрытии вкладки или остаётся на хосте.

# The palette offers to place it in panes of those hosts only.
tdc9acac2 = Палитра предлагает разместить его только в панелях этих хостов.

# Where it goes on the host
taf38972d = Куда он попадёт на хосте

# Permissions
t8700fd83 = Права доступа

# New config file
td0fa9fed = Новый файл конфигурации

# Edit config file
t56c9aeed = Изменить файл конфигурации

# Category
tafb3e591 = Категория

# The vault's passphrase, to show the values
teecb1d4f = Парольная фраза хранилища, чтобы показать значения

# No passphrase guards the vault, so anyone at this device can show them. Show the values?
tc7928fa4 = Хранилище не защищено парольной фразой, поэтому показать их может любой, кто сидит за этим устройством. Показать значения?

# value
t425ed3ca = значение

# What they are for, such as AWS production
tb620b1e5 = Для чего они нужны, например AWS production

# {name} is not a variable's name.
tdd2c4c4b = { $name } — недопустимое имя переменной.

# {name} is there twice.
te1458d84 = { $name } встречается дважды.

# {name} has no value.
t387a8908 = У { $name } нет значения.

# Add a variable: a name and its value.
t6150163b = Добавьте переменную: имя и значение.

# The clipboard holds no NAME=value lines.
tbf497c49 = В буфере обмена нет строк NAME=value.

# Not NAME=value: {e}
t65a67e1e = Не NAME=value: { $e }

# needed by {n} snippet | needed by {n} snippets
t79d75da2 =
    { $n ->
        [one] нужно { $n } сниппету
        [few] нужно { $n } сниппетам
        [many] нужно { $n } сниппетам
       *[other] нужно { $n } сниппета
    }

# Its variables go from the vault, and from your other devices once they sync. Shells it is loaded in keep them until unloaded.
td2d90383 = Его переменные будут удалены из хранилища и с других ваших устройств после синхронизации. Оболочки, в которые оно загружено, сохраняют их до выгрузки.

# The palette offers to load it in panes of those hosts only.
t67715aad = Палитра предлагает загрузить его только в панели этих хостов.

# Variables
t7996f062 = Переменные

# Add a variable
tf53dee25 = Добавить переменную

# Paste a .env file
tf0c57252 = Вставить файл .env

# A value can take several lines: Enter starts another, {save} saves.
ta46f6540 = Значение может занимать несколько строк: Enter начинает новую, { $save } сохраняет.

# New environment
tf3955dbc = Новое окружение

# Edit environment
t79646cbc = Изменить окружение

# sensitive
ta2bd2f4f = конфиденциально

# Start from the library
t401f9cb9 = Начните с библиотеки

# {n} ready commands for {tools} and more: check a server, back it up, clean it, test it. Pick the ones you want; they become your own snippets, to edit as you like.
tffb7b170 = Готовые команды ({ $n }) для { $tools } и не только: проверить сервер, сделать резервную копию, почистить, протестировать. Выберите нужные — они станут вашими сниппетами, которые можно править как угодно.

# Open the library
t79d7b3ad = Открыть библиотеку

# from the library
td908f0d1 = из библиотеки

# from {client}
t541be172 = от { $client }

# typed, not run
td4e41905 = вводится, но не выполняется

# with {envs}
tba31f3bb = с { $envs }

# None yet.
t786bc275 = Пока нет.

# Library…
t3d769c8c = Библиотека…

# New snippet…
tec3111a4 = Новый сниппет…

# New environment…
t0c42d278 = Новое окружение…

# New config file…
t58dfdc93 = Новый файл конфигурации…

# New note…
tdad71f9d = Новая заметка…

# Variables for the shell, such as an API's keys, kept encrypted in the vault and synced with it. Load one into a pane from the palette ({chord}, under Environments) or the pane's menu, and unload it when done; or let a snippet that needs it have it for itself alone.
t7baa8160 = Переменные для оболочки, например ключи API, хранятся в хранилище в зашифрованном виде и синхронизируются вместе с ним. Загрузите набор в панель из палитры ({ $chord }, раздел «Окружения») или из меню панели и выгрузите, когда закончите; или дайте его только сниппету, которому он нужен.

# Commands you run often. Run one from the palette ({chord}, then type its name): Enter runs it in the pane, {alt} in every pane of the tab. Kept in the vault, so they sync with your hosts.
tb1ca142d = Команды, которые вы часто выполняете. Запускайте из палитры ({ $chord }, затем введите имя): Enter выполняет в панели, { $alt } — во всех панелях вкладки. Хранятся в хранилище, поэтому синхронизируются вместе с хостами.

# Free text, kept encrypted in the vault and synced with it: what a server is for, how to restart it, codes to keep. Each opens in a window of its own, from here or the palette ({chord}, under Notes); plain text or Markdown, saved as you type.
t5a3830ee = Свободный текст, зашифрованный в хранилище и синхронизируемый с ним: для чего сервер, как его перезапустить, коды, которые надо сохранить. Каждая открывается в своём окне, отсюда или из палитры ({ $chord }, раздел «Заметки»); обычный текст или Markdown, сохраняется по мере ввода.

# Files to place on hosts, such as ~/.kube/config or ~/.aws/credentials, kept encrypted in the vault and synced with it. Place one from the palette ({chord}, under Config files) or the pane's menu: until the tab closes, or to stay.
ta84c0f04 = Файлы для размещения на хостах, например ~/.kube/config или ~/.aws/credentials, хранятся в хранилище в зашифрованном виде и синхронизируются вместе с ним. Разместите файл из палитры ({ $chord }, раздел «Файлы конфигурации») или из меню панели: до закрытия вкладки или насовсем.

# More in the library: {n} not added yet › | More in the library: {n} not added yet ›
tf7e18b27 =
    { $n ->
        [one] Ещё в библиотеке: { $n } команда не добавлена ›
        [few] Ещё в библиотеке: { $n } команды не добавлены ›
        [many] Ещё в библиотеке: { $n } команд не добавлено ›
       *[other] Ещё в библиотеке: { $n } команды не добавлено ›
    }

# While loaded, the server can read them
te60c8275 = Пока они загружены, сервер может их прочитать

# Values are sent with the echo off and kept out of the shell's history, but a shell that has them holds them in its memory: whoever has root on that server, or runs as your user there, can read them until they are unloaded or the shell ends.
t87b5db80 = Значения отправляются с отключённым эхом и не попадают в историю оболочки, но оболочка, в которой они есть, хранит их в памяти: любой, у кого на этом сервере есть root или кто работает там от вашего пользователя, может прочитать их, пока они не выгружены или оболочка не завершена.

# Load them on servers you trust, unload them when done, and prefer keys that expire or can do little, such as short-lived tokens or a role with only what the work needs.
t16991c40 = Загружайте их на надёжные серверы, выгружайте, когда закончите, и отдавайте предпочтение ключам, которые истекают или мало что могут, например краткоживущим токенам или роли только с нужными для работы правами.

# A placed file is on the server's disk, with its permissions: whoever has root there can read it until it is removed. Place secrets on servers you trust, until the tab closes.
t1d5d16cc = Размещённый файл лежит на диске сервера вместе со своими правами: любой, у кого там есть root, может прочитать его, пока он не удалён. Размещайте секреты только на доверенных серверах и только до закрытия вкладки.

# {{host}}, {{user}} and {{address}} are filled in for the pane's host; any other {{name}} is asked for when the snippet runs.
t95cfcc45 = {"{{"}host{"}}"}, {"{{"}user{"}}"} и {"{{"}address{"}}"} подставляются для хоста панели; любое другое {"{{"}name{"}}"} запрашивается при запуске сниппета.

# The App Store has no subscription of yours to link.
t9dee58ba = В App Store нет вашей подписки, которую можно связать.

# {n} password | {n} passwords
tf07ec59c =
    { $n ->
        [one] { $n } пароль
        [few] { $n } пароля
        [many] { $n } паролей
       *[other] { $n } пароля
    }

# {n} snippet | {n} snippets
t4a5f7c7a =
    { $n ->
        [one] { $n } сниппет
        [few] { $n } сниппета
        [many] { $n } сниппетов
       *[other] { $n } сниппета
    }

# {n} environment | {n} environments
t97db2cda =
    { $n ->
        [one] { $n } окружение
        [few] { $n } окружения
        [many] { $n } окружений
       *[other] { $n } окружения
    }

# {n} config file | {n} config files
tc9aa46c2 =
    { $n ->
        [one] { $n } файл конфигурации
        [few] { $n } файла конфигурации
        [many] { $n } файлов конфигурации
       *[other] { $n } файла конфигурации
    }

# {n} note | {n} notes
t9adc29da =
    { $n ->
        [one] { $n } заметка
        [few] { $n } заметки
        [many] { $n } заметок
       *[other] { $n } заметки
    }

# NOT SYNCING
t7c7f0ba3 = НЕ СИНХРОНИЗИРУЕТСЯ

# Your hosts on every device. Just sign in.
t88dd5f11 = Ваши хосты на всех устройствах. Просто войдите.

# Hosts, passwords, keys and snippets stay on this computer for now.
td2cff7db = Хосты, пароли, ключи и сниппеты пока хранятся только на этом компьютере.

# See shellwing cloud
t88cbb4e0 = Подробнее о shellwing cloud

# A folder, WebDAV, S3 or Git of your own:
t42ad626a = Своя папка, WebDAV, S3 или Git:

# Settings › Sync
t6790eaeb = Настройки › Синхронизация

# SYNC
t476c685a = СИНХРОНИЗАЦИЯ

# Open Settings › Sync
tbef0fba1 = Открыть Настройки › Синхронизация

# With {place} · {how}
t9b0b52b1 = С { $place } · { $how }

# With {place}
t6c9fa51a = С { $place }

# Synced · {when}
ta250b3ba = Синхронизировано · { $when }

# Set up
t43c06abc = Настроить

# Syncing…
t8ad2ae06 = Синхронизация…

# Not synced
t4d1a6724 = Не синхронизировано

# Paused: the vault is locked
tfff0fb2a = Приостановлено: хранилище заблокировано

# With {place}, once it is open
tf75bc464 = С { $place }, когда оно открыто

# Sync through {service} needs Plus
t62388dc7 = Для синхронизации через { $service } нужен Plus

# Nothing syncs until a key is back. The vault and {place} are left as they are.
t5f79de7f = Ничего не синхронизируется, пока не вернётся ключ. Хранилище и { $place } остаются как есть.

# Renew
t9a23808e = Продлить

# Sync now
ta34dd8fe = Синхронизировать

# Hosts, saved passwords, keys and snippets follow you to every computer.
t025d99af = Хосты, сохранённые пароли, ключи и сниппеты следуют за вами на любой компьютер.

# Nothing to set up: no folder, no server, no key to type on a new device.
tde7b1d58 = Ничего не нужно настраивать: ни папки, ни сервера, ни ключа для ввода на новом устройстве.

# Encrypted on your devices: shellwing never sees your secrets.
t35aecaf3 = Шифруется на ваших устройствах: shellwing никогда не видит ваших секретов.

# Create an account
td7f6c093 = Создать аккаунт

# or continue with
t2f60c9bf = или продолжить с

# Your hosts on every device, through a place you choose.
t4c93dc54 = Ваши хосты на всех устройствах, через место, которое вы выберете.

# Hosts, saved passwords, keys and snippets follow you to every device.
t692b2012 = Хосты, сохранённые пароли, ключи и сниппеты следуют за вами на любое устройство.

# End-to-end encrypted: everything is encrypted on your device, with your vault's key, before it leaves.
t8c0f4059 = Сквозное шифрование: всё шифруется на вашем устройстве ключом хранилища, прежде чем покинуть его.

# The place keeps only encrypted files: neither it nor whoever runs it sees a host, a password or a key.
tfb9f74c2 = Место хранит только зашифрованные файлы: ни оно, ни тот, кто им управляет, не видит ни хоста, ни пароля, ни ключа.

# Rather not keep it yourself?
t616f184a = Не хотите хранить сами?

# shellwing cloud keeps it for you: sign in on each device, and that is all. Still end-to-end encrypted.
t81dee99e = shellwing cloud хранит всё за вас: войдите на каждом устройстве, и всё. По-прежнему со сквозным шифрованием.

# shellwing cloud is coming: signing in opens with it.
t8de35792 = shellwing cloud скоро появится: вход откроется вместе с ним.

# {n} host · coming soon | {n} hosts · coming soon
t08904d1a =
    { $n ->
        [one] { $n } хост · скоро
        [few] { $n } хоста · скоро
        [many] { $n } хостов · скоро
       *[other] { $n } хоста · скоро
    }

# unlimited · coming soon
t7c4d88dd = без ограничений · скоро

# just now
ta715ef0f = только что

# a minute ago
t85ac693d = минуту назад

# {n} minute ago | {n} minutes ago
t6c7302d6 =
    { $n ->
        [one] { $n } минуту назад
        [few] { $n } минуты назад
        [many] { $n } минут назад
       *[other] { $n } минуты назад
    }

# an hour ago
t84377069 = час назад

# {n} hour ago | {n} hours ago
t137b052e =
    { $n ->
        [one] { $n } час назад
        [few] { $n } часа назад
        [many] { $n } часов назад
       *[other] { $n } часа назад
    }

# {n} day ago | {n} days ago
tb9fa7744 =
    { $n ->
        [one] { $n } день назад
        [few] { $n } дня назад
        [many] { $n } дней назад
       *[other] { $n } дня назад
    }

# Find a tab: host, user, title
t187bd0b5 = Найти вкладку: хост, пользователь, заголовок

# {n} tab | {n} tabs
t09a24eca =
    { $n ->
        [one] { $n } вкладка
        [few] { $n } вкладки
        [many] { $n } вкладок
       *[other] { $n } вкладки
    }

# {n} pane | {n} panes
tb53e7b62 =
    { $n ->
        [one] { $n } панель
        [few] { $n } панели
        [many] { $n } панелей
       *[other] { $n } панели
    }

# this tab
tfd01d10a = эта вкладка

# Tab {number}
te154cf6f = Вкладка { $number }

# No tab matches.
t9b01e94e = Нет подходящих вкладок.

# ↑↓ choose
t983339a6 = ↑↓ выбор

# Enter go to it
td90b12ab = Enter перейти

# Cmd+W close it
t6246d272 = Cmd+W закрыть

# Ctrl+W close it
t82a6adaf = Ctrl+W закрыть

# Find
t3e1cd17a = Найти

# Invalid pattern
t5b9dcaca = Неверный шаблон

# No results
tdd4785bc = Нет результатов

# {current} of {total}{more}
ta6206114 = { $current } из { $total }{ $more }

# {total} found{more}
t59fb4764 = Найдено: { $total }{ $more }

# ↓ Back to bottom (Shift+End)
t5a2b7304 = ↓ Вернуться вниз (Shift+End)

# A full-screen program is running in this pane: leave it, then try again.
t20301272 = В этой панели запущена полноэкранная программа: выйдите из неё и повторите попытку.

# Removed {n} file. | Removed {n} files.
t0f179fa4 =
    { $n ->
        [one] Удалён { $n } файл.
        [few] Удалено { $n } файла.
        [many] Удалено { $n } файлов.
       *[other] Удалено { $n } файла.
    }

# Not kept: {e}
tc12e4203 = Не сохранено: { $e }

# {path} stays when the tab closes.
t4d349d57 = { $path } останется после закрытия вкладки.

# {n} file stays when the tab closes. | {n} files stay when the tab closes.
t500558bd =
    { $n ->
        [one] { $n } файл останется после закрытия вкладки.
        [few] { $n } файла останутся после закрытия вкладки.
        [many] { $n } файлов останутся после закрытия вкладки.
       *[other] { $n } файла останутся после закрытия вкладки.
    }

# What was there before is {path}.
td07a4718 = То, что было там раньше, теперь { $path }.

# {name} is loaded into this shell.
t5bc879d1 = { $name } загружено в эту оболочку.

# Log saved: {path}
tcc43a8d9 = Журнал сохранён: { $path }

# Logging to {path}
td2342a94 = Запись журнала в { $path }

# Cannot log: {e}
tb673f869 = Не удалось вести журнал: { $e }

# Saved as HTML: {path}
t21558f46 = Сохранено как HTML: { $path }

# Saved as text: {path}
t17977298 = Сохранено как текст: { $path }

# Keep
t555cbe68 = Оставить

# logging
t897ecb9e = запись журнала

# listening
t77104bea = ожидание подключений

# Installing {key} on {host}…
t9e6d8462 = Установка { $key } на { $host }…

# the connection ended
t36d02558 = соединение завершено

# {key} is installed on {host}.
t4ae79143 = { $key } установлен на { $host }.

# {host} has {key} already.
t12a2b3c2 = На { $host } уже есть { $key }.

# {key} was not installed on {host}: {why}
t25610553 = { $key } не установлен на { $host }: { $why }

# Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this computer: allow it only if you trust them.
t108152c1 = Подключено без того, что запрашивают эти хосты из коллекции организации. Это задают те, кто может изменять коллекцию, и это действует на этом компьютере: разрешайте, только если доверяете им.

# Not now
t2c3d6fce = Не сейчас

# Allow and reconnect
t6f3784ee = Разрешить и переподключиться

# {key} is installed on {host}. Sign in to {host} with it from now on?
ta04e62fb = { $key } установлен на { $host }. Входить на { $host } с ним с этого момента?

# Use it for {host}
t704df588 = Использовать для { $host }

# Match case (Alt+C)
t692d685e = Учитывать регистр (Alt+C)

# Regular expression (Alt+R)
tc1b10302 = Регулярное выражение (Alt+R)

# Drop to type their paths
t65840017 = Отпустите, чтобы вставить пути

# Drop to upload to {dir}
ta7f589b0 = Отпустите, чтобы загрузить в { $dir }

# Drop to upload to the home folder
t1514f805 = Отпустите, чтобы загрузить в домашнюю папку

# The Files panel browses a server over SFTP; this pane is a shell on this computer.
t0e83f1c9 = Панель «Файлы» просматривает сервер по SFTP; эта панель — оболочка на этом компьютере.

# Saved in the vault.
t0d69c4e6 = Сохранено в хранилище.

# Save the password for {target} in the vault?
tceb19137 = Сохранить пароль для { $target } в хранилище?

# Save the passphrase of {key_path} in the vault?
tc75d3456 = Сохранить парольную фразу { $key_path } в хранилище?

# The host key for {host} has changed.
t1e510d66 = Ключ хоста { $host } изменился.

# If the server was reinstalled or its key replaced, trust the new key. If you do not know why it changed, do not: someone may be between you and the server, reading what you send.
t26f8b8a1 = Если сервер переустановили или его ключ заменили, доверьтесь новому ключу. Если вы не знаете, почему он изменился, не делайте этого: кто-то может находиться между вами и сервером и читать то, что вы отправляете.

# Known
t3f42d62c = Известный

# {old}  (known_hosts line {line})
t8797a1b8 = { $old }  (строка known_hosts { $line })

# Now
t8b3dc597 = Сейчас

# Trust the new key and connect
t48aebd90 = Доверять новому ключу и подключиться

# Not trusted: {e}
tdfcff622 = Не доверено: { $e }

# Connection lost. Trying again in {seconds} s (attempt {attempt} of {attempts}).
t63f1b6c3 = Соединение потеряно. Повтор через { $seconds } с (попытка { $attempt } из { $attempts }).

# Gave up after {n} attempt. Enter tries again. | Gave up after {n} attempts. Enter tries again.
t446dfb2c =
    { $n ->
        [one] Остановлено после { $n } попытки. Enter — повторить.
        [few] Остановлено после { $n } попыток. Enter — повторить.
        [many] Остановлено после { $n } попыток. Enter — повторить.
       *[other] Остановлено после { $n } попытки. Enter — повторить.
    }

# Connection lost. Enter tries again.
t1ca41f48 = Соединение потеряно. Enter — повторить.

# {why}. Enter starts it again.
tcad1f44f = { $why }. Enter — запустить снова.

# {why}. Enter reconnects.
t9788f089 = { $why }. Enter — переподключиться.

# Could not connect. Enter tries again.
tfbba91f8 = Не удалось подключиться. Enter — повторить.

# Stop (Esc)
t47aaed65 = Остановить (Esc)

# Start again (Enter)
tbfd489be = Запустить снова (Enter)

# Reconnect (Enter)
t06029ac3 = Переподключиться (Enter)

# Font size {size}
t3fc7bcbc = Размер шрифта { $size }

# The pasted text could run commands. Paste again within 5 s to send it anyway.
t6e9aeddb = Вставленный текст может выполнить команды. Вставьте снова в течение 5 с, чтобы всё равно отправить его.

# Logging stopped: {e}
t435e7ac0 = Запись журнала остановлена: { $e }

# Command Palette…
t14aa6ff7 = Палитра команд…

# Snippets…
t2b3c5b61 = Сниппеты…

# Load Environment…
td34b2cc0 = Загрузить окружение…

# Place Config File…
t49f82f0c = Разместить файл конфигурации…

# Keep a File in the Vault…
t25c07703 = Сохранить файл в хранилище…

# Keep {names} on the host
t80142336 = Оставить { $names } на хосте

# Remove {names}
t4efeb00b = Удалить { $names }

# Unload {names}
t362b9a48 = Выгрузить { $names }

# Find…
t1ecb565a = Найти…

# Hide Files
t55bc30ae = Скрыть файлы

# Browse Files (SFTP)
tf41b1da0 = Обзор файлов (SFTP)

# Forward a Port…
te7550adc = Пробросить порт…

# Save Output as Text…
tffbf1682 = Сохранить вывод как текст…

# Save Output as HTML…
t30c151b0 = Сохранить вывод как HTML…

# with colors
te0d866bb = с цветами

# Stop Logging
td281e470 = Остановить журнал

# Start Logging
t72c41b76 = Начать журнал

# Stop AI Reading This Pane
t9880e65f = Запретить AI читать эту панель

# Let AI Read This Pane…
ta9b9606a = Разрешить AI читать эту панель…

# Split Right
t50db06c1 = Разделить вправо

# Split Down
t1165de29 = Разделить вниз

# Close Pane
t21a947cf = Закрыть панель

# {client} may read this pane · {n} min left
ta9958111 = { $client } может читать эту панель · осталось { $n } мин

# {client} wants to reach {host}, whose host key is not in known_hosts: AI activity has it, waiting for you.
tb7c4470c = { $client } хочет подключиться к { $host }, ключа хоста которого нет в known_hosts: запрос на вкладке «Активность AI» и ждёт вас.

# {client} wants to run a command on {host}: AI activity has it, waiting for you.
tc4369c9f = { $client } хочет выполнить команду на { $host }: она на вкладке «Активность AI» и ждёт вас.

# Paused: {client} waits until you let it go on.
t56154080 = Приостановлено: { $client } ждёт, пока вы не разрешите продолжить.

# {client} is using this tab: {n} command so far. | {client} is using this tab: {n} commands so far.
ta805a0f4 =
    { $n ->
        [one] { $client } использует эту вкладку: уже { $n } команда.
        [few] { $client } использует эту вкладку: уже { $n } команды.
        [many] { $client } использует эту вкладку: уже { $n } команд.
       *[other] { $client } использует эту вкладку: уже { $n } команды.
    }

# Let it go on
t6f36d148 = Продолжить

# Take access back
td619baa7 = Отозвать доступ

# No AI client is let in yet: Settings › AI adds one.
tdabeeb56 = AI-клиентов пока нет: добавьте в Настройки › AI.

# Let an AI client read this pane for {n} minutes?
t5bc3e821 = Разрешить AI-клиенту читать эту панель { $n } минут?

# It reads the pane's text: what programs printed, and what you typed at the prompt. It types nothing. You can stop it at any time.
tbabe0f81 = Он читает текст панели: что выводили программы и что вы набирали в приглашении. Он ничего не набирает. Остановить можно в любой момент.

# Config files · {category}
t59edc3e9 = Файлы конфигурации · { $category }

# placed: Enter places it again
taf8f6d41 = размещён: Enter разместит его снова

# {name} · {size} · permissions {mode}
ta22bb64e = { $name } · { $size } · права { $mode }

# Where on {host}
t0f76d445 = Куда на { $host }

# Cannot place {name}: {e}
t1383f29b = Не удалось разместить { $name }: { $e }

# Replace the one placed here until the tab closes
t5ca1c37e = Заменить размещённый здесь до закрытия вкладки

# What was there before still comes back when the tab closes.
t55130ddc = То, что было раньше, вернётся при закрытии вкладки.

# Keep the one placed here
t840a8b5a = Оставить размещённый здесь

# It stays when the tab closes.
tb2bc8f3b = Он останется после закрытия вкладки.

# {path} holds it already.
t3ec4172b = { $path } уже содержит его.

# Place it to stay
t698a38cf = Разместить насовсем

# Place it until the tab closes
t19537c52 = Разместить до закрытия вкладки

# Then it is taken away.
t1302797a = Затем он будет удалён.

# Replace it, keeping the old one
tc95f7291 = Заменить, сохранив старый

# As {path}
tfb10a76a = Как { $path }

# Replace it
t1e17fc0c = Заменить

# The one there now is gone.
t7fa127b9 = Текущий будет потерян.

# Replace the file there until the tab closes
t7e646019 = Заменить файл там до закрытия вкладки

# The one there now is set aside, and comes back when the tab closes.
t8c121382 = Текущий откладывается в сторону и возвращается при закрытии вкладки.

# {path} is there already…
td716b366 = { $path } уже существует…

# Place at {path}…
tdcc97a76 = Разместить в { $path }…

# Placed {name} at {path} until the tab closes.
t59328aae = { $name } размещён в { $path } до закрытия вкладки.

# Placed {name} at {path}.
tfce33e2b = { $name } размещён в { $path }.

# Took away {n} config file left here from before. | Took away {n} config files left here from before.
ta674430e =
    { $n ->
        [one] Удалён { $n } файл конфигурации, оставшийся с прошлого раза.
        [few] Удалено { $n } файла конфигурации, оставшихся с прошлого раза.
        [many] Удалено { $n } файлов конфигурации, оставшихся с прошлого раза.
       *[other] Удалено { $n } файла конфигурации, оставшихся с прошлого раза.
    }

# Left {path} as it is: it changed since it was placed.
tccbb9d92 = { $path } оставлен как есть: он изменился после размещения.

# Kept encrypted as a config file, for this host, up to {max} KB.
tf7742770 = Хранится в зашифрованном виде как файл конфигурации для этого хоста, до { $max } КБ.

# A file on {host} to keep in the vault
t63904f7b = Файл на { $host }, который нужно сохранить в хранилище

# Kept {path} in the vault: see Settings › Config files.
t8589664d = { $path } сохранён в хранилище: см. Настройки › Файлы конфигурации.

# Removing the config files placed…
tbd123099 = Удаление размещённых файлов конфигурации…

# shellwing {plan} is yours on this device.
t747af1aa = shellwing { $plan } теперь ваш на этом устройстве.

# The license key is removed from this device.
t30d0a5c0 = Лицензионный ключ удалён с этого устройства.

# The vault is not open: open it to keep a license key.
tf741233b = Хранилище не открыто: откройте его, чтобы сохранить лицензионный ключ.

# Cannot keep the license key: {e}
t38dd3fb5 = Не удалось сохранить лицензионный ключ: { $e }

# Open a tab first
t6460fddf = Сначала откройте вкладку

# Connect first
t0b55252f = Сначала подключитесь

# Notes for {host}
ta77bd589 = Заметки для { $host }

# Notes · {category}
tbb112cdf = Заметки · { $category }

# The window closed.
t26993482 = Окно закрыто.

# its collection's settings for {names} wait until you allow them, on a tab to it
t3306232b = настройки его коллекции для { $names } ждут вашего разрешения во вкладке этого хоста

# Stop and close
tb789bdac = Остановить и закрыть

# Close the tab?
tc626ae98 = Закрыть вкладку?

# It is still running: closing stops it on the hosts it has not ended on.
t853369a2 = Выполнение ещё идёт: закрытие остановит его на хостах, где оно не завершилось.

# the system's package manager
t11465c20 = системный менеджер пакетов

# the App Store
ta8cbd72e = App Store

# the Microsoft Store
t1df799a1 = Microsoft Store

# shellwing {version} is out: {by} updates it ({command}).
t270e30ba = Вышел shellwing { $version }: обновляется через { $by } ({ $command }).

# shellwing {version} is out: {by} updates it.
t34c8e3f2 = Вышел shellwing { $version }: обновляется через { $by }.

# No folder to download to.
t2bfc1370 = Нет папки для загрузки.

# shellwing {version} is ready: it is installed when you quit, or now with Restart.
t4cc4357e = shellwing { $version } готов: он установится при выходе или сейчас — кнопкой «Перезапустить».

# Restart to update
tbbbbda26 = Перезапустить для обновления

# Update available
t676409df = Доступно обновление

# Downloading… {got} of {total}
taee668c2 = Загрузка… { $got } из { $total }

# Downloading… {got}
t4873b921 = Загрузка… { $got }

# New host…
t13806b73 = Новый хост…

# Manage access…
t4003f650 = Управлять доступом…

# Give its key…
t5f2231e7 = Передать ключ…

# Secrets to change…
tdba41f83 = Секреты для смены…

# shellwing reads your SSH config and keys from this folder, and adds the hosts you trust to known_hosts.
tca1caced = shellwing читает из этой папки ваш конфиг SSH и ключи и добавляет в known_hosts хосты, которым вы доверяете.

# shellwing syncs your vault through this folder.
t43080182 = shellwing синхронизирует ваше хранилище через эту папку.

# shellwing keeps session logs in this folder.
t376f3374 = shellwing хранит журналы сеансов в этой папке.

# shellwing copies your hosts, settings and vault from this folder, shellwing.app's. shellwing.app keeps them too.
tf6a02287 = shellwing копирует ваши хосты, настройки и хранилище из этой папки — папки shellwing.app. В shellwing.app они тоже останутся.

# Copied. Quit shellwing and open it again: it opens with the vault from shellwing.app.
t3d64bce0 = Скопировано. Закройте shellwing и откройте снова: он откроется с хранилищем из shellwing.app.

# Copied, without its key: quit shellwing and open it again, then open the vault with its passphrase or recovery key.
tc0528c95 = Скопировано, но без ключа: закройте shellwing, откройте снова и откройте хранилище парольной фразой или ключом восстановления.

# Over SSH only
t14e43465 = Только по SSH

# Snippets · {category}
t85f58d76 = Сниппеты · { $category }

# Enter · Alt+Enter: {n} pane | Enter · Alt+Enter: {n} panes
t3bbceccc =
    { $n ->
        [one] Enter · Alt+Enter: { $n } панель
        [few] Enter · Alt+Enter: { $n } панели
        [many] Enter · Alt+Enter: { $n } панелей
       *[other] Enter · Alt+Enter: { $n } панели
    }

# Snippet library…
tff254ce3 = Библиотека сниппетов…

# {n} ready command to add | {n} ready commands to add
t134e12f0 =
    { $n ->
        [one] { $n } готовая команда для добавления
        [few] { $n } готовые команды для добавления
        [many] { $n } готовых команд для добавления
       *[other] { $n } готовой команды для добавления
    }

# Open a tab first · Alt+Enter: add…
tcd0bb8f7 = Сначала откройте вкладку · Alt+Enter: добавить…

# Enter types it · Alt+Enter: add…
t7556b445 = Enter вводит её · Alt+Enter: добавить…

# Library · {tool}
t8f5c1ee7 = Библиотека · { $tool }

# Open a tab first: a snippet runs in the focused pane.
t45260fd2 = Сначала откройте вкладку: сниппет выполняется в выбранной панели.

# in this pane
t57139bb8 = в этой панели

# in {n} pane | in {n} panes
tca97c422 =
    { $n ->
        [one] в { $n } панели
        [few] в { $n } панелях
        [many] в { $n } панелях
       *[other] в { $n } панели
    }

# {snippet} · {panes} · {name} ({at} of {total})
t6748f755 = { $snippet } · { $panes } · { $name } ({ $at } из { $total })

# Will run
teaaf5750 = Будет выполнено

# An environment this needs was deleted: edit the snippet.
tb37e7456 = Окружение, нужное этому сниппету, удалено: измените сниппет.

# loaded: Enter loads it again
t1a97d76a = загружено: Enter загрузит снова

# Split the tab first: there is one pane to type in.
t72699bd1 = Сначала разделите вкладку: сейчас в ней одна панель для ввода.

# Close the pane?
tf2b43783 = Закрыть панель?

# The connection to {one} is open; closing ends it.
t7958d376 = Соединение с { $one } открыто; закрытие завершит его.

# {n} connection is open; closing ends it. | {n} connections are open; closing ends them.
tbac763bb =
    { $n ->
        [one] Открыто { $n } соединение; закрытие завершит его.
        [few] Открыто { $n } соединения; закрытие завершит их.
        [many] Открыто { $n } соединений; закрытие завершит их.
       *[other] Открыто { $n } соединения; закрытие завершит их.
    }

# Not allowed: {e}
t839d4e8b = Не разрешено: { $e }

# Cannot open a terminal: {e}
t3ffc1c98 = Не удалось открыть терминал: { $e }

# shellwing cannot lock here: this system has no way to ask that it is you.
t222eeef4 = shellwing не может заблокироваться здесь: в этой системе нет способа подтвердить, что это вы.

# A connection is open; quitting closes it.
tf3732b18 = Соединение открыто; выход закроет его.

# {n} connection is open; quitting closes it. | {n} connections are open; quitting closes them.
td41065cb =
    { $n ->
        [one] Открыто { $n } соединение; выход закроет его.
        [few] Открыто { $n } соединения; выход закроет их.
        [many] Открыто { $n } соединений; выход закроет их.
       *[other] Открыто { $n } соединения; выход закроет их.
    }

# Restart
t2f44ed8c = Перезапустить

# Restart to install the update?
tdab4b0cf = Перезапустить, чтобы установить обновление?

# Quit shellwing?
tfa31f588 = Выйти из shellwing?

# Syncing the notes before quitting…
tb66945de = Синхронизация заметок перед выходом…

# Choose a host on the left to connect.
tf7759ebb = Выберите хост слева, чтобы подключиться.

# Unlock the vault…
tdf659182 = Разблокировать хранилище…

# Snippets, environments and config files are in it.
t1646a763 = Сниппеты, окружения и файлы конфигурации находятся в нём.

# Another tab to {title}
ta46c00f0 = Ещё одна вкладка с { $title }

# Split right, to {title}
tef0930dc = Разделить вправо, с { $title }

# Split down, to {title}
tfe6ae2e4 = Разделить вниз, с { $title }

# Close the tab
t1c6c1637 = Закрыть вкладку

# Stop typing in every pane
tfa86f71a = Прекратить ввод во все панели

# Type in every pane of this tab
t047bdf97 = Вводить во все панели этой вкладки

# All {count} tabs, by host…
t4780291e = Все вкладки ({ $count }), по хостам…

# Find in {title}…
t9f86553f = Найти в { $title }…

# Save the output of {title} as text…
t8947128e = Сохранить вывод { $title } как текст…

# Save the output of {title} as HTML, with colors…
t1c2d8b8c = Сохранить вывод { $title } как HTML, с цветами…

# Stop logging {title}
t87730020 = Остановить журнал { $title }

# Log {title} to a file
t2f1b2b25 = Вести журнал { $title } в файл

# Hide the files
td567c539 = Скрыть файлы

# Files on {title}
t13c5bc91 = Файлы на { $title }

# Forward a port through {title}…
t9f033387 = Пробросить порт через { $title }…

# Unload environment: {names}
tbe80f7b5 = Выгрузить окружение: { $names }

# Run on hosts…
t8ceaeff0 = Выполнить на хостах…

# Change theme…
t85a401b4 = Сменить тему…

# Hide the host list
td7560c88 = Скрыть список хостов

# Show the host list
t4754a8f9 = Показать список хостов

# Saved passwords and passphrases…
tdfc17c92 = Сохранённые пароли и парольные фразы…

# Lock the vault
tc05449a1 = Заблокировать хранилище

# Lock shellwing
ta4580143 = Заблокировать shellwing

# Sync now with {place}
t8aad97ad = Синхронизировать с { $place }

# Secrets to change in {name}…
t6dbdbc5f = Секреты для смены в коллекции { $name }…

# Somebody who lost access could read them
t19bcc0de = Их мог прочитать тот, кто потерял доступ

# Manage access to {name}…
t56bf0afe = Управлять доступом к коллекции { $name }…

# Who may connect, edit or manage it
t63fb49f5 = Кто может подключаться, изменять её или управлять ею

# Give the key of {name}…
t57ffca8e = Передать ключ коллекции { $name }…

# To the people granted it who wait for it
tee158d1d = Тем, у кого есть доступ и кто ждёт ключ

# Sync passwords with a folder…
t74de6b57 = Синхронизировать пароли через папку…

# Sync passwords with a server…
tc73a9bf6 = Синхронизировать пароли через сервер…

# Restart to install shellwing {version}
taadea299 = Перезапустить, чтобы установить shellwing { $version }

# shellwing {version} is out…
tab699ac8 = Вышел shellwing { $version }…

# Check for updates
t70ad7706 = Проверить обновления

# New group…
t2c0113fa = Новая группа…

# Undo import from {app}
t971f8deb = Отменить импорт из { $app }

# Edit host {name}…
te6b404e6 = Изменить хост { $name }…

# Edit hosts.toml
tbfa1762c = Изменить hosts.toml

# Edit config.toml
tf108a14d = Изменить config.toml

# No snippet for this host: add one in Settings › Snippets.
tdd2847bb = Для этого хоста нет сниппетов: добавьте в Настройки › Сниппеты.

# No config file for this host: add one in Settings › Config files.
t4b38a37d = Для этого хоста нет файлов конфигурации: добавьте в Настройки › Файлы конфигурации.

# No environment for this host: add one in Settings › Environments.
t1b95315b = Для этого хоста нет окружения: добавьте в Настройки › Окружения.

# This host uses the theme `{t}` from hosts.toml; change it there.
td55512c8 = Этот хост использует тему `{ $t }` из hosts.toml; измените её там.

# Synced {n} change from other devices. | Synced {n} changes from other devices.
tffe9e6a0 =
    { $n ->
        [one] Получено { $n } изменение с других устройств.
        [few] Получено { $n } изменения с других устройств.
        [many] Получено { $n } изменений с других устройств.
       *[other] Получено { $n } изменения с других устройств.
    }

# A note was changed on two devices: the other version is kept as {title}.
t9024ea9c = Заметка изменена на двух устройствах: другая версия сохранена как { $title }.

# {n} note was changed on two devices: the other version is kept beside it. | {n} notes were changed on two devices: the other versions are kept beside them.
tbe970732 =
    { $n ->
        [one] { $n } заметка изменена на двух устройствах: другая версия сохранена рядом.
        [few] { $n } заметки изменены на двух устройствах: другие версии сохранены рядом.
        [many] { $n } заметок изменено на двух устройствах: другие версии сохранены рядом.
       *[other] { $n } заметки изменено на двух устройствах: другие версии сохранены рядом.
    }

# Somebody lost access to {name}: its key is replaced. Change what they could read: Secrets to change in {name}, in the palette.
t6b22b8e8 = Кто-то потерял доступ к коллекции { $name }: её ключ заменён. Смените то, что он мог прочитать: «Секреты для смены в коллекции { $name }» в палитре.

# Somebody lost access to {name}: its key is replaced.
t189f91dc = Кто-то потерял доступ к коллекции { $name }: её ключ заменён.

# Another device started over at {place}: this device stopped syncing there. Connect again in Settings › Sync to join the vault there.
tc6181798 = Другое устройство начало заново в { $place }: это устройство прекратило синхронизацию там. Подключитесь снова в Настройки › Синхронизация, чтобы присоединиться к хранилищу там.

# Sync: {e}
t8cb8c8c3 = Синхронизация: { $e }

# The other device refused to let this one in.
t1d4ed983 = Другое устройство отказалось впустить это.

# No device let this one in within 10 minutes. Ask again, or use the recovery key.
t410f845d = Ни одно устройство не впустило это в течение 10 минут. Запросите снова или используйте ключ восстановления.

# Pairing: {e}
te7df26f8 = Сопряжение: { $e }

# Let {device} into this vault?
tfab743ab = Впустить { $device } в это хранилище?

# It gets everything the vault holds: passwords, keys, snippets and hosts. Approve only if {device} shows the code {code}.
tc6029096 = Оно получит всё содержимое хранилища: пароли, ключи, сниппеты и хосты. Подтверждайте, только если { $device } показывает код { $code }.

# Approve
te6edf55a = Подтвердить

# The vault is locked
t78b7a6ee = Хранилище заблокировано

# Its passphrase opens it, or its recovery key (13 groups of four). Esc leaves it locked: Unlock the vault, in the palette, asks again.
t5eb207c8 = Его открывает парольная фраза или ключ восстановления (13 групп по четыре). Esc оставляет его заблокированным: «Разблокировать хранилище…» в палитре запросит снова.

# The system keychain lost the vault's key
t444b9525 = Системная связка ключей потеряла ключ хранилища

# Its recovery key (13 groups of four) opens it, and puts the key back in the keychain.
ta628efeb = Ключ восстановления (13 групп по четыре) открывает его и возвращает ключ в связку ключей.

# {name} is asking
ta753cd6b = { $name } запрашивает

# Or type the passphrase here.
tb78be92d = Или введите парольную фразу здесь.

# The vault's passphrase, or its recovery key
t81044cdb = Парольная фраза хранилища или ключ восстановления

# The recovery key
tbaa8dc18 = Ключ восстановления

# The vault is open.
t3773d56a = Хранилище открыто.

# Not opened that way: {e}
t7693053c = Так не открылось: { $e }

# Type it again
ta4c19926 = Введите ещё раз

# To be sure of it.
te7d01782 = Для проверки.

# There is no system keychain to keep the vault's key
t04970b55 = Нет системной связки ключей для хранения ключа хранилища

# A passphrase keeps it instead: you type it when shellwing starts. At least {min} characters. Esc: no saved passwords, keys or sync this time.
t2fd0f1b3 = Вместо неё его защитит парольная фраза: вы вводите её при запуске shellwing. Не менее { $min } символов. Esc: на этот раз без сохранённых паролей, ключей и синхронизации.

# A passphrase for the vault
t25841dd8 = Парольная фраза для хранилища

# It opens the vault where the system keychain cannot. At least {min} characters.
tf7ebf632 = Она открывает хранилище там, где не может системная связка ключей. Не менее { $min } символов.

# Easy to guess: strength {strength} of 4
tfef8d16e = Легко подобрать: надёжность { $strength } из 4

# Someone with this computer's files could find it and open the vault. Type it again to keep it, or type a stronger one instead: several unrelated words work well.
t1c53c624 = Тот, кто получит файлы этого компьютера, сможет её подобрать и открыть хранилище. Введите её ещё раз, чтобы оставить, или введите вместо неё более надёжную: хорошо подходят несколько несвязанных слов.

# For this computer only
t74f54351 = Только для этого компьютера

# It keeps the vault's key here, and never leaves it. What syncs is sealed with other keys: the recovery key, and the sync passphrase if one is set.
t2b0ec831 = Она хранит здесь ключ хранилища и никогда не покидает этот компьютер. То, что синхронизируется, запечатано другими ключами: ключом восстановления и, если задана, парольной фразой синхронизации.

# A passphrase
tf2500b30 = Парольная фраза

# That does not open it: {e}.
tdcd34ef8 = Не открывает: { $e }.

# The vault stays locked: {e}
t05ea3b39 = Хранилище остаётся заблокированным: { $e }

# Too short: at least {min} characters.
tff7b3675 = Слишком короткая: не менее { $min } символов.

# The two were not the same.
t60aece29 = Значения не совпали.

# Recovery key
t02904a59 = Ключ восстановления

# Enter copies
t4cc7b1ae = Enter копирует

# Write this key down and keep it safe.
t86925e9b = Запишите этот ключ и храните его надёжно.

# It opens the vault if the passphrase is forgotten; Settings › Vault shows it again.
t1de04861 = Он открывает хранилище, если парольная фраза забыта; его снова можно посмотреть в Настройки › Хранилище.

# The vault is ready; its passphrase keeps it.
t41eb3235 = Хранилище готово; его защищает парольная фраза.

# The passphrase opens the vault too now.
tb612b2c2 = Теперь хранилище открывает и парольная фраза.

# No passphrase set: {e}
t41c038bf = Парольная фраза не задана: { $e }

# A passphrase that joins new devices
tde75a705 = Парольная фраза для подключения новых устройств

# Typed on a new device that syncs the same folder, instead of the recovery key. Anyone who can read the folder can try to guess it: four or more unrelated words, at least {min} characters.
t703339bb = Вводится на новом устройстве, синхронизирующем ту же папку, вместо ключа восстановления. Любой, кто может читать папку, может попытаться её подобрать: четыре или более несвязанных слова, не менее { $min } символов.

# A sync passphrase
ta0a73805 = Парольная фраза синхронизации

# {place} lets a passphrase join its vault
t2ac4c55f = { $place } позволяет подключаться к хранилищу по парольной фразе

# The one set on a device that syncs (Settings › Sync). Secrets saved here are kept and merged.
t14a40721 = Та, что задана на синхронизирующем устройстве (Настройки › Синхронизация). Сохранённые здесь секреты сохраняются и объединяются.

# The sync passphrase
t9fb2f5f5 = Парольная фраза синхронизации

# Too easy to guess (strength {strength} of 4; 3 is needed). Several unrelated words work well.
tb51562c6 = Слишком легко подобрать (надёжность { $strength } из 4; нужно 3). Хорошо подходят несколько несвязанных слов.

# Not set: this device does not sync.
t3aadb1e5 = Не задана: это устройство не синхронизируется.

# Setting the sync passphrase…
tbf6d3ccf = Установка парольной фразы синхронизации…

# New devices can join with the sync passphrase now.
t2bd178bc = Теперь новые устройства могут подключаться по парольной фразе синхронизации.

# Not set: {e}
t8229a0e7 = Не задано: { $e }

# Joining…
taa884c51 = Подключение…

# Cannot join: {e}
t6d9d6813 = Не удалось подключиться: { $e }

# Approve it on a device that syncs
t70c052c8 = Подтвердите на синхронизирующем устройстве

# That device asks whether to let this one in; you check both show the same code.
tb533a5e4 = То устройство спросит, впустить ли это; убедитесь, что на обоих показан один и тот же код.

# Type the recovery key
te9ca27fa = Введите ключ восстановления

# The 13 groups of four from when syncing started.
t23f96b77 = 13 групп по четыре, полученные при начале синхронизации.

# Type the sync passphrase
t8cd53b17 = Введите парольную фразу синхронизации

# The one a device that syncs set to let new devices join.
taf23bf2b = Та, что задана на синхронизирующем устройстве для подключения новых устройств.

# Start over here
taae11fcb = Начать заново здесь

# Delete the vault there, for every device, and sync this one instead.
t2f052f15 = Удалить там хранилище для всех устройств и синхронизировать вместо него это.

# {folder} holds a vault from another device: join it
t3ef84906 = В { $folder } хранилище с другого устройства: подключитесь к нему

# It is deleted for every device. The devices that sync there stop syncing, and join the vault from here again. What each device holds stays on it.
t4724ef65 = Оно удаляется для всех устройств. Устройства, которые синхронизируются там, прекращают синхронизацию и снова присоединяются к хранилищу отсюда. То, что есть на каждом устройстве, на нём и останется.

# Delete and start over
t09c44b27 = Удалить и начать заново

# Delete the vault at {place}?
tf1213c1e = Удалить хранилище в { $place }?

# Starting over…
t977f653f = Начинаем заново…

# Cannot sync: {e}
td3aecb42 = Не удалось синхронизировать: { $e }

# Code {code}
t0e7c074b = Код { $code }

# {device} asks whether to let this device in. Approve there if it shows this same code.
t24c15ff5 = { $device } спрашивает, впустить ли это устройство. Подтвердите там, если показан этот же код.

# Waiting for a device that syncs
t6e41520f = Ожидание синхронизирующего устройства

# Open shellwing on a device that syncs this folder: it asks whether to let this one in. Esc cancels.
ted2b04ee = Откройте shellwing на устройстве, синхронизирующем эту папку: оно спросит, впустить ли это. Esc — отмена.

# Sync with this folder
t8eb0599a = Синхронизировать с этой папкой

# Cannot keep the password: {e}
tcf7fa2ce = Не удалось сохранить пароль: { $e }

# it is still opening
tdc19bf2a = оно ещё открывается

# Cannot sync: the vault: {why}.
tad5847da = Не удалось синхронизировать: хранилище: { $why }.

# This vault synced with another Microsoft account here
t2a5f6a77 = Это хранилище синхронизировалось здесь с другой учётной записью Microsoft

# Your devices sync through one Microsoft account's OneDrive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t09c91085 = Ваши устройства синхронизируются через OneDrive одной учётной записи Microsoft. Если вы имели в виду прежнюю, войдите с ней; { $account } — другая учётная запись, и ваших других устройств там нет.

# Not connected: another Microsoft account.
teaa1105d = Нет подключения: другая учётная запись Microsoft.

# This vault synced with another Dropbox account here
t6eac4fcd = Это хранилище синхронизировалось здесь с другой учётной записью Dropbox

# Your devices sync through one Dropbox account. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t6eefe9fd = Ваши устройства синхронизируются через одну учётную запись Dropbox. Если вы имели в виду прежнюю, войдите с ней; { $account } — другая учётная запись, и ваших других устройств там нет.

# Not connected: another Dropbox account.
t50118333 = Нет подключения: другая учётная запись Dropbox.

# This vault synced with another Google account here
t034ab2ca = Это хранилище синхронизировалось здесь с другим аккаунтом Google

# Your devices sync through one Google account's Drive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t081948c0 = Ваши устройства синхронизируются через Диск одного аккаунта Google. Если вы имели в виду прежний, войдите с ним; { $account } — другой аккаунт, и ваших других устройств там нет.

# Not connected: another Google account.
t49ca10e8 = Нет подключения: другой аккаунт Google.

# Use {account}
t6031bd93 = Использовать { $account }

# Connecting to {place}…
tea99befd = Подключение к { $place }…

# What the vault keeps there is encrypted, but anyone can see how many hosts it holds and when your devices sync. A private repository is safer.
t5376e59a = То, что хранилище держит там, зашифровано, но любой может увидеть, сколько в нём хостов и когда синхронизируются ваши устройства. Приватный репозиторий надёжнее.

# Use another repository
tbbd1ade5 = Использовать другой репозиторий

# Anyone can read this repository
t8df04abb = Этот репозиторий может прочитать любой

# Not connected: anyone can read this repository.
t649a5b7d = Нет подключения: этот репозиторий может прочитать любой.

# Connecting…
t4d2cf951 = Соединение…

# The vault: {why}.
t775cecf8 = Хранилище: { $why }.

# Joined: this device syncs with {place}.
t8992145b = Подключено: это устройство синхронизируется с { $place }.

# Cannot save where the vault syncs: {e}
t7eec807c = Не удалось сохранить в месте синхронизации хранилища: { $e }

# {folder} holds a vault from another device.
tccddb8cb = В { $folder } хранилище с другого устройства.

# Type its recovery key to share it. Secrets saved here are kept and merged.
t7915bff9 = Введите его ключ восстановления, чтобы использовать его совместно. Сохранённые здесь секреты сохраняются и объединяются.

# That recovery key does not open it.
t2418fa69 = Этот ключ восстановления не открывает его.

# Check each group of four; letters and case do not need to be exact.
t6a984230 = Проверьте каждую группу из четырёх; буквы и регистр не обязаны совпадать точно.

# Recovery key: XXXX-XXXX-…
t931d6f73 = Ключ восстановления: XXXX-XXXX-…

# Connected
t7bf69370 = Подключённые

# Other hosts · connected first
t63758b2c = Другие хосты · сначала подключённые

# Install {key} on…
t80b2a794 = Установить { $key } на…

# {key} goes on here once connected.
t02f786c3 = { $key } будет установлен сюда после подключения.

# no config directory
t33e2c7cb = нет каталога конфигурации

# {host} signs in with {key} from now on.
t054dfae0 = { $host } теперь входит с { $key }.

# Cannot edit hosts.toml: {e}
t917924da = Не удалось изменить hosts.toml: { $e }

# Saved {name}.
t966c9f6d = { $name } сохранён.

# Collections need syncing with a shellwing server.
t2c569ab8 = Коллекциям нужна синхронизация с сервером shellwing.

# Cannot list who waits: {e}
t27666c65 = Не удалось получить список ожидающих: { $e }

# Fingerprint {fingerprint}: compare it with the one on their Profile page, then give.
te5720513 = Отпечаток { $fingerprint }: сверьте его с отпечатком на странице «Профиль» пользователя, затем передайте ключ.

# Suspended in the organization: they can have it once they are back.
t52d41370 = Приостановлен в организации: сможет получить ключ, когда вернётся.

# Has no encryption key yet: they sync the shellwing app with the server once.
t7c7319f3 = Ещё нет ключа шифрования: пользователю нужно один раз синхронизировать приложение shellwing с сервером.

# Everybody with access holds the key.
td9e661ee = Ключ есть у всех, у кого есть доступ.

# Give the key of {name} to whom?
t2cdda213 = Кому передать ключ коллекции { $name }?

# Cannot read who has access: {e}
t5566362d = Не удалось прочитать, у кого есть доступ: { $e }

# {permission}, a group
t7a59c6dc = { $permission }, группа

# Grant somebody…
td007775d = Выдать доступ…

# A person or a group of the organization
tf1974207 = Пользователь или группа организации

# Who has access to {name}
t7a73df49 = У кого есть доступ к коллекции { $name }

# Owner: has Manage already
t430fba35 = Владелец: уже есть «Управлять»

# Suspended: has it once active again
td816223c = Приостановлен: получит доступ, когда снова станет активным

# A group: everybody in it
t185fe798 = Группа: все её участники

# Everybody of the organization has access already.
t65fbe8e5 = Доступ уже есть у всех в организации.

# Grant {name} to whom?
tc1a460bb = Кому выдать доступ к коллекции { $name }?

# {detail} · now
t9ca9aebd = { $detail } · сейчас

# Take access away
t095b309e = Отозвать доступ

# The collection gets a new key, which they never have
tf16d52b6 = Коллекция получает новый ключ, которого у него никогда не будет

# What may {who} do in {name}?
tcfce5912 = Что может { $who } в коллекции { $name }?

# {who} no longer has access to {name}.
tc39eb663 = У { $who } больше нет доступа к коллекции { $name }.

# {who} has {permission} on {name} now.
tf84e42da = Теперь у { $who } есть право «{ $permission }» в коллекции { $name }.

# {who} has {permission} on {name}. Give them its key once they wait for it: Give the key of {name}, in the palette.
t73393a50 = У { $who } есть право «{ $permission }» в коллекции { $name }. Передайте ключ, когда пользователь будет его ждать: «Передать ключ коллекции { $name }» в палитре.

# Access was not changed: {e}
tdf3aeb2c = Доступ не изменён: { $e }

# All changed: take this list away
tc0346301 = Всё сменено: убрать этот список

# Change each where it is used, then here in the collection.
t4e94b74c = Смените каждый там, где он используется, затем здесь, в коллекции.

# Somebody who lost access to {name} could read these: change them
t4bd96d3f = Это мог прочитать тот, кто потерял доступ к коллекции { $name }: смените

# {name} has the key of {collection} now.
t4dd83f7b = Теперь у { $name } есть ключ коллекции { $collection }.

# The key was not given: {e}
t9260982f = Ключ не передан: { $e }

# Saved the group {name}.
t58507cbd = Группа { $name } сохранена.

# Deleted the group {name}.
t2dbe70db = Группа { $name } удалена.

# Imported {n} host from {app}. | Imported {n} hosts from {app}.
t57e0e370 =
    { $n ->
        [one] Импортирован { $n } хост из { $app }.
        [few] Импортировано { $n } хоста из { $app }.
        [many] Импортировано { $n } хостов из { $app }.
       *[other] Импортировано { $n } хоста из { $app }.
    }

# {n} left out. | {n} left out.
t96ae7881 =
    { $n ->
        [one] Пропущен { $n }.
        [few] Пропущено { $n }.
        [many] Пропущено { $n }.
       *[other] Пропущено { $n }.
    }

# The palette can undo it.
t21bfdf84 = Отменить можно из палитры.

# The import from {app} is undone.
t5f37b9b7 = Импорт из { $app } отменён.

# Session logs need Plus.
t02e04eec = Для журналов сеансов нужен Plus.

# Port 8080 here reaches localhost:80 as the server sees it.
t51796bc3 = Порт 8080 здесь ведёт на localhost:80 с точки зрения сервера.

# Port 9000 on the server reaches localhost:3000 here.
t79226dc9 = Порт 9000 на сервере ведёт на localhost:3000 здесь.

# A SOCKS proxy on port 1080 here; connections go out from the server.
t8be5905e = SOCKS-прокси на порту 1080 здесь; соединения выходят с сервера.

# For this tab, until it is closed
tfe049b9e = Для этой вкладки, пока она не закрыта

# To forward on every connection, add it to the host's forward list in hosts.toml.
te97c1f00 = Чтобы пробрасывать при каждом подключении, добавьте его в список пробросов хоста в hosts.toml.

# Syncing. Write this key down and keep it safe.
t967ce868 = Синхронизация идёт. Запишите этот ключ и храните его надёжно.

# The key of the synced vault.
te0a56fe7 = Ключ синхронизируемого хранилища.

# Another device needs it to join; it also opens the vault if this device is lost.
ta32e11fd = Он нужен другому устройству для подключения; он также открывает хранилище, если это устройство потеряно.

# the vault is still opening
t0cf7277a = хранилище ещё открывается

# No saved passwords: {why}.
tf97d3647 = Нет сохранённых паролей: { $why }.

# Password for {target}
t2cd4c302 = Пароль для { $target }

# Enter to forget
t7512451f = Enter — забыть

# Passphrase of {key_path}
t328fcceb = Парольная фраза { $key_path }

# Cannot read the vault: {e}
taee646ba = Не удалось прочитать хранилище: { $e }

# Nothing saved yet: after a password works, the pane offers to save it.
t586cd916 = Пока ничего не сохранено: когда пароль подойдёт, панель предложит сохранить его.

# Pairing cancelled.
t9bf01ace = Сопряжение отменено.

# Cannot take the list away: {e}
t65900621 = Не удалось убрать список: { $e }

# Forgotten.
te8ff7bb9 = Забыто.

# Theme: {name}
ted8446cd = Тема: { $name }

# Cannot read the key: {e}
t744465b3 = Не удалось прочитать ключ: { $e }

# the system keychain does not hold the vault's key: without a passphrase, only the recovery key would open it
td554dbfe = системная связка ключей не хранит ключ хранилища: без парольной фразы его открыл бы только ключ восстановления

# The vault opens with the system keychain alone now.
t5426fdee = Теперь хранилище открывается только системной связкой ключей.

# Passphrase kept: {e}.
tcc4fe4d2 = Парольная фраза сохранена: { $e }.

# Presence
t834965a4 = Присутствие

# {name} opens the vault now, as its passphrase does.
t30f109d1 = Теперь { $name } открывает хранилище, как и парольная фраза.

# {name} no longer opens the vault.
t92f8fdac = { $name } больше не открывает хранилище.

# The vault is locked.
tc91b8040 = Хранилище заблокировано.

# The vault cannot lock: the system keychain opens it, or it has no passphrase.
t2e6801fd = Хранилище нельзя заблокировать: его открывает системная связка ключей или у него нет парольной фразы.

# The vault's key is out of the system keychain: each start asks for the passphrase.
tc8dd0fb9 = Ключ хранилища удалён из системной связки ключей: при каждом запуске запрашивается парольная фраза.

# The key stays in the keychain: {e}.
tdbb24cfc = Ключ остаётся в связке ключей: { $e }.

# New devices join with the recovery key, or by approving them.
t4b5eba19 = Новые устройства подключаются по ключу восстановления или после подтверждения.

# Not stopped: {e}
t3ea0b584 = Не остановлено: { $e }

# The system keychain keeps the vault's key now.
tbdfd4327 = Теперь ключ хранилища хранится в системной связке ключей.

# Stopped syncing. What is there and the secrets here are kept.
t4ba0ed42 = Синхронизация остановлена. Данные там и секреты здесь сохранены.

# Cannot create the file: {e}
te92446ce = Не удалось создать файл: { $e }

# No config directory.
t16df9b1f = Нет каталога конфигурации.

# The vault locked: {n} minute without use. | The vault locked: {n} minutes without use.
t9abc648a =
    { $n ->
        [one] Хранилище заблокировано: { $n } минуту без использования.
        [few] Хранилище заблокировано: { $n } минуты без использования.
        [many] Хранилище заблокировано: { $n } минут без использования.
       *[other] Хранилище заблокировано: { $n } минуты без использования.
    }

# Passwords cannot be saved: {p}
t1ce3459e = Пароли нельзя сохранять: { $p }

# this computer
t7d16e2ca = этот компьютер

# Local terminal
t50537e20 = Локальный терминал

# Typing goes to {listening} of {n} pane. Click a pane's badge to leave it out or bring it back. | Typing goes to {listening} of {n} panes. Click a pane's badge to leave it out or bring it back.
t3023d2ae =
    { $n ->
        [one] Ввод идёт в { $listening } из { $n } панели. Щёлкните значок панели, чтобы исключить её или вернуть.
        [few] Ввод идёт в { $listening } из { $n } панелей. Щёлкните значок панели, чтобы исключить её или вернуть.
        [many] Ввод идёт в { $listening } из { $n } панелей. Щёлкните значок панели, чтобы исключить её или вернуть.
       *[other] Ввод идёт в { $listening } из { $n } панели. Щёлкните значок панели, чтобы исключить её или вернуть.
    }

# Stop ({keys})
t6ae11828 = Остановить ({ $keys })

# This computer
tfa0d176a = Этот компьютер

# Favorites
t7c2c53ba = Избранное

# read only
t0d7ec241 = только чтение

# waiting for its key
tb827ed42 = ожидает ключ

# Shared · {org}
t280d0e57 = Общие · { $org }

# Shared
teb0bbef4 = Общие

# find a host, connect, run an action
t4b795631 = найти хост, подключиться, выполнить действие

# a new tab
t8ed35e75 = новая вкладка

# close the tab
teb891a97 = закрыть вкладку

# next tab
ta7702de7 = следующая вкладка

# go to a tab
tf70ede40 = перейти на вкладку

# show or hide the host list
t9489dcc2 = показать или скрыть список хостов

# Choose a host on the left to connect
t8354c717 = Выберите хост слева, чтобы подключиться

# or press {keys} to find one, or to connect to user@host
t4f67c373 = или нажмите { $keys }, чтобы найти его или подключиться к user@host

# Added by {client}, {date}
t54bde893 = Добавлено: { $client }, { $date }

# Connects to its hosts; cannot change them
t316bd4ec = Подключается к её хостам; не может их изменять

# Changes its hosts
t8d9014d3 = Изменяет её хосты

# Manage
td7aff116 = Управлять

# Edits, grants access and gives the key
t7c52884e = Изменяет, выдаёт доступ и передаёт ключ

# Shared in {org}: everybody granted it sees its hosts, end-to-end encrypted.
t2b0a441e = Общая в { $org }: её хосты видят все, у кого есть доступ; сквозное шифрование.

# Shared in an organization: everybody granted it sees its hosts, end-to-end encrypted.
tb7742f20 = Общая в организации: её хосты видят все, у кого есть доступ; сквозное шифрование.

# Runs a command on this computer to connect: {command}
tb315c6bd = Запускает команду на этом компьютере для подключения: { $command }

# Goes through {hosts} first, as this computer knows them
t819b0018 = Сначала идёт через { $hosts }, как их знает этот компьютер

# Forwards ports: {forward}
tde2adb5a = Перенаправляет порты: { $forward }

# Lets the host use your ssh-agent while connected
t848bef88 = Разрешает хосту пользоваться вашим ssh-agent, пока вы подключены

# Lets its programs open windows here and read your keyboard (trusted X11)
ted3d4c0e = Разрешает его программам открывать здесь окна и читать вашу клавиатуру (доверенный X11)

# Lets its programs open windows here (X11)
t7d003faa = Разрешает его программам открывать здесь окна (X11)

# Takes the host's key the first time without asking you
tbda4f1d9 = Принимает ключ хоста в первый раз, не спрашивая вас

# Types a command into its shell once connected: {command}
t0a40f947 = Вводит команду в его оболочку после подключения: { $command }

# Name: another host has this name.
tcf956656 = Имя: другой хост уже называется так.

# Alias: another host uses this.
t6d4194b8 = Алиас: он уже используется другим хостом.

# The command is {size} KB; {max} KB at most.
ta78b9fbd = Команда занимает { $size } КБ; не больше { $max } КБ.

# {name}: a name takes {max} characters at most.
t190cce46 = { $name }: имя — не больше { $max } символов.

# {name} is {size} KB; a value takes {max} KB at most.
t8a0064ca = { $name } занимает { $size } КБ; значение — не больше { $max } КБ.

# {count} variables; {max} at most.
t1c9f770c = Переменных: { $count }; не больше { $max }.

# The variables come to {size} KB; {max} KB at most.
tdbf76954 = Переменные занимают { $size } КБ; не больше { $max } КБ.

# The file is {size} KB; {max} KB at most.
tf2bc7ef2 = Файл занимает { $size } КБ; не больше { $max } КБ.

# The note is {size} KB; {max} KB at most.
td5e1ea7c = Заметка занимает { $size } КБ; не больше { $max } КБ.

# The image is {size} KB; {max} KB at most.
t7bb41ed9 = Изображение занимает { $size } КБ; не больше { $max } КБ.

# The note's images come to {size} MB; {max} MB at most.
t085c57f3 = Изображения заметки занимают { $size } МБ; не больше { $max } МБ.

# Not an image that can be kept: a PNG or a JPEG.
tccae79a4 = Это не изображение, которое можно сохранить: нужен PNG или JPEG.

# The shell did not take the variables: it is not at its prompt, or not a POSIX shell (sh, bash, zsh).
ta1a9b215 = Оболочка не приняла переменные: она не на приглашении или это не POSIX-оболочка (sh, bash, zsh).

# It has no variables.
t0993a534 = В нём нет переменных.

# With the ones loaded, that comes to {size} KB; a shell takes {max} KB at most: unload one first.
t3883bd87 = Вместе с загруженными это { $size } КБ; оболочка принимает не больше { $max } КБ: сначала выгрузите одно.

# Server
t6d7302f2 = Сервер

# Database
tf09430d8 = База данных

# Web
t72645431 = Веб

# Container
tb23d4718 = Контейнер

# Firewall
tce907b11 = Файрвол

# Router
t922ed124 = Маршрутизатор

# Storage
t34eddf06 = Хранилище

# Home network
t674f73a8 = Домашняя сеть

# Compute
t5bc0161a = Вычисления

# Mail
t53707c4e = Почта

# Desktop
t64215c53 = Рабочий стол

# Bastion
tad4e4b8f = Бастион

# Test
t2ffcbe05 = Тест

# Sync through a folder, WebDAV, S3, Git or a shellwing server; up to {count} hosts given to AI.
tdb330614 = Синхронизация через папку, WebDAV, S3, Git или сервер shellwing; AI можно предоставить до { $count } хостов.

# Sync through Google Drive, OneDrive, iCloud and Dropbox too, and AI and session logs without limits.
t6ac3c7f4 = Синхронизация также через Google Drive, OneDrive, iCloud и Dropbox, а AI и журналы сеансов — без ограничений.

# Plus, with shellwing cloud.
tec960429 = Всё из Plus, плюс shellwing cloud.

# Pro for an organization, by the person.
td589724e = Pro для организаций, с оплатой за каждого человека.

# Trial, until {day}
te47bf0ad = Пробный период, до { $day }

# Until {day}
t78539927 = До { $day }

# Ended {day}: it keeps working until {until}.
taa03ef53 = Срок истёк { $day }: работает до { $until }.

# Ended {day}: Free since {since}.
t2339fb55 = Срок истёк { $day }: Free с { $since }.

# This is not a valid shellwing license key.
tb120175c = Это не действительный лицензионный ключ shellwing.

# this device syncs with no shellwing server: connect one in Settings › Sync
t10561845 = это устройство не синхронизируется ни с одним сервером shellwing: подключите его в Настройки › Синхронизация

# this device is not signed in to the server: connect again in Settings › Sync
t0ce953a7 = это устройство не вошло на сервер: подключитесь снова в Настройки › Синхронизация

# every host
t444612de = все хосты

# changes arrive at once
tef9f1437 = изменения приходят сразу

# connecting; checked every minute meanwhile
t58ac831c = подключение; пока проверяется каждую минуту

# checked every 30 seconds while open
t2933ae50 = проверяется каждые 30 секунд, пока открыто

# busy; checked again in {n} minute | busy; checked again in {n} minutes
tb198727a =
    { $n ->
        [one] занято; повторная проверка через { $n } минуту
        [few] занято; повторная проверка через { $n } минуты
        [many] занято; повторная проверка через { $n } минут
       *[other] занято; повторная проверка через { $n } минуты
    }

# checked every minute
tb90fdfdb = проверяется каждую минуту

# its password is not saved on this device: connect again in Settings › Sync
td2fdfc60 = его пароль не сохранён на этом устройстве: подключитесь снова в Настройки › Синхронизация

# {title} (from {device})
t63a0d436 = { $title } (с устройства { $device })

# {title} (from another device)
t0e55da75 = { $title } (с другого устройства)

# hosts not synced: {e}
te7d5212e = хосты не синхронизированы: { $e }

# settings not synced: {e}
tf8592ea2 = настройки не синхронизированы: { $e }

# settings not written: {e}
t60f438b7 = настройки не записаны: { $e }

# hosts not written: {e}
t00f3a4eb = хосты не записаны: { $e }

# Where it goes: a file's path from / or from ~/, such as ~/.kube/config.
t37ca034c = Куда он попадёт: путь к файлу, начинающийся с / или с ~/, например ~/.kube/config.

# Nothing is at {path}.
ta5cf42ea = По пути { $path } ничего нет.

# This host is not one of yours to change.
t0f1f752a = Этот хост не ваш: изменить его нельзя.

# This host runs a command after connecting: add tmux to it in the host's settings.
t0885207b = Этот хост выполняет команду после подключения: добавьте в неё tmux в настройках хоста.

# They do not wait for its key any more.
tf982de37 = Пользователь больше не ждёт ключ.

# Address: an address is needed.
t3f9c8dd7 = Адрес: нужно указать адрес.

# Address: no spaces.
t1a9d2c69 = Адрес: без пробелов.

# Alias: no spaces.
t240468fd = Алиас: без пробелов.

# Port: 1 to 65535.
t48e7bff2 = Порт: от 1 до 65535.

# User: no spaces.
t7b146164 = Пользователь: без пробелов.

# Key: choose a key.
t96503d0f = Ключ: выберите ключ.

# Keepalive: seconds, 0 to 3600 (0: none).
t868fa0cd = Keepalive: секунды, от 0 до 3600 (0 — отключено).

# Jump: a host cannot jump through itself.
tf5b576a7 = Промежуточный хост: хост не может быть промежуточным для самого себя.

# Forward {forward}: {e}
t575e8c34 = Проброс { $forward }: { $e }

# the password for {target}
t33a923dd = пароль для { $target }

# the passphrase of {path}
t847f4536 = парольную фразу { $path }

# A full-screen program is running: leave it, then try again.
t1dca493f = Запущена полноэкранная программа: выйдите из неё и повторите попытку.

# iCloud did not send a sign-in back: sign in again.
t74f14cc8 = iCloud не вернул вход: войдите снова.

# Another device started over at {place}: this phone stopped syncing there. Connect again to join the vault there.
tcf615a6b = Другое устройство начало заново в { $place }: этот телефон прекратил синхронизацию там. Подключитесь снова, чтобы присоединиться к хранилищу там.

# iCloud is not available here.
t7f6937e9 = iCloud здесь недоступен.

# The vault is locked: open it in Settings, under Vault.
t7c6654d9 = Хранилище заблокировано: откройте его в Настройках, в разделе «Хранилище».

# A native SSH client for iPhone, iPad, Android, Linux, macOS and Windows.
tbe5acf9e = Нативный SSH-клиент для iPhone, iPad, Android, Linux, macOS и Windows.

# Copied
t8dc21305 = Скопировано

# Unlock shellwing
t25d6e4bc = Разблокировать shellwing

# {biometry} or your passcode unlocks it.
t22b7de26 = Его разблокирует { $biometry } или ваш код-пароль.

# Your passcode unlocks it.
t22c93782 = Его разблокирует ваш код-пароль.

# {n} session stays connected underneath. | {n} sessions stay connected underneath.
t8f2f0709 =
    { $n ->
        [one] { $n } сеанс остаётся подключённым в фоне.
        [few] { $n } сеанса остаются подключёнными в фоне.
        [many] { $n } сеансов остаются подключёнными в фоне.
       *[other] { $n } сеанса остаются подключёнными в фоне.
    }

# iCloud is restricted on this device.
tbb1215bb = iCloud ограничен на этом устройстве.

# iCloud is not available right now: check that you are signed in, in the Settings app.
t5bc6f50e = iCloud сейчас недоступен: проверьте в приложении «Настройки», что вы вошли.

# This device is not signed in to iCloud: sign in in the Settings app, then try again.
t5e3a886e = Это устройство не вошло в iCloud: войдите в приложении «Настройки» и попробуйте снова.

# No config files yet: files kept in the vault (a kubeconfig, an .npmrc), placed on a host from a session.
t773e80be = Файлов конфигурации пока нет: это файлы в хранилище (kubeconfig, .npmrc), которые размещаются на хосте из сеанса.

# stays
t6210bca9 = насовсем

# Placed to stay
t326d488a = Размещать насовсем

# Placed, it stays when the session ends.
t596dc3ba = После размещения он остаётся и после завершения сеанса.

# Placed, it is taken away when the session ends.
tcb169849 = После размещения он удаляется при завершении сеанса.

# Binary, {size}: kept as it is.
td3506722 = Двоичный, { $size }: хранится как есть.

# Replace from Files…
t910b03ca = Заменить из «Файлов»…

# Only a text file can be imported here.
t94955dee = Сюда можно импортировать только текстовый файл.

# Permissions: three digits from 0 to 7, such as 600.
tad710134 = Права доступа: три цифры от 0 до 7, например 600.

# No config files for this host. Keep them in Library › Files.
t31aa06de = Для этого хоста нет файлов конфигурации. Храните их в разделе Библиотека › Файлы.

# Place a config file
t2bd139bb = Разместить файл конфигурации

# Replace the one placed until the session ends
t72427900 = Заменить размещённый до завершения сеанса

# Place it until the session ends
tf442be28 = Разместить до завершения сеанса

# Replace it until the session ends
t96406163 = Заменить до завершения сеанса

# Cannot place {name}: {error}
t816e11b0 = Не удалось разместить { $name }: { $error }

# {name} is at {path} until the session ends.
t10182ed5 = { $name } размещён в { $path } до завершения сеанса.

# {name} is at {path}.
t3b2e2230 = { $name } размещён в { $path }.

# If the vault syncs, it goes from your other devices too.
t3c800198 = Если хранилище синхронизируется, это исчезнет и с других ваших устройств.

# The folder and everything in it are deleted on {host}.
t200fdede = Папка и всё её содержимое будут удалены на { $host }.

# It is deleted on {host}.
td57ed776 = Файл будет удалён на { $host }.

# Upload from Files…
t3efaa7bd = Загрузить из «Файлов»…

# Hidden files
t3f0de492 = Скрытые файлы

# Add
t9dc3aa14 = Добавить

# Make
t486bedcf = Создать

# Download the folder
t1c6b8ca2 = Скачать папку

# Keep in the vault
t08dcb490 = Сохранить в хранилище

# Copy the path
t095d064e = Копировать путь

# A name without /, please.
t7055c52a = Имя не должно содержать /.

# Making {name}…
t431597d3 = Создание { $name }…

# Renaming…
t87125000 = Переименование…

# Deleting {name}…
ta17d02e6 = Удаление { $name }…

# {name} deleted.
tf36570a5 = Удалено: { $name }.

# Downloading {name}…
t49917320 = Скачивание { $name }…

# Opening {name}…
t24b03450 = Открытие { $name }…

# Uploading {name}…
t763593ef = Загрузка { $name }…

# Uploading {n} item… | Uploading {n} items…
t4d21b20c =
    { $n ->
        [one] Загрузка { $n } элемента…
        [few] Загрузка { $n } элементов…
        [many] Загрузка { $n } элементов…
       *[other] Загрузка { $n } элемента…
    }

# {name} uploaded.
t0b81da1e = Загружено: { $name }.

# {n} item uploaded. | {n} items uploaded.
tbf7cc840 =
    { $n ->
        [one] Загружен { $n } элемент.
        [few] Загружено { $n } элемента.
        [many] Загружено { $n } элементов.
       *[other] Загружено { $n } элемента.
    }

# Keeping {name}…
tbb0f5ffb = Сохранение { $name } в хранилище…

# {name} is in the vault: Library › Files.
t71be4d4c = { $name } теперь в хранилище: Библиотека › Файлы.

# {path} changed on {host} since it was opened.
ta4924204 = { $path } изменён на { $host } после открытия.

# Replace it with this
tf329d9b0 = Заменить этой версией

# Not saved: {error}
t2fe29775 = Не сохранено: { $error }

# A host's own theme wins over its group's. Choose the group in a host's editor to put the host in it.
t3ff468c2 = Собственная тема хоста важнее темы его группы. Чтобы добавить хост в группу, выберите её в редакторе хоста.

# Delete {group}?
t6801beba = Удалить { $group }?

# Delete {group}? Its {n} host stays, in no group. | Delete {group}? Its {n} hosts stay, in no group.
t8d5eff39 =
    { $n ->
        [one] Удалить { $group }? Её { $n } хост останется без группы.
        [few] Удалить { $group }? Её { $n } хоста останутся без группы.
        [many] Удалить { $group }? Её { $n } хостов останутся без группы.
       *[other] Удалить { $group }? Её { $n } хоста останутся без группы.
    }

# No color
te96206b1 = Без цвета

# as the server says
ta204abe7 = как скажет сервер

# Alias
t22e1f2f7 = Алиас

# Make a key for this host
tfc47113a = Создать ключ для этого хоста

# Make a key for {host}
tc4091336 = Создать ключ для { $host }

# {name} is new: the host does not have it yet. Connect once another way (a password), then install it from the session's menu.
t14c6a565 = { $name } — новый ключ: на хосте его ещё нет. Подключитесь один раз другим способом (по паролю), затем установите его из меню сеанса.

# Tries the keys in the vault, then asks for a password, like ssh.
t4c5dd8b2 = Пробует ключи из хранилища, затем запрашивает пароль, как ssh.

# A key file of another device: this phone signs in with the vault's keys.
t85abc601 = Файл ключа другого устройства: этот телефон входит с ключами из хранилища.

# Uses the keys in an ssh-agent: a desktop's; a phone has none.
t4b96b415 = Использует ключи из ssh-agent: он есть на компьютере, но не на телефоне.

# Add a jump
t16c79e2d = Добавить промежуточный хост

# Straight to the host. A jump goes through another host first (a bastion).
t31e98c98 = Напрямую к хосту. С промежуточным хостом подключение сначала идёт через другой хост (бастион).

# Favorite: listed first
t7bd2a9c8 = Избранное: первым в списке

# Keep the shell on the host (tmux)
ta3e2fb16 = Сохранять оболочку на хосте (tmux)

# In tmux, a connection made again finds the same shell, its programs still running: the phone may lose it in the background. tmux has to be on the host; without it, the shell is as usual.
t6b4d9cba = В tmux новое подключение находит ту же оболочку, её программы продолжают работать: в фоне телефон может потерять соединение. На хосте должен быть tmux; без него оболочка работает как обычно.

# Host keys
t2f5a3205 = Ключи хостов

# As in Settings
t46210079 = Как в настройках

# Accept new ones
tc99d0b88 = Принимать новые

# Known ones only
t2234971d = Только известные

# Keepalive (s)
t13e524f5 = Keepalive (с)

# as in Settings
tf8e77e19 = как в настройках

# Another session
t4d6f66b8 = Ещё один сеанс

# Edit {name}
t4688b082 = Изменить { $name }

# Waiting for somebody who manages it to give you its key.
t42b71640 = Ожидание, пока кто-то, кто управляет коллекцией, передаст вам её ключ.

# Add a host
t38d39c8f = Добавить хост

# A collection has a new key
t0dc9c1a6 = У коллекции новый ключ

# Somebody lost access to {name}: its key is replaced. Change what they could read: they are listed above your hosts.
t4672bd05 = Кто-то потерял доступ к коллекции { $name }: её ключ заменён. Смените то, что он мог прочитать: это перечислено над вашими хостами.

# Add one with +, or sync the hosts of your other devices.
tceb03600 = Добавьте хост кнопкой + или синхронизируйте хосты с других ваших устройств.

# Give
t1978793c = Передать

# Give the key to {name}?
t51bb693b = Передать ключ пользователю { $name }?

# Permission
t9bc44a22 = Право

# Access saved. Anybody newly granted waits for the key: give it from the key button.
tffdfd275 = Доступ сохранён. Те, кому доступ только что выдан, ждут ключ: передайте его кнопкой с ключом.

# Access saved.
t59c55f0a = Доступ сохранён.

# The connection was lost: the shell it opened again is a new one, and what ran in the old one has stopped.
tdd6ae665 = Соединение потеряно: заново открытая оболочка — новая, а то, что работало в старой, остановлено.

# Turn it on for this host
tc65b7761 = Включить для этого хоста

# On {host}, with its package manager:
t835c083f = На { $host } — через его менеджер пакетов:

# On the host, as its system installs it:
t8201e0c7 = На хосте — так, как его устанавливает система:

# Type it into the shell
t6e43a7cd = Ввести в оболочку

# Type the first one into the shell
ta492c163 = Ввести первую команду в оболочку

# Typed into the shell: press Enter to run it.
td263f566 = Введено в оболочку: нажмите Enter, чтобы выполнить.

# Install tmux
tb7e0554e = Установить tmux

# Or another program
tffd505cb = Или другая программа

# Put its command in the host's Run after connecting.
t90547ea2 = Добавляет его команду в «Выполнить после подключения» хоста.

# Don't suggest it for this host
t7fbbe969 = Не предлагать для этого хоста

# From the next connection, {host} opens in tmux.
t79539125 = Со следующего подключения { $host } открывается в tmux.

# the Keychain said {status}
tc1738579 = связка ключей вернула { $status }

# Envs
tf645a165 = Окружения

# Part
te3596034 = Раздел

# Library
ta8532270 = Библиотека

# No snippets yet. Make one with +, or sync those of your other devices.
tf81b77f9 = Сниппетов пока нет. Создайте сниппет кнопкой + или синхронизируйте сниппеты с других ваших устройств.

# No snippets for this host.
tbf3767c5 = Для этого хоста нет сниппетов.

# Browse the snippet library
t63787b2e = Открыть библиотеку сниппетов

# Filter snippets
tbb9b10c7 = Фильтр сниппетов

# Offered
t2bd643c4 = Доступен

# Everywhere
t327a596f = Везде

# Group: {group}
t0d904ce9 = Группа: { $group }

# Host: {host}
t3fb3f6b3 = Хост: { $host }

# Press Enter after it
te4ce8331 = Нажимать Enter после ввода

# Command
tc67c8f52 = Команда

# {{name}} asks for a value when it runs; {{host}}, {{user}} and {{address}} come from the session.
td02256f4 = {"{{"}name{"}}"} запрашивает значение при запуске; {"{{"}host{"}}"}, {"{{"}user{"}}"} и {"{{"}address{"}}"} берутся из сеанса.

# Runs with
te90c2175 = Выполняется с

# Their variables are given to it alone, in a subshell, without showing their values.
t4ef64333 = Их переменные передаются только ему, в подоболочке, без показа значений.

# No environments yet: variables kept in the vault, loaded into a session's shell without showing their values.
tbcdba796 = Окружений пока нет: это переменные в хранилище, которые загружаются в оболочку сеанса без показа значений.

# Hide values
tab6d76ed = Скрыть значения

# Show values
t68f568ba = Показать значения

# NAME=value, a line. A name with nothing after = keeps the value it has.
tae47acf2 = NAME=value, по одной на строку. Имя, после = которого ничего нет, сохраняет своё текущее значение.

# Values shown hide again after a minute, or when you leave the app.
t9608e14a = Показанные значения снова скрываются через минуту или когда вы выходите из приложения.

# Not shown, of several lines: {names}. The desktop shows them.
tf0ef55de = Не показаны, так как занимают несколько строк: { $names }. Их показывает настольное приложение.

# Show the values of {name}
t02678451 = Показать значения { $name }

# No notes yet.
t4be168d5 = Заметок пока нет.

# Untitled
t2e35a678 = Без названия

# this host
t4b4cbe3d = этот хост

# Delete this note?
t9d3e3253 = Удалить эту заметку?

# Filter notes
tde67183a = Фильтр заметок

# Markdown
tf651116c = Markdown

# Show a sensitive note
t905684dd = Показать конфиденциальную заметку

# For hosts…
t4d6ecc3d = Для хостов…

# Insert an image…
t2d3653b2 = Вставить изображение…

# Note
t1440c15d = Заметка

# That image cannot be read.
tc5fceb9b = Не удаётся прочитать это изображение.

# For hosts
t350fa483 = Для хостов

# Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your Mac counts here too.
t19519013 = Оплачивается через ваш аккаунт Apple и продлевается, пока вы не отмените её в App Store. Plus, купленный на Mac, действует и здесь.

# Bold
t45768d96 = Жирный

# Italic
t8db0c08d = Курсив

# Strikethrough
t2504f1e4 = Зачёркнутый

# Code
t795db914 = Код

# Link
t8e08e589 = Ссылка

# Heading
tfc3003b5 = Заголовок

# Table
td70ceb7f = Таблица

# Outdent
ta6a77b16 = Уменьшить отступ

# Indent
t5f8d60db = Увеличить отступ

# Undo
t71fd4acf = Отменить

# Redo
t7412e5e9 = Повторить

# Hide the keyboard
t5cadc433 = Скрыть клавиатуру

# Not done
t0f88a146 = Не выполнено

# Image
t590ca79a = Изображение

# Tip
t1d97162a = Совет

# Important
tc93c9dc5 = Важно

# Warning
t37c4fc8f = Предупреждение

# Caution
tec06ed06 = Осторожно

# No sessions open
t483ac645 = Нет открытых сеансов

# Open one from Hosts.
t7a72807e = Откройте сеанс в разделе «Хосты».

# Sessions
tb69a8aec = Сеансы

# Connect again
t05dc6981 = Подключиться снова

# {n} minute | {n} minutes
tf77c9aaa =
    { $n ->
        [one] { $n } минута
        [few] { $n } минуты
        [many] { $n } минут
       *[other] { $n } минуты
    }

# Lock
t71b42d62 = Блокировка

# When shellwing starts, and after this long in the background, it hides until {biometry} or your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
taaa2c58c = При запуске shellwing, а также после такого времени в фоне, он скрывается, пока { $biometry } или ваш код-пароль не подтвердит, что это вы. Лёгкая защита на случай незаблокированного телефона: сеансы продолжают работать в фоне.

# When shellwing starts, and after this long in the background, it hides until your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
t5b7bea20 = При запуске shellwing, а также после такого времени в фоне, он скрывается, пока ваш код-пароль не подтвердит, что это вы. Лёгкая защита на случай незаблокированного телефона: сеансы продолжают работать в фоне.

# This phone has no passcode, so nothing could ask that it is you.
td366e372 = На этом телефоне не задан код-пароль, поэтому подтвердить, что это вы, нечем.

# As the phone
t8ad2f046 = Как на телефоне

# Text size
t2c041143 = Размер текста

# History
t7d96597f = История

# Sessions opened after a change take it. A pinch on the terminal sizes its text too; the size is this phone's own.
tde3581cd = Изменение применяется к сеансам, открытым после него. Размер текста также меняется щипком в терминале; он задаётся только для этого телефона.

# New host keys
t48a98987 = Новые ключи хостов

# Accept them
t2dd33559 = Принимать

# Refuse them
t2483aa25 = Отклонять

# Every {n} second | Every {n} seconds
t0877f108 =
    { $n ->
        [one] Каждую { $n } секунду
        [few] Каждые { $n } секунды
        [many] Каждые { $n } секунд
       *[other] Каждые { $n } секунды
    }

# Connections
t25db363e = Подключения

# A host's own, in its editor, wins. A key that changed is always refused: forget the host in Known hosts to accept its new one.
t25360db5 = Настройка хоста в его редакторе важнее. Изменённый ключ всегда отклоняется: чтобы принять новый, забудьте хост в разделе «Известные хосты».

# iOS stops an app soon after it leaves the screen, and its connections with it. Reconnect makes a lost one again by itself, waiting longer each time, and at once when you come back; a host's shell kept in tmux (in its editor) is found as it was.
t8012e2b7 = iOS останавливает приложение вскоре после того, как оно уходит с экрана, а вместе с ним и его соединения. «Переподключиться» само восстанавливает потерянное соединение, каждый раз выжидая дольше, и сразу, когда вы возвращаетесь; оболочка хоста, сохраняемая в tmux (в редакторе хоста), находится такой, какой была.

# SSH keys
t7e7cad2b = Ключи SSH

# Saved passwords
tcdae5fca = Сохранённые пароли

# The vault is opening…
t12986dd4 = Хранилище открывается…

# Passwords and keys, encrypted on this phone; its key is in the iOS Keychain, on this phone only.
t8cae68cf = Пароли и ключи, зашифрованные на этом телефоне; ключ хранилища находится в связке ключей iOS, только на этом телефоне.

# Configuration
t1a5ee459 = Конфигурация

# hosts.toml, in the app's own folder
tcdaeae19 = hosts.toml, в собственной папке приложения

# Problem
t448c5c7c = Проблема

# No host keys known yet: a host's is kept the first time you connect.
ta5bda1d5 = Известных ключей хостов пока нет: ключ хоста сохраняется при первом подключении.

# A hashed name
t97c138ac = Хешированное имя

# Forget the key of {host}?
t25034152 = Забыть ключ { $host }?

# It is shown to check again the next time you connect.
t51c13890 = При следующем подключении его покажут для проверки.

# Filter by name
tbcb12ca7 = Фильтр по имени

# {n} snippet added: run it from a session's Snippets key. | {n} snippets added: run them from a session's Snippets key.
tcc9793a7 =
    { $n ->
        [one] Добавлен { $n } сниппет: запускайте его клавишей «Сниппеты» в сеансе.
        [few] Добавлено { $n } сниппета: запускайте их клавишей «Сниппеты» в сеансе.
        [many] Добавлено { $n } сниппетов: запускайте их клавишей «Сниппеты» в сеансе.
       *[other] Добавлено { $n } сниппета: запускайте их клавишей «Сниппеты» в сеансе.
    }

# Asked when it runs: {names}. Once added, it is yours to edit.
t2b67b8d3 = Спрашивается при запуске: { $names }. После добавления он ваш, и его можно менять.

# None yet: add one in Library › Envs.
te4d214e4 = Пока нет: добавьте в Библиотека › Окружения.

# Picked
t71962a99 = Отмечено

# shellwing may not use that folder.
t39f14b58 = У shellwing нет доступа к этой папке.

# This phone syncs there now. The recovery key opens the vault on your other devices: write it down.
t237ca793 = Теперь этот телефон синхронизируется там. Ключ восстановления открывает хранилище на других ваших устройствах: запишите его.

# Place
t9ad2489c = Место

# Last synced
t2d4f851d = Последняя синхронизация

# not yet
t6d9d33dc = ещё не было

# End-to-end encrypted: the place holds only what the vault's key opens. It syncs every minute while shellwing is open, and when something changes.
tac696b8b = Сквозное шифрование: место хранит только то, что открывается ключом хранилища. Синхронизация идёт каждую минуту, пока shellwing открыт, а также при изменениях.

# {device} asks to join
tf44b389c = { $device } просит подключиться

# Approve only if it shows {code}. It gets everything the vault holds: passwords, keys, snippets and hosts.
t329319cf = Подтверждайте, только если там показан код { $code }. Устройство получит всё содержимое хранилища: пароли, ключи, сниппеты и хосты.

# Devices asking
t49658daf = Запросы устройств

# Stop syncing on this phone?
t7ca0b094 = Остановить синхронизацию на этом телефоне?

# The vault stays here, and the copy at the place stays for your other devices.
t7b47ff6d = Хранилище останется здесь, а копия в месте синхронизации останется для других ваших устройств.

# Waiting for a device that syncs there…
tb119de8b = Ожидание устройства, которое синхронизируется там…

# Open shellwing on it: it asks whether to let this phone in.
t5b4d0d2f = Откройте на нём shellwing: он спросит, впустить ли этот телефон.

# {device} answered
t89d183da = Ответ от { $device }

# Approve on {device} if it shows the same code.
tbc9bc44d = Подтвердите на { $device }, если там показан тот же код.

# Joined: this phone syncs there now.
tfb82a94e = Подключено: теперь этот телефон синхронизируется там.

# Where
t91dad0f8 = Где

# Password or app password
t9cc53273 = Пароль или пароль приложения

# Endpoint: https://s3.eu-west-1.amazonaws.com
t9deef30d = Endpoint: https://s3.eu-west-1.amazonaws.com

# Region (empty: auto)
t6689bdf6 = Регион (пусто: автоматически)

# Folder in the bucket (optional)
t7c04f452 = Папка в бакете (необязательно)

# Choose another folder…
tcba15eff = Выбрать другую папку…

# Sync the vault
tff5adbd9 = Синхронизировать хранилище

# Another device's vault is there. Join it to get its hosts, keys, passwords and snippets on this phone.
tfd5abd9b = Там уже есть хранилище другого устройства. Подключитесь к нему, чтобы получить его хосты, ключи, пароли и сниппеты на этом телефоне.

# Pair with a device that syncs there
tb3c83579 = Сопряжение с устройством, которое синхронизируется там

# Join
t30025399 = Подключиться

# XXXX-XXXX-…, 13 groups of 4
t1d59283c = XXXX-XXXX-…, 13 групп по 4

# Join with the recovery key
t20a260d4 = Подключиться с ключом восстановления

# The passphrase set on the other device
t71d27652 = Парольная фраза, заданная на другом устройстве

# Join with the passphrase
t97bef16c = Подключиться с парольной фразой

# To start over instead
tbeb79b84 = Чтобы начать заново

# shellwing did not start.
td364ab30 = shellwing не запустился.

# shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. On Windows, Linux and Android, use Google Drive.
t0b506582 = Собственное хранилище shellwing в вашем iCloud: ваши Mac, iPhone и iPad с одним и тем же Apple ID синхронизируются там. shellwing не видит ничего другого в вашем iCloud, а то, что он там хранит, зашифровано. В Windows, Linux и Android используйте Google Drive.

# A hidden folder of shellwing's own in your Google account's Drive: every device signs in with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t6ffb5a15 = Скрытая папка только для shellwing на Диске вашего аккаунта Google: каждое устройство входит с одним и тем же аккаунтом. shellwing больше ничего не видит на вашем Диске, а то, что он там хранит, зашифровано.

# A folder another device syncs in too, such as shellwing's in iCloud Drive.
t679b365b = Папка, которую синхронизирует и другое устройство, например папка shellwing в iCloud Drive.

# A private repository on GitHub, GitLab, Gitea or your own server, by its https:// address, with a token that may push there (on GitHub, a fine-grained token with Contents: read and write). Each change is a commit. The token is kept in this phone's vault.
t9526bd07 = Приватный репозиторий на GitHub, GitLab, Gitea или вашем сервере, по его адресу https://, с токеном, которому разрешён push туда (на GitHub — детализированный токен с правом Contents: чтение и запись). Каждое изменение — коммит. Токен хранится в хранилище этого телефона.

# The password is kept in this phone's vault, never in the place.
t76c422df = Пароль хранится в хранилище этого телефона, а не в месте синхронизации.

# Column {n}
tb3578e13 = Столбец { $n }

# Row {n}
tf0d5ffc7 = Строка { $n }

# Load an environment
tfd1fc961 = Загрузить окружение

# Keep it there
t3cd7dd37 = Оставить там

# Take it away now
te025e6eb = Удалить сейчас

# {name}, placed until the session ends
t7fad2b94 = { $name }, размещён до завершения сеанса

# Unload {name}
t4f418d0b = Выгрузить { $name }

# {path} stays when the session ends.
t3ef97d99 = { $path } останется после завершения сеанса.

# {path} taken away.
tb65f4b23 = { $path } удалён.

# Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this device: allow it only if you trust them.
t5e57676a = Подключено без того, что запрашивают эти хосты из коллекции организации. Это задают те, кто может изменять коллекцию, и это действует на этом устройстве: разрешайте, только если доверяете им.

# Save {offer} in the vault? It is tried first next time.
t3fd5ca20 = Сохранить { $offer } в хранилище? В следующий раз сначала будет испробовано сохранённое.

# Files (SFTP)…
tf423ea3c = Файлы (SFTP)…

# Load an environment…
t8b267127 = Загрузить окружение…

# Notes…
te20662aa = Заметки…

# Place a config file…
tdc9941e5 = Разместить файл конфигурации…

# Install a key on this host…
te5f3e2ad = Установить ключ на этот хост…

# Left
t92773890 = Влево

# Up
t42f35940 = Вверх

# Down
ta4995035 = Вниз

# Right
t1e9e9f85 = Вправо

# Show the keyboard
t6884a1b4 = Показать клавиатуру

# Keys in the vault
t9c92000f = Ключи в хранилище

# Make an Ed25519 key and install it
t1913ae2f = Создать ключ Ed25519 и установить его

# A new key
t93b96abd = Новый ключ

# Kept in the vault, encrypted; only its public line goes to {host}.
teb44b03c = Хранится в хранилище в зашифрованном виде; на { $host } отправляется только строка открытого ключа.

# Install a key
td8f1fd20 = Установить ключ

# {name} is on {host}: it signs in from now on.
tcc1f38f4 = { $name } установлен на { $host }: теперь вход выполняется с ним.

# {name} was on {host} already.
t1b42e91e = { $name } уже был на { $host }.

# Its passphrase opens it, or its recovery key (13 groups of four).
td54cf94c = Его открывает парольная фраза или ключ восстановления (13 групп по четыре).

# No keys yet. Make one, then install it on a host from a session's menu: it signs in from then on, without a password.
td823bccd = Ключей пока нет. Создайте ключ, затем установите его на хост из меню сеанса: после этого вход будет выполняться с ним, без пароля.

# Share
t4f856dd8 = Поделиться

# Hosts that sign in with it need another way in.
te6d5f68b = Хостам, на которые вы входите с ним, понадобится другой способ входа.

# Make a key
ta2572fcb = Создать ключ

# A new Ed25519 key
t97812638 = Новый ключ Ed25519

# Kept in the vault, encrypted, with your other secrets.
t698b5927 = Хранится в хранилище в зашифрованном виде вместе с другими вашими секретами.

# Nothing saved yet. When a password typed in a session works, shellwing offers to keep it.
t8e21fd8c = Пока ничего не сохранено. Когда пароль, введённый в сеансе, подойдёт, shellwing предложит его сохранить.

# A key's passphrase
tdf0a144f = Парольная фраза ключа

# Forget {name}?
t5b101fa2 = Забыть { $name }?

# It is asked for again next time.
t736fd9ad = В следующий раз его спросят снова.

# Write it down and keep it apart from this phone. It opens the vault where nothing else can.
t91c53986 = Запишите его и храните отдельно от этого телефона. Он открывает хранилище, когда больше ничто не может.

# Show the vault's recovery key
t45dffa07 = Показать ключ восстановления хранилища

# Not confirmed: the key stays hidden.
t899a4de3 = Не подтверждено: ключ остаётся скрытым.

# shellwing was not allowed its folder in Google Drive: sign in again and leave its box ticked
t795937df = shellwing не получил разрешения на свою папку в Google Диске: войдите снова и оставьте её флажок отмеченным

# Google did not give a token: {e}
t3897e44e = Google не выдал токен: { $e }

# Google wants you to sign in again: Settings › Sync
tdc03152b = Google просит войти снова: Настройки › Синхронизация

# {n} session open | {n} sessions open
t113905d0 =
    { $n ->
        [one] Открыт { $n } сеанс
        [few] Открыто { $n } сеанса
        [many] Открыто { $n } сеансов
       *[other] Открыто { $n } сеанса
    }

# Close all
td20a2320 = Закрыть все

# Your fingerprint, face or screen lock unlocks it.
t218f9703 = Разблокируется отпечатком пальца, лицом или блокировкой экрана.

# Keep sessions connected
t0bc12e52 = Не разрывать сеансы

# While a session is open, a notification shows it and Android keeps it connected.
t1bfce276 = Пока сеанс открыт, его показывает уведомление, и Android сохраняет подключение.

# Battery use
taa2fc90d = Расход батареи

# Unrestricted: Android leaves the sessions alone.
tbc0972ef = Без ограничений: Android не трогает сеансы.

# Optimized: Android may close the sessions in the background. Tap to allow unrestricted use.
tfabc103e = Оптимизировано: Android может закрывать сеансы в фоне. Нажмите, чтобы разрешить работу без ограничений.

# Choose the place your other devices sync with. Another place starts a vault of its own there, which they do not see.
te5bb2bfe = Выберите место, с которым синхронизируются ваши другие устройства. В другом месте будет создано отдельное хранилище, которого они не увидят.

# A folder another app keeps in step with your other devices, such as Syncthing or Nextcloud: shellwing keeps its files in a shellwing folder in it, encrypted.
tc61cfef5 = Папка, которую другое приложение синхронизирует с другими вашими устройствами, например Syncthing или Nextcloud: shellwing хранит в ней свои файлы в папке shellwing, в зашифрованном виде.

# shellwing in Ukrainian. Each message is found by its English, the
# comment above it; scripts/i18n.py keeps this file in step with the code.

# shellwing saves the files you download from your hosts in this folder.
te769830e = shellwing зберігає в цю теку файли, які ви завантажуєте з хостів.

# Allow
t546d19d2 = Дозволити

# unknown client
t2b53b71c = невідомий клієнт

# over stdio
t33a24392 = через stdio

# over HTTP
tca59252d = через HTTP

# {n} call refused: no token, or one not known | {n} calls refused: no token, or one not known
t5601443e =
    { $n ->
        [one] { $n } виклик відхилено: без токена або з невідомим
        [few] { $n } виклики відхилено: без токена або з невідомим
        [many] { $n } викликів відхилено: без токена або з невідомим
       *[other] { $n } виклику відхилено: без токена або з невідомим
    }

# token not known
tea390748 = токен невідомий

# waiting for you
t49268f5c = чекає на вас

# running
t147eb74c = виконується

# exit 0
tf83c441d = код виходу 0

# exit {code}
te0c7c2fc = код виходу { $code }

# ended by a signal
t450a0cd5 = завершено сигналом

# did not run
tf05d1c4a = не виконано

# stopped
t6ee2f34e = зупинено

# may still run on its host
t7962a4e6 = може ще працювати на хості

# refused by you
t2fd484b3 = відхилено вами

# All
t75afe364 = Усі

# Waiting for you
te8233afc = Чекають на вас

# Running
t452925ec = Виконуються

# Failed
t5579c3d4 = З помилкою

# No AI client has run a command yet.
td29d28d8 = Жоден AI-клієнт ще не виконав команди.

# Nothing here.
ta7006e9a = Тут нічого немає.

# Stop all AI
tddf9c9cc = Зупинити весь AI

# {size} of {most} MB kept on this computer
te9de4c17 = { $size } з { $most } МБ зберігається на цьому комп’ютері

# Show in folder
t63890d31 = Показати в теці

# Clear…
t725be072 = Очистити…

# Clear activity
t80bab37b = Очистити активність

# Cancel
t35afca3b = Скасувати

# Clear AI activity?
t1d96272a = Очистити активність AI?

# The commands AI ran and what they printed go, from this computer too. Those running or waiting for you stay.
t812504dc = Команди, які запускав AI, і їхній вивід зникнуть, зокрема з цього комп’ютера. Ті, що виконуються або чекають на вас, залишаться.

# {place} · from {from} to {to}
tc55cf2fb = { $place } · з { $from } до { $to }

# A client called shellwing with no token, or with one shellwing does not know: most often a client removed in Settings › AI whose config still has its old token, or a session started before its client was added again. Copy the client's config into it again and start it again, or take shellwing out of its config. Refused calls are kept here once a minute at most.
ta15d479a = Клієнт викликав shellwing без токена або з токеном, якого shellwing не знає: найчастіше це клієнт, вилучений у Налаштування › AI, у конфігурації якого лишився старий токен, або сеанс, розпочатий до того, як клієнта додали знову. Скопіюйте конфігурацію клієнта в нього знову й перезапустіть його або приберіть shellwing з його конфігурації. Відхилені виклики записуються тут не частіше ніж раз на хвилину.

# {client} · {host} · started {when} · {job}
tafbed557 = { $client } · { $host } · розпочато о { $when } · { $job }

# The snippet {name}
t6e8860fa = Сніпет { $name }

# {client} wants to reach {host}, and {shows} shows a host key not in known_hosts. Trust it only if it is that host's key, as its owner gave it to you: it is kept in known_hosts, and what waits for it goes on.
t8595135e = { $client } хоче під'єднатися до { $host }, і { $shows } показує ключ хоста, якого немає в known_hosts. Довіряйте йому, лише якщо це ключ цього хоста, отриманий від його власника: його буде збережено в known_hosts, і те, що на нього чекає, продовжиться.

# {client} wants to read your pane on {host}: the text programs printed, and what you typed at the prompt. Allowed, it may read it for {n} minutes; it types nothing.
taeedb0b4 = { $client } хоче прочитати вашу панель на { $host }: текст, який виводили програми, і те, що ви набирали в запрошенні. Якщо дозволити, він зможе читати її { $n } хвилин; він нічого не набирає.

# {client} wants to run this on {host} with sudo's password. It waits for you every time: type the password, which {client} never sees.
tb61899bb = { $client } хоче виконати це на { $host } з паролем sudo. Він щоразу чекає на вас: введіть пароль, { $client } його ніколи не побачить.

# {client} suggests this snippet for {host}. It waits for you: where risky ones wait, every snippet suggested does. Added, it is typed without Enter, for you to read before it runs.
tccc5ba87 = { $client } пропонує цей сніпет для { $host }. Він чекає на вас: у режимі «Запитувати про ризиковані» чекає кожна пропозиція. Після додавання його вводять без Enter, щоб ви прочитали його перед виконанням.

# {client} wants to add this to the notes about {host}. It waits for you: where risky ones wait, every addition to a note does.
tf83dfd33 = { $client } хоче додати це до нотаток про { $host }. Додавання чекає на вас: у режимі «Запитувати про ризиковані» чекає кожне додавання до нотатки.

# {client} wants to run this snippet on {host}, with the environments {envs}. It waits for you every time: their values go in, though {client} never sees them, and what it prints goes back.
tc50e2e47 = { $client } хоче виконати цей сніпет на { $host } з оточеннями { $envs }. Він щоразу чекає на вас: їхні значення передаються, хоча { $client } їх ніколи не бачить, а вивід повертається до нього.

# {client} wants to run this snippet on {host}. It waits for you every time: it is typed without Enter, to be read first.
t67420739 = { $client } хоче виконати цей сніпет на { $host }. Він щоразу чекає на вас: його вводять без Enter, щоб спершу прочитати.

# {client} wants to copy this between this computer and {host}. It waits for you: where risky ones wait, every copy does.
tadb87f1e = { $client } хоче скопіювати це між цим комп'ютером і { $host }. Копіювання чекає на вас: у режимі «Запитувати про ризиковані» чекає кожна копія.

# {client} wants to write this on {host}. It waits for you: where risky ones wait, every write does.
t2b63bd77 = { $client } хоче записати це на { $host }. Запис чекає на вас: у режимі «Запитувати про ризиковані» чекає кожен запис.

# {client} wants to run this on {host}. It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t4a3d83a5 = { $client } хоче виконати це на { $host }. Команда чекає на вас: shellwing не може зрозуміти, що вона запускає, — її програма береться зі змінної, іншої команди або конвеєра.

# {client} wants to run this on {host}. It waits for you: its grant asks for every command.
t2a306810 = { $client } хоче виконати це на { $host }. Команда чекає на вас: наданий доступ вимагає підтверджувати кожну команду.

# {client} wants to run this on {host}. It waits for you: it has {words}, from the risky list.
t85e6d49e = { $client } хоче виконати це на { $host }. Команда чекає на вас: у ній є { $words } зі списку ризикованих.

# Trust and go on
tc457169b = Довіряти й продовжити

# Refuse it
tbea0b112 = Відхилити

# Add it
t6cac0f01 = Додати

# Remember it for {n} minute | Remember it for {n} minutes
t4f9d0788 =
    { $n ->
        [one] Запам'ятати на { $n } хвилину
        [few] Запам'ятати на { $n } хвилини
        [many] Запам'ятати на { $n } хвилин
       *[other] Запам'ятати на { $n } хвилини
    }

# Run it
t72430853 = Виконати

# Use the saved password
ta3f63985 = Використати збережений пароль

# Allow for 15 minutes
t6bdfbaf4 = Дозволити на 15 хвилин

# Run it, and this command again this session
t2efebee7 = Виконати, і цю команду знову в цьому сеансі

# Stop
t4b7f7705 = Зупинити

# Copy output
t64749f61 = Копіювати вивід

# connected over stdio and HTTP
t97b6d512 = підключено через stdio і HTTP

# connected over HTTP
td155a9e6 = підключено через HTTP

# connected over stdio
tbe5f3c4f = підключено через stdio

# Not connected yet: Claude Code reads its MCP servers when a session starts. Start a new session, or run /mcp in an open one and reconnect shellwing.
tafc1b3da = Ще не підключено: Claude Code читає свої MCP-сервери на початку сеансу. Почніть новий сеанс або виконайте /mcp у відкритому й перепідключіть shellwing.

# Not connected yet: a client reads its MCP servers when it starts. Start it again once this config is in.
t46c09cc3 = Ще не підключено: клієнт читає свої MCP-сервери під час запуску. Перезапустіть його, коли ця конфігурація буде на місці.

# Not connected yet: {client} reads its MCP servers when it starts. Start it again once this config is in.
t2551707a = Ще не підключено: { $client } читає свої MCP-сервери під час запуску. Перезапустіть його, коли ця конфігурація буде на місці.

# Add this to {file}:
t314ece69 = Додайте це до { $file }:

# Add this to {file}, then press refresh in Customize › MCPs:
tca9c40e7 = Додайте це до { $file }, а потім натисніть оновити в Customize › MCPs:

# Run this once in a terminal:
t2a18fdaf = Виконайте це один раз у терміналі:

# In Claude Desktop, Settings › Developer › Edit Config, add this to claude_desktop_config.json:
td57f67eb = У Claude Desktop, Settings › Developer › Edit Config, додайте це до claude_desktop_config.json:

# In Cline, MCP Servers › Configure, add this to cline_mcp_settings.json:
t0ff991db = У Cline, MCP Servers › Configure, додайте це до cline_mcp_settings.json:

# A client that starts its MCP server itself, over stdio:
td4ff0be4 = Клієнт, який сам запускає свій MCP-сервер, через stdio:

# A client that takes an MCP server's address, over Streamable HTTP:
t5f0eb008 = Клієнт, який приймає адресу MCP-сервера, через Streamable HTTP:

# Port {port} is used by another shellwing (its config: {config}): AI clients cannot reach this one over HTTP.
tb0328ba4 = Порт { $port } зайнятий іншим shellwing (його конфігурація: { $config }): AI-клієнти не можуть підключитися до цього через HTTP.

# Port {port} is used by another program: AI clients cannot reach shellwing over HTTP.
t82d31e03 = Порт { $port } зайнятий іншою програмою: AI-клієнти не можуть підключитися до shellwing через HTTP.

# AI clients cannot reach shellwing over HTTP, on port {port}: {why}
t559ddcef = AI-клієнти не можуть підключитися до shellwing через HTTP на порту { $port }: { $why }

# Run freely
t77cb7aab = Виконувати вільно

# Commands run at once. Each is kept in AI activity, as it runs.
t1bfe0ae2 = Команди виконуються одразу. Кожна зберігається на вкладці «Активність AI» під час виконання.

# Ask for risky ones
td43721d0 = Запитувати про ризиковані

# A command with words from the list below waits for you; the rest run.
t846e6005 = Команда зі словами зі списку нижче чекає на вас; решта виконуються.

# Ask every time
t26ab736e = Запитувати щоразу

# Each command waits until you allow it, or allow it for the session.
tdcef213b = Кожна команда чекає, доки ви її не дозволите: один раз або на весь сеанс.

# Find a host
t5f515591 = Знайдіть хост

# A command with these words waits
t1678b953 = Команда з цими словами чекає

# Try a command: sudo rm -f -r /srv/old
teae21d5e = Перевірити команду: sudo rm -f -r /srv/old

# Local folders
t285839dd = Локальні папки

# none: it copies no file to or from this computer
tffc89e05 = немає: він не копіює файли на цей комп'ютер і з нього

# Add folder…
t85f0d8d4 = Додати папку…

# Let the AI client use this folder
tf5add2cf = Дозволити AI-клієнту цю папку

# AI clients
ta302119f = AI-клієнти

# Agents that reach your hosts through shellwing, over MCP. They never see a key, a password or a passphrase: shellwing signs in for them.
t6c56bef3 = Агенти, що підключаються до ваших хостів через shellwing за допомогою MCP. Вони ніколи не бачать ні ключа, ні пароля, ні парольної фрази: shellwing входить замість них.

# Add client
td53111fb = Додати клієнт

# Which client?
t278d359e = Який клієнт?

# No client yet: Add client lets one in.
t6815a21c = Клієнтів ще немає: «Додати клієнт» впускає новий.

# token …{end}
t4a145d1b = токен …{ $end }

# its config changed: copy it again
t7717ce5b = його конфігурація змінилася: скопіюйте її знову

# paused
t0a1997cb = призупинено

# last seen {when}
ta3577b28 = востаннє підключався · { $when }

# not connected
tb83f675d = не підключено

# Resume
t454d1d8a = Відновити

# Pause
t44f9bf2d = Призупинити

# Config
t6a12e0e7 = Конфігурація

# Remove
t21a5901d = Видалити

# Pause stops a client for now, and keeps its token and the hosts given it. Remove takes its token back.
t00a3399a = Призупинення зупиняє клієнта на час і зберігає його токен та надані йому хости. Видалення відкликає його токен.

# (the token shown when it was added)
t9375386f = (токен, показаний під час додавання)

# Connection
t09ea4ff9 = Підключення

# Started by the client (stdio)
t382762d3 = Запускається клієнтом (stdio)

# Over HTTP, shellwing has to be open when the client starts: if it is not, the client has no shellwing tools until it reconnects. Started by the client (stdio), it always has them, and is told to open shellwing.
t18e68d3c = Через HTTP shellwing має бути відкритий, коли клієнт запускається: інакше клієнт не має інструментів shellwing, доки не перепідключиться. Якщо клієнт запускає його сам (stdio), інструменти є завжди, і йому пропонують відкрити shellwing.

# The HTTP endpoint is off: no client reaches it until it is on.
t4fd418c8 = HTTP-endpoint вимкнено: жоден клієнт не підключиться до нього, доки його не ввімкнено.

# Turn it on
t931c2d84 = Увімкнути

# Copy
t658f3664 = Копіювати

# The token shows this once: shellwing keeps only its hash. Remove takes it back.
t6ebf1609 = Токен показано лише цього разу: shellwing зберігає тільки його хеш. «Видалити» відкликає його.

# The token is not kept, only its hash: to see one again, remove the client and add it again.
tf69e6847 = Сам токен не зберігається, лише його хеш: щоб знову побачити токен, видаліть клієнт і додайте його знову.

# Listening at {url}
td11f0ae6 = Слухає на { $url }

# Off: AI clients reach shellwing over stdio only.
ta723113b = Вимк.: AI-клієнти підключаються до shellwing лише через stdio.

# Starting…
t73727cef = Запуск…

# HTTP endpoint
t47bbeda2 = HTTP-endpoint

# For a client that takes a URL, or that runs where shellwing cannot be started (WSL, a container): MCP over HTTP, at this computer's 127.0.0.1. Each client still needs its token.
tedf80962 = Для клієнта, який приймає URL або працює там, де shellwing не запустити (WSL, контейнер): MCP через HTTP, на 127.0.0.1 цього комп'ютера. Кожному клієнту однаково потрібен свій токен.

# Off
t0dc6b4aa = Вимк.

# On
t60e47df0 = Увімк.

# Try again
t213e90fa = Спробувати ще раз

# Use another port
t2f3ad9d6 = Використати інший порт

# Port
te2c53cc6 = Порт

# Use it
t1e77da81 = Використати

# A port from 1024 to 65535.
tfd235465 = Порт від 1024 до 65535.

# On a computer shared with others, use stdio: any program here can reach a port, while only you can open stdio's socket.
t0658f1b7 = На комп'ютері, яким користуються й інші, використовуйте stdio: будь-яка програма тут може підключитися до порту, а сокет stdio можете відкрити лише ви.

# Port {port} is in use: it was not kept.
ta354086e = Порт { $port } зайнятий: його не збережено.

# {given} of {most} hosts on Free
t6f4267ba = { $given } з { $most } хостів на Free

# Hosts given
t1ef9da69 = Надані хости

# A client reaches only these. Its commands run in the background, on a connection of their own, and each is kept in AI activity.
t396f69c1 = Клієнту доступні лише ці хости. Його команди виконуються у фоні, окремим підключенням, і кожна зберігається на вкладці «Активність AI».

# AI activity
t07e2f764 = Активність AI

# Take every one back
tb3911aec = Відкликати всі

# Give hosts…
t30b956e9 = Надати хости…

# No host is given to an AI client.
t654696aa = Жоден хост не надано AI-клієнту.

# {n} host | {n} hosts
t2489674e =
    { $n ->
        [one] { $n } хост
        [few] { $n } хости
        [many] { $n } хостів
       *[other] { $n } хоста
    }

# {n} paused | {n} paused
t7fb84985 =
    { $n ->
        [one] призупинено: { $n }
        [few] призупинено: { $n }
        [many] призупинено: { $n }
       *[other] призупинено: { $n }
    }

# Client paused
te9192f58 = Клієнта призупинено

# Take all back
t4a2d0a34 = Відкликати всі

# in the background
t04874b67 = у фоні

# through a tab
t6bca7a6e = через вкладку

# reads files
te3f10929 = читає файли

# writes files
t0a7257de = записує файли

# reads notes
tf5190423 = читає нотатки

# adds to notes
tc82ac79b = доповнює нотатки

# uses snippets
ta3eb0945 = використовує сніпети

# while shellwing stays open
t938960ff = поки shellwing відкрито

# until taken back
tba10b16b = до відкликання

# ended
t1a30bf3b = завершено

# for {n} min more
t955674cd = ще { $n } хв

# Paused
tde281feb = Призупинено

# Take back
t0650c681 = Відкликати

# Clear group
tc2447199 = Зняти вибір із групи

# Select all
t6af21072 = Вибрати всі

# given already
t0912be5e = уже надано

# No host chosen yet.
t99637c8e = Хости ще не вибрано.

# {n} host chosen | {n} hosts chosen
tf9b0b9a0 =
    { $n ->
        [one] Вибрано { $n } хост
        [few] Вибрано { $n } хости
        [many] Вибрано { $n } хостів
       *[other] Вибрано { $n } хоста
    }

# Clear
t04a57fc2 = Очистити

# Keep the time left: {n} min
t3825b051 = Зберегти час, що лишився: { $n } хв

# Until I take it back
taacfb8db = Доки я не відкличу

# While shellwing stays open
tdb1d179f = Поки shellwing відкрито

# 1 hour
t0c43fb4a = 1 година

# 8 hours
t63affd14 = 8 годин

# Save
t4d2d5d68 = Зберегти

# Give access
te96c4c6e = Надати доступ

# Give access to {n} host | Give access to {n} hosts
t58ec7fe6 =
    { $n ->
        [one] Надати доступ до { $n } хоста
        [few] Надати доступ до { $n } хостів
        [many] Надати доступ до { $n } хостів
       *[other] Надати доступ до { $n } хоста
    }

# Hosts
tcf9aefb4 = Хости

# To
t41f59644 = Кому

# For
t0f7e1b30 = Термін

# How
t644e442d = Спосіб

# In the background
t206da987 = У фоні

# On a connection of its own, with no tab. Each command and its output are in AI activity.
t4353fb5e = Окремим підключенням, без вкладки. Кожна команда та її вивід зберігаються на вкладці «Активність AI».

# Through a tab
tfe61838e = Через вкладку

# Typed into a tab to the host, in its shell, where you see it; a tab opens if none is. A password the host asks for there is yours to type.
ta797f7de = Команди вводяться у вкладку з цим хостом, у його оболонку, у вас на очах; якщо такої вкладки немає, вона відкривається. Пароль, який хост там запитає, вводите ви самі.

# It may
t5c846351 = Дозволено

# Run commands
t65b79874 = Виконувати команди

# and see what they print
tef4e221a = і бачити їхній вивід

# Read files
te1736866 = Читати файли

# list folders and read files, over SFTP
tf3b3e2e7 = переглядати папки й читати файли через SFTP

# Write files
tc9796e43 = Записувати файли

# over SFTP; where risky ones wait, every write waits for you
t2d9c8c34 = через SFTP; у режимі «Запитувати про ризиковані» кожен запис чекає на вас

# Read notes
t199095f4 = Читати нотатки

# the notes about the host, but never a sensitive one
t422cccaf = нотатки про цей хост, але ніколи — конфіденційні

# Add to notes
tb80fd9c4 = Доповнювати нотатки

# a new note about the host, or more at the end of one; never changes what is there
tb972781e = нова нотатка про цей хост або продовження в кінці нотатки; написане не змінюється

# Use snippets
t7dbb24e6 = Використовувати сніпети

# list the snippets offered for the host, and run one where it may run commands
t7b7c08af = переглядати сніпети для цього хоста й виконувати їх там, де дозволено команди

# Commands
t971550f3 = Команди

# Given to {client} already: {hosts}. Giving them again replaces what they had; to change one alone, click it under Hosts given.
tbe5d1d91 = Уже надано { $client }: { $hosts }. Повторне надання замінить попередні налаштування; щоб змінити лише один, натисніть на нього в розділі «Надані хости».

# It never sees a key, a password or a passphrase: a host that would ask for one is refused, and one whose key is not known yet waits for you to trust it. A host's output can carry words meant to steer an agent: give hosts to one you trust with them.
t37801a34 = Він ніколи не бачить ні ключа, ні пароля, ні парольної фрази: хост, який запитав би їх, відхиляється, а хост, ключ якого ще невідомий, чекає, доки ви йому не довіритеся. Вивід хоста може містити слова, що мають керувати агентом: надавайте хости лише клієнту, якому їх довіряєте.

# {given} of {most} hosts on Free: take one back, or get Plus to give AI as many as you like.
td4cda0c4 = { $given } з { $most } хостів на Free: відкличте один або перейдіть на Plus, щоб надавати AI скільки завгодно хостів.

# Subscribe
t006ab0a3 = Оформити підписку

# Buy Plus
tafc5ca81 = Купити Plus

# When AI runs a command
tc94fc353 = Коли AI виконує команду

# For hosts given from now on; each can be set apart in the table above. Every command is kept in AI activity, whichever this is.
t608375b2 = Для хостів, наданих відтепер; для кожного можна задати своє в таблиці вище. Кожна команда зберігається на вкладці «Активність AI», хоч би що тут було вибрано.

# Risky: a command with any of these, a line each, waits for you
te371b0dd = Ризиковані: команда з будь-яким із цих слів (по одному на рядок) чекає на вас

# The usual list
tcc58d242 = Звичайний список

# Lines of the usual list this one does not have: a click puts one in where the cursor is in the list, or at its end.
t99899f7d = Рядки звичайного списку, яких немає в цьому: клацання вставляє рядок туди, де стоїть курсор у списку, або в його кінець.

# Add them
t2ad0d606 = Додати їх

# It runs at once where risky ones wait: no line of the list is in it.
t3bec247c = Там, де ризиковані команди чекають, вона виконається одразу: у ній немає жодного рядка списку.

# It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t8810b528 = Команда чекає на вас: shellwing не може зрозуміти, що вона запускає, — її програма береться зі змінної, іншої команди або конвеєра.

# It waits for you: it has {words}, from the risky list.
tf2b709df = Команда чекає на вас: у ній є { $words } зі списку ризикованих.

# Kept on this computer, as plain text, in parts of {part} MB: what each command printed, its first 64 KB. When they are more than this, the oldest part goes. AI activity shows the last 1000, and clears them all.
tc60b799b = Зберігається на цьому комп’ютері відкритим текстом, частинами по { $part } МБ: вивід кожної команди, його перші 64 КБ. Коли більше за це, найстаріша частина видаляється. Активність AI показує останні 1000 і очищає все.

# At least {least} MB: {mb} MB is kept until then.
t4a3240e4 = Не менше { $least } МБ: доти лишається { $mb } МБ.

# sudo's password
t056c2757 = Пароль sudo

# An agent's command that needs sudo's password waits for you to type it, every time; it never sees it. Allowed, it may be kept for that agent on that host this long, at most {most} minutes; 0: never kept.
t1f477160 = Команда агента, якій потрібен пароль sudo, щоразу чекає, поки ви його введете; агент його ніколи не бачить. Дозволений пароль можна запам'ятати для цього агента на цьому хості на цей час, не більше { $most } хвилин; 0 — ніколи не запам'ятовувати.

# minutes
tadbcc5ee = хвилин

# unlock its windows
t7c69953e = розблокувати свої вікна

# Confirm it is you to unlock shellwing.
t31ace1f1 = Підтвердьте, що це ви, щоб розблокувати shellwing.

# Checking…
t87f62cb7 = Перевірка…

# Not confirmed: shellwing stays locked.
t1db04c44 = Не підтверджено: shellwing залишається заблокованим.

# That is not the password.
t06b4bdb7 = Це не той пароль.

# Cannot confirm it is you: {e}
t0a90c137 = Не вдається підтвердити, що це ви: { $e }

# Windows Hello or your Windows password unlocks it.
tfe68d2e0 = Його розблоковує Windows Hello або ваш пароль Windows.

# Touch ID or your Mac's password unlocks it.
tdd855245 = Його розблоковує Touch ID або пароль вашого Mac.

# Your login password unlocks it.
t8eeb5228 = Його розблоковує ваш пароль для входу в систему.

# Unlock
t9c799975 = Розблокувати

# Quit shellwing
t8857c967 = Вийти з shellwing

# shellwing is locked
t665c7b6c = shellwing заблоковано

# Your login password
t2348e42c = Ваш пароль для входу в систему

# shellwing is locked: unlock it in its main window.
tf4ae07e3 = shellwing заблоковано: розблокуйте його в головному вікні.

# {what} is not in the App Store's shellwing.
t26a3e825 = { $what } немає в shellwing з App Store.

# The local terminal
t3c0a6ff9 = Локального термінала

# Daylight
t29cc3b47 = Денний

# Paper
tfea8bfd9 = Папір

# Soft gray
t6d3b9d7c = М'який сірий

# High contrast
tdc2a9fd1 = Висока контрастність

# Mist
td071b28c = Туман

# Sage
t5152348d = Шавлія

# Lavender
t40f6ad0e = Лаванда

# Sand
t3e40cd83 = Пісок

# Dusk
t44655688 = Сутінки

# Neutral
te9330778 = Нейтральні

# Graphite
tcc5f9dad = Графіт

# Midnight
tfc321421 = Північ

# Slate
t9637e38e = Сланець

# Dim
t35691dd9 = Приглушений

# Deep sea
t372a2e54 = Глибоке море

# Espresso
t77f4d515 = Еспресо

# Forest
t953ca480 = Ліс

# Plum
t1d8d478b = Слива

# An edit of {remote} was not written back to the server; the file is kept as {path}.
t62769e5b = Зміну { $remote } не записано на сервер; файл збережено як { $path }.

# {n} edited file was not written back to the server; it is kept in Downloads: {files}. | {n} edited files were not written back to the server; they are kept in Downloads: {files}.
td8a345bd =
    { $n ->
        [one] { $n } змінений файл не записано на сервер; його збережено в Downloads: { $files }.
        [few] { $n } змінені файли не записано на сервер; їх збережено в Downloads: { $files }.
        [many] { $n } змінених файлів не записано на сервер; їх збережено в Downloads: { $files }.
       *[other] { $n } зміненого файлу не записано на сервер; їх збережено в Downloads: { $files }.
    }

# no editor command
tbf2a5d3a = немає команди редактора

# no text editor found
t6256b3da = текстовий редактор не знайдено

# Name
t0fe07306 = Назва

# The connection ended.
tc85117e2 = З'єднання завершилося.

# The connection ended while writing back.
t424caf2a = З'єднання завершилося під час запису на сервер.

# Not connected.
tc9ec8929 = Немає підключення.

# Cannot make a folder to edit in: {err}
t4d82727e = Не вдалося створити папку для редагування: { $err }

# the text editor
t91cdab0c = текстовий редактор

# Cannot start {who}: {e}
tc39185d1 = Не вдалося запустити { $who }: { $e }

# Not connected: written back once it is.
t8345869d = Немає підключення: файл буде записано на сервер після підключення.

# Not written back: {e}
t6b172035 = Не записано на сервер: { $e }

# Cannot move it to Downloads: {e}
t33407575 = Не вдалося перемістити в Downloads: { $e }

# not written back to the server: discard your changes?
t1adcdad0 = не записано на сервер: відкинути зміни?

# opening…
t185c4e41 = відкриття…

# in the editor; each save is written back
tcf8122af = у редакторі; кожне збереження записується на сервер

# written back at {t}
t4a0a44e2 = записано на сервер о { $t }

# writing back…
ta2088cca = запис на сервер…

# changed on the server since you opened it
tf8056821 = змінено на сервері після відкриття

# not on the server; moved to Downloads as {name}
tbc889b90 = немає на сервері; переміщено в Downloads як { $name }

# Open
t538b10e9 = Відкрити

# Discard
t1e706c21 = Відкинути

# Keep in Downloads
t3052af2e = Залишити в Downloads

# Show
t29742e5c = Показати

# Overwrite
t78ff0e92 = Перезаписати

# Retry
t8036af59 = Повторити

# Upload
t826f7f7c = Вивантажити

# Not deleted: {err}
t74196840 = Не видалено: { $err }

# Edit in text editor
td8d39fb8 = Редагувати в текстовому редакторі

# Edit in {editor}
te44cd57b = Редагувати в { $editor }

# Open with default app
t5ef80ec5 = Відкрити в застосунку за замовчуванням

# Download
t6964bb19 = Завантажити

# Download As…
t955e4fd1 = Завантажити як…

# New folder…
t4f4860f1 = Нова папка…

# Upload…
tb19d9b38 = Вивантажити…

# Refresh
t0815aad4 = Оновити

# Copy path
tf165cb2b = Копіювати шлях

# Rename…
t8628af0d = Перейменувати…

# Delete…
t2fed07aa = Видалити…

# link
t0ddb0669 = посилання

# {percent}% · {rate}/s
td8a3a0d4 = { $percent }% · { $rate }/с

# starting…
t1a0ebe8f = запуск…

# already there
te2f6c72d = уже існує

# Merge
t8b725bc7 = Об'єднати

# Replace
te4d54f63 = Замінити

# Skip
tc197c7e2 = Пропустити

# done · {size}
t38ca2d3b = готово · { $size }

# Files
te71d1b30 = Файли

# Home
t52f50eae = Домашня

# New folder
t1926d127 = Нова папка

# Rename {old}
t2a3708da = Перейменувати { $old }

# Enter to save · Esc to cancel
t9abaa44e = Enter — зберегти · Esc — скасувати

# Delete the folder {name} and everything in it?
t219d4be7 = Видалити папку { $name } і весь її вміст?

# Delete {name}?
t4397aaa4 = Видалити { $name }?

# Delete
t5797ea6a = Видалити

# Opening SFTP…
t6c4d75a4 = Відкриття SFTP…

# Loading…
tc4e2f181 = Завантаження…

# Empty folder.
t56515154 = Папка порожня.

# Right-click a file or folder for its actions; drop files here to upload them.
t1377d961 = Клацніть файл або папку правою кнопкою, щоб побачити дії; перетягніть файли сюди, щоб вивантажити їх.

# Production
t89cb4f3a = Production

# A name is needed.
tad1c356c = Потрібна назва.

# Another group has this name.
tc0f2f206 = Інша група вже має таку назву.

# There is no config directory to save in.
t24dff34a = Немає каталогу конфігурації для збереження.

# This group cannot be found in hosts.toml.
tbc9872ca = Цю групу не знайдено в hosts.toml.

# New group
tb7b3f75a = Нова група

# Group in hosts.toml
tfc009326 = Група в hosts.toml

# Not saved yet
t8662a2eb = Ще не збережено

# Same as the app
tf3e994b9 = Як у застосунку

# Theme for its hosts
t9d045818 = Тема для її хостів

# None
t304ff7fb = Немає

# Certificates from
te7ecc3f7 = Сертифікати від

# No hosts yet. Choose this group in a host's editor.
t73e08796 = Хостів ще немає. Виберіть цю групу в редакторі хоста.

# Choose the group in a host's editor to put the host in it.
t880fbefc = Щоб додати хост до групи, виберіть її в редакторі хоста.

# {n} host: {names} | {n} hosts: {names}
t79084a5c =
    { $n ->
        [one] { $n } хост: { $names }
        [few] { $n } хости: { $names }
        [many] { $n } хостів: { $names }
       *[other] { $n } хоста: { $names }
    }

# Group
t0574902c = Група

# Color
te5b43cf8 = Колір

# A host's own theme wins over its group's.
tad991bdd = Власна тема хоста має перевагу над темою його групи.

# Its hosts sign in with a certificate from this organization on your shellwing server, good for a few hours. Its admins choose the accounts you may log in as.
t441237fe = Його хости входять за сертифікатом цієї організації на вашому сервері shellwing, чинним кілька годин. Її адміністратори обирають облікові записи, під якими ви можете входити.

# Delete {title}?
ta14ea5b3 = Видалити { $title }?

# Delete {title}? Its {n} host stay. | Delete {title}? Its {n} hosts stay.
t7eb2e426 =
    { $n ->
        [one] Видалити { $title }? Її { $n } хост залишиться.
        [few] Видалити { $title }? Її { $n } хости залишаться.
        [many] Видалити { $title }? Її { $n } хостів залишаться.
       *[other] Видалити { $title }? Її { $n } хоста залишаться.
    }

# Automatic
t616a6784 = Автоматично

# Key file
t6ed7c612 = Файл ключа

# Password
t2cc30838 = Пароль

# Agent only
t80e1a754 = Лише агент

# optional
t49c5d8f9 = необов'язково

# 10.0.0.5 or host.example.com
t685963cf = 10.0.0.5 або host.example.com

# your login name
t62d0236a = ваше ім'я для входу

# a host here, an ssh alias, or user@host
tdcf5544b = хост зі списку, псевдонім ssh або user@host

# Staging
tcb81d7c6 = Staging

# Search icons
t024abc2b = Шукати значки

# Another host has this name.
te27e50cd = Інший хост уже має таку назву.

# No spaces.
t02933ecd = Без пробілів.

# Another host uses this.
t946bf8e8 = Це вже використовує інший хост.

# An address is needed.
t140a0aeb = Потрібна адреса.

# 1 to 65535.
t1bbc0d91 = Від 1 до 65535.

# Choose a key.
t6e8ece2a = Виберіть ключ.

# Seconds, 0 to 3600 (0: none).
tc0567af7 = Секунди, від 0 до 3600 (0: вимкнено).

# A host cannot jump through itself.
t272071b9 = Хост не може бути проміжним для самого себе.

# Jump hosts or a command: one of them, not both.
t1a129586 = Проміжні хости або команда: щось одне, не обидва.

# new key
t2aaac45a = новий ключ

# the vault is not open
t97a4b927 = сховище не відкрито

# No key made: {e}
t4e14e42b = Ключ не створено: { $e }

# A full path, such as /root/.ssh/id_ed25519.
ta80b048d = Повний шлях, наприклад /root/.ssh/id_ed25519.

# Its passphrase
t279e8bbb = Його парольна фраза

# That passphrase does not open it.
t05c6a9c1 = Ця парольна фраза не підходить.

# {path} is not an OpenSSH private key.
te16bf944 = { $path } не є закритим ключем OpenSSH.

# Not copied: {e}
t03370a6b = Не скопійовано: { $e }

# Waiting for the password…
tc4be2aeb = Очікування пароля…

# Add to the vault
t236cfbb2 = Додати до сховища

# Read as administrator
t44c7c72e = Прочитати як адміністратор

# Key file, read as administrator
t023daf07 = Файл ключа, прочитаний як адміністратор

# The system asks for an administrator's password, once. The key then goes into the vault as one of your own: from then on your vault keeps it, not the file's owner, and it syncs to your other devices.
tfd88dc14 = Система один раз запитає пароль адміністратора. Потім ключ потрапить до сховища як ваш власний: відтоді його зберігає ваше сховище, а не власник файлу, і він синхронізується з іншими вашими пристроями.

# This host cannot be found in hosts.toml.
ta0e18527 = Цей хост не знайдено в hosts.toml.

# You may connect to the hosts of {name}, not change them.
t90a5554d = Ви можете підключатися до хостів { $name }, але не змінювати їх.

# This host's collection is no longer synced here.
tdd3d6aa3 = Колекція цього хоста тут більше не синхронізується.

# {name} copy
t0d616a81 = { $name } копія

# Choose
t73c66160 = Вибрати

# Chosen here: the host is not asked which system it runs.
tcef39ba0 = Вибрано тут: хост не питають, яка на ньому система.

# Automatic: {system}
td31d5fc9 = Автоматично: { $system }

# Seen on the host, which is asked again at most once a day.
tfafb596b = Повідомлено хостом; його питають знову не частіше ніж раз на день.

# The host would not say which system it runs. It is asked again at most once a day.
t65649443 = Хост не повідомив, яка на ньому система. Його питають знову не частіше ніж раз на день.

# Shows the system the host runs, once it has connected.
t1cc0e6ad = Показує систему хоста після підключення до нього.

# Icon
t68e6cb10 = Значок

# Change
ta1de2fdd = Змінити

# Systems
t39f411dd = Системи

# Cloud
tc0821b1e = Хмара

# Themes
tbf419633 = Теми

# No icon matches.
t23c804ac = Немає відповідних значків.

# host name
t8465975e = назва хоста

# Reaches
t9a71395c = Доступ до

# Key
tcd1ac90c = Ключ

# Through
t2e38a41a = Через

# Forwards
t5567756b = Переадресації

# It could not be read.
t54886f1b = Не вдалося прочитати.

# From ~/.ssh/config
t85f5968b = З ~/.ssh/config

# Host from ~/.ssh/config
t6a7dc843 = Хост з ~/.ssh/config

# shellwing reads this file but never writes to it. Edit it in your editor, or make a copy here to add a group, a theme, forwards or a saved password.
t509e342f = shellwing читає цей файл, але ніколи не записує в нього. Редагуйте його у своєму редакторі або створіть тут копію, щоб додати групу, тему, переадресації чи збережений пароль.

# Open config file
t54ea8995 = Відкрити файл конфігурації

# Copy to my hosts
t72c32fa6 = Копіювати до моїх хостів

# New host
t5c18d08d = Новий хост

# Saved in hosts.toml
teae7befe = Збережено в hosts.toml

# Alias for the command line
ted5013c8 = Псевдонім для командного рядка

# Address
t700560f3 = Адреса

# User
te0a63e12 = Користувач

# Sign in
t744be623 = Вхід

# {name} · in the vault · {kind}
tbf1c044e = { $name } · у сховищі · { $kind }

# Choose a key
t32d1fb40 = Виберіть ключ

# {name}   in the vault · {kind}
ta6d50f9b = { $name }   у сховищі · { $kind }

# Another key file…
t6f4497c1 = Інший файл ключа…

# Key file as administrator…
t7c2b0195 = Файл ключа як адміністратор…

# + Generate a key for this host
ta1a39e38 = + Згенерувати ключ для цього хоста

# + Generate a key for {host}
t2065d130 = + Згенерувати ключ для { $host }

# the host
t39dac2c6 = хост

# {name} is new: {host} does not have it yet. Saving and installing signs in once another way (a password, say), then adds it.
t7ecf0d6d = { $name } — новий ключ: на { $host } його ще немає. «Зберегти та встановити» спершу один раз увійде іншим способом (наприклад, за паролем), а потім додасть його.

# Save and install on {host}
t1707b1d3 = Зберегти та встановити на { $host }

# This key is in your own vault: the others with access to {name} cannot sign in with it. Choose a key file they have, a password, or the organization's certificates.
t123028f6 = Цей ключ у вашому власному сховищі: інші, хто має доступ до { $name }, не зможуть увійти з ним. Виберіть файл ключа, який у них є, пароль або сертифікати організації.

# Tries the agent, then your keys in ~/.ssh and the vault, then asks for a password, like ssh.
t786a9bff = Пробує агент, потім ваші ключі в ~/.ssh і сховищі, потім запитує пароль, як ssh.

# Kept in the vault: no passphrase to ask for.
t74ee0f69 = Зберігається у сховищі: парольна фраза не запитується.

# Passphrase: asked for when needed, and can be saved in the vault.
tbdfc0bf6 = Парольна фраза: запитується за потреби, її можна зберегти у сховищі.

# Asked for when connecting, and can be saved in the vault.
ta6140863 = Запитується під час підключення, його можна зберегти у сховищі.

# Uses the keys in your ssh-agent.
t3a4ba988 = Використовує ключі з вашого ssh-agent.

# {name} (from the group)
t5d454f47 = { $name } (з групи)

# Same as the group
t046bf19d = Як у групі

# A certificate from the organization is tried first, before the way above.
t07c38387 = Спершу пробується сертифікат організації, перед способом вище.

# + Add jump
t3f09cb93 = + Додати проміжний хост

# Route
td7d630be = Маршрут

# Jump through, in order
tfc8a9b1f = Через проміжні хости, по черзі

# Enter adds what you typed · Esc stops adding
ta13c2c20 = Enter додає введене · Esc завершує додавання

# Or through a command
t7ba76a07 = Або через команду

# Its input and output carry the connection, as ssh's ProxyCommand: %h, %p, %r and %n are the host, port, user and name. It runs on computers, not phones.
t011a46a2 = Її ввід і вивід несуть з'єднання, як ProxyCommand у ssh: %h, %p, %r і %n — це хост, порт, користувач та ім'я. Працює на комп'ютерах, не на телефонах.

# + Add forward
tcfdf6ef4 = + Додати переадресацію

# Port forwarding
tb033f949 = Переадресація портів

# Set up every time this host connects.
t0d74aaf9 = Налаштовується щоразу, коли цей хост підключається.

# Sync
t89a71bba = Синхронізація

# Keep on this device only
t20b0191f = Зберігати лише на цьому пристрої

# Not synced: other devices do not see this host.
t657130a6 = Не синхронізується: інші пристрої не бачать цього хоста.

# Synced with your other devices when sync is on.
tb80f1c8f = Синхронізується з іншими вашими пристроями, коли синхронізацію ввімкнено.

# {n} (this host only)
tb6562d26 = { $n } (лише цей хост)

# Organize
t6ddb17ec = Упорядкування

# My hosts
tcb6506f0 = Мої хости

# Saved in
tf3fe99c3 = Зберегти в

# Everybody with access to the collection sees it, end-to-end encrypted.
t4152ce3a = Його бачать усі, хто має доступ до колекції; наскрізне шифрування.

# Only you see it, on your devices.
t6f22a0a3 = Його бачите лише ви, на своїх пристроях.

# Saving moves it from {from} to {to}: it is deleted for everybody with access to {from}.
t4c0827d7 = Під час збереження його буде переміщено з { $from } до { $to } і видалено для всіх, хто має доступ до { $from }.

# Saving moves it from {from} to {to}.
taf4375c8 = Під час збереження його буде переміщено з { $from } до { $to }.

# In the collection {name}: everybody with access to it sees it.
t98d877a2 = У колекції { $name }: його бачать усі, хто має до неї доступ.

# Tags
t76bda0c0 = Теги

# + New group…
t9d11ac85 = + Нова група…

# New group's name
t2e4cb82f = Назва нової групи

# Made when you save this host.
taf695c2c = Створюється під час збереження цього хоста.

# Shown on the tab and the pane border
t090fc8f1 = Показується на вкладці та рамці панелі

# Favorite: listed first in the host list
t527b0c5e = Обране: першим у списку хостів

# Terminal
t93c562d1 = Термінал

# Theme
t4eaf7c92 = Тема

# Run after connecting
t2b3c50ce = Виконати після підключення

# Typed into the shell once it is ready, after every connect and reconnect.
t2ac048fc = Вводиться в оболонку, щойно вона готова, після кожного підключення та перепідключення.

# App setting
t4e528c40 = Налаштування застосунку

# Ask
t7cfd61b2 = Запитувати

# Accept new
ta6e1de9b = Приймати нові

# Strict
t6d561894 = Суворо

# Always
tad4bbd04 = Завжди

# Never
tb2ff2b29 = Ніколи

# none
tada7afdb = немає

# {s} s
te78896af = { $s } с

# Advanced
t60f3de7b = Додатково

# Unknown host key
t57114866 = Невідомий ключ хоста

# The app's setting is {app_key} now. A changed key is always refused.
t6669805b = Зараз у застосунку: { $app_key }. Змінений ключ завжди відхиляється.

# Session log
t54c8d181 = Журнал сеансу

# Always: each session is logged to a file from its start. Never: not even when the app logs every session. The app logs {logs} now.
t9ccf92c6 = Завжди: кожен сеанс записується у файл від самого початку. Ніколи: навіть якщо застосунок записує кожен сеанс. Зараз застосунок записує: { $logs }.

# every session
t4dbfb628 = кожен сеанс

# Keepalive
t3d5b35a9 = Keepalive

# Seconds between checks; 0: none. Empty: the app's setting ({app_alive}).
t66f5835d = Секунди між перевірками; 0: вимкнено. Порожньо: налаштування застосунку ({ $app_alive }).

# Forward my agent to this host
t80664148 = Переадресовувати мій агент на цей хост

# While you are connected, whoever is root on this host can sign in elsewhere with your keys too. Only for hosts you trust.
t741afb89 = Поки ви підключені, будь-хто з правами root на цьому хості теж може входити деінде з вашими ключами. Лише для хостів, яким ви довіряєте.

# From this host you could then git push or ssh further with the keys on this computer; they are never copied there.
t01f5f399 = Тоді з цього хоста можна буде виконувати git push або ssh далі з ключами цього комп'ютера; вони ніколи туди не копіюються.

# X11 windows
td33b1f40 = Вікна X11

# As ~/.ssh/config
tff363503 = Як у ~/.ssh/config

# Untrusted
tb69519d9 = Без довіри

# Trusted
t102c70dc = З довірою

# Lets programs on the host open windows here, on an X server. Untrusted ones are kept from your other windows and keyboard; trusted ones are not, so only for hosts you trust.
t07477a92 = Дозволяє програмам на хості відкривати вікна тут, на X-сервері. Програми без довіри ізольовані від інших ваших вікон і клавіатури; з довірою — ні, тому лише для хостів, яким ви довіряєте.

# Some fields need a look.
teaa35f1a = Перевірте деякі поля.

# Delete {title} for everybody with access to {collection}?
t29fd2554 = Видалити { $title } для всіх, хто має доступ до колекції { $collection }?

# Delete {title} from hosts.toml?
t596a83da = Видалити { $title } з hosts.toml?

# Duplicate
tfc330336 = Дублювати

# Save and connect
t83731197 = Зберегти та підключитися

# Command palette
td54729b1 = Палітра команд

# New tab
td3a5555a = Нова вкладка

# Close the pane
tc4b0686e = Закрити панель

# Split right
t7c661b21 = Розділити праворуч

# Split down
t8ebf2909 = Розділити донизу

# Pane to the left
tbf1cdf5c = Панель ліворуч

# Pane to the right
tddc060a9 = Панель праворуч

# Pane above
t842141d6 = Панель вище

# Pane below
t46005f86 = Панель нижче

# Next tab
tb7610e87 = Наступна вкладка

# Previous tab
t2908a747 = Попередня вкладка

# Go to tab 1–9
t412f3292 = Перейти до вкладки 1–9

# Every tab, by host
td3226d58 = Усі вкладки за хостами

# Host list
t2c78c1d9 = Список хостів

# Find in the pane
t9dcfe91c = Знайти в панелі

# Type in every pane
t5938c30b = Вводити в усі панелі

# Settings
t4b058728 = Налаштування

# Next theme
t9f747e2d = Наступна тема

# Previous theme
t4c4139ed = Попередня тема

# Quit
tc7b3d356 = Вийти

# Paste
tb34a0288 = Вставити

# Larger text
t0acf4d25 = Збільшити текст

# Smaller text
t3c9ae792 = Зменшити текст

# Text at its set size
tfd1aa132 = Заданий розмір тексту

# Scroll up a page
t3904cd21 = Прокрутити на сторінку вгору

# Scroll down a page
t6cd6ecda = Прокрутити на сторінку вниз

# Back to the bottom
t8f497cc3 = Повернутися донизу

# {key} alone is for typing: hold Cmd, Ctrl or Option with it.
ta81ce4ca = { $key } без модифікаторів служить для введення тексту: утримуйте разом із нею Cmd, Ctrl або Option.

# {key} alone is for typing: hold Ctrl or Alt with it.
t834f7024 = { $key } без модифікаторів служить для введення тексту: утримуйте разом із нею Ctrl або Alt.

# {key} belongs to the system: it never reaches Shellwing.
tcf75feb6 = { $key } належить системі: вона ніколи не доходить до Shellwing.

# {key} is {what}, which cannot be changed.
t01906ac3 = { $key } — це «{ $what }», і це не можна змінити.

# config.toml, [shortcuts]: no shortcut is named `{name}`.
t331b3467 = config.toml, [shortcuts]: немає сполучення клавіш із назвою `{ $name }`.

# config.toml, [shortcuts] {name}: `{key}`: {error}
tb915b010 = config.toml, [shortcuts] { $name }: `{ $key }`: { $error }

# config.toml, [shortcuts] {name}: {why}
t71adda1f = config.toml, [shortcuts] { $name }: { $why }

# config.toml, [shortcuts]: `{key}` is given to both {kept} and {lost}; {kept} keeps it.
te833da37 = config.toml, [shortcuts]: `{ $key }` призначено і { $kept }, і { $lost }; залишається за { $kept }.

# config.toml, [shortcuts] {name}: `{key}` does not fit; only go_to_tab takes `digit` (1 to 9), and it takes nothing else.
ta357f31b = config.toml, [shortcuts] { $name }: `{ $key }` не підходить; `digit` (від 1 до 9) приймає лише go_to_tab, і нічого іншого він не приймає.

# Import
t573e0af4 = Імпорт

# No hosts in it.
tbb05fee9 = У ньому немає хостів.

# Looking for other SSH apps…
tb71f4415 = Пошук інших SSH-застосунків…

# No other SSH app with hosts was found here.
tecba4271 = Інших SSH-застосунків із хостами тут не знайдено.

# Import hosts
t956d1e67 = Імпорт хостів

# Found on this computer
td811df9d = Знайдено на цьому комп'ютері

# Or a file another app exported
t9e7f0266 = Або файл, експортований іншим застосунком

# Choose a file or folder…
t379a2c2c = Вибрати файл або папку…

# PuTTY or KiTTY .reg, MobaXterm .mxtsessions, SecureCRT's XML or Sessions folder, Xshell .xts or Sessions folder, Tabby's config.yaml, an ssh config, or CSV with a header.
tf846074b = .reg з PuTTY або KiTTY, .mxtsessions з MobaXterm, XML або папка Sessions з SecureCRT, .xts або папка Sessions з Xshell, config.yaml з Tabby, файл ssh config або CSV із заголовком.

# Passwords are not imported: a host asks for its own the first time, and offers to keep it in the vault.
t1b7a0685 = Паролі не імпортуються: хост запитає свій пароль під час першого підключення й запропонує зберегти його у сховищі.

# Import from {app}
tb591e273 = Імпорт з { $app }

# {n} host checked, of {total}. | {n} hosts checked, of {total}.
t18f6360c =
    { $n ->
        [one] Позначено { $n } хост із { $total }.
        [few] Позначено { $n } хости з { $total }.
        [many] Позначено { $n } хостів із { $total }.
       *[other] Позначено { $n } хоста з { $total }.
    }

# {was} here is another host: named apart.
t3dd0ab4e = Тут { $was } — це інший хост: дано іншу назву.

# Already here as {name}.
t536acaec = Уже є тут як { $name }.

# Added: other hosts go through it.
te8d2ba16 = Додано: через нього підключаються інші хости.

# No group
t2721e1c1 = Без групи

# {n} left out | {n} left out
t1e072c4b =
    { $n ->
        [one] Пропущено { $n }
        [few] Пропущено { $n }
        [many] Пропущено { $n }
       *[other] Пропущено { $n }
    }

# This is not a file hosts can be imported from.
tad56c9e9 = З цього файлу не можна імпортувати хости.

# {app} keeps this file encrypted, so it cannot be read here.
t63a77bb5 = { $app } зберігає цей файл у зашифрованому вигляді, тому тут його не прочитати.

# Cannot read it: {e}
t4fd94e68 = Не вдається прочитати: { $e }

# Its key is PuTTY's .ppk: convert it with puttygen (OpenSSH format) to sign in with it.
t484769a7 = Його ключ — .ppk з PuTTY: щоб входити з ним, перетворіть його у формат OpenSSH за допомогою puttygen.

# Its key {name} is in {app}'s own store: export it there, then add it under Keys.
t09682d64 = Його ключ { $name } зберігається у власному сховищі { $app }: експортуйте його звідти, а потім додайте в розділі «Ключі».

# Its jump host {name} is not among the hosts: left out.
t00d9e5b4 = Його проміжного хоста { $name } немає серед хостів: пропущено.

# {name}: not SSH ({protocol})
te0c47344 = { $name }: не SSH ({ $protocol })

# {name}: no address
t9f701d25 = { $name }: немає адреси

# Reading…
t6aad8485 = Читання…

# Back
tc2954bc2 = Назад

# Import {n} host | Import {n} hosts
t040b2da6 =
    { $n ->
        [one] Імпортувати { $n } хост
        [few] Імпортувати { $n } хости
        [many] Імпортувати { $n } хостів
       *[other] Імпортувати { $n } хоста
    }

# Hide the password
te44ecfcb = Сховати пароль

# Show the password
t6d746fd8 = Показати пароль

# Not read: the password was not given.
tf6b727a9 = Не прочитано: пароль не введено.

# Not read: the system did not allow it.
t0def7028 = Не прочитано: система не дозволила.

# This system cannot ask for an administrator's password.
t8f851e9c = Ця система не може запитати пароль адміністратора.

# Not read: {why}
t9133669c = Не прочитано: { $why }

# Ed25519 (recommended)
t7294b934 = Ed25519 (рекомендовано)

# A name, to tell your keys apart
t6c2bbece = Назва, щоб розрізняти ключі

# Copied the public key.
t66ef7116 = Відкритий ключ скопійовано.

# Not renamed: {e}
t836adf69 = Не перейменовано: { $e }

# Servers that have its public key will not let it in from here any more, from any of your devices.
tf9cc53bc = Сервери з його відкритим ключем більше не пускатимуть з ним звідси — з жодного з ваших пристроїв.

# {hosts} sign in with it: they will try the other ways (the agent, ~/.ssh, a password) instead. Servers that have its public key keep it until you remove it there.
t20cb489a = { $hosts } входять із ним: натомість вони спробують інші способи (агент, ~/.ssh, пароль). Сервери з його відкритим ключем зберігатимуть його, доки ви не видалите його там.

# Deleted {name}.
t0c7abd07 = { $name } видалено.

# Not deleted: {e}
t12e9b880 = Не видалено: { $e }

# The two passphrases differ.
teb0402b1 = Парольні фрази не збігаються.

# the key is not in the vault
t7ab0b044 = ключа немає у сховищі

# the key does not read
t25447ed3 = ключ не читається

# Written to {path} and its .pub.
td30d7d74 = Записано в { $path } і відповідний .pub.

# Not written: {e}
t3ccd278a = Не записано: { $e }

# Cannot read {path}: {e}
t7b24cd24 = Не вдалося прочитати { $path }: { $e }

# Saved the passphrase of {file_name}: it is not asked for again.
t181d393f = Парольну фразу { $file_name } збережено: більше її не запитуватимуть.

# Not saved: {e}
ta9354472 = Не збережено: { $e }

# {name} is in the vault now, and syncs to your other devices.
td3d8b162 = { $name } тепер у сховищі й синхронізується з іншими вашими пристроями.

# {name} is in the ssh-agent now, until it stops.
tf6d081d4 = { $name } тепер в ssh-agent, доки той не зупиниться.

# Not added: {e}
t6ff07db9 = Не додано: { $e }

# {name} is out of the ssh-agent.
t5ed55b5e = { $name } вилучено з ssh-agent.

# Not removed: {e}
t7b4feb23 = Не вилучено: { $e }

# The key is not in the vault.
t16ca2ffe = Ключа немає у сховищі.

# Forgot the passphrase of {path}: it is asked for again.
t4b242af5 = Парольну фразу { $path } забуто: її знову запитуватимуть.

# Not forgotten: {e}
t0e3fb3a1 = Не забуто: { $e }

# not used by a host yet
t7a67a5ad = поки не використовується жодним хостом

# used by {one}
tefe52e8f = використовує { $one }

# used by {a}, {b}
t72e17f0a = використовують { $a }, { $b }

# used by {n} host | used by {n} hosts
tb629858a =
    { $n ->
        [one] використовує { $n } хост
        [few] використовують { $n } хости
        [many] використовують { $n } хостів
       *[other] використовують { $n } хоста
    }

# Copy public key
tccf653ee = Копіювати відкритий ключ

# Install on…
t0dfc84df = Встановити на…

# no passphrase
ta9025922 = без парольної фрази

# passphrase saved in the vault
t2c083e8e = парольну фразу збережено у сховищі

# passphrase
t643fc8a5 = парольна фраза

# also in the vault
t867e5d66 = також у сховищі

# the same key as {path}
t0e1c7d80 = той самий ключ, що й { $path }

# the same key as {name} in the vault
tdfa4ba60 = той самий ключ, що й { $name } у сховищі

# only in the agent
t3c2bc198 = лише в агенті

# the agent's key
t7e7cc13c = ключ агента

# (no comment)
t786863d8 = (без коментаря)

# Export to file…
t7b929ace = Експортувати у файл…

# A passphrase, or none
t79f95085 = Парольна фраза або порожньо

# The passphrase again
tc3b3d2cc = Парольна фраза ще раз

# Remove from ssh-agent
td745f8e9 = Вилучити з ssh-agent

# Add to ssh-agent
t44341cdb = Додати до ssh-agent

# Copy to vault
t7ac5f049 = Копіювати до сховища

# Save its passphrase…
tf91e6d9a = Зберегти парольну фразу…

# Forget its saved passphrase
tc70cfa3b = Забути збережену парольну фразу

# Generate a key
t1824e4f6 = Згенерувати ключ

# Only for you, to tell your keys apart.
te5c40fac = Лише для вас, щоб розрізняти ключі.

# Type
td155d06d = Тип

# Ed25519 is short, fast and taken by OpenSSH 6.5 and later. RSA for very old servers.
t4146388b = Ed25519 — короткий, швидкий і підтримується OpenSSH 6.5 і новішими. RSA — для дуже старих серверів.

# Comment
t984f9ffe = Коментар

# Written at the end of the public key: what a server's authorized_keys shows.
t2a1f71fd = Записується в кінці відкритого ключа: це те, що видно в authorized_keys на сервері.

# Kept in the vault, encrypted, and synced to your other devices, so it needs no passphrase. To use it with ssh or git too, export it to a file, with a passphrase if you like.
t504dc243 = Зберігається у сховищі в зашифрованому вигляді й синхронізується з іншими вашими пристроями, тому парольна фраза не потрібна. Щоб використовувати його також з ssh або git, експортуйте його у файл, за бажання з парольною фразою.

# Generating…
t12235a6b = Генерування…

# Generate
tc75562b2 = Згенерувати

# {name} is ready
t17060a6b = { $name } готовий

# A server lets this key in once its public key is in the server's ~/.ssh/authorized_keys. Install it on a host from here, or copy it into a web console (GitHub, GitLab, a cloud provider).
tb989d6aa = Сервер пускає з цим ключем, щойно його відкритий ключ є в ~/.ssh/authorized_keys на сервері. Встановіть його на хост звідси або скопіюйте у вебконсоль (GitHub, GitLab, хмарний провайдер).

# Public key
t9981f45f = Відкритий ключ

# Done
t8dd31791 = Готово

# Install on a host…
ta8313af0 = Встановити на хост…

# Import a key file as administrator
t74d1b96b = Імпорт файлу ключа як адміністратор

# Rename the key
t2c552c07 = Перейменувати ключ

# Rename
tc80631f3 = Перейменувати

# Export {name}
t78124df8 = Експорт { $name }

# Written as an OpenSSH key file, for ssh, git and other tools, with its .pub beside it. A passphrase locks the file; the key in the vault stays as it is.
teb4d5edb = Записується як файл ключа OpenSSH для ssh, git та інших інструментів, з .pub поруч. Парольна фраза захищає файл; ключ у сховищі залишається без змін.

# Passphrase
t191a2dc5 = Парольна фраза

# Again
t58fb56ef = Ще раз

# Choose where…
t65990425 = Вибрати місце…

# Unlock {path}
ta8940d72 = Розблокувати { $path }

# This key file has a passphrase. Type it to copy the key into the vault, where it needs none; the file stays as it is.
tc1aba63d = Цей файл ключа має парольну фразу. Введіть її, щоб скопіювати ключ до сховища, де вона не потрібна; файл залишиться без змін.

# This key file has a passphrase. Type it to hand the key to the ssh-agent; the file stays as it is.
td51093f3 = Цей файл ключа має парольну фразу. Введіть її, щоб передати ключ до ssh-agent; файл залишиться без змін.

# Save the passphrase of {path}
ta6e38b23 = Зберегти парольну фразу { $path }

# Kept in the vault, encrypted, and synced: shellwing then signs in with this key without asking, here and on your other devices.
tf45d84f1 = Зберігається у сховищі в зашифрованому вигляді й синхронізується: shellwing входитиме з цим ключем без запиту — тут і на інших ваших пристроях.

# Asking the agent…
tabb2eee4 = Запит до агента…

# No agent, or it holds no keys.
tcad7e01e = Агента немає або в ньому немає ключів.

# Keys
t602b32ed = Ключі

# Import key file…
t68acce01 = Імпортувати файл ключа…

# As administrator…
t51b1ff28 = Як адміністратор…

# Generate key…
t0d000853 = Згенерувати ключ…

# Keys for signing in to servers. Keys you generate or import here are kept in the vault, encrypted, and sync to your other devices.
t9da1da72 = Ключі для входу на сервери. Ключі, згенеровані або імпортовані тут, зберігаються у сховищі в зашифрованому вигляді й синхронізуються з іншими вашими пристроями.

# The vault cannot be read: {p}
t650c9448 = Не вдається прочитати сховище: { $p }

# In the vault
ta13ebcfd = У сховищі

# synced · used only by shellwing
t0714e99d = синхронізуються · використовуються лише shellwing

# None yet: generate one, or copy one of your key files here.
t95a0c0ba = Поки немає: згенеруйте ключ або скопіюйте сюди один зі своїх файлів ключів.

# In ~/.ssh
t6420c141 = У ~/.ssh

# key files on this computer, shared with ssh and git
t77dbc96f = файли ключів на цьому комп'ютері, спільні з ssh і git

# No key files.
t4c7991a8 = Немає файлів ключів.

# In ssh-agent
t98288f7c = В ssh-agent

# offered first when connecting
tc83ab408 = пропонуються першими під час підключення

# Hosts set to Automatic try the agent, then ~/.ssh, then the vault, then ask for a password.
t0d28103e = Хости з режимом «Автоматично» пробують агент, потім ~/.ssh, потім сховище, а тоді запитують пароль.

# Find a host, or type one to find hashed lines
te7877ac6 = Знайдіть хост або введіть його назву, щоб знайти хешовані рядки

# Cannot read known_hosts: {e}
t57b65f0a = Не вдалося прочитати known_hosts: { $e }

# Removed line {line}: the next connection to it asks about its key. The file as it was is known_hosts.old.
tcea0bcc6 = Рядок { $line } видалено: під час наступного підключення до цього хоста буде запитано про його ключ. Попередню версію файлу збережено як known_hosts.old.

# No hosts yet: each one you trust is added here.
t72b46d71 = Хостів ще немає: сюди додається кожен хост, якому ви довіряєте.

# None matches.
tc9b5b29c = Збігів немає.

# a hashed name
t87a3980c = хешована назва

# {typed} (hashed)
t63339ce3 = { $typed } (хешовано)

# {names} and {hashed} hashed
ta6fa2480 = { $names } і хешованих: { $hashed }

# revoked
tb4e706f5 = відкликано

# certificate authority
t5299ff65 = центр сертифікації

# {fingerprint} · line {line}
t25339948 = { $fingerprint } · рядок { $line }

# Known hosts
tc951355f = Відомі хости

# Open known_hosts
t61ed7186 = Відкрити known_hosts

# The servers you trust, and their keys, from {path}: the same file ssh reads. A server showing another key is refused, and its pane says what changed. Removing one makes the next connection ask about it again.
tfb280692 = Сервери, яким ви довіряєте, і їхні ключі з { $path } — того самого файлу, який читає ssh. Сервер з іншим ключем відхиляється, а його панель показує, що змінилося. Після видалення сервера наступне підключення знову запитає про нього.

# {n} key | {n} keys
tc219ff12 =
    { $n ->
        [one] { $n } ключ
        [few] { $n } ключі
        [many] { $n } ключів
       *[other] { $n } ключа
    }

# Snippet library
t1212f75d = Бібліотека сніпетів

# Its tool (PostgreSQL)
tff6e50ee = Інструмент (PostgreSQL)

# Its task (Backup)
t301e1817 = Завдання (Резервне копіювання)

# Both (PostgreSQL · Backup)
t116d70a6 = Обидва (PostgreSQL · Резервне копіювання)

# Find a command: a tool, a task, a word…
tc13a8368 = Знайдіть команду: інструмент, завдання, слово…

# The vault is locked: unlock it in the main window.
te327c98e = Сховище заблоковано: розблокуйте його в головному вікні.

# {n} snippet added: run it from the palette. | {n} snippets added: run them from the palette.
t10cc86d5 =
    { $n ->
        [one] Додано { $n } сніпет: запускайте його з палітри.
        [few] Додано { $n } сніпети: запускайте їх з палітри.
        [many] Додано { $n } сніпетів: запускайте їх з палітри.
       *[other] Додано { $n } сніпета: запускайте їх з палітри.
    }

# Every task
t27417099 = Усі завдання

# Not added yet
t18e34a9e = Ще не додані

# Every tool
t72ff8f76 = Усі інструменти

# Added
tb35c3185 = Додані

# Nothing here: try other words, or every task.
ta46c06a7 = Нічого немає: спробуйте інші слова або всі завдання.

# Pick the {n} not added yet | Pick all {n} not added yet
tb7c21d1f =
    { $n ->
        [one] Вибрати всі ще не додані: { $n }
        [few] Вибрати всі ще не додані: { $n }
        [many] Вибрати всі ще не додані: { $n }
       *[other] Вибрати всі ще не додані: { $n }
    }

# Pick the {n} shown | Pick all {n} shown
tbaef77d7 =
    { $n ->
        [one] Вибрати всі показані: { $n }
        [few] Вибрати всі показані: { $n }
        [many] Вибрати всі показані: { $n }
       *[other] Вибрати всі показані: { $n }
    }

# Makes changes
te471188d = Вносить зміни

# Added ✓
t27d1ed36 = Додано ✓

# Added ×{n}
t9e411fdf = Додано ×{ $n }

# Click a command to see it, and adjust it before adding. Tick those to add.
t72e679a1 = Клацніть команду, щоб переглянути її та налаштувати перед додаванням. Позначте ті, які треба додати.

# Docs ↗
tffd1857b = Документація ↗

# Options
t353e0d45 = Параметри

# Run with sudo
tf1d67ebb = Запускати через sudo

# it needs root
t992a8383 = потрібен root

# Runs
t9a5f395b = Де виконується

# On the host
t1842b6cb = На хості

# In a Docker container: asks which
te04a8531 = У контейнері Docker: запитає, в якому

# The files it reads or writes are the container's.
t33082a7c = Файли, які вона читає чи записує, належать контейнеру.

# None: it asks, or goes without
tfc99399b = Немає: команда запитає пароль або обійдеться без нього

# It reads {var}: give it an environment that has it.
t1a1c7252 = Читає { $var }: виберіть середовище, у якому є { $var }.

# has {var}
t4d81af7a = є { $var }

# None yet: add one in Settings › Environments.
t769ef9f6 = Поки немає: додайте в Налаштування › Середовища.

# Asked when it runs: {names}. Once added, it is yours: edit it in its window.
tfc64bf52 = Запитується під час запуску: { $names }. Після додавання сніпет ваш: редагуйте його в його вікні.

# It makes changes: added, it is typed and waits for you to press Enter.
t4d1e2e14 = Вносить зміни: після додавання команда лише вводиться й чекає, доки ви натиснете Enter.

# In your snippets once. | In your snippets {n} times.
t028f555a =
    { $n ->
        [one] У ваших сніпетах { $n } раз.
        [few] У ваших сніпетах { $n } рази.
        [many] У ваших сніпетах { $n } разів.
       *[other] У ваших сніпетах { $n } разу.
    }

# {n} picked | {n} picked
tf375b5ad =
    { $n ->
        [one] Вибрано: { $n }
        [few] Вибрано: { $n }
        [many] Вибрано: { $n }
       *[other] Вибрано: { $n }
    }

# Tick the commands to add; each becomes a snippet of your own.
t71ce4a51 = Позначте команди для додавання; кожна стане вашим власним сніпетом.

# Add {n} to my snippets | Add {n} to my snippets
t9489b24d =
    { $n ->
        [one] Додати { $n } до моїх сніпетів
        [few] Додати { $n } до моїх сніпетів
        [many] Додати { $n } до моїх сніпетів
       *[other] Додати { $n } до моїх сніпетів
    }

# Add to my snippets
tacccc61d = Додати до моїх сніпетів

# File under
t7be2ad59 = Категорія

# No config directory to save to.
ta5f37ee4 = Немає каталогу конфігурації для збереження.

# Theme `{want}` not found; using the default.
t1cda442a = Тему `{ $want }` не знайдено; використовується тема за замовчуванням.

# {host} sets its own theme in hosts.toml; change it there.
tec1b7d01 = { $host } має власну тему в hosts.toml; змініть її там.

# Theme `{id}` not found.
tbae3cb18 = Тему `{ $id }` не знайдено.

# Blue and slate
t35054fdd = Синій і сланцевий

# Purple and pink
t6bae17ce = Фіолетовий і рожевий

# Green and teal
tfc91f0a1 = Зелений і бірюзовий

# Warm
t04a11b58 = Теплі

# Gradient
t993c73c5 = Градієнт

# Gradient, light
td685ec1b = Градієнт, світлі

# Light, cool
tf5e42e16 = Світлі, холодні

# Light, warm
tdd571ace = Світлі, теплі

# Your themes
tb2e83d5c = Ваші теми

# About shellwing
t884dc61f = Про shellwing

# Settings…
t64d0d0b4 = Налаштування…

# Services
t63b30055 = Послуги

# Hide shellwing
t0b646e04 = Сховати shellwing

# Hide Others
tb1ea29d0 = Сховати інші

# Show All
ta23c130f = Показати всі

# Edit
tc2c76cb1 = Редагувати

# Cut
t58e25863 = Вирізати

# Select All
tcd7e3b12 = Вибрати все

# Window
te78631fd = Вікно

# Minimize
tf0ffec5d = Згорнути

# Zoom
t62399752 = Масштаб

# Help
tb89df01a = Довідка

# shellwing Website
t2900a847 = Сайт shellwing

# Image from {host}
t4b45629c = Зображення з { $host }

# Loading the image…
t457184d7 = Завантаження зображення…

# Image not synced yet
tf2f8e6ad = Зображення ще не синхронізовано

# The image cannot be shown
teac0ac18 = Не вдається показати зображення

# The pasted image
t10124f90 = Вставлене зображення

# {name} is too large to be an image here.
t6bd6209b = { $name } — надто великий файл для зображення.

# {name} cannot be read: {e}
teff3eb8d = Не вдається прочитати { $name }: { $e }

# {name} is not an image that can be read.
t53d0e31f = { $name } — не зображення, яке можна прочитати.

# {name} is too large an image ({width} × {height}).
tad4a609d = { $name } — надто велике зображення ({ $width } × { $height }).

# {host} is on a private network: its image was not downloaded.
tf2d8cf64 = { $host } у приватній мережі: його зображення не завантажено.

# {name} could not be downloaded: {e}
t66ad539b = Не вдалося завантажити { $name }: { $e }

# New note
t788c7123 = Нова нотатка

# Title
t24d471a9 = Заголовок

# No category
t44662d06 = Без категорії

# Write here; Markdown shows as you type.
t117b6c23 = Пишіть тут; Markdown відображається під час введення.

# Copy Image
tf77eb889 = Копіювати зображення

# Save Image As…
t4504c6b5 = Зберегти зображення як…

# It is not in the vault any more.
td11af590 = Його більше немає у сховищі.

# Images show in Markdown notes; this note is plain text.
tb31ba949 = Зображення показуються в нотатках Markdown; ця нотатка — звичайний текст.

# Images go in while the note is edited.
t6f2c9191 = Зображення додаються під час редагування нотатки.

# shellwing downloads them from {hosts}, which learn your address. They are then kept in the vault, encrypted, and the links in the note are replaced.
t4f35c5e2 = shellwing завантажує їх з { $hosts }, і ці сервери дізнаються вашу адресу. Потім зображення зберігаються у сховищі в зашифрованому вигляді, а посилання в нотатці замінюються.

# Some come over plain http: they could be altered on the way.
tfe0055bd = Деякі надходять через звичайний http: їх могли змінити дорогою.

# Download the note's image from the web? | Download the note's {n} images from the web?
t81c8cf06 =
    { $n ->
        [one] Завантажити з інтернету { $n } зображення нотатки?
        [few] Завантажити з інтернету { $n } зображення нотатки?
        [many] Завантажити з інтернету { $n } зображень нотатки?
       *[other] Завантажити з інтернету { $n } зображення нотатки?
    }

# Export
te86349d3 = Експортувати

# Export the note?
t3fc8daf1 = Експортувати нотатку?

# The note and its images are written as files, not encrypted: anyone who can read the folder can read them.
t599b6331 = Нотатку та її зображення буде записано як файли без шифрування: їх зможе прочитати будь-хто з доступом до папки.

# Exported without an image not synced yet. | Exported without {n} images not synced yet.
t9b7fcb65 =
    { $n ->
        [one] Експортовано без { $n } ще не синхронізованого зображення.
        [few] Експортовано без { $n } ще не синхронізованих зображень.
        [many] Експортовано без { $n } ще не синхронізованих зображень.
       *[other] Експортовано без { $n } ще не синхронізованого зображення.
    }

# Not exported: {e}
t9d93dffa = Не експортовано: { $e }

# Insert
t0f317948 = Вставити

# this note
t4545c373 = цю нотатку

# It goes from the vault, and from your other devices once they sync.
t3c6666da = Буде видалено зі сховища, а з інших ваших пристроїв — після їх синхронізації.

# The vault's passphrase
tb66334ea = Парольна фраза сховища

# Wrong passphrase.
t2ebec270 = Неправильна парольна фраза.

# For a host ▾
tfa622581 = Для хоста ▾

# No hosts yet.
t71734b03 = Хостів ще немає.

# Saving…
tbd79b37d = Збереження…

# Saved
t8a6979e4 = Збережено

# Plain text
tb7fc0ade = Звичайний текст

# Preview
tfdda4cf7 = Перегляд

# Sensitive
tf603feef = Конфіденційно

# Show to AI
t2c763301 = Показувати AI

# Download Image | Download {n} Images
t2594894c =
    { $n ->
        [one] Завантажити { $n } зображення
        [few] Завантажити { $n } зображення
        [many] Завантажити { $n } зображень
       *[other] Завантажити { $n } зображення
    }

# Export…
tc8865b2d = Експортувати…

# Sensitive: its text shows once it is you.
tb81fab1b = Конфіденційно: текст буде показано, щойно ви підтвердите, що це ви.

# Show the text
t0ff690fe = Показати текст

# Confirm it is you in the system's prompt…
t3ab56316 = Підтвердьте, що це ви, у системному запиті…

# No passphrase guards the vault, so anyone at this device can show it.
t41e36c52 = Сховище не захищене парольною фразою, тому показати текст може будь-хто за цим пристроєм.

# Insert into {pane}
t3d5eaffc = Вставити в { $pane }

# No shell to insert into
t825e7370 = Немає оболонки для вставлення

# Insert Image…
t012e861b = Вставити зображення…

# Copy as Markdown
t944799cd = Копіювати як Markdown

# Turn into
t10726570 = Перетворити на

# Text
t3e142d5e = Текст

# Heading 1
ta590c41a = Заголовок 1

# Heading 2
ta490c287 = Заголовок 2

# Heading 3
ta390c0f4 = Заголовок 3

# Bulleted list
t1721be78 = Маркований список

# Numbered list
t910847bb = Нумерований список

# To-do
t082e6fd6 = Завдання

# Quote
t5abe5677 = Цитата

# Callout
t10591ec3 = Виноска

# Code block
t3026e515 = Блок коду

# Insert row above
t2f1931cd = Вставити рядок вище

# Insert row below
t870e8f41 = Вставити рядок нижче

# Duplicate row
te898fcce = Дублювати рядок

# Insert column left
tb49d3fc3 = Вставити стовпець ліворуч

# Insert column right
t60f12dcc = Вставити стовпець праворуч

# Align left
tbdd22217 = Вирівняти ліворуч

# Align center
t76127b0f = Вирівняти по центру

# Align right
t1a76ce88 = Вирівняти праворуч

# Grid style
t531d1674 = Стиль «сітка»

# Striped style
t10b52f0d = Стиль «смуги»

# Header style
te7eb6c45 = Стиль «із заголовком»

# Minimal style
t70f1e7d5 = Мінімальний стиль

# Delete row
t33de1b52 = Видалити рядок

# Delete column
tea682d34 = Видалити стовпець

# Delete table
t29ccb392 = Видалити таблицю

# Untitled note
t4ce277c4 = Нотатка без назви

# Recent
t50e888fe = Недавні

# Snippets
t648fcbf7 = Сніпети

# Environments
t273b1ccb = Середовища

# Config files
t16261310 = Файли конфігурації

# Notes
t0ff01b6a = Нотатки

# Actions
te65fb504 = Дії

# Find a host, or type user@host
t18f005c7 = Знайдіть хост або введіть user@host

# Find a saved password or passphrase
t8452d3bc = Знайдіть збережений пароль або парольну фразу

# Find a theme
ta5e61028 = Знайдіть тему

# Connect
tdb89a899 = Підключитися

# Connect to {typed}
t51c5c888 = Підключитися до { $typed }

# a new address; a Host block in ~/.ssh/config applies
t69b58e6c = нова адреса; застосовується блок Host з ~/.ssh/config

# {n} more in the snippet library… | {n} more in the snippet library…
t51d15edf =
    { $n ->
        [one] ще { $n } у бібліотеці сніпетів…
        [few] ще { $n } у бібліотеці сніпетів…
        [many] ще { $n } у бібліотеці сніпетів…
       *[other] ще { $n } у бібліотеці сніпетів…
    }

# Enter again to forget
t850e9777 = Enter ще раз, щоб забути

# Nothing matches.
tf8e003c3 = Збігів немає.

# ↑↓ move   Tab next group   Enter go to   {new_tab} new tab   Esc close   type > for actions only
tb494b680 = ↑↓ вибір   Tab наступна група   Enter перейти   { $new_tab } нова вкладка   Esc закрити   > лише дії

# ↑↓ preview   Enter keep   Esc go back
t60259b3c = ↑↓ перегляд   Enter залишити   Esc назад

# ↑↓ move   Enter twice forget   Esc close   secrets are never shown
tbc202ae0 = ↑↓ вибір   Enter двічі — забути   Esc закрити   секрети ніколи не показуються

# Enter copies   Esc close
t39061ccf = Enter копіює   Esc закрити

# Enter answers   Esc cancels
tbfdc091c = Enter відповідає   Esc скасовує

# ↑↓ move   Enter choose   Esc cancel
te39c67c2 = ↑↓ вибір   Enter вибрати   Esc скасувати

# Find hosts
t1f19b271 = Знайдіть хости

# sudo password
t6f1147fd = Пароль sudo

# Run on hosts
t20ee87e4 = Виконати на хостах

# Choose at least one host.
t98a361a0 = Виберіть принаймні один хост.

# Type a command or a script first.
tc08b2b46 = Спершу введіть команду або скрипт.

# The script is larger than {kb} KB.
t3c583c57 = Скрипт більший за { $kb } KB.

# none chosen
t23b63bc7 = нічого не вибрано

# {picked} of {all}
tb6c0f13d = { $picked } з { $all }

# No hosts yet: add one in the host list.
tb1cb1380 = Хостів ще немає: додайте хост у списку хостів.

# chosen
t88efc3c3 = вибрано

# from #!
te59619bf = з #!

# default
t933b5bde = за замовчуванням

# Command or script
t9263b49e = Команда або скрипт

# Open file…
teb1476db = Відкрити файл…

# From a snippet…
t5b2e9f81 = Зі сніпета…

# From the first line
t4eea1d86 = За першим рядком

# No snippets yet.
ta1f34f58 = Сніпетів ще немає.

# At most
tc4220f87 = Не більше

# at once
t73078e59 = одночасно

# Give up after
t72dfc173 = Перервати через

# seconds
t66b6cdea = секунд

# One host first, the rest when you say
t2dc320ca = Спершу один хост, решта — за вашою командою

# Cmd+Enter runs
tc5c50a00 = Cmd+Enter — виконати

# Ctrl+Enter runs
t1e0dc7f1 = Ctrl+Enter — виконати

# Run
t8d57e66a = Виконати

# Run on {n} host | Run on {n} hosts
t9f3562b2 =
    { $n ->
        [one] Виконати на { $n } хості
        [few] Виконати на { $n } хостах
        [many] Виконати на { $n } хостах
       *[other] Виконати на { $n } хоста
    }

# Run it on {first} first, then the other {n}?
tdeeed76d = Виконати спершу на { $first }, потім на решті ({ $n })?

# Run it on {n} host? | Run it on {n} hosts?
t15434ee6 =
    { $n ->
        [one] Виконати на { $n } хості?
        [few] Виконати на { $n } хостах?
        [many] Виконати на { $n } хостах?
       *[other] Виконати на { $n } хоста?
    }

# {interpreter}, {n} line | {interpreter}, {n} lines
t8077e5da =
    { $n ->
        [one] { $interpreter }, { $n } рядок
        [few] { $interpreter }, { $n } рядки
        [many] { $interpreter }, { $n } рядків
       *[other] { $interpreter }, { $n } рядка
    }

# signing in to {n} of {all}…
t6d7d8e5a = вхід на { $n } з { $all }…

# {n} of {all} signed in
t11ab0d58 = вхід виконано на { $n } з { $all }

# at most {n} at once
td03e9105 = не більше { $n } одночасно

# Signing in: asked now, once
t41418846 = Вхід: запитується зараз, один раз

# {target}'s password, again: that one was refused
t39e81801 = Пароль { $target } ще раз: попередній відхилено

# {target}'s password
t8989af6d = Пароль { $target }

# The passphrase of {key}
tb9a076ee = Парольна фраза { $key }

# A host key never seen before: {algorithm} {fingerprint}
t064ebede = Ключ хоста, якого ще не бачили: { $algorithm } { $fingerprint }

# Leave it out
taaff8ec9 = Пропустити

# Trust it
tf80adc72 = Довіряти

# OK
t85e4b82f = OK

# {host} is left out: {why}
ta0fb8060 = { $host } пропущено: { $why }

# sudo password, for every host
tf9f4ad8f = Пароль sudo для всіх хостів

# The same on every host
t09beea56 = Однаковий на всіх хостах

# The script uses sudo: the password goes to each host with it, for sudo there to read, never on a command line, in a file or in what is shown. It is forgotten once the run starts.
t893beb5f = Скрипт використовує sudo: пароль передається кожному хосту разом із ним, щоб його прочитав sudo на хості, і ніколи не потрапляє в командний рядок, у файл чи в те, що показується. Він забувається, щойно запуск почнеться.

# Run on {host}
t53629f2b = Виконати на { $host }

# started {when}
t0addf546 = розпочато о { $when }

# ran at {when}
tc1949fbd = виконано о { $when }

# Again on the {n} that failed | Again on the {n} that failed
t40c7552d =
    { $n ->
        [one] Знову на { $n } хості з помилкою
        [few] Знову на { $n } хостах з помилкою
        [many] Знову на { $n } хостах з помилкою
       *[other] Знову на { $n } хоста з помилкою
    }

# Run again
t7e879b86 = Виконати знову

# {n} ok
t230daddb = { $n } успішно

# {n} failed
t747c50a8 = { $n } з помилкою

# {n} to go
t9b6bf176 = { $n } залишилось

# {n} stopped
td3275eca = { $n } зупинено

# By output
t58a5f0b1 = За виводом

# By host
ta32dd06e = За хостами

# The first host is done. The other {n} wait for you.
tdc76953e = Перший хост готовий. Решта ({ $n }) чекають на вас.

# Run on the other {n} | Run on the other {n}
t4cc1f343 =
    { $n ->
        [one] Виконати на решті ({ $n })
        [few] Виконати на решті ({ $n })
        [many] Виконати на решті ({ $n })
       *[other] Виконати на решті ({ $n })
    }

# Still going
t1099eee7 = Ще виконується

# Stopped before they ended
t0c0b45b9 = Зупинено до завершення

# It printed more than {mb} MB: the rest is not kept.
t3b5e54ea = Виведено понад { $mb } MB: решта не зберігається.

# Open a tab
t85019429 = Відкрити вкладку

# Given up on after {s} seconds.
tf245d128 = Перервано через { $s } с.

# sudo did not take the password
tb2c3fb01 = sudo не прийняв пароль

# sudo asked for a password
t31a388e9 = sudo запитав пароль

# did not connect
t7efff279 = не підключено

# given up on
t4eec5298 = перервано

# signing in
t727e0a33 = вхід

# asks something
tf96d1b57 = щось питає

# signed in
t1a42c214 = вхід виконано

# left out
t73aeedd4 = пропущено

# waiting
teeda06a8 = очікування

# sudo refused
tdd8b1f54 = sudo відмовив

# sudo takes no askpass
teac38fc7 = sudo не приймає askpass

# An old sudo-rs: the password cannot reach it. The host's classic sudo takes it.
tb15d7c10 = Старий sudo-rs: пароль не може до нього дійти. Класичний sudo хоста його приймає.

# What each host says shows here, grouped by output.
taede9a2c = Тут з'явиться те, що виведе кожен хост, з групуванням за виводом.

# It runs as ssh host 'command' would, with no terminal, read whole before it starts, so nothing in it reads the rest of it. sudo's password is asked once, before it runs; anything else that asks (a y/n) gets no answer.
t82319ee2 = Виконується так само, як ssh host 'command': без термінала й повністю зчитується перед запуском, тож ніщо в ньому не читає його решту. Пароль sudo запитується один раз, перед запуском; усе інше, що питає (y/n), не отримає відповіді.

# About
t58e096de = Про застосунок

# © {year} HivePaaS. The shellwing name and logo are trademarks of HivePaaS.
ta956e96f = © { $year } HivePaaS. Назва та логотип shellwing — торговельні марки HivePaaS.

# A native SSH client for Linux, macOS and Windows.
t182e3bec = Нативний SSH-клієнт для Linux, macOS і Windows.

# Version {version} · {os} {arch}
t6bead5ae = Версія { $version } · { $os } { $arch }

# Copy version info
t3d37483c = Копіювати відомості про версію

# Copied: {info}
t183c7f9f = Скопійовано: { $info }

# Updates
t483075a5 = Оновлення

# The App Store keeps shellwing up to date.
tdd0bcfd9 = App Store підтримує shellwing в актуальному стані.

# Rate shellwing
t6ed327fe = Оцінити shellwing

# This build has no release keys, so it cannot tell of updates.
t378182cb = Ця збірка не має ключів випуску, тому не може повідомляти про оновлення.

# shellwing {version} is ready
t3f4cfe3f = shellwing { $version } готовий

# It is installed when you quit, or now with Restart.
t6fecac86 = Його буде встановлено, коли ви вийдете, або зараз — кнопкою «Перезапустити».

# Restart now
t54001a7c = Перезапустити зараз

# shellwing {version}
tfc977e10 = shellwing { $version }

# Looking for a newer version…
tf1905fe9 = Пошук нової версії…

# shellwing {version} is out
t5b33836c = Вийшов shellwing { $version }

# Run these in a terminal. They check the download against the signed list of releases, and sudo asks for your password.
t98b9753c = Виконайте ці команди в терміналі. Вони звіряють завантажений файл із підписаним списком випусків, а sudo запитає ваш пароль.

# Copied.
t53842cb1 = Скопійовано.

# Open in a local terminal
t556d080c = Відкрити в локальному терміналі

# Skip this version
t2c33d756 = Пропустити цю версію

# How to update
t3603428f = Як оновити

# Download and install
t1a99173f = Завантажити та встановити

# {by} updates it: {command}
tdf2cab9c = Оновлюється через { $by }: { $command }

# {by} updates it.
t84b27295 = Оновлюється через { $by }.

# It is downloaded and checked, then installed when you quit.
tb46c0678 = Його буде завантажено й перевірено, а встановлено — коли ви вийдете.

# Download the package for your system, and install it with {tool}.
tb4036d6e = Завантажте пакет для своєї системи та встановіть його за допомогою { $tool }.

# Download it, and install it in place of this one.
t39312eae = Завантажте її та встановіть замість цієї.

# The download failed: {why}
t5e96c075 = Не вдалося завантажити: { $why }

# The last look failed: {why}
td122a092 = Остання перевірка не вдалася: { $why }

# Up to date (looked {when}).
t4665ef60 = Оновлень немає (перевірено { $when }).

# Not looked yet.
t5a3ba058 = Ще не перевірялося.

# This is a beta: you are told of newer betas, and of the release that follows them.
t1d6a96bc = Це бета-версія: ви дізнаватиметеся про новіші бета-версії та про стабільну версію, що вийде після них.

# This is a release: you are told of newer releases, not of betas.
t9d2d8250 = Це стабільна версія: ви дізнаватиметеся про новіші стабільні версії, але не про бета-версії.

# Check now
t4f0e0677 = Перевірити зараз

# Look for updates once a day
tcc27ace1 = Перевіряти оновлення раз на день

# It reads the list of releases from GitHub, and believes it only when its signatures verify. Nothing is downloaded or installed without you.
t258cdfd9 = Список випусків зчитується з GitHub і приймається, лише якщо його підписи правильні. Без вас нічого не завантажується й не встановлюється.

# Visit shellwing.app
t1d2ed540 = Перейти на shellwing.app

# Report a problem
t7b1728e7 = Повідомити про проблему

# Release notes
tc52ab62f = Примітки до випуску

# Open source
ta04619ce = Відкритий код

# shellwing is free and open source, under the GPL-3.0-or-later license. Read the code, build it yourself, report a problem or send a fix.
tcde8081b = shellwing — вільне програмне забезпечення з відкритим кодом за ліцензією GPL-3.0-or-later. Читайте код, збирайте його самі, повідомляйте про проблеми або надсилайте виправлення.

# A native HTTP(S) debugging proxy that keeps up with big sessions.
t86e5ad3e = Нативний налагоджувальний HTTP(S)-проксі, що впорається з великими сесіями.

# See, pause and change every request your apps make: mobile and desktop apps, servers and AI agents.
tb382bdc2 = Переглядайте, призупиняйте й змінюйте кожен запит ваших застосунків: мобільних і настільних, серверів та ШІ-агентів.

# Visit tracewing.app
t4668641f = Перейти на tracewing.app

# A file archiver that puts every core to work and opens archives safely.
t5d2a9fa0 = Архіватор, який задіює всі ядра й безпечно відкриває архіви.

# ZIP, 7z, RAR, tar and more, on macOS, Windows and Linux.
tc05c7ec9 = ZIP, 7z, RAR, tar та інші формати, на macOS, Windows і Linux.

# Visit packwing.app
t11cbc28f = Перейти на packwing.app

# From the same author
te0bcddcb = Від того самого автора

# Open source · Apache-2.0
tf33a768c = Відкритий код · Apache-2.0

# A self-hosted platform for your apps, built on Docker Swarm
t92f3d8ce = Платформа для ваших застосунків на власних серверах, на основі Docker Swarm

# On your servers
te5da903f = На ваших серверах

# Deploy from Git or a Docker image, with domains and automatic TLS, logs, metrics and scaling across a cluster.
t1671a837 = Розгортання з Git або образу Docker, з доменами й автоматичним TLS, журналами, метриками та масштабуванням у кластері.

# On your own computer
t75086b1c = На вашому комп'ютері

# Install it on your own computer in place of Docker Desktop or Portainer, and still get full app management on top.
te7416212 = Встановіть його на свій комп'ютер замість Docker Desktop чи Portainer і отримайте ще й повноцінне керування застосунками.

# 300+ one-click apps
t6a770b0a = 300+ застосунків в один клік

# Deploy on push
tb0bfc3e9 = Розгортання за push

# Pull request previews
t4e4180fc = Попередній перегляд pull request

# Automatic TLS
t9e9776ed = Автоматичний TLS

# Live logs and metrics
tebe3a172 = Журнали й метрики в реальному часі

# Functions
t69d796ee = Функції

# Visit hivepaas.com
t0632975a = Перейти на hivepaas.com

# You might also like HivePaaS, from the same author: an open-source, self-hosted alternative to Heroku, Render and Coolify.
t1f5d9e97 = Можливо, вам сподобається й HivePaaS від того самого автора: альтернатива Heroku, Render і Coolify з відкритим кодом, яку можна розгорнути на власних серверах.

# Press a digit from 1 to 9 with the keys to hold, such as {example}: the digit picks the tab.
t78f1fce3 = Натисніть цифру від 1 до 9 разом із клавішами, які треба утримувати, наприклад { $example }: цифра вибирає вкладку.

# Reset
t0ac8a560 = Скинути

# Every shortcut back to its own keys?
t0990da9d = Повернути всім сполученням клавіш початкові значення?

# Reset all
t3c3d9373 = Скинути все

# Keyboard
t27d1a714 = Клавіатура

# Window shortcuts never reach the remote host. Click a key to change it and press the new one (Esc stops); + gives a shortcut one more key, × takes one away. They are kept in config.toml, under [shortcuts].
t1bbd6fbd = Сполучення клавіш вікна ніколи не доходять до віддаленого хоста. Клацніть клавішу, щоб змінити її, і натисніть нову (Esc — скасувати); + додає сполученню ще одну клавішу, × прибирає одну. Вони зберігаються в config.toml, у розділі [shortcuts].

# In a pane, cannot be changed
t8cb028d3 = У панелі, змінити не можна

# Use it anyway
t52386b1a = Усе одно використати

# Swap
te519d36e = Поміняти

# {key} is {what}'s. Swap: {what} gets {old}.
t6f1711d7 = { $key } уже призначено для «{ $what }». «Поміняти»: «{ $what }» отримає { $old }.

# Move it here
t8c848ead = Перенести сюди

# {key} is {what}'s. Move it here: {what} loses it.
t010b909d = { $key } уже призначено для «{ $what }». «Перенести сюди»: «{ $what }» залишиться без { $key }.

# Programs in the terminal use {key} (as Ctrl+R searches the shell's history, Alt+B goes back a word): taken here, they never get it.
t13aa6dfa = Програми в терміналі використовують { $key } (як-от Ctrl+R — пошук в історії оболонки, Alt+B — на слово назад): якщо призначити її тут, вони її більше не отримають.

# Press keys…
t2b545ab4 = Натисніть клавіші…

# License
t38e70ee4 = Ліцензія

# Plus, monthly, from the App Store
tbaef90af = Plus, на місяць, з App Store

# Plus, yearly, from the App Store
t0c9b32d6 = Plus, на рік, з App Store

# Renews {day}
t83e9c94f = Продовжиться { $day }

# Ends {day}
t34a7f3d3 = Закінчиться { $day }

# Current
tb3d0c37a = Діє

# Your subscription
t28aa1e33 = Ваша підписка

# Manage Subscription
t11820d57 = Керувати підпискою

# Your other devices
t347df3d7 = Інші ваші пристрої

# Link the subscription to an account on the portal, in your browser: its key then works in shellwing on your other devices, and renews with the subscription. Only the App Store's record of the subscription is sent.
tde84d8f9 = Пов’яжіть підписку з обліковим записом на порталі в браузері: її ключ працюватиме в shellwing на інших ваших пристроях і продовжуватиметься разом із підпискою. Надсилається лише запис App Store про підписку.

# Use Plus on your other devices
tecf0e2cd = Plus на інших пристроях

# Not linked: {why}
taa104503 = Не пов’язано: { $why }

# {yearly} a year, or {monthly} a month
t4341aaa0 = { $yearly } на рік або { $monthly } на місяць

# Not sold in your country's App Store
t589a9b3c = Не продається в App Store вашої країни

# Subscribe for a year
tbd520104 = Підписатися на рік

# Subscribe for a month
tf3cf4d6d = Підписатися на місяць

# Waiting for approval: Plus is yours once it is given.
t1916aaf7 = Чекає схвалення: Plus стане вашим, щойно його схвалять.

# The App Store found no subscription of yours to restore.
ta4460358 = App Store не знайшов ваших підписок для відновлення.

# The App Store said: {why}
t63db2287 = App Store відповів: { $why }

# Plans
t88c56053 = Тарифи

# Coming soon
t91ee7fb9 = Незабаром

# Restore Purchases
t8ade61c5 = Відновити покупки

# Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your iPhone counts here too.
t92e6e85d = Оплачується через ваш обліковий запис Apple і продовжується, доки ви не скасуєте її в App Store. Plus, куплений на iPhone, діє і тут.

# shellwing {plan}, a trial
tba91ceb2 = shellwing { $plan }, пробний період

# shellwing {plan}
t1473b1a3 = shellwing { $plan }

# Your key
tef1ffe45 = Ваш ключ

# Issued to
t44ef5cad = Власник

# Valid
td2661011 = Термін дії

# Seats
t8f706321 = Місця

# Manage subscription
ta4d53e37 = Керувати підпискою

# Asking for a newer key…
t4f3129ec = Запитуємо новіший ключ…

# The last refresh failed: {why}
t983c8222 = Останнє оновлення не вдалося: { $why }

# Ask for a newer key once a day
te0f1a844 = Запитувати новіший ключ раз на день

# It sends the key alone to the portal it came from, so that a renewal, a change of plan or a cancel reaches this device within a day. Off, the key lasts to its end.
tea0c1e7d = Надсилає лише ключ на портал, звідки його отримано, щоб продовження, зміна тарифу чи скасування доходили до цього пристрою протягом дня. Якщо вимкнено, ключ діє до кінця свого терміну.

# $1.99 a month, or $19.99 a year
t2b071dec = $1.99 на місяць або $19.99 на рік

# Or try it free for 14 days, once, from the same page.
tc858f7b6 = Або спробуйте безплатно 14 днів, один раз, на тій самій сторінці.

# Enter a key
tcff591bd = Ввести ключ

# The key was emailed to you, and is on your account's page. Paste it whole: line breaks do not matter. It stays on this device: each of yours takes it once.
td0b781e2 = Ключ надіслано вам електронною поштою, і він є на сторінці вашого облікового запису. Вставте його повністю: розриви рядків не мають значення. Він залишається на цьому пристрої: кожен ваш пристрій отримує його один раз.

# Activate
t3b8f0190 = Активувати

# Open the vault to keep a key on this device.
t72582353 = Відкрийте сховище, щоб зберегти ключ на цьому пристрої.

# Paste your license key first.
t3a7a91f5 = Спочатку вставте ліцензійний ключ.

# General
t5561fd0b = Загальні

# Appearance
t31018b9f = Вигляд

# SSH and security
t699a801a = SSH і безпека

# Vault
td432914f = Сховище

# AI
t23d5135f = AI

# Off Apple devices, iCloud asks more: you sign in to your Apple ID in the browser, with its password and code, and again whenever Apple ends the sign-in. It syncs slower than on a Mac or iPhone, and a first sync of a big vault takes minutes.
t607f81d5 = Поза пристроями Apple iCloud вимагає більше: ви входите в Apple ID у браузері, з паролем і кодом, і знову щоразу, коли Apple завершує вхід. Синхронізація повільніша, ніж на Mac чи iPhone, а перша синхронізація великого сховища триває хвилини.

# Its password (an app password, where it has them)
t22e462e2 = Його пароль (пароль застосунку, якщо такі є)

# none: the top of the bucket
t863402f7 = немає: корінь бакета

# Its secret
t5709e2db = Його секрет

# https://github.com/you/vault.git, or git@github.com:you/vault.git
t367f2cde = https://github.com/you/vault.git або git@github.com:you/vault.git

# its default
t7a9ad2ec = за замовчуванням

# one that may push there
t4399d721 = такий, що має право на push туди

# none: git signs in as it does for you
ta76cffea = немає: git входить так само, як зазвичай у вас

# any (Gitea: yours)
t97f35ca8 = будь-яке (Gitea: ваше)

# The address the browser shows
te5cbb3fd = Адреса, яку показує браузер

# choose a folder
tcaf5dc69 = виберіть папку

# Fill in the server's address.
tce72be65 = Вкажіть адресу сервера.

# The address starts with https://.
t2ed84724 = Адреса має починатися з https://.

# Fill in the address, the user and the password.
t164fba4d = Заповніть адресу, користувача та пароль.

# Fill in the endpoint, the bucket, the access key and its secret.
t03a28947 = Заповніть endpoint, бакет, ключ доступу та його секрет.

# The endpoint starts with https://.
t64b883b1 = Endpoint має починатися з https://.

# Fill in the repository's address.
t5a34e5a8 = Заповніть адресу репозиторію.

# The git built into shellwing reaches a repository over HTTPS: its https:// address.
tc591a707 = Вбудований у shellwing git звертається до репозиторію через HTTPS: за його адресою https://.

# Fill in a token: the git built into shellwing signs in with one.
tbeeaf8d8 = Заповніть токен: вбудований у shellwing git входить з ним.

# {shell} (yours)
tb016dc00 = { $shell } (ваша)

# e.g. code -n, or /path/to/editor --flag
t455dc834 = наприклад, code -n або /path/to/editor --flag

# Paste your license key
t3c4da5cf = Вставте ліцензійний ключ

# Keep logs here
t18df5c77 = Зберігати журнали тут

# Cannot sign in: {e}
tf98212fb = Не вдалося ввійти: { $e }

# That is another Apple ID than the one this vault syncs with: sign in with that one.
t313429f3 = Це інший Apple ID, ніж той, з яким синхронізується це сховище: увійдіть із ним.

# No iCloud sign-in in that: paste the whole address the browser shows after signing in.
tbe35dd99 = Тут немає входу в iCloud: вставте всю адресу, яку браузер показує після входу.

# If the browser did not come back to shellwing after you signed in, copy the address it shows and paste it here.
t7822a154 = Якщо після входу браузер не повернувся до shellwing, скопіюйте адресу, яку він показує, і вставте її сюди.

# git {version} is installed: Connect again.
t92082827 = git { $version } встановлено: натисніть «Підключитися» ще раз.

# When Apple's installer is done, Connect again.
t2a710b03 = Коли інсталятор Apple завершить роботу, натисніть «Підключитися» ще раз.

# git was not installed: {e}
t7a63a93e = git не встановлено: { $e }

# Default ({font})
ta4f51a30 = За замовчуванням ({ $font })

# Default (the system's)
te8f5418b = За замовчуванням (системний)

# Font
ta77a5eb0 = Шрифт

# App text
t3b9aa6d3 = Текст застосунку

# Tabs, the host list, the palette, panels and this page.
t494aba4f = Вкладки, список хостів, палітра, панелі та ця сторінка.

# Size
ta6478e7c = Розмір

# Given
t6aa6fc16 = Доступ надано

# Not given
t36c438c3 = Доступу немає

# Forget
t6e3fab8c = Забути

# Forgotten: shellwing asks for it again at its next start.
t1e7b87f0 = Забуто: shellwing знову спитає під час наступного запуску.

# Give access…
t2944867e = Надати доступ…

# Folders
t542fed8a = Теки

# The App Store's shellwing reaches only the folders you give it, and keeps them from one start to the next.
t7b03139b = shellwing з App Store бачить лише ті теки, які ви йому дали, і пам’ятає їх між запусками.

# Downloads
t539307de = Завантаження

# The system's
t520575b7 = Системний

# Custom…
ta391dade = Інший…

# The file's path is added at the end. Enter saves.
tdd20b80e = Шлях до файлу додається в кінці. Enter зберігає.

# As the system ({language})
t4956cc50 = Як у системі ({ $language })

# Language
t9a73db9b = Мова

# shellwing's own words: menus, Settings, questions and notices. What the terminal shows is the server's. This device's own: it does not sync.
t74b71048 = Власні тексти shellwing: меню, Налаштування, запитання та сповіщення. Те, що показує термінал, надходить від сервера. Лише для цього пристрою: не синхронізується.

# Text editor for remote files
tdc31a941 = Текстовий редактор для віддалених файлів

# Edit in text editor, in the Files panel, opens a copy with it and writes the file back each time you save. The system's is the desktop's app for plain text.
t3110b5e8 = «Редагувати в текстовому редакторі» в панелі «Файли» відкриває в ньому копію й записує файл на сервер щоразу, коли ви зберігаєте. Системний — це застосунок робочого столу для звичайного тексту.

# Open the last tabs at start
tf7087aa7 = Відкривати останні вкладки під час запуску

# When shellwing starts without a host, it opens the tabs and splits it had.
t2b27326b = Якщо shellwing запускається без хоста, він відкриває попередні вкладки й розділення.

# Hosts from another app
tffafddac = Хости з іншого застосунку

# PuTTY, KiTTY, MobaXterm, SecureCRT, Xshell, Tabby, ~/.ssh/config or a CSV file: their hosts, groups, jump hosts and forwards, shown first to choose from. Passwords are not imported.
tdd2c4842 = PuTTY, KiTTY, MobaXterm, SecureCRT, Xshell, Tabby, ~/.ssh/config або файл CSV: їхні хости, групи, проміжні хости й переадресації спершу показуються для вибору. Паролі не імпортуються.

# Import…
tecc08160 = Імпортувати…

# These settings, for this device. Edits in the file apply at once.
ta0344de9 = Ці налаштування, для цього пристрою. Зміни у файлі застосовуються одразу.

# Hosts and groups. Synced. No secrets.
t4f70346f = Хости та групи. Синхронізується. Без секретів.

# Your own themes.
t69ba4c4a = Ваші власні теми.

# Passwords and passphrases, encrypted.
te7f92b47 = Паролі та парольні фрази, зашифровані.

# System keychain
t6e83d178 = Системна в'язка ключів

# The vault's unlock key.
tdda85be9 = Ключ розблокування сховища.

# Where settings live
tf63ebef5 = Де зберігаються налаштування

# Open folder
t713a842f = Відкрити папку

# System
t8f3184bc = Системний

# Dark
t45570065 = Темний

# Light
t8ad2f8cf = Світлий

# Block
tbd074002 = Блок

# Bar
tdbbc7dba = Риска

# Underline
t9a85011f = Підкреслення

# When scrolling
t3d08a81e = Під час прокручування

# Terminal text
t77332e04 = Текст термінала

# Line height
t64697aa2 = Висота рядка

# Cursor
t558a502f = Курсор

# Scrollbar
ta18bd919 = Смуга прокручування

# Padding at the sides
tb8eb2bd4 = Відступи з боків

# Top and bottom
t56cbbc10 = Зверху й знизу

# Mode
t534e7732 = Режим

# The system is light now.
t50316f27 = Зараз у системі світлий режим.

# The system is dark now.
t03050ee1 = Зараз у системі темний режим.

# App colors
tfb1bbe48 = Кольори застосунку

# The app's own: the title bar, the host list, panels and menus. The terminal takes its theme's.
t04d02208 = Власні кольори застосунку: заголовок вікна, список хостів, панелі й меню. Термінал бере кольори своєї теми.

# Terminal theme, light
t7d52a2a4 = Тема термінала, світла

# Terminal theme, dark
tf112a1cc = Тема термінала, темна

# The terminal's, while the app is light; the dark mode keeps its own. A host can have its own in its editor.
t0b71dd99 = Тема термінала, поки застосунок світлий; темний режим має власну. Хост може мати власну у своєму редакторі.

# The terminal's, while the app is dark; the light mode keeps its own. A host can have its own in its editor.
te0303bcd = Тема термінала, поки застосунок темний; світлий режим має власну. Хост може мати власну у своєму редакторі.

# Open themes folder
t64678e0b = Відкрити папку тем

# A .toml file there is a theme of your own.
t39d886ba = Кожен файл .toml у ній — ваша власна тема.

# The app's accent from the theme
t44bdb829 = Акцентний колір застосунку з теми

# The logo, what is chosen and the main buttons take the theme's accent color, in place of the app's blue. One too close to the app's background is not taken.
tb5bd008b = Логотип, вибрані елементи й основні кнопки отримують акцентний колір теми замість синього кольору застосунку. Колір, надто близький до фону застосунку, не використовується.

# {k} k
t450902df = { $k } тис.

# Reconnect
tcf289b06 = Перепідключитися

# Close
tcd86acc3 = Закрити

# Scrollback
tc94c2be7 = Буфер прокручування

# Lines kept per pane, now {lines}. More uses more memory; new tabs get it.
tc5513217 = Рядків на панель, зараз { $lines }. Більше — більше пам'яті; застосовується до нових вкладок.

# When a connection drops
ted68d834 = Коли з'єднання обривається

# Reconnect tries again by itself, waiting longer each time. After exit, Enter connects again.
t0b750ede = «Перепідключитися» повторює спроби автоматично, щоразу чекаючи довше. Після виходу Enter підключає знову.

# Local shell
tef7cec6a = Локальна оболонка

# The App Store's shellwing has no local terminal: macOS keeps it in a sandbox, where a shell would not see this Mac's files. The shellwing downloaded from shellwing.app has one.
tba8e7b20 = У shellwing з App Store немає локального термінала: macOS тримає його в пісочниці, де оболонка не бачила б файлів цього Mac. У shellwing, завантаженому з shellwing.app, він є.

# Not in the App Store's shellwing
tabc20fb7 = Немає в shellwing з App Store

# What a local terminal runs (This computer, in the host list), with its arguments. Empty: your own shell. Enter saves; new local tabs get it.
t235223ca = Що запускає локальний термінал («Цей комп'ютер» у списку хостів), з аргументами. Порожньо: ваша оболонка. Enter зберігає; застосовується до нових локальних вкладок.

# Raw
ta689aa91 = Сирий

# Change…
t16f90b63 = Змінити…

# Use the default
tb4d20336 = За замовчуванням

# Session logs
t6a227ff6 = Журнали сеансів

# Log every session
t31c190d6 = Записувати кожен сеанс

# From its start, to a file of its own. A host can say otherwise in its editor, and Start Logging in a pane's menu logs it from then on.
t8375a4d9 = Від самого початку, в окремий файл. Хост може задати інакше у своєму редакторі, а «Почати запис журналу» в меню панелі записує сеанс від цього моменту.

# Format
tffb0ff72 = Формат

# Text: the lines as they were left, colors gone; what full-screen programs (vim, htop) draw is left out. Raw: every byte as it came, which cat or less -R shows in color.
taebfec38 = Текст: рядки в остаточному вигляді, без кольорів; те, що малюють повноекранні програми (vim, htop), не потрапляє. Сирий: кожен байт, як надійшов; cat або less -R покажуть його в кольорі.

# The time on each line
t2324a143 = Час у кожному рядку

# Each line of a text log starts with the date and time it was written.
taf5ab76c = Кожен рядок текстового журналу починається з дати й часу запису.

# Folder
t06357afd = Папка

# Logs go to {folder}. Only you can read them: they hold whatever the sessions showed.
t6395d795 = Журнали зберігаються в { $folder }. Читати їх можете лише ви: у них усе, що показували сеанси.

# No folder for logs: choose one.
tc4affc27 = Немає папки для журналів: виберіть її.

# Found. Its keys are tried first.
tc1d15743 = Знайдено. Його ключі пробуються першими.

# Not found (SSH_AUTH_SOCK is not set).
tb9e9f472 = Не знайдено (SSH_AUTH_SOCK не задано).

# Refuse
t9bcada35 = Відхиляти

# Unknown host keys
t2534790f = Невідомі ключі хостів

# Ask shows the fingerprint and sends nothing until you accept it. Accept new records it and goes on; Refuse turns it away. A changed key is always refused. A host can have its own in its editor.
t2abc37ff = «Запитувати» показує відбиток і нічого не надсилає, доки ви його не приймете. «Приймати нові» записує його й продовжує; «Відхиляти» відмовляє. Змінений ключ завжди відхиляється. Хост може мати власне налаштування у своєму редакторі.

# A check every so often, so idle connections are not dropped and dead ones are noticed after 3 misses. Now {now}. A host's own (or its ServerAliveInterval) wins.
t1b853e51 = Періодична перевірка, щоб неактивні з'єднання не обривалися, а мертві виявлялися після 3 пропусків. Зараз: { $now }. Налаштування хоста (або його ServerAliveInterval) має перевагу.

# off
tab3a8a0a = вимк.

# known_hosts file
t2e38efc6 = Файл known_hosts

# Shared with ssh. shellwing adds the keys you trust.
t43d70395 = Спільний з ssh. shellwing додає ключі, яким ви довіряєте.

# ssh config file
t70767f0d = Файл конфігурації ssh

# Read only. Its hosts show in the host list.
tc5c7d789 = Лише читання. Його хости показуються в списку хостів.

# Agent
tf5a4f646 = Агент

# Keys in ssh-agent (Pageant or the OpenSSH agent on Windows).
t28b5b26a = Ключі в ssh-agent (Pageant або агент OpenSSH у Windows).

# Sync settings too
ta578f67d = Синхронізувати й налаштування

# The look (dark or light, themes, fonts), the terminal's and SSH's defaults, and logging. Each device keeps its own sync folder, log folder, local shell, editor and keyboard shortcuts.
t27d3016a = Вигляд (темний чи світлий режим, теми, шрифти), типові параметри термінала й SSH, а також журнали. Кожен пристрій має власні папку синхронізації, папку журналів, локальну оболонку, редактор і сполучення клавіш.

# Let a passphrase join new devices
t6906cf2c = Дозволити приєднувати нові пристрої за парольною фразою

# A new device that syncs the same place types it instead of the recovery key or being approved here. It is kept there, sealed by the passphrase: anyone who can read the place can try to guess it, so it has to be hard to guess.
t637858c5 = Новий пристрій, що синхронізується з тим самим місцем, вводить її замість ключа відновлення чи підтвердження тут. Ключ зберігається там, запечатаний парольною фразою: будь-хто, хто може читати це місце, може спробувати її вгадати, тож вона має бути складною.

# Hosts kept on this device only (in their editor) stay out of it.
t06079f7b = Хости, які зберігаються лише на цьому пристрої (у їхньому редакторі), сюди не потрапляють.

# Where to sync
taa6d7944 = Куди синхронізувати

# When it syncs
t4849994e = Коли синхронізується

# Or a place of your own
t7b88a644 = Або власне місце

# Hosts, saved passwords, keys and snippets travel through a folder another app syncs (iCloud Drive, Syncthing, Dropbox), a WebDAV server, S3-compatible storage or Git. Everything there is encrypted with your recovery key; the server never sees a secret.
t99dee6c8 = Хости, збережені паролі, ключі й сніпети передаються через папку, яку синхронізує інший застосунок (iCloud Drive, Syncthing, Dropbox), сервер WebDAV, S3-сумісне сховище або Git. Усе там зашифровано вашим ключем відновлення; сервер ніколи не бачить секретів.

# With {shown}
tabf6bc68 = З { $shown }

# Sign in to iCloud again
t1bb0a9e4 = Увійти в iCloud знову

# Show the recovery key
t16f62979 = Показати ключ відновлення

# Stop syncing
t59fdbd70 = Зупинити синхронізацію

# Your place
t63cb5f41 = Ваше місце

# A folder
te84ceb50 = Папка

# S3-compatible
tdfb04144 = S3-сумісне

# shellwing server
t5fee1d8d = Сервер shellwing

# Sign in to iCloud
tdce120f8 = Увійти в iCloud

# Use iCloud
tffdd46ac = Використовувати iCloud

# Sign in with Google
t5f146018 = Увійти через Google

# Sign in with Microsoft
t6f1ccc7d = Увійти через Microsoft

# Sign in with Dropbox
t3d35f56b = Увійти через Dropbox

# iCloud Drive, Syncthing, a Dropbox or OneDrive folder, a network share.
tc7eed334 = iCloud Drive, Syncthing, папка Dropbox або OneDrive, мережева папка.

# Choose a folder…
t6268d49f = Вибрати папку…

# Nextcloud, ownCloud, Synology, Koofr, Fastmail: the address of a folder there.
t5f763441 = Nextcloud, ownCloud, Synology, Koofr, Fastmail: адреса папки там.

# AWS S3, Cloudflare R2, Backblaze B2, MinIO, Wasabi: a bucket, and a key that can read and write it.
t179167f5 = AWS S3, Cloudflare R2, Backblaze B2, MinIO, Wasabi: бакет і ключ із правами читання й запису.

# Endpoint
t27e7d69c = Endpoint

# Region (if it asks for one)
t23e4c7d3 = Регіон (якщо потрібен)

# Bucket
te34e3557 = Бакет

# Folder in the bucket
t4c3f6707 = Папка в бакеті

# Access key
t837b43b8 = Ключ доступу

# Secret key
t47252d7a = Секретний ключ

# A hidden folder of shellwing's own in your Google account's Drive: you sign in in the browser, on each device with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t1497df80 = Прихована тека лише для shellwing на Диску вашого облікового запису Google: вхід виконується в браузері, на кожному пристрої з тим самим обліковим записом. shellwing більше нічого не бачить на вашому Диску, а те, що він там зберігає, зашифровано.

# On the phones too: Android and iPhone.
t1edf3b7f = Також на телефонах: Android та iPhone.

# A folder of shellwing's own in your OneDrive, Apps › shellwing: you sign in in the browser, on each device with the same Microsoft account. shellwing sees nothing else in your OneDrive, and what it keeps there is encrypted.
t0b6ce2b1 = Тека лише для shellwing у вашому OneDrive, Apps › shellwing: вхід виконується в браузері, на кожному пристрої з тим самим обліковим записом Microsoft. shellwing більше нічого не бачить у вашому OneDrive, а те, що він там зберігає, зашифровано.

# A personal Microsoft account; work and school accounts are not supported yet.
t494d4ea3 = Особистий обліковий запис Microsoft; робочі та навчальні облікові записи поки не підтримуються.

# A folder of shellwing's own in your Dropbox, Apps › shellwing: you sign in in the browser, on each device with the same Dropbox account. shellwing sees nothing else in your Dropbox, and what it keeps there is encrypted.
tb2cb90fd = Тека лише для shellwing у вашому Dropbox, Apps › shellwing: вхід виконується в браузері, на кожному пристрої з тим самим обліковим записом Dropbox. shellwing більше нічого не бачить у вашому Dropbox, а те, що він там зберігає, зашифровано.

# shellwing's own storage in your iCloud, reached through Apple's web service: your Macs, iPhones and iPads signed in to the same Apple ID sync there too. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted.
t7bc8c95e = Власне сховище shellwing у вашому iCloud, доступне через вебсервіс Apple: ваші Mac, iPhone та iPad з тим самим Apple ID теж синхронізуються там. shellwing не бачить нічого іншого у вашому iCloud, а те, що він там зберігає, зашифровано.

# shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. Windows and Linux reach it too, signing in in the browser.
t2589344a = Власне сховище shellwing у вашому iCloud: ваші Mac, iPhone та iPad з тим самим Apple ID синхронізуються там. shellwing не бачить нічого іншого у вашому iCloud, а те, що він там зберігає, зашифровано. Windows та Linux теж можуть до нього підключатися, із входом у браузері.

# A shellwing server your company or you run: you sign in in the browser. It keeps your data encrypted and never has your keys.
t16c496e4 = Сервер shellwing, який працює у вас або у вашій компанії: вхід виконується в браузері. Дані зберігаються зашифрованими, а ваших ключів у сервера немає.

# This computer's git ({version})
t3d37179d = Git цього комп'ютера ({ $version })

# This computer's git
t9fe8b3ac = Git цього комп'ютера

# Built into shellwing
tf9b92fd6 = Вбудований у shellwing

# A private repository on GitHub, GitLab, Gitea or your own server. Each change is a commit.
t71022442 = Приватний репозиторій на GitHub, GitLab, Gitea чи вашому сервері. Кожна зміна — це коміт.

# Git keeps every version: images in notes stay in the repository's history, encrypted, even after they are removed, so it only grows.
t7d448954 = Git зберігає всі версії: зображення з нотаток залишаються в історії репозиторію в зашифрованому вигляді навіть після видалення, тому він лише росте.

# Git
tb6b5540b = Git

# shellwing's own git: over HTTPS, signed in with a token. The system's git is not used, even where there is one, nor its sign-ins and SSH keys.
t1f77937d = Власний git shellwing: через HTTPS, вхід за токеном. Системний git не використовується, навіть якщо він є, як і його дані для входу та ключі SSH.

# It signs in as it does for you: its credential manager, your SSH keys and agent.
tc7858704 = Він входить так само, як зазвичай у вас: менеджер облікових даних, ваші ключі SSH і агент.

# Repository
te763c8b5 = Репозиторій

# Branch
ta3e27665 = Гілка

# Token
t3a355bd2 = Токен

# Token (if git cannot sign in by itself)
t7919b94b = Токен (якщо git не може увійти сам)

# The token's user
tb1ad1226 = Користувач токена

# The password, secret key or token stays on this device, in the vault; other devices sign in with their own.
t2527393b = Пароль, секретний ключ або токен залишається на цьому пристрої, у сховищі; інші пристрої входять зі своїми.

# Installing git…
t77685894 = Встановлення git…

# Sign in in your browser, then come back here.
t53007abd = Увійдіть у браузері й поверніться сюди.

# Session logs need Plus: on Free, no session is logged, whatever is set here. Logs written before stay.
t0f6a434c = Для журналів сеансів потрібен Plus: на Free жоден сеанс не записується, хоч би що тут було вказано. Уже записані журнали залишаються.

# See the plans
td4a315e7 = Переглянути тарифи

# Syncing through {service} needs Plus. Free syncs through a folder, WebDAV, S3, Git or a shellwing server.
tc5d1e980 = Для синхронізації через { $service } потрібен Plus. На Free синхронізація йде через папку, WebDAV, S3, Git або сервер shellwing.

# macOS installs it with Apple's Command Line Tools, in a dialog of its own.
t4d2669ba = macOS встановлює його разом із Command Line Tools від Apple в окремому вікні.

# Install git…
te826846c = Встановити git…

# Windows installs it with winget, and asks to allow it.
t1f4d87c1 = Windows встановлює його через winget і просить дозволу.

# Download git
te5143d09 = Завантажити git

# Install it in a terminal, then Connect again:
t6e62c13a = Встановіть його в терміналі, потім натисніть «Підключитися» ще раз:

# Install a newer git (git-scm.com), then Connect again.
t9a84a209 = Встановіть новіший git (git-scm.com), потім натисніть «Підключитися» ще раз.

# None saved yet.
t0c60ecfc = Ще нічого не збережено.

# {n} saved. | {n} saved.
t2764bcb7 =
    { $n ->
        [one] Збережено: { $n }.
        [few] Збережено: { $n }.
        [many] Збережено: { $n }.
       *[other] Збережено: { $n }.
    }

# The vault is not open.
t3636924b = Сховище не відкрито.

# Locked: its passphrase or recovery key opens it.
t351c2ed0 = Заблоковано: відкривається парольною фразою або ключем відновлення.

# Not open.
tcd6d61d0 = Не відкрито.

# In the system keychain, and kept by a passphrase too.
tc986f88d = У системній в'язці ключів, а також захищено парольною фразою.

# Kept by its passphrase: typed when shellwing starts.
t31c62b2e = Захищено парольною фразою: вводиться під час запуску shellwing.

# In the system keychain.
te1cb09c0 = У системній в'язці ключів.

# Open, but nothing keeps its key: set a passphrase.
teba6e9a1 = Відкрито, але його ключ нічим не захищено: задайте парольну фразу.

# Unlock…
tc671ed6b = Розблокувати…

# Change the passphrase…
t9653b30a = Змінити парольну фразу…

# Set a passphrase…
tc40202f8 = Задати парольну фразу…

# Lock now
t1aa78686 = Заблокувати зараз

# Ask for it at every start
t1535bdfc = Запитувати під час кожного запуску

# Remove the passphrase
tc153db4a = Видалити парольну фразу

# Keep it in the system keychain
tc01bbcf0 = Зберігати в системній в'язці ключів

# {m} min
t7eebb6a4 = { $m } хв

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until Touch ID or your Mac's password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
ta9231ed4 = Під час запуску shellwing, а також якщо стільки часу не натискати клавіші й не клацати, його вікна ховаються, доки Touch ID або пароль вашого Mac не підтвердить, що це ви. Легкий захист на випадок незаблокованого екрана: сеанси тим часом тривають.

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until Windows Hello or your Windows password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
t34186d03 = Під час запуску shellwing, а також якщо стільки часу не натискати клавіші й не клацати, його вікна ховаються, доки Windows Hello або ваш пароль Windows не підтвердить, що це ви. Легкий захист на випадок незаблокованого екрана: сеанси тим часом тривають.

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until your login password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
teb40e26b = Під час запуску shellwing, а також якщо стільки часу не натискати клавіші й не клацати, його вікна ховаються, доки ваш пароль для входу в систему не підтвердить, що це ви. Легкий захист на випадок незаблокованого екрана: сеанси тим часом тривають.

# Lock shellwing when away
t7ad7e7d1 = Блокувати shellwing, коли вас немає

# Saved passwords and passphrases
t4b07c4a2 = Збережені паролі та парольні фрази

# Offered for saving after you type one that works, and tried before asking next time. Kept in vault.db, encrypted.
ta9eeda13 = Пропонуються для збереження після того, як ви введете правильний, і пробуються перед наступним запитом. Зберігаються у vault.db у зашифрованому вигляді.

# Manage…
t4f2e18b6 = Керувати…

# The vault's key
td09ac71d = Ключ сховища

# What opens vault.db. A passphrase keeps it where there is no system keychain (or as well as one); the recovery key always opens it, if the passphrase is forgotten or the keychain loses it.
t6a54a5a7 = Те, що відкриває vault.db. Парольна фраза захищає його там, де немає системної в'язки ключів (або разом із нею); ключ відновлення відкриває його завжди, якщо парольну фразу забуто або в'язка ключів його втратила.

# From shellwing.app
te789423d = Із shellwing.app

# Copies the hosts, settings and vault of the shellwing downloaded from shellwing.app on this Mac: they take the place of what is here when shellwing starts again, and what is here is kept beside them. shellwing.app keeps its own.
t6052b22d = Копіює хости, налаштування і сховище shellwing, завантаженого з shellwing.app на цьому Mac: під час наступного запуску shellwing вони замінять те, що є тут, а те, що є тут, збережеться поруч. У shellwing.app усе залишиться.

# Use the vault from shellwing.app…
t070f28a3 = Узяти сховище із shellwing.app…

# When the vault is locked, {name} opens it, as its passphrase does (which still works). The fingers enrolled now: adding one stops it, until it is turned on again. Needs a signed build of shellwing.
t056f7fb9 = Коли сховище заблоковано, { $name } відкриває його, як і парольна фраза (яка й далі працює). Лише для відбитків пальців, зареєстрованих зараз: додавання нового вимикає цю функцію, доки її не ввімкнуть знову. Потрібна підписана збірка shellwing.

# When the vault is locked, {name} (a fingerprint, the face or this device's PIN) opens it, as its passphrase does (which still works). The key is kept by this device's security chip.
t0baa8f35 = Коли сховище заблоковано, { $name } (відбиток пальця, обличчя або PIN-код цього пристрою) відкриває його, як і парольна фраза (яка й далі працює). Ключ зберігає чип безпеки цього пристрою.

# Unlock with {name}
t7c964cc4 = Розблоковувати через { $name }

# Lock when idle
ta18da274 = Блокувати під час бездіяльності

# After this long without a key pressed or a click, the vault locks until its passphrase is typed. Only while the system keychain does not hold its key: each start asks for the passphrase then.
tf6c5f76d = Якщо стільки часу не натискати клавіші й не клацати, сховище блокується до введення парольної фрази. Лише коли системна в'язка ключів не зберігає його ключ: тоді кожен запуск запитує парольну фразу.

# Open config.toml
t07a52335 = Відкрити config.toml

# Filter by name, tag or address
t84bd523e = Фільтр за назвою, тегом або адресою

# connected
t54eed4d0 = підключено

# connecting
t5fb60aa7 = підключення

# connection lost
te76d62e9 = з'єднання втрачено

# could not connect
t87553579 = не вдалося підключитися

# closed
tebee50c5 = закрито

# One command, many hosts
t05dcb762 = Одна команда — багато хостів

# What AI clients run
t81fb801a = Що виконують AI-клієнти

# ACTIONS
t62d7de84 = ДІЇ

# Cmd+click to add or take away
t36133970 = Cmd+click — додати або прибрати

# Ctrl+click to add or take away
t47785603 = Ctrl+click — додати або прибрати

# Give to AI…
ta74a1e27 = Надати AI…

# Run on the {n} host of {group} | Run on the {n} hosts of {group}
t4ecd858a =
    { $n ->
        [one] Виконати на { $n } хості групи { $group }
        [few] Виконати на { $n } хостах групи { $group }
        [many] Виконати на { $n } хостах групи { $group }
       *[other] Виконати на { $n } хоста групи { $group }
    }

# No hosts yet
ta58f36ff = Хостів поки немає

# No host matches.
t2a8f8871 = Немає відповідних хостів.

# No hosts yet. Add one, or Host blocks to ~/.ssh/config.
tbbe50baa = Хостів поки немає. Додайте хост або блоки Host у ~/.ssh/config.

# Import hosts from another app…
tb00d665f = Імпортувати хости з іншого застосунку…

# Give access to ~/.ssh…
te934cb9e = Надати доступ до ~/.ssh…

# + Host
t0e963f08 = + Хост

# + Group
t9585c651 = + Група

# HOSTS
t0d325d34 = ХОСТИ

# New snippet
tff3f7838 = Новий сніпет

# What it does, to find it in the palette
td9b8e02f = Що він робить, щоб знайти його в палітрі

# A name and a command are needed.
t7f4c69bb = Потрібні назва й команда.

# this snippet
t155d1e08 = цей сніпет

# Every host
t77846bfe = Усі хости

# A group ▾
tcd864ec5 = Група ▾

# One host ▾
t1864f915 = Один хост ▾

# Offered for
tbafebe63 = Доступний для

# No groups yet: make one in the host list.
t31c54e54 = Груп поки немає: створіть її у списку хостів.

# The palette lists it in panes of those hosts only.
t66336218 = Палітра показує його лише в панелях цих хостів.

# (deleted)
tb7bba50b = (видалено)

# + Add
ta0ef59dd = + Додати

# Environments it needs
tebd9fda9 = Потрібні середовища

# {n} variable | {n} variables
te4598f62 =
    { $n ->
        [one] { $n } змінна
        [few] { $n } змінні
        [many] { $n } змінних
       *[other] { $n } змінної
    }

# It runs in a subshell that has their variables; they go when it ends.
td5ccd9da = Виконується в підоболонці з їхніми змінними; вони зникають, коли вона завершується.

# Values
t8d4d225b = Значення

# from the pane's host
t0607dcd8 = з хоста панелі

# asked when it runs
t8ee70b94 = запитується під час запуску

# {{host}}, {{user}} and {{address}} are filled in; any other {{name}} is asked for when it runs.
t482910da = {"{{"}host{"}}"}, {"{{"}user{"}}"} і {"{{"}address{"}}"} підставляються; будь-яке інше {"{{"}name{"}}"} запитується під час запуску.

# Run it: press Enter after typing it
t32122ee4 = Виконувати: натискати Enter після введення

# Off: it is typed, and waits for you to read it.
t2ccc04b4 = Вимкнено: команда лише вводиться й чекає, поки ви її прочитаєте.

# {n} line | {n} lines
t5c4bb67a =
    { $n ->
        [one] { $n } рядок
        [few] { $n } рядки
        [many] { $n } рядків
       *[other] { $n } рядка
    }

# Run in {pane}
t27e0e0f9 = Виконати в { $pane }

# Connect a tab in the main window to run it there.
tc580324f = Підключіть вкладку в головному вікні, щоб виконати там.

# {n} byte | {n} bytes
te8f231ba =
    { $n ->
        [one] { $n } байт
        [few] { $n } байти
        [many] { $n } байтів
       *[other] { $n } байта
    }

# {n} MB
t3258fa2a = { $n } МБ

# {n} KB
te253ff0c = { $n } КБ

# The file's text
t7fb1322b = Текст файлу

# What it is, such as kube prod
t2c4b7067 = Що це, наприклад kube prod

# It is not text, or longer than {max} KB: replace it from a file instead.
t70f95162 = Це не текст або понад { $max } КБ: замініть його з файлу.

# Where it goes: a path from / or from ~/, such as ~/.kube/config.
t2b706ff4 = Куди він потрапить: шлях, що починається з / або з ~/, наприклад ~/.kube/config.

# Where it goes: a file's path, not a folder's.
t0038f509 = Куди він потрапить: шлях до файлу, а не до папки.

# Permissions: three octal digits, such as 600.
t5dde13fd = Права доступу: три вісімкові цифри, наприклад 600.

# {size}, not text
t5956f56a = { $size }, не текст

# Edit…
t8e7efcd7 = Редагувати…

# It goes from the vault, and from your other devices once they sync. Where it was placed, it stays.
t9903435f = Його буде видалено зі сховища, а після синхронізації — і з інших ваших пристроїв. Там, де його вже розміщено, він залишиться.

# Choose a file…
t28a576c9 = Вибрати файл…

# {file}: {size}, kept as it is
t9e564235 = { $file }: { $size }, збережено як є

# Content
tc1679f62 = Вміст

# Text up to {edited} is edited here; any file up to {max} can be taken from this computer.
t992520da = Текст до { $edited } редагується тут; будь-який файл до { $max } можна взяти з цього комп'ютера.

# Until the tab closes
t5ad5ff54 = До закриття вкладки

# To stay
t89fb6375 = Назавжди

# When placed
t82fcea82 = Під час розміщення

# What placing it offers first, for Enter: taken away when the tab closes, or left on the host.
t9867bbe6 = Що розміщення пропонує першим, для Enter: прибрати після закриття вкладки чи залишити на хості.

# The palette offers to place it in panes of those hosts only.
tdc9acac2 = Палітра пропонує розмістити його лише в панелях цих хостів.

# Where it goes on the host
taf38972d = Куди він потрапить на хості

# Permissions
t8700fd83 = Права доступу

# New config file
td0fa9fed = Новий файл конфігурації

# Edit config file
t56c9aeed = Редагувати файл конфігурації

# Category
tafb3e591 = Категорія

# The vault's passphrase, to show the values
teecb1d4f = Парольна фраза сховища, щоб показати значення

# No passphrase guards the vault, so anyone at this device can show them. Show the values?
tc7928fa4 = Сховище не захищене парольною фразою, тож будь-хто за цим пристроєм може їх показати. Показати значення?

# value
t425ed3ca = значення

# What they are for, such as AWS production
tb620b1e5 = Для чого вони, наприклад AWS production

# {name} is not a variable's name.
tdd2c4c4b = { $name } — недопустиме ім'я змінної.

# {name} is there twice.
te1458d84 = { $name } трапляється двічі.

# {name} has no value.
t387a8908 = { $name } не має значення.

# Add a variable: a name and its value.
t6150163b = Додайте змінну: ім'я та значення.

# The clipboard holds no NAME=value lines.
tbf497c49 = У буфері обміну немає рядків NAME=value.

# Not NAME=value: {e}
t65a67e1e = Не NAME=value: { $e }

# needed by {n} snippet | needed by {n} snippets
t79d75da2 =
    { $n ->
        [one] потрібне { $n } сніпету
        [few] потрібне { $n } сніпетам
        [many] потрібне { $n } сніпетам
       *[other] потрібне { $n } сніпета
    }

# Its variables go from the vault, and from your other devices once they sync. Shells it is loaded in keep them until unloaded.
td2d90383 = Його змінні буде видалено зі сховища, а після синхронізації — і з інших ваших пристроїв. Оболонки, у які його завантажено, зберігають їх до вивантаження.

# The palette offers to load it in panes of those hosts only.
t67715aad = Палітра пропонує завантажити його лише в панелі цих хостів.

# Variables
t7996f062 = Змінні

# Add a variable
tf53dee25 = Додати змінну

# Paste a .env file
tf0c57252 = Вставити файл .env

# A value can take several lines: Enter starts another, {save} saves.
ta46f6540 = Значення може займати кілька рядків: Enter починає новий, { $save } зберігає.

# New environment
tf3955dbc = Нове середовище

# Edit environment
t79646cbc = Редагувати середовище

# sensitive
ta2bd2f4f = конфіденційно

# Start from the library
t401f9cb9 = Почніть із бібліотеки

# {n} ready commands for {tools} and more: check a server, back it up, clean it, test it. Pick the ones you want; they become your own snippets, to edit as you like.
tffb7b170 = Готові команди ({ $n }) для { $tools } та інших інструментів: перевірити сервер, зробити резервну копію, почистити, протестувати. Виберіть потрібні — вони стануть вашими сніпетами, які можна змінювати як завгодно.

# Open the library
t79d7b3ad = Відкрити бібліотеку

# from the library
td908f0d1 = з бібліотеки

# from {client}
t541be172 = від { $client }

# typed, not run
td4e41905 = вводиться, але не виконується

# with {envs}
tba31f3bb = з { $envs }

# None yet.
t786bc275 = Поки немає.

# Library…
t3d769c8c = Бібліотека…

# New snippet…
tec3111a4 = Новий сніпет…

# New environment…
t0c42d278 = Нове середовище…

# New config file…
t58dfdc93 = Новий файл конфігурації…

# New note…
tdad71f9d = Нова нотатка…

# Variables for the shell, such as an API's keys, kept encrypted in the vault and synced with it. Load one into a pane from the palette ({chord}, under Environments) or the pane's menu, and unload it when done; or let a snippet that needs it have it for itself alone.
t7baa8160 = Змінні для оболонки, наприклад ключі API, зберігаються у сховищі в зашифрованому вигляді й синхронізуються разом із ним. Завантажте середовище в панель із палітри ({ $chord }, розділ «Середовища») або з меню панелі й вивантажте, коли закінчите; або надайте його лише сніпету, якому воно потрібне.

# Commands you run often. Run one from the palette ({chord}, then type its name): Enter runs it in the pane, {alt} in every pane of the tab. Kept in the vault, so they sync with your hosts.
tb1ca142d = Команди, які ви часто виконуєте. Запускайте їх із палітри ({ $chord }, потім введіть назву): Enter виконує в панелі, { $alt } — у всіх панелях вкладки. Зберігаються у сховищі, тож синхронізуються разом із хостами.

# Free text, kept encrypted in the vault and synced with it: what a server is for, how to restart it, codes to keep. Each opens in a window of its own, from here or the palette ({chord}, under Notes); plain text or Markdown, saved as you type.
t5a3830ee = Довільний текст, зашифрований у сховищі й синхронізований разом із ним: для чого сервер, як його перезапустити, коди, які треба зберегти. Кожна нотатка відкривається у власному вікні, звідси або з палітри ({ $chord }, розділ «Нотатки»); звичайний текст або Markdown, зберігається під час введення.

# Files to place on hosts, such as ~/.kube/config or ~/.aws/credentials, kept encrypted in the vault and synced with it. Place one from the palette ({chord}, under Config files) or the pane's menu: until the tab closes, or to stay.
ta84c0f04 = Файли для розміщення на хостах, наприклад ~/.kube/config або ~/.aws/credentials, зберігаються у сховищі в зашифрованому вигляді й синхронізуються разом із ним. Розмістіть файл із палітри ({ $chord }, розділ «Файли конфігурації») або з меню панелі: до закриття вкладки або назавжди.

# More in the library: {n} not added yet › | More in the library: {n} not added yet ›
tf7e18b27 =
    { $n ->
        [one] У бібліотеці ще { $n } недодана команда ›
        [few] У бібліотеці ще { $n } недодані команди ›
        [many] У бібліотеці ще { $n } недоданих команд ›
       *[other] У бібліотеці ще { $n } недоданої команди ›
    }

# While loaded, the server can read them
te60c8275 = Поки їх завантажено, сервер може їх прочитати

# Values are sent with the echo off and kept out of the shell's history, but a shell that has them holds them in its memory: whoever has root on that server, or runs as your user there, can read them until they are unloaded or the shell ends.
t87b5db80 = Значення надсилаються з вимкненим ехо й не потрапляють в історію оболонки, але оболонка, у якій вони є, тримає їх у пам'яті: будь-хто, хто має root на цьому сервері або працює там від імені вашого користувача, може прочитати їх, доки їх не вивантажено або оболонка не завершилася.

# Load them on servers you trust, unload them when done, and prefer keys that expire or can do little, such as short-lived tokens or a role with only what the work needs.
t16991c40 = Завантажуйте їх лише на сервери, яким ви довіряєте, вивантажуйте, коли закінчите, і віддавайте перевагу ключам, які мають термін дії або мало що можуть, наприклад короткочасним токенам чи ролі лише з тими правами, які потрібні для роботи.

# A placed file is on the server's disk, with its permissions: whoever has root there can read it until it is removed. Place secrets on servers you trust, until the tab closes.
t1d5d16cc = Розміщений файл лежить на диску сервера зі своїми правами доступу: будь-хто, хто має там root, може прочитати його, доки його не видалено. Розміщуйте секрети лише на серверах, яким ви довіряєте, і лише до закриття вкладки.

# {{host}}, {{user}} and {{address}} are filled in for the pane's host; any other {{name}} is asked for when the snippet runs.
t95cfcc45 = {"{{"}host{"}}"}, {"{{"}user{"}}"} і {"{{"}address{"}}"} підставляються для хоста панелі; будь-яке інше {"{{"}name{"}}"} запитується під час запуску сніпета.

# The App Store has no subscription of yours to link.
t9dee58ba = В App Store немає вашої підписки, яку можна пов’язати.

# {n} password | {n} passwords
tf07ec59c =
    { $n ->
        [one] { $n } пароль
        [few] { $n } паролі
        [many] { $n } паролів
       *[other] { $n } пароля
    }

# {n} snippet | {n} snippets
t4a5f7c7a =
    { $n ->
        [one] { $n } сніпет
        [few] { $n } сніпети
        [many] { $n } сніпетів
       *[other] { $n } сніпета
    }

# {n} environment | {n} environments
t97db2cda =
    { $n ->
        [one] { $n } середовище
        [few] { $n } середовища
        [many] { $n } середовищ
       *[other] { $n } середовища
    }

# {n} config file | {n} config files
tc9aa46c2 =
    { $n ->
        [one] { $n } файл конфігурації
        [few] { $n } файли конфігурації
        [many] { $n } файлів конфігурації
       *[other] { $n } файлу конфігурації
    }

# {n} note | {n} notes
t9adc29da =
    { $n ->
        [one] { $n } нотатка
        [few] { $n } нотатки
        [many] { $n } нотаток
       *[other] { $n } нотатки
    }

# NOT SYNCING
t7c7f0ba3 = НЕ СИНХРОНІЗУЄТЬСЯ

# Your hosts on every device. Just sign in.
t88dd5f11 = Ваші хости на всіх пристроях. Просто увійдіть.

# Hosts, passwords, keys and snippets stay on this computer for now.
td2cff7db = Хости, паролі, ключі та сніпети поки зберігаються лише на цьому комп'ютері.

# See shellwing cloud
t88cbb4e0 = Докладніше про shellwing cloud

# A folder, WebDAV, S3 or Git of your own:
t42ad626a = Власна папка, WebDAV, S3 або Git:

# Settings › Sync
t6790eaeb = Налаштування › Синхронізація

# SYNC
t476c685a = СИНХРОНІЗАЦІЯ

# Open Settings › Sync
tbef0fba1 = Відкрити Налаштування › Синхронізація

# With {place} · {how}
t9b0b52b1 = З { $place } · { $how }

# With {place}
t6c9fa51a = З { $place }

# Synced · {when}
ta250b3ba = Синхронізовано · { $when }

# Set up
t43c06abc = Налаштувати

# Syncing…
t8ad2ae06 = Синхронізація…

# Not synced
t4d1a6724 = Не синхронізовано

# Paused: the vault is locked
tfff0fb2a = Призупинено: сховище заблоковано

# With {place}, once it is open
tf75bc464 = З { $place }, щойно сховище буде відкрито

# Sync through {service} needs Plus
t62388dc7 = Для синхронізації через { $service } потрібен Plus

# Nothing syncs until a key is back. The vault and {place} are left as they are.
t5f79de7f = Нічого не синхронізується, доки не повернеться ключ. Сховище і { $place } залишаються як є.

# Renew
t9a23808e = Поновити

# Sync now
ta34dd8fe = Синхронізувати зараз

# Hosts, saved passwords, keys and snippets follow you to every computer.
t025d99af = Хости, збережені паролі, ключі та сніпети будуть із вами на кожному комп'ютері.

# Nothing to set up: no folder, no server, no key to type on a new device.
tde7b1d58 = Нічого не треба налаштовувати: ні папки, ні сервера, ні ключа, який треба вводити на новому пристрої.

# Encrypted on your devices: shellwing never sees your secrets.
t35aecaf3 = Шифрується на ваших пристроях: shellwing ніколи не бачить ваших секретів.

# Create an account
td7f6c093 = Створити обліковий запис

# or continue with
t2f60c9bf = або продовжити через

# Your hosts on every device, through a place you choose.
t4c93dc54 = Ваші хости на всіх пристроях, через місце, яке ви оберете.

# Hosts, saved passwords, keys and snippets follow you to every device.
t692b2012 = Хости, збережені паролі, ключі та сніпети будуть із вами на кожному пристрої.

# End-to-end encrypted: everything is encrypted on your device, with your vault's key, before it leaves.
t8c0f4059 = Наскрізне шифрування: усе шифрується на вашому пристрої ключем сховища, перш ніж залишити його.

# The place keeps only encrypted files: neither it nor whoever runs it sees a host, a password or a key.
tfb9f74c2 = Місце зберігає лише зашифровані файли: ні воно, ні той, хто ним керує, не бачить ні хоста, ні пароля, ні ключа.

# Rather not keep it yourself?
t616f184a = Не хочете зберігати самі?

# shellwing cloud keeps it for you: sign in on each device, and that is all. Still end-to-end encrypted.
t81dee99e = shellwing cloud зберігає все за вас: увійдіть на кожному пристрої, і все. Як і раніше, з наскрізним шифруванням.

# shellwing cloud is coming: signing in opens with it.
t8de35792 = shellwing cloud скоро з'явиться: вхід стане доступним разом із ним.

# {n} host · coming soon | {n} hosts · coming soon
t08904d1a =
    { $n ->
        [one] { $n } хост · незабаром
        [few] { $n } хости · незабаром
        [many] { $n } хостів · незабаром
       *[other] { $n } хоста · незабаром
    }

# unlimited · coming soon
t7c4d88dd = без обмежень · незабаром

# just now
ta715ef0f = щойно

# a minute ago
t85ac693d = хвилину тому

# {n} minute ago | {n} minutes ago
t6c7302d6 =
    { $n ->
        [one] { $n } хвилину тому
        [few] { $n } хвилини тому
        [many] { $n } хвилин тому
       *[other] { $n } хвилини тому
    }

# an hour ago
t84377069 = годину тому

# {n} hour ago | {n} hours ago
t137b052e =
    { $n ->
        [one] { $n } годину тому
        [few] { $n } години тому
        [many] { $n } годин тому
       *[other] { $n } години тому
    }

# {n} day ago | {n} days ago
tb9fa7744 =
    { $n ->
        [one] { $n } день тому
        [few] { $n } дні тому
        [many] { $n } днів тому
       *[other] { $n } дня тому
    }

# Find a tab: host, user, title
t187bd0b5 = Знайти вкладку: хост, користувач, заголовок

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
        [few] { $n } панелі
        [many] { $n } панелей
       *[other] { $n } панелі
    }

# this tab
tfd01d10a = ця вкладка

# Tab {number}
te154cf6f = Вкладка { $number }

# No tab matches.
t9b01e94e = Немає відповідних вкладок.

# ↑↓ choose
t983339a6 = ↑↓ вибрати

# Enter go to it
td90b12ab = Enter перейти

# Cmd+W close it
t6246d272 = Cmd+W закрити

# Ctrl+W close it
t82a6adaf = Ctrl+W закрити

# Find
t3e1cd17a = Знайти

# Invalid pattern
t5b9dcaca = Неправильний шаблон

# No results
tdd4785bc = Немає результатів

# {current} of {total}{more}
ta6206114 = { $current } з { $total }{ $more }

# {total} found{more}
t59fb4764 = Знайдено: { $total }{ $more }

# ↓ Back to bottom (Shift+End)
t5a2b7304 = ↓ Повернутися донизу (Shift+End)

# A full-screen program is running in this pane: leave it, then try again.
t20301272 = У цій панелі запущено повноекранну програму: вийдіть із неї й спробуйте ще раз.

# Removed {n} file. | Removed {n} files.
t0f179fa4 =
    { $n ->
        [one] Видалено { $n } файл.
        [few] Видалено { $n } файли.
        [many] Видалено { $n } файлів.
       *[other] Видалено { $n } файлу.
    }

# Not kept: {e}
tc12e4203 = Не збережено: { $e }

# {path} stays when the tab closes.
t4d349d57 = { $path } залишиться після закриття вкладки.

# {n} file stays when the tab closes. | {n} files stay when the tab closes.
t500558bd =
    { $n ->
        [one] { $n } файл залишиться після закриття вкладки.
        [few] { $n } файли залишаться після закриття вкладки.
        [many] { $n } файлів залишаться після закриття вкладки.
       *[other] { $n } файлу залишиться після закриття вкладки.
    }

# What was there before is {path}.
td07a4718 = Те, що було там раніше, тепер { $path }.

# {name} is loaded into this shell.
t5bc879d1 = { $name } завантажено в цю оболонку.

# Log saved: {path}
tcc43a8d9 = Журнал збережено: { $path }

# Logging to {path}
td2342a94 = Запис журналу в { $path }

# Cannot log: {e}
tb673f869 = Не вдалося вести журнал: { $e }

# Saved as HTML: {path}
t21558f46 = Збережено як HTML: { $path }

# Saved as text: {path}
t17977298 = Збережено як текст: { $path }

# Keep
t555cbe68 = Залишити

# logging
t897ecb9e = запис журналу

# listening
t77104bea = очікування підключень

# Installing {key} on {host}…
t9e6d8462 = Встановлення { $key } на { $host }…

# the connection ended
t36d02558 = з'єднання завершено

# {key} is installed on {host}.
t4ae79143 = { $key } встановлено на { $host }.

# {host} has {key} already.
t12a2b3c2 = На { $host } уже є { $key }.

# {key} was not installed on {host}: {why}
t25610553 = { $key } не встановлено на { $host }: { $why }

# Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this computer: allow it only if you trust them.
t108152c1 = Підключено без того, що запитують ці хости з колекції організації. Це задають ті, хто може редагувати колекцію, і це діє на цьому комп'ютері: дозволяйте, лише якщо довіряєте їм.

# Not now
t2c3d6fce = Не зараз

# Allow and reconnect
t6f3784ee = Дозволити й перепідключитися

# {key} is installed on {host}. Sign in to {host} with it from now on?
ta04e62fb = { $key } встановлено на { $host }. Відтепер входити на { $host } із цим ключем?

# Use it for {host}
t704df588 = Використовувати для { $host }

# Match case (Alt+C)
t692d685e = Враховувати регістр (Alt+C)

# Regular expression (Alt+R)
tc1b10302 = Регулярний вираз (Alt+R)

# Drop to type their paths
t65840017 = Відпустіть, щоб вставити шляхи

# Drop to upload to {dir}
ta7f589b0 = Відпустіть, щоб вивантажити до { $dir }

# Drop to upload to the home folder
t1514f805 = Відпустіть, щоб вивантажити до домашньої теки

# The Files panel browses a server over SFTP; this pane is a shell on this computer.
t0e83f1c9 = Панель «Файли» переглядає сервер через SFTP; ця панель — оболонка на цьому комп'ютері.

# Saved in the vault.
t0d69c4e6 = Збережено у сховищі.

# Save the password for {target} in the vault?
tceb19137 = Зберегти пароль для { $target } у сховищі?

# Save the passphrase of {key_path} in the vault?
tc75d3456 = Зберегти парольну фразу { $key_path } у сховищі?

# The host key for {host} has changed.
t1e510d66 = Ключ хоста { $host } змінився.

# If the server was reinstalled or its key replaced, trust the new key. If you do not know why it changed, do not: someone may be between you and the server, reading what you send.
t26f8b8a1 = Якщо сервер перевстановили або замінили його ключ, довіртеся новому ключу. Якщо ви не знаєте, чому він змінився, не робіть цього: хтось може бути між вами та сервером і читати те, що ви надсилаєте.

# Known
t3f42d62c = Відомий

# {old}  (known_hosts line {line})
t8797a1b8 = { $old }  (рядок known_hosts { $line })

# Now
t8b3dc597 = Зараз

# Trust the new key and connect
t48aebd90 = Довіряти новому ключу й підключитися

# Not trusted: {e}
tdfcff622 = Не довірено: { $e }

# Connection lost. Trying again in {seconds} s (attempt {attempt} of {attempts}).
t63f1b6c3 = З'єднання втрачено. Повтор через { $seconds } с (спроба { $attempt } з { $attempts }).

# Gave up after {n} attempt. Enter tries again. | Gave up after {n} attempts. Enter tries again.
t446dfb2c =
    { $n ->
        [one] Зупинено після { $n } спроби. Enter — повторити.
        [few] Зупинено після { $n } спроб. Enter — повторити.
        [many] Зупинено після { $n } спроб. Enter — повторити.
       *[other] Зупинено після { $n } спроби. Enter — повторити.
    }

# Connection lost. Enter tries again.
t1ca41f48 = З'єднання втрачено. Enter — повторити.

# {why}. Enter starts it again.
tcad1f44f = { $why }. Enter — запустити знову.

# {why}. Enter reconnects.
t9788f089 = { $why }. Enter — перепідключитися.

# Could not connect. Enter tries again.
tfbba91f8 = Не вдалося підключитися. Enter — повторити.

# Stop (Esc)
t47aaed65 = Зупинити (Esc)

# Start again (Enter)
tbfd489be = Запустити знову (Enter)

# Reconnect (Enter)
t06029ac3 = Перепідключитися (Enter)

# Font size {size}
t3fc7bcbc = Розмір шрифту { $size }

# The pasted text could run commands. Paste again within 5 s to send it anyway.
t6e9aeddb = Вставлений текст може виконати команди. Вставте ще раз протягом 5 с, щоб усе одно надіслати його.

# Logging stopped: {e}
t435e7ac0 = Запис журналу зупинено: { $e }

# Command Palette…
t14aa6ff7 = Палітра команд…

# Snippets…
t2b3c5b61 = Сніпети…

# Load Environment…
td34b2cc0 = Завантажити середовище…

# Place Config File…
t49f82f0c = Розмістити файл конфігурації…

# Keep a File in the Vault…
t25c07703 = Зберегти файл у сховищі…

# Keep {names} on the host
t80142336 = Залишити { $names } на хості

# Remove {names}
t4efeb00b = Видалити { $names }

# Unload {names}
t362b9a48 = Вивантажити { $names }

# Find…
t1ecb565a = Знайти…

# Hide Files
t55bc30ae = Сховати файли

# Browse Files (SFTP)
tf41b1da0 = Переглянути файли (SFTP)

# Forward a Port…
te7550adc = Переадресувати порт…

# Save Output as Text…
tffbf1682 = Зберегти вивід як текст…

# Save Output as HTML…
t30c151b0 = Зберегти вивід як HTML…

# with colors
te0d866bb = з кольорами

# Stop Logging
td281e470 = Зупинити запис журналу

# Start Logging
t72c41b76 = Почати запис журналу

# Stop AI Reading This Pane
t9880e65f = Заборонити AI читати цю панель

# Let AI Read This Pane…
ta9b9606a = Дозволити AI читати цю панель…

# Split Right
t50db06c1 = Розділити праворуч

# Split Down
t1165de29 = Розділити донизу

# Close Pane
t21a947cf = Закрити панель

# {client} may read this pane · {n} min left
ta9958111 = { $client } може читати цю панель · лишилося { $n } хв

# {client} wants to reach {host}, whose host key is not in known_hosts: AI activity has it, waiting for you.
tb7c4470c = { $client } хоче під'єднатися до { $host }, ключа хоста якого немає в known_hosts: запит на вкладці «Активність AI» і чекає на вас.

# {client} wants to run a command on {host}: AI activity has it, waiting for you.
tc4369c9f = { $client } хоче виконати команду на { $host }: вона на вкладці «Активність AI» і чекає на вас.

# Paused: {client} waits until you let it go on.
t56154080 = Призупинено: { $client } чекає, доки ви не дозволите продовжити.

# {client} is using this tab: {n} command so far. | {client} is using this tab: {n} commands so far.
ta805a0f4 =
    { $n ->
        [one] { $client } використовує цю вкладку: уже { $n } команда.
        [few] { $client } використовує цю вкладку: уже { $n } команди.
        [many] { $client } використовує цю вкладку: уже { $n } команд.
       *[other] { $client } використовує цю вкладку: уже { $n } команди.
    }

# Let it go on
t6f36d148 = Продовжити

# Take access back
td619baa7 = Відкликати доступ

# No AI client is let in yet: Settings › AI adds one.
tdabeeb56 = AI-клієнтів ще немає: додайте в Налаштування › AI.

# Let an AI client read this pane for {n} minutes?
t5bc3e821 = Дозволити AI-клієнту читати цю панель { $n } хвилин?

# It reads the pane's text: what programs printed, and what you typed at the prompt. It types nothing. You can stop it at any time.
tbabe0f81 = Він читає текст панелі: що виводили програми і що ви набирали в запрошенні. Він нічого не набирає. Зупинити можна будь-коли.

# Config files · {category}
t59edc3e9 = Файли конфігурації · { $category }

# placed: Enter places it again
taf8f6d41 = розміщено: Enter розмістить знову

# {name} · {size} · permissions {mode}
ta22bb64e = { $name } · { $size } · права { $mode }

# Where on {host}
t0f76d445 = Куди на { $host }

# Cannot place {name}: {e}
t1383f29b = Не вдалося розмістити { $name }: { $e }

# Replace the one placed here until the tab closes
t5ca1c37e = Замінити розміщений тут до закриття вкладки

# What was there before still comes back when the tab closes.
t55130ddc = Те, що було раніше, усе одно повернеться після закриття вкладки.

# Keep the one placed here
t840a8b5a = Залишити розміщений тут

# It stays when the tab closes.
tb2bc8f3b = Він залишиться після закриття вкладки.

# {path} holds it already.
t3ec4172b = { $path } уже містить його.

# Place it to stay
t698a38cf = Розмістити назавжди

# Place it until the tab closes
t19537c52 = Розмістити до закриття вкладки

# Then it is taken away.
t1302797a = Потім його буде прибрано.

# Replace it, keeping the old one
tc95f7291 = Замінити, зберігши старий

# As {path}
tfb10a76a = Як { $path }

# Replace it
t1e17fc0c = Замінити

# The one there now is gone.
t7fa127b9 = Поточний буде втрачено.

# Replace the file there until the tab closes
t7e646019 = Замінити наявний файл до закриття вкладки

# The one there now is set aside, and comes back when the tab closes.
t8c121382 = Поточний буде відкладено, і він повернеться після закриття вкладки.

# {path} is there already…
td716b366 = { $path } уже існує…

# Place at {path}…
tdcc97a76 = Розмістити в { $path }…

# Placed {name} at {path} until the tab closes.
t59328aae = { $name } розміщено в { $path } до закриття вкладки.

# Placed {name} at {path}.
tfce33e2b = { $name } розміщено в { $path }.

# Took away {n} config file left here from before. | Took away {n} config files left here from before.
ta674430e =
    { $n ->
        [one] Прибрано { $n } файл конфігурації, що залишився з минулого разу.
        [few] Прибрано { $n } файли конфігурації, що залишилися з минулого разу.
        [many] Прибрано { $n } файлів конфігурації, що залишилися з минулого разу.
       *[other] Прибрано { $n } файлу конфігурації, що залишилися з минулого разу.
    }

# Left {path} as it is: it changed since it was placed.
tccbb9d92 = { $path } залишено як є: він змінився після розміщення.

# Kept encrypted as a config file, for this host, up to {max} KB.
tf7742770 = Зберігається в зашифрованому вигляді як файл конфігурації для цього хоста, до { $max } КБ.

# A file on {host} to keep in the vault
t63904f7b = Файл на { $host }, який треба зберегти у сховищі

# Kept {path} in the vault: see Settings › Config files.
t8589664d = { $path } збережено у сховищі: див. Налаштування › Файли конфігурації.

# Removing the config files placed…
tbd123099 = Видалення розміщених файлів конфігурації…

# shellwing {plan} is yours on this device.
t747af1aa = shellwing { $plan } тепер ваш на цьому пристрої.

# The license key is removed from this device.
t30d0a5c0 = Ліцензійний ключ видалено з цього пристрою.

# The vault is not open: open it to keep a license key.
tf741233b = Сховище не відкрито: відкрийте його, щоб зберегти ліцензійний ключ.

# Cannot keep the license key: {e}
t38dd3fb5 = Не вдалося зберегти ліцензійний ключ: { $e }

# Open a tab first
t6460fddf = Спочатку відкрийте вкладку

# Connect first
t0b55252f = Спочатку підключіться

# Notes for {host}
ta77bd589 = Нотатки для { $host }

# Notes · {category}
tbb112cdf = Нотатки · { $category }

# The window closed.
t26993482 = Вікно закрито.

# its collection's settings for {names} wait until you allow them, on a tab to it
t3306232b = налаштування його колекції для { $names } чекають на ваш дозвіл у вкладці цього хоста

# Stop and close
tb789bdac = Зупинити й закрити

# Close the tab?
tc626ae98 = Закрити вкладку?

# It is still running: closing stops it on the hosts it has not ended on.
t853369a2 = Виконання ще триває: закриття зупинить його на хостах, де воно не завершилося.

# the system's package manager
t11465c20 = системний менеджер пакетів

# the App Store
ta8cbd72e = App Store

# the Microsoft Store
t1df799a1 = Microsoft Store

# shellwing {version} is out: {by} updates it ({command}).
t270e30ba = Вийшов shellwing { $version }: його оновлює { $by } ({ $command }).

# shellwing {version} is out: {by} updates it.
t34c8e3f2 = Вийшов shellwing { $version }: його оновлює { $by }.

# No folder to download to.
t2bfc1370 = Немає папки для завантаження.

# shellwing {version} is ready: it is installed when you quit, or now with Restart.
t4cc4357e = shellwing { $version } готовий: його буде встановлено під час виходу або зараз — кнопкою «Перезапустити».

# Restart to update
tbbbbda26 = Перезапустіть, щоб оновити

# Update available
t676409df = Є оновлення

# Downloading… {got} of {total}
taee668c2 = Завантаження… { $got } з { $total }

# Downloading… {got}
t4873b921 = Завантаження… { $got }

# New host…
t13806b73 = Новий хост…

# Manage access…
t4003f650 = Керувати доступом…

# Give its key…
t5f2231e7 = Передати ключ…

# Secrets to change…
tdba41f83 = Секрети для зміни…

# shellwing reads your SSH config and keys from this folder, and adds the hosts you trust to known_hosts.
tca1caced = shellwing читає з цієї теки ваш конфіг SSH і ключі та додає до known_hosts хости, яким ви довіряєте.

# shellwing syncs your vault through this folder.
t43080182 = shellwing синхронізує ваше сховище через цю теку.

# shellwing keeps session logs in this folder.
t376f3374 = shellwing зберігає журнали сеансів у цій теці.

# shellwing copies your hosts, settings and vault from this folder, shellwing.app's. shellwing.app keeps them too.
tf6a02287 = shellwing копіює ваші хости, налаштування і сховище з цієї теки — теки shellwing.app. У shellwing.app вони теж залишаться.

# Copied. Quit shellwing and open it again: it opens with the vault from shellwing.app.
t3d64bce0 = Скопійовано. Закрийте shellwing і відкрийте знову: він відкриється зі сховищем із shellwing.app.

# Copied, without its key: quit shellwing and open it again, then open the vault with its passphrase or recovery key.
tc0528c95 = Скопійовано, але без ключа: закрийте shellwing, відкрийте знову і відкрийте сховище парольною фразою або ключем відновлення.

# Over SSH only
t14e43465 = Лише через SSH

# Snippets · {category}
t85f58d76 = Сніпети · { $category }

# Enter · Alt+Enter: {n} pane | Enter · Alt+Enter: {n} panes
t3bbceccc =
    { $n ->
        [one] Enter · Alt+Enter: { $n } панель
        [few] Enter · Alt+Enter: { $n } панелі
        [many] Enter · Alt+Enter: { $n } панелей
       *[other] Enter · Alt+Enter: { $n } панелі
    }

# Snippet library…
tff254ce3 = Бібліотека сніпетів…

# {n} ready command to add | {n} ready commands to add
t134e12f0 =
    { $n ->
        [one] { $n } готова команда для додавання
        [few] { $n } готові команди для додавання
        [many] { $n } готових команд для додавання
       *[other] { $n } готової команди для додавання
    }

# Open a tab first · Alt+Enter: add…
tcd0bb8f7 = Спочатку відкрийте вкладку · Alt+Enter: додати…

# Enter types it · Alt+Enter: add…
t7556b445 = Enter вводить її · Alt+Enter: додати…

# Library · {tool}
t8f5c1ee7 = Бібліотека · { $tool }

# Open a tab first: a snippet runs in the focused pane.
t45260fd2 = Спочатку відкрийте вкладку: сніпет виконується в активній панелі.

# in this pane
t57139bb8 = у цій панелі

# in {n} pane | in {n} panes
tca97c422 =
    { $n ->
        [one] у { $n } панелі
        [few] у { $n } панелях
        [many] у { $n } панелях
       *[other] у { $n } панелі
    }

# {snippet} · {panes} · {name} ({at} of {total})
t6748f755 = { $snippet } · { $panes } · { $name } ({ $at } з { $total })

# Will run
teaaf5750 = Буде виконано

# An environment this needs was deleted: edit the snippet.
tb37e7456 = Середовище, потрібне цьому сніпету, видалено: відредагуйте сніпет.

# loaded: Enter loads it again
t1a97d76a = завантажено: Enter завантажить знову

# Split the tab first: there is one pane to type in.
t72699bd1 = Спочатку розділіть вкладку: зараз у ній лише одна панель для введення.

# Close the pane?
tf2b43783 = Закрити панель?

# The connection to {one} is open; closing ends it.
t7958d376 = З'єднання з { $one } відкрите; закриття завершить його.

# {n} connection is open; closing ends it. | {n} connections are open; closing ends them.
tbac763bb =
    { $n ->
        [one] Відкрито { $n } з'єднання; закриття завершить його.
        [few] Відкрито { $n } з'єднання; закриття завершить їх.
        [many] Відкрито { $n } з'єднань; закриття завершить їх.
       *[other] Відкрито { $n } з'єднання; закриття завершить їх.
    }

# Not allowed: {e}
t839d4e8b = Не дозволено: { $e }

# Cannot open a terminal: {e}
t3ffc1c98 = Не вдалося відкрити термінал: { $e }

# shellwing cannot lock here: this system has no way to ask that it is you.
t222eeef4 = shellwing не може тут блокуватися: у цій системі немає способу підтвердити, що це ви.

# A connection is open; quitting closes it.
tf3732b18 = З'єднання відкрите; вихід закриє його.

# {n} connection is open; quitting closes it. | {n} connections are open; quitting closes them.
td41065cb =
    { $n ->
        [one] Відкрито { $n } з'єднання; вихід закриє його.
        [few] Відкрито { $n } з'єднання; вихід закриє їх.
        [many] Відкрито { $n } з'єднань; вихід закриє їх.
       *[other] Відкрито { $n } з'єднання; вихід закриє їх.
    }

# Restart
t2f44ed8c = Перезапустити

# Restart to install the update?
tdab4b0cf = Перезапустити, щоб встановити оновлення?

# Quit shellwing?
tfa31f588 = Вийти з shellwing?

# Syncing the notes before quitting…
tb66945de = Синхронізація нотаток перед виходом…

# Choose a host on the left to connect.
tf7759ebb = Виберіть хост ліворуч, щоб підключитися.

# Unlock the vault…
tdf659182 = Розблокувати сховище…

# Snippets, environments and config files are in it.
t1646a763 = У ньому зберігаються сніпети, середовища й файли конфігурації.

# Another tab to {title}
ta46c00f0 = Ще одна вкладка з { $title }

# Split right, to {title}
tef0930dc = Розділити праворуч, з { $title }

# Split down, to {title}
tfe6ae2e4 = Розділити донизу, з { $title }

# Close the tab
t1c6c1637 = Закрити вкладку

# Stop typing in every pane
tfa86f71a = Припинити введення в усі панелі

# Type in every pane of this tab
t047bdf97 = Вводити в усі панелі цієї вкладки

# All {count} tabs, by host…
t4780291e = Усі вкладки ({ $count }), за хостами…

# Find in {title}…
t9f86553f = Знайти в { $title }…

# Save the output of {title} as text…
t8947128e = Зберегти вивід { $title } як текст…

# Save the output of {title} as HTML, with colors…
t1c2d8b8c = Зберегти вивід { $title } як HTML, з кольорами…

# Stop logging {title}
t87730020 = Зупинити запис журналу { $title }

# Log {title} to a file
t2f1b2b25 = Записувати журнал { $title } у файл

# Hide the files
td567c539 = Сховати файли

# Files on {title}
t13c5bc91 = Файли на { $title }

# Forward a port through {title}…
t9f033387 = Переадресувати порт через { $title }…

# Unload environment: {names}
tbe80f7b5 = Вивантажити середовище: { $names }

# Run on hosts…
t8ceaeff0 = Виконати на хостах…

# Change theme…
t85a401b4 = Змінити тему…

# Hide the host list
td7560c88 = Сховати список хостів

# Show the host list
t4754a8f9 = Показати список хостів

# Saved passwords and passphrases…
tdfc17c92 = Збережені паролі та парольні фрази…

# Lock the vault
tc05449a1 = Заблокувати сховище

# Lock shellwing
ta4580143 = Заблокувати shellwing

# Sync now with {place}
t8aad97ad = Синхронізувати зараз із { $place }

# Secrets to change in {name}…
t6dbdbc5f = Секрети для зміни в колекції { $name }…

# Somebody who lost access could read them
t19bcc0de = Їх міг прочитати той, хто втратив доступ

# Manage access to {name}…
t56bf0afe = Керувати доступом до колекції { $name }…

# Who may connect, edit or manage it
t63fb49f5 = Хто може підключатися, редагувати її або керувати нею

# Give the key of {name}…
t57ffca8e = Передати ключ колекції { $name }…

# To the people granted it who wait for it
tee158d1d = Тим, хто має доступ і чекає на ключ

# Sync passwords with a folder…
t74de6b57 = Синхронізувати паролі через папку…

# Sync passwords with a server…
tc73a9bf6 = Синхронізувати паролі через сервер…

# Restart to install shellwing {version}
taadea299 = Перезапустити, щоб встановити shellwing { $version }

# shellwing {version} is out…
tab699ac8 = Вийшов shellwing { $version }…

# Check for updates
t70ad7706 = Перевірити оновлення

# New group…
t2c0113fa = Нова група…

# Undo import from {app}
t971f8deb = Скасувати імпорт з { $app }

# Edit host {name}…
te6b404e6 = Редагувати хост { $name }…

# Edit hosts.toml
tbfa1762c = Редагувати hosts.toml

# Edit config.toml
tf108a14d = Редагувати config.toml

# No snippet for this host: add one in Settings › Snippets.
tdd2847bb = Для цього хоста немає сніпетів: додайте їх у Налаштування › Сніпети.

# No config file for this host: add one in Settings › Config files.
t4b38a37d = Для цього хоста немає файлів конфігурації: додайте їх у Налаштування › Файли конфігурації.

# No environment for this host: add one in Settings › Environments.
t1b95315b = Для цього хоста немає середовищ: додайте їх у Налаштування › Середовища.

# This host uses the theme `{t}` from hosts.toml; change it there.
td55512c8 = Цей хост використовує тему `{ $t }` з hosts.toml; змініть її там.

# Synced {n} change from other devices. | Synced {n} changes from other devices.
tffe9e6a0 =
    { $n ->
        [one] Отримано { $n } зміну з інших пристроїв.
        [few] Отримано { $n } зміни з інших пристроїв.
        [many] Отримано { $n } змін з інших пристроїв.
       *[other] Отримано { $n } зміни з інших пристроїв.
    }

# A note was changed on two devices: the other version is kept as {title}.
t9024ea9c = Нотатку змінено на двох пристроях: іншу версію збережено як { $title }.

# {n} note was changed on two devices: the other version is kept beside it. | {n} notes were changed on two devices: the other versions are kept beside them.
tbe970732 =
    { $n ->
        [one] { $n } нотатку змінено на двох пристроях: іншу версію збережено поруч.
        [few] { $n } нотатки змінено на двох пристроях: інші версії збережено поруч.
        [many] { $n } нотаток змінено на двох пристроях: інші версії збережено поруч.
       *[other] { $n } нотатки змінено на двох пристроях: інші версії збережено поруч.
    }

# Somebody lost access to {name}: its key is replaced. Change what they could read: Secrets to change in {name}, in the palette.
t6b22b8e8 = Хтось втратив доступ до колекції { $name }: її ключ замінено. Змініть те, що він міг прочитати: «Секрети для зміни в колекції { $name }» у палітрі.

# Somebody lost access to {name}: its key is replaced.
t189f91dc = Хтось втратив доступ до колекції { $name }: її ключ замінено.

# Another device started over at {place}: this device stopped syncing there. Connect again in Settings › Sync to join the vault there.
tc6181798 = Інший пристрій почав заново в { $place }: цей пристрій припинив синхронізацію там. Підключіться знову в Налаштування › Синхронізація, щоб приєднатися до сховища там.

# Sync: {e}
t8cb8c8c3 = Синхронізація: { $e }

# The other device refused to let this one in.
t1d4ed983 = Інший пристрій не впустив цей.

# No device let this one in within 10 minutes. Ask again, or use the recovery key.
t410f845d = Жоден пристрій не впустив цей протягом 10 хвилин. Надішліть запит ще раз або скористайтеся ключем відновлення.

# Pairing: {e}
te7df26f8 = Сполучення: { $e }

# Let {device} into this vault?
tfab743ab = Впустити { $device } у це сховище?

# It gets everything the vault holds: passwords, keys, snippets and hosts. Approve only if {device} shows the code {code}.
tc6029096 = Він отримає все, що є у сховищі: паролі, ключі, сніпети й хости. Підтверджуйте, лише якщо { $device } показує код { $code }.

# Approve
te6edf55a = Підтвердити

# The vault is locked
t78b7a6ee = Сховище заблоковано

# Its passphrase opens it, or its recovery key (13 groups of four). Esc leaves it locked: Unlock the vault, in the palette, asks again.
t5eb207c8 = Його відкриває парольна фраза або ключ відновлення (13 груп по чотири). Esc залишає його заблокованим: «Розблокувати сховище» в палітрі запитає знову.

# The system keychain lost the vault's key
t444b9525 = Системна в'язка ключів втратила ключ сховища

# Its recovery key (13 groups of four) opens it, and puts the key back in the keychain.
ta628efeb = Ключ відновлення (13 груп по чотири) відкриває його й повертає ключ до в'язки ключів.

# {name} is asking
ta753cd6b = { $name } запитує

# Or type the passphrase here.
tb78be92d = Або введіть парольну фразу тут.

# The vault's passphrase, or its recovery key
t81044cdb = Парольна фраза сховища або ключ відновлення

# The recovery key
tbaa8dc18 = Ключ відновлення

# The vault is open.
t3773d56a = Сховище відкрито.

# Not opened that way: {e}
t7693053c = Так не відкрилося: { $e }

# Type it again
ta4c19926 = Введіть ще раз

# To be sure of it.
te7d01782 = Для перевірки.

# There is no system keychain to keep the vault's key
t04970b55 = Немає системної в'язки ключів, щоб зберігати ключ сховища

# A passphrase keeps it instead: you type it when shellwing starts. At least {min} characters. Esc: no saved passwords, keys or sync this time.
t2fd0f1b3 = Натомість його захистить парольна фраза: ви вводитимете її під час запуску shellwing. Щонайменше { $min } символів. Esc: цього разу без збережених паролів, ключів і синхронізації.

# A passphrase for the vault
t25841dd8 = Парольна фраза для сховища

# It opens the vault where the system keychain cannot. At least {min} characters.
tf7ebf632 = Вона відкриває сховище там, де не може системна в'язка ключів. Щонайменше { $min } символів.

# Easy to guess: strength {strength} of 4
tfef8d16e = Легко вгадати: надійність { $strength } з 4

# Someone with this computer's files could find it and open the vault. Type it again to keep it, or type a stronger one instead: several unrelated words work well.
t1c53c624 = Хтось, хто отримає файли цього комп'ютера, зможе її вгадати й відкрити сховище. Введіть її ще раз, щоб залишити, або введіть замість неї надійнішу: добре підходять кілька не пов'язаних між собою слів.

# For this computer only
t74f54351 = Лише для цього комп'ютера

# It keeps the vault's key here, and never leaves it. What syncs is sealed with other keys: the recovery key, and the sync passphrase if one is set.
t2b0ec831 = Вона зберігає тут ключ сховища і ніколи не залишає цей комп'ютер. Те, що синхронізується, запечатано іншими ключами: ключем відновлення і, якщо задано, парольною фразою синхронізації.

# A passphrase
tf2500b30 = Парольна фраза

# That does not open it: {e}.
tdcd34ef8 = Це його не відкриває: { $e }.

# The vault stays locked: {e}
t05ea3b39 = Сховище залишається заблокованим: { $e }

# Too short: at least {min} characters.
tff7b3675 = Занадто коротка: щонайменше { $min } символів.

# The two were not the same.
t60aece29 = Значення не збігаються.

# Recovery key
t02904a59 = Ключ відновлення

# Enter copies
t4cc7b1ae = Enter копіює

# Write this key down and keep it safe.
t86925e9b = Запишіть цей ключ і зберігайте його в надійному місці.

# It opens the vault if the passphrase is forgotten; Settings › Vault shows it again.
t1de04861 = Він відкриває сховище, якщо парольну фразу забуто; його знову можна переглянути в Налаштування › Сховище.

# The vault is ready; its passphrase keeps it.
t41eb3235 = Сховище готове; його захищає парольна фраза.

# The passphrase opens the vault too now.
tb612b2c2 = Тепер сховище відкриває й парольна фраза.

# No passphrase set: {e}
t41c038bf = Парольну фразу не задано: { $e }

# A passphrase that joins new devices
tde75a705 = Парольна фраза для приєднання нових пристроїв

# Typed on a new device that syncs the same folder, instead of the recovery key. Anyone who can read the folder can try to guess it: four or more unrelated words, at least {min} characters.
t703339bb = Вводиться на новому пристрої, що синхронізує ту саму папку, замість ключа відновлення. Будь-хто, хто може читати папку, може спробувати її вгадати: чотири або більше не пов'язаних між собою слів, щонайменше { $min } символів.

# A sync passphrase
ta0a73805 = Парольна фраза синхронізації

# {place} lets a passphrase join its vault
t2ac4c55f = { $place } дозволяє приєднуватися до свого сховища за парольною фразою

# The one set on a device that syncs (Settings › Sync). Secrets saved here are kept and merged.
t14a40721 = Та, що задана на пристрої, який синхронізується (Налаштування › Синхронізація). Секрети, збережені тут, залишаються й об'єднуються.

# The sync passphrase
t9fb2f5f5 = Парольна фраза синхронізації

# Too easy to guess (strength {strength} of 4; 3 is needed). Several unrelated words work well.
tb51562c6 = Занадто легко вгадати (надійність { $strength } з 4; потрібно 3). Добре підходять кілька не пов'язаних між собою слів.

# Not set: this device does not sync.
t3aadb1e5 = Не задано: цей пристрій не синхронізується.

# Setting the sync passphrase…
tbf6d3ccf = Встановлення парольної фрази синхронізації…

# New devices can join with the sync passphrase now.
t2bd178bc = Тепер нові пристрої можуть приєднуватися за парольною фразою синхронізації.

# Not set: {e}
t8229a0e7 = Не задано: { $e }

# Joining…
taa884c51 = Приєднання…

# Cannot join: {e}
t6d9d6813 = Не вдалося приєднатися: { $e }

# Approve it on a device that syncs
t70c052c8 = Підтвердьте на пристрої, який синхронізується

# That device asks whether to let this one in; you check both show the same code.
tb533a5e4 = Той пристрій запитає, чи впустити цей; переконайтеся, що на обох показано однаковий код.

# Type the recovery key
te9ca27fa = Введіть ключ відновлення

# The 13 groups of four from when syncing started.
t23f96b77 = 13 груп по чотири, отримані на початку синхронізації.

# Type the sync passphrase
t8cd53b17 = Введіть парольну фразу синхронізації

# The one a device that syncs set to let new devices join.
taf23bf2b = Та, яку задали на пристрої, що синхронізується, щоб нові пристрої могли приєднуватися.

# Start over here
taae11fcb = Почати заново тут

# Delete the vault there, for every device, and sync this one instead.
t2f052f15 = Видалити там сховище для всіх пристроїв і синхронізувати замість нього це.

# {folder} holds a vault from another device: join it
t3ef84906 = У { $folder } є сховище з іншого пристрою: приєднайтеся до нього

# It is deleted for every device. The devices that sync there stop syncing, and join the vault from here again. What each device holds stays on it.
t4724ef65 = Його буде видалено для всіх пристроїв. Пристрої, які синхронізуються там, припиняють синхронізацію і знову приєднуються до сховища звідси. Те, що є на кожному пристрої, на ньому й залишиться.

# Delete and start over
t09c44b27 = Видалити й почати заново

# Delete the vault at {place}?
tf1213c1e = Видалити сховище в { $place }?

# Starting over…
t977f653f = Починаємо заново…

# Cannot sync: {e}
td3aecb42 = Не вдалося синхронізувати: { $e }

# Code {code}
t0e7c074b = Код { $code }

# {device} asks whether to let this device in. Approve there if it shows this same code.
t24c15ff5 = { $device } запитує, чи впустити цей пристрій. Підтвердьте там, якщо показано цей самий код.

# Waiting for a device that syncs
t6e41520f = Очікування пристрою, який синхронізується

# Open shellwing on a device that syncs this folder: it asks whether to let this one in. Esc cancels.
ted2b04ee = Відкрийте shellwing на пристрої, що синхронізує цю папку: він запитає, чи впустити цей. Esc — скасувати.

# Sync with this folder
t8eb0599a = Синхронізувати з цією папкою

# Cannot keep the password: {e}
tcf7fa2ce = Не вдалося зберегти пароль: { $e }

# it is still opening
tdc19bf2a = воно ще відкривається

# Cannot sync: the vault: {why}.
tad5847da = Не вдалося синхронізувати: сховище: { $why }.

# This vault synced with another Microsoft account here
t2a5f6a77 = Це сховище синхронізувалося тут з іншим обліковим записом Microsoft

# Your devices sync through one Microsoft account's OneDrive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t09c91085 = Ваші пристрої синхронізуються через OneDrive одного облікового запису Microsoft. Якщо ви мали на увазі попередній, увійдіть із ним; { $account } — інший обліковий запис, і ваших інших пристроїв там немає.

# Not connected: another Microsoft account.
teaa1105d = Не підключено: інший обліковий запис Microsoft.

# This vault synced with another Dropbox account here
t6eac4fcd = Це сховище синхронізувалося тут з іншим обліковим записом Dropbox

# Your devices sync through one Dropbox account. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t6eefe9fd = Ваші пристрої синхронізуються через один обліковий запис Dropbox. Якщо ви мали на увазі попередній, увійдіть із ним; { $account } — інший обліковий запис, і ваших інших пристроїв там немає.

# Not connected: another Dropbox account.
t50118333 = Не підключено: інший обліковий запис Dropbox.

# This vault synced with another Google account here
t034ab2ca = Це сховище синхронізувалося тут з іншим обліковим записом Google

# Your devices sync through one Google account's Drive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t081948c0 = Ваші пристрої синхронізуються через Диск одного облікового запису Google. Якщо ви мали на увазі попередній, увійдіть із ним; { $account } — інший обліковий запис, і ваших інших пристроїв там немає.

# Not connected: another Google account.
t49ca10e8 = Не підключено: інший обліковий запис Google.

# Use {account}
t6031bd93 = Використати { $account }

# Connecting to {place}…
tea99befd = Підключення до { $place }…

# What the vault keeps there is encrypted, but anyone can see how many hosts it holds and when your devices sync. A private repository is safer.
t5376e59a = Те, що сховище зберігає там, зашифровано, але будь-хто може побачити, скільки в ньому хостів і коли синхронізуються ваші пристрої. Приватний репозиторій безпечніший.

# Use another repository
tbbd1ade5 = Використати інший репозиторій

# Anyone can read this repository
t8df04abb = Цей репозиторій може читати будь-хто

# Not connected: anyone can read this repository.
t649a5b7d = Не підключено: цей репозиторій може читати будь-хто.

# Connecting…
t4d2cf951 = З’єднання…

# The vault: {why}.
t775cecf8 = Сховище: { $why }.

# Joined: this device syncs with {place}.
t8992145b = Приєднано: цей пристрій синхронізується з { $place }.

# Cannot save where the vault syncs: {e}
t7eec807c = Не вдалося зберегти місце синхронізації сховища: { $e }

# {folder} holds a vault from another device.
tccddb8cb = У { $folder } є сховище з іншого пристрою.

# Type its recovery key to share it. Secrets saved here are kept and merged.
t7915bff9 = Введіть його ключ відновлення, щоб спільно користуватися ним. Секрети, збережені тут, залишаються й об'єднуються.

# That recovery key does not open it.
t2418fa69 = Цей ключ відновлення його не відкриває.

# Check each group of four; letters and case do not need to be exact.
t6a984230 = Перевірте кожну групу з чотирьох; букви й регістр не обов'язково мають точно збігатися.

# Recovery key: XXXX-XXXX-…
t931d6f73 = Ключ відновлення: XXXX-XXXX-…

# Connected
t7bf69370 = Підключені

# Other hosts · connected first
t63758b2c = Інші хости · спочатку підключені

# Install {key} on…
t80b2a794 = Встановити { $key } на…

# {key} goes on here once connected.
t02f786c3 = { $key } буде встановлено сюди після підключення.

# no config directory
t33e2c7cb = немає каталогу конфігурації

# {host} signs in with {key} from now on.
t054dfae0 = Відтепер { $host } входить із { $key }.

# Cannot edit hosts.toml: {e}
t917924da = Не вдалося змінити hosts.toml: { $e }

# Saved {name}.
t966c9f6d = { $name } збережено.

# Collections need syncing with a shellwing server.
t2c569ab8 = Колекціям потрібна синхронізація із сервером shellwing.

# Cannot list who waits: {e}
t27666c65 = Не вдалося отримати список тих, хто чекає: { $e }

# Fingerprint {fingerprint}: compare it with the one on their Profile page, then give.
te5720513 = Відбиток { $fingerprint }: звірте його з відбитком на сторінці «Профіль» користувача, потім передайте ключ.

# Suspended in the organization: they can have it once they are back.
t52d41370 = Призупинено в організації: зможе отримати ключ, коли повернеться.

# Has no encryption key yet: they sync the shellwing app with the server once.
t7c7319f3 = Ще немає ключа шифрування: користувачеві треба один раз синхронізувати застосунок shellwing із сервером.

# Everybody with access holds the key.
td9e661ee = Ключ є в усіх, хто має доступ.

# Give the key of {name} to whom?
t2cdda213 = Кому передати ключ колекції { $name }?

# Cannot read who has access: {e}
t5566362d = Не вдалося прочитати, хто має доступ: { $e }

# {permission}, a group
t7a59c6dc = { $permission }, група

# Grant somebody…
td007775d = Надати доступ…

# A person or a group of the organization
tf1974207 = Користувач або група організації

# Who has access to {name}
t7a73df49 = Хто має доступ до колекції { $name }

# Owner: has Manage already
t430fba35 = Власник: уже має «Керувати»

# Suspended: has it once active again
td816223c = Призупинено: отримає доступ, коли знову стане активним

# A group: everybody in it
t185fe798 = Група: усі її учасники

# Everybody of the organization has access already.
t65fbe8e5 = Доступ уже мають усі в організації.

# Grant {name} to whom?
tc1a460bb = Кому надати доступ до колекції { $name }?

# {detail} · now
t9ca9aebd = { $detail } · зараз

# Take access away
t095b309e = Відкликати доступ

# The collection gets a new key, which they never have
tf16d52b6 = Колекція отримує новий ключ, якого в нього ніколи не буде

# What may {who} do in {name}?
tcfce5912 = Що може { $who } у колекції { $name }?

# {who} no longer has access to {name}.
tc39eb663 = { $who } більше не має доступу до колекції { $name }.

# {who} has {permission} on {name} now.
tf84e42da = Тепер { $who } має право «{ $permission }» у колекції { $name }.

# {who} has {permission} on {name}. Give them its key once they wait for it: Give the key of {name}, in the palette.
t73393a50 = { $who } має право «{ $permission }» у колекції { $name }. Передайте ключ, коли користувач чекатиме на нього: «Передати ключ колекції { $name }» у палітрі.

# Access was not changed: {e}
tdf3aeb2c = Доступ не змінено: { $e }

# All changed: take this list away
tc0346301 = Усе змінено: прибрати цей список

# Change each where it is used, then here in the collection.
t4e94b74c = Змініть кожен там, де він використовується, потім тут, у колекції.

# Somebody who lost access to {name} could read these: change them
t4bd96d3f = Це міг прочитати той, хто втратив доступ до колекції { $name }: змініть

# {name} has the key of {collection} now.
t4dd83f7b = Тепер { $name } має ключ колекції { $collection }.

# The key was not given: {e}
t9260982f = Ключ не передано: { $e }

# Saved the group {name}.
t58507cbd = Групу { $name } збережено.

# Deleted the group {name}.
t2dbe70db = Групу { $name } видалено.

# Imported {n} host from {app}. | Imported {n} hosts from {app}.
t57e0e370 =
    { $n ->
        [one] Імпортовано { $n } хост із { $app }.
        [few] Імпортовано { $n } хости з { $app }.
        [many] Імпортовано { $n } хостів з { $app }.
       *[other] Імпортовано { $n } хоста з { $app }.
    }

# {n} left out. | {n} left out.
t96ae7881 =
    { $n ->
        [one] Пропущено { $n }.
        [few] Пропущено { $n }.
        [many] Пропущено { $n }.
       *[other] Пропущено { $n }.
    }

# The palette can undo it.
t21bfdf84 = Скасувати можна з палітри.

# The import from {app} is undone.
t5f37b9b7 = Імпорт з { $app } скасовано.

# Session logs need Plus.
t02e04eec = Для журналів сеансів потрібен Plus.

# Port 8080 here reaches localhost:80 as the server sees it.
t51796bc3 = Порт 8080 тут веде на localhost:80 з погляду сервера.

# Port 9000 on the server reaches localhost:3000 here.
t79226dc9 = Порт 9000 на сервері веде на localhost:3000 тут.

# A SOCKS proxy on port 1080 here; connections go out from the server.
t8be5905e = SOCKS-проксі на порту 1080 тут; з'єднання виходять із сервера.

# For this tab, until it is closed
tfe049b9e = Для цієї вкладки, поки її не закрито

# To forward on every connection, add it to the host's forward list in hosts.toml.
te97c1f00 = Щоб переадресовувати під час кожного підключення, додайте його до списку переадресацій хоста в hosts.toml.

# Syncing. Write this key down and keep it safe.
t967ce868 = Синхронізацію ввімкнено. Запишіть цей ключ і зберігайте його в надійному місці.

# The key of the synced vault.
te0a56fe7 = Ключ синхронізованого сховища.

# Another device needs it to join; it also opens the vault if this device is lost.
ta32e11fd = Він потрібен іншому пристрою, щоб приєднатися; також він відкриває сховище, якщо цей пристрій буде втрачено.

# the vault is still opening
t0cf7277a = сховище ще відкривається

# No saved passwords: {why}.
tf97d3647 = Немає збережених паролів: { $why }.

# Password for {target}
t2cd4c302 = Пароль для { $target }

# Enter to forget
t7512451f = Enter — забути

# Passphrase of {key_path}
t328fcceb = Парольна фраза { $key_path }

# Cannot read the vault: {e}
taee646ba = Не вдалося прочитати сховище: { $e }

# Nothing saved yet: after a password works, the pane offers to save it.
t586cd916 = Поки нічого не збережено: коли пароль спрацює, панель запропонує його зберегти.

# Pairing cancelled.
t9bf01ace = Сполучення скасовано.

# Cannot take the list away: {e}
t65900621 = Не вдалося прибрати список: { $e }

# Forgotten.
te8ff7bb9 = Забуто.

# Theme: {name}
ted8446cd = Тема: { $name }

# Cannot read the key: {e}
t744465b3 = Не вдалося прочитати ключ: { $e }

# the system keychain does not hold the vault's key: without a passphrase, only the recovery key would open it
td554dbfe = системна в'язка ключів не зберігає ключ сховища: без парольної фрази його відкрив би лише ключ відновлення

# The vault opens with the system keychain alone now.
t5426fdee = Тепер сховище відкривається лише системною в'язкою ключів.

# Passphrase kept: {e}.
tcc4fe4d2 = Парольну фразу залишено: { $e }.

# Presence
t834965a4 = Присутність

# {name} opens the vault now, as its passphrase does.
t30f109d1 = Тепер { $name } відкриває сховище, як і парольна фраза.

# {name} no longer opens the vault.
t92f8fdac = { $name } більше не відкриває сховище.

# The vault is locked.
tc91b8040 = Сховище заблоковано.

# The vault cannot lock: the system keychain opens it, or it has no passphrase.
t2e6801fd = Сховище неможливо заблокувати: його відкриває системна в'язка ключів або в нього немає парольної фрази.

# The vault's key is out of the system keychain: each start asks for the passphrase.
tc8dd0fb9 = Ключ сховища прибрано із системної в'язки ключів: під час кожного запуску запитується парольна фраза.

# The key stays in the keychain: {e}.
tdbb24cfc = Ключ залишається у в'язці ключів: { $e }.

# New devices join with the recovery key, or by approving them.
t4b5eba19 = Нові пристрої приєднуються за ключем відновлення або після підтвердження.

# Not stopped: {e}
t3ea0b584 = Не зупинено: { $e }

# The system keychain keeps the vault's key now.
tbdfd4327 = Тепер ключ сховища зберігається в системній в'язці ключів.

# Stopped syncing. What is there and the secrets here are kept.
t4ba0ed42 = Синхронізацію зупинено. Дані там і секрети тут збережено.

# Cannot create the file: {e}
te92446ce = Не вдалося створити файл: { $e }

# No config directory.
t16df9b1f = Немає каталогу конфігурації.

# The vault locked: {n} minute without use. | The vault locked: {n} minutes without use.
t9abc648a =
    { $n ->
        [one] Сховище заблоковано: { $n } хвилину без використання.
        [few] Сховище заблоковано: { $n } хвилини без використання.
        [many] Сховище заблоковано: { $n } хвилин без використання.
       *[other] Сховище заблоковано: { $n } хвилини без використання.
    }

# Passwords cannot be saved: {p}
t1ce3459e = Паролі неможливо зберегти: { $p }

# this computer
t7d16e2ca = цей комп'ютер

# Local terminal
t50537e20 = Локальний термінал

# Typing goes to {listening} of {n} pane. Click a pane's badge to leave it out or bring it back. | Typing goes to {listening} of {n} panes. Click a pane's badge to leave it out or bring it back.
t3023d2ae =
    { $n ->
        [one] Введення йде в { $listening } з { $n } панелі. Клацніть значок панелі, щоб виключити її або повернути.
        [few] Введення йде в { $listening } з { $n } панелей. Клацніть значок панелі, щоб виключити її або повернути.
        [many] Введення йде в { $listening } з { $n } панелей. Клацніть значок панелі, щоб виключити її або повернути.
       *[other] Введення йде в { $listening } з { $n } панелі. Клацніть значок панелі, щоб виключити її або повернути.
    }

# Stop ({keys})
t6ae11828 = Зупинити ({ $keys })

# This computer
tfa0d176a = Цей комп'ютер

# Favorites
t7c2c53ba = Вибране

# read only
t0d7ec241 = лише читання

# waiting for its key
tb827ed42 = чекає на ключ

# Shared · {org}
t280d0e57 = Спільні · { $org }

# Shared
teb0bbef4 = Спільні

# find a host, connect, run an action
t4b795631 = знайти хост, підключитися, виконати дію

# a new tab
t8ed35e75 = нова вкладка

# close the tab
teb891a97 = закрити вкладку

# next tab
ta7702de7 = наступна вкладка

# go to a tab
tf70ede40 = перейти до вкладки

# show or hide the host list
t9489dcc2 = показати або сховати список хостів

# Choose a host on the left to connect
t8354c717 = Виберіть хост ліворуч, щоб підключитися

# or press {keys} to find one, or to connect to user@host
t4f67c373 = або натисніть { $keys }, щоб знайти його чи підключитися до user@host

# Added by {client}, {date}
t54bde893 = Додано: { $client }, { $date }

# Connects to its hosts; cannot change them
t316bd4ec = Підключається до її хостів; не може їх змінювати

# Changes its hosts
t8d9014d3 = Змінює її хости

# Manage
td7aff116 = Керувати

# Edits, grants access and gives the key
t7c52884e = Редагує, надає доступ і передає ключ

# Shared in {org}: everybody granted it sees its hosts, end-to-end encrypted.
t2b0a441e = Спільна в { $org }: її хости бачать усі, хто має доступ; наскрізне шифрування.

# Shared in an organization: everybody granted it sees its hosts, end-to-end encrypted.
tb7742f20 = Спільна в організації: її хости бачать усі, хто має доступ; наскрізне шифрування.

# Runs a command on this computer to connect: {command}
tb315c6bd = Запускає команду на цьому комп'ютері для підключення: { $command }

# Goes through {hosts} first, as this computer knows them
t819b0018 = Спершу йде через { $hosts }, як їх знає цей комп'ютер

# Forwards ports: {forward}
tde2adb5a = Переспрямовує порти: { $forward }

# Lets the host use your ssh-agent while connected
t848bef88 = Дозволяє хосту користуватися вашим ssh-agent, поки ви підключені

# Lets its programs open windows here and read your keyboard (trusted X11)
ted3d4c0e = Дозволяє його програмам відкривати тут вікна й читати вашу клавіатуру (довірений X11)

# Lets its programs open windows here (X11)
t7d003faa = Дозволяє його програмам відкривати тут вікна (X11)

# Takes the host's key the first time without asking you
tbda4f1d9 = Приймає ключ хоста першого разу, не питаючи вас

# Types a command into its shell once connected: {command}
t0a40f947 = Вводить команду в його оболонку після підключення: { $command }

# Name: another host has this name.
tcf956656 = Назва: інший хост уже має таку назву.

# Alias: another host uses this.
t6d4194b8 = Псевдонім: його вже використовує інший хост.

# The command is {size} KB; {max} KB at most.
ta78b9fbd = Команда займає { $size } КБ; щонайбільше { $max } КБ.

# {name}: a name takes {max} characters at most.
t190cce46 = { $name }: ім'я — щонайбільше { $max } символів.

# {name} is {size} KB; a value takes {max} KB at most.
t8a0064ca = { $name } займає { $size } КБ; значення — щонайбільше { $max } КБ.

# {count} variables; {max} at most.
t1c9f770c = Змінних: { $count }; щонайбільше { $max }.

# The variables come to {size} KB; {max} KB at most.
tdbf76954 = Змінні займають { $size } КБ; щонайбільше { $max } КБ.

# The file is {size} KB; {max} KB at most.
tf2bc7ef2 = Файл займає { $size } КБ; щонайбільше { $max } КБ.

# The note is {size} KB; {max} KB at most.
td5e1ea7c = Нотатка займає { $size } КБ; щонайбільше { $max } КБ.

# The image is {size} KB; {max} KB at most.
t7bb41ed9 = Зображення займає { $size } КБ; щонайбільше { $max } КБ.

# The note's images come to {size} MB; {max} MB at most.
t085c57f3 = Зображення нотатки займають { $size } МБ; щонайбільше { $max } МБ.

# Not an image that can be kept: a PNG or a JPEG.
tccae79a4 = Це зображення не можна зберегти: потрібен PNG або JPEG.

# The shell did not take the variables: it is not at its prompt, or not a POSIX shell (sh, bash, zsh).
ta1a9b215 = Оболонка не прийняла змінні: вона не очікує на команду або це не POSIX-оболонка (sh, bash, zsh).

# It has no variables.
t0993a534 = У ньому немає змінних.

# With the ones loaded, that comes to {size} KB; a shell takes {max} KB at most: unload one first.
t3883bd87 = Разом із завантаженими це { $size } КБ; оболонка приймає щонайбільше { $max } КБ: спочатку вивантажте одне.

# Server
t6d7302f2 = Сервер

# Database
tf09430d8 = База даних

# Web
t72645431 = Веб

# Container
tb23d4718 = Контейнер

# Firewall
tce907b11 = Брандмауер

# Router
t922ed124 = Маршрутизатор

# Storage
t34eddf06 = Сховище

# Home network
t674f73a8 = Домашня мережа

# Compute
t5bc0161a = Обчислення

# Mail
t53707c4e = Пошта

# Desktop
t64215c53 = Робочий стіл

# Bastion
tad4e4b8f = Бастіон

# Test
t2ffcbe05 = Тест

# Sync through a folder, WebDAV, S3, Git or a shellwing server; up to {count} hosts given to AI.
tdb330614 = Синхронізація через папку, WebDAV, S3, Git або сервер shellwing; AI можна надати до { $count } хостів.

# Sync through Google Drive, OneDrive, iCloud and Dropbox too, and AI and session logs without limits.
t6ac3c7f4 = Синхронізація також через Google Drive, OneDrive, iCloud і Dropbox, а AI та журнали сеансів — без обмежень.

# Plus, with shellwing cloud.
tec960429 = Усе з Plus, а також shellwing cloud.

# Pro for an organization, by the person.
td589724e = Pro для організацій, з оплатою за кожну людину.

# Trial, until {day}
te47bf0ad = Пробний період, до { $day }

# Until {day}
t78539927 = До { $day }

# Ended {day}: it keeps working until {until}.
taa03ef53 = Термін сплив { $day }: працює до { $until }.

# Ended {day}: Free since {since}.
t2339fb55 = Термін сплив { $day }: Free з { $since }.

# This is not a valid shellwing license key.
tb120175c = Це не дійсний ліцензійний ключ shellwing.

# this device syncs with no shellwing server: connect one in Settings › Sync
t10561845 = цей пристрій не синхронізується з жодним сервером shellwing: підключіть його в Налаштування › Синхронізація

# this device is not signed in to the server: connect again in Settings › Sync
t0ce953a7 = цей пристрій не ввійшов на сервер: підключіться знову в Налаштування › Синхронізація

# every host
t444612de = усі хости

# changes arrive at once
tef9f1437 = зміни надходять одразу

# connecting; checked every minute meanwhile
t58ac831c = підключення; поки що перевіряється щохвилини

# checked every 30 seconds while open
t2933ae50 = перевіряється кожні 30 секунд, поки відкрито

# busy; checked again in {n} minute | busy; checked again in {n} minutes
tb198727a =
    { $n ->
        [one] зайнято; повторна перевірка за { $n } хвилину
        [few] зайнято; повторна перевірка за { $n } хвилини
        [many] зайнято; повторна перевірка за { $n } хвилин
       *[other] зайнято; повторна перевірка за { $n } хвилини
    }

# checked every minute
tb90fdfdb = перевіряється щохвилини

# its password is not saved on this device: connect again in Settings › Sync
td2fdfc60 = його пароль не збережено на цьому пристрої: підключіться знову в Налаштування › Синхронізація

# {title} (from {device})
t63a0d436 = { $title } (з пристрою { $device })

# {title} (from another device)
t0e55da75 = { $title } (з іншого пристрою)

# hosts not synced: {e}
te7d5212e = хости не синхронізовано: { $e }

# settings not synced: {e}
tf8592ea2 = налаштування не синхронізовано: { $e }

# settings not written: {e}
t60f438b7 = налаштування не записано: { $e }

# hosts not written: {e}
t00f3a4eb = хости не записано: { $e }

# Where it goes: a file's path from / or from ~/, such as ~/.kube/config.
t37ca034c = Куди він потрапить: шлях до файлу, що починається з / або з ~/, наприклад ~/.kube/config.

# Nothing is at {path}.
ta5cf42ea = За шляхом { $path } нічого немає.

# This host is not one of yours to change.
t0f1f752a = Цей хост не ваш: змінити його не можна.

# This host runs a command after connecting: add tmux to it in the host's settings.
t0885207b = Цей хост виконує команду після підключення: додайте до неї tmux у налаштуваннях хоста.

# They do not wait for its key any more.
tf982de37 = Користувач більше не чекає на ключ.

# Address: an address is needed.
t3f9c8dd7 = Адреса: потрібно вказати адресу.

# Address: no spaces.
t1a9d2c69 = Адреса: без пробілів.

# Alias: no spaces.
t240468fd = Псевдонім: без пробілів.

# Port: 1 to 65535.
t48e7bff2 = Порт: від 1 до 65535.

# User: no spaces.
t7b146164 = Користувач: без пробілів.

# Key: choose a key.
t96503d0f = Ключ: виберіть ключ.

# Keepalive: seconds, 0 to 3600 (0: none).
t868fa0cd = Keepalive: секунди, від 0 до 3600 (0 — вимкнено).

# Jump: a host cannot jump through itself.
tf5b576a7 = Проміжний хост: хост не може бути проміжним для самого себе.

# Forward {forward}: {e}
t575e8c34 = Переадресація { $forward }: { $e }

# the password for {target}
t33a923dd = пароль для { $target }

# the passphrase of {path}
t847f4536 = парольну фразу { $path }

# A full-screen program is running: leave it, then try again.
t1dca493f = Запущено повноекранну програму: вийдіть із неї й спробуйте ще раз.

# iCloud did not send a sign-in back: sign in again.
t74f14cc8 = iCloud не повернув вхід: увійдіть знову.

# Another device started over at {place}: this phone stopped syncing there. Connect again to join the vault there.
tcf615a6b = Інший пристрій почав заново в { $place }: цей телефон припинив синхронізацію там. Підключіться знову, щоб приєднатися до сховища там.

# iCloud is not available here.
t7f6937e9 = iCloud тут недоступний.

# The vault is locked: open it in Settings, under Vault.
t7c6654d9 = Сховище заблоковано: відкрийте його в Налаштуваннях, у розділі «Сховище».

# A native SSH client for iPhone, iPad, Android, Linux, macOS and Windows.
tbe5acf9e = Нативний SSH-клієнт для iPhone, iPad, Android, Linux, macOS і Windows.

# Copied
t8dc21305 = Скопійовано

# Unlock shellwing
t25d6e4bc = Розблокувати shellwing

# {biometry} or your passcode unlocks it.
t22b7de26 = Його розблоковує { $biometry } або ваш код допуску.

# Your passcode unlocks it.
t22c93782 = Його розблоковує ваш код допуску.

# {n} session stays connected underneath. | {n} sessions stay connected underneath.
t8f2f0709 =
    { $n ->
        [one] { $n } сеанс залишається підключеним у фоні.
        [few] { $n } сеанси залишаються підключеними у фоні.
        [many] { $n } сеансів залишаються підключеними у фоні.
       *[other] { $n } сеансу залишаються підключеними у фоні.
    }

# iCloud is restricted on this device.
tbb1215bb = iCloud обмежено на цьому пристрої.

# iCloud is not available right now: check that you are signed in, in the Settings app.
t5bc6f50e = iCloud зараз недоступний: перевірте в застосунку «Параметри», що ви ввійшли.

# This device is not signed in to iCloud: sign in in the Settings app, then try again.
t5e3a886e = Цей пристрій не ввійшов в iCloud: увійдіть у застосунку «Параметри» і спробуйте знову.

# No config files yet: files kept in the vault (a kubeconfig, an .npmrc), placed on a host from a session.
t773e80be = Файлів конфігурації поки немає: це файли у сховищі (kubeconfig, .npmrc), які розміщуються на хості із сеансу.

# stays
t6210bca9 = назавжди

# Placed to stay
t326d488a = Розміщувати назавжди

# Placed, it stays when the session ends.
t596dc3ba = Розміщений файл залишається й після завершення сеансу.

# Placed, it is taken away when the session ends.
tcb169849 = Розміщений файл прибирається після завершення сеансу.

# Binary, {size}: kept as it is.
td3506722 = Двійковий, { $size }: зберігається як є.

# Replace from Files…
t910b03ca = Замінити з «Файлів»…

# Only a text file can be imported here.
t94955dee = Сюди можна імпортувати лише текстовий файл.

# Permissions: three digits from 0 to 7, such as 600.
tad710134 = Права доступу: три цифри від 0 до 7, наприклад 600.

# No config files for this host. Keep them in Library › Files.
t31aa06de = Для цього хоста немає файлів конфігурації. Зберігайте їх у розділі Бібліотека › Файли.

# Place a config file
t2bd139bb = Розмістити файл конфігурації

# Replace the one placed until the session ends
t72427900 = Замінити розміщений до завершення сеансу

# Place it until the session ends
tf442be28 = Розмістити до завершення сеансу

# Replace it until the session ends
t96406163 = Замінити до завершення сеансу

# Cannot place {name}: {error}
t816e11b0 = Не вдалося розмістити { $name }: { $error }

# {name} is at {path} until the session ends.
t10182ed5 = { $name } розміщено в { $path } до завершення сеансу.

# {name} is at {path}.
t3b2e2230 = { $name } розміщено в { $path }.

# If the vault syncs, it goes from your other devices too.
t3c800198 = Якщо сховище синхронізується, це зникне й з інших ваших пристроїв.

# The folder and everything in it are deleted on {host}.
t200fdede = Папку та весь її вміст буде видалено на { $host }.

# It is deleted on {host}.
td57ed776 = Його буде видалено на { $host }.

# Upload from Files…
t3efaa7bd = Вивантажити з «Файлів»…

# Hidden files
t3f0de492 = Приховані файли

# Add
t9dc3aa14 = Додати

# Make
t486bedcf = Створити

# Download the folder
t1c6b8ca2 = Завантажити папку

# Keep in the vault
t08dcb490 = Зберегти у сховищі

# Copy the path
t095d064e = Копіювати шлях

# A name without /, please.
t7055c52a = Назва не має містити /.

# Making {name}…
t431597d3 = Створення { $name }…

# Renaming…
t87125000 = Перейменування…

# Deleting {name}…
ta17d02e6 = Видалення { $name }…

# {name} deleted.
tf36570a5 = { $name } видалено.

# Downloading {name}…
t49917320 = Завантаження { $name }…

# Opening {name}…
t24b03450 = Відкриття { $name }…

# Uploading {name}…
t763593ef = Вивантаження { $name }…

# Uploading {n} item… | Uploading {n} items…
t4d21b20c =
    { $n ->
        [one] Вивантаження { $n } елемента…
        [few] Вивантаження { $n } елементів…
        [many] Вивантаження { $n } елементів…
       *[other] Вивантаження { $n } елемента…
    }

# {name} uploaded.
t0b81da1e = { $name } вивантажено.

# {n} item uploaded. | {n} items uploaded.
tbf7cc840 =
    { $n ->
        [one] Вивантажено { $n } елемент.
        [few] Вивантажено { $n } елементи.
        [many] Вивантажено { $n } елементів.
       *[other] Вивантажено { $n } елемента.
    }

# Keeping {name}…
tbb0f5ffb = Збереження { $name } у сховищі…

# {name} is in the vault: Library › Files.
t71be4d4c = { $name } тепер у сховищі: Бібліотека › Файли.

# {path} changed on {host} since it was opened.
ta4924204 = { $path } змінено на { $host } після відкриття.

# Replace it with this
tf329d9b0 = Замінити цією версією

# Not saved: {error}
t2fe29775 = Не збережено: { $error }

# A host's own theme wins over its group's. Choose the group in a host's editor to put the host in it.
t3ff468c2 = Власна тема хоста має перевагу над темою його групи. Щоб додати хост до групи, виберіть її в редакторі хоста.

# Delete {group}?
t6801beba = Видалити { $group }?

# Delete {group}? Its {n} host stays, in no group. | Delete {group}? Its {n} hosts stay, in no group.
t8d5eff39 =
    { $n ->
        [one] Видалити { $group }? Її { $n } хост залишиться без групи.
        [few] Видалити { $group }? Її { $n } хости залишаться без групи.
        [many] Видалити { $group }? Її { $n } хостів залишаться без групи.
       *[other] Видалити { $group }? Її { $n } хоста залишаться без групи.
    }

# No color
te96206b1 = Без кольору

# as the server says
ta204abe7 = як вкаже сервер

# Alias
t22e1f2f7 = Псевдонім

# Make a key for this host
tfc47113a = Створити ключ для цього хоста

# Make a key for {host}
tc4091336 = Створити ключ для { $host }

# {name} is new: the host does not have it yet. Connect once another way (a password), then install it from the session's menu.
t14c6a565 = { $name } — новий ключ: на хості його ще немає. Підключіться один раз іншим способом (за паролем), потім встановіть його з меню сеансу.

# Tries the keys in the vault, then asks for a password, like ssh.
t4c5dd8b2 = Пробує ключі зі сховища, потім запитує пароль, як ssh.

# A key file of another device: this phone signs in with the vault's keys.
t85abc601 = Файл ключа іншого пристрою: цей телефон входить із ключами зі сховища.

# Uses the keys in an ssh-agent: a desktop's; a phone has none.
t4b96b415 = Використовує ключі з ssh-agent: він є на комп'ютері, але не на телефоні.

# Add a jump
t16c79e2d = Додати проміжний хост

# Straight to the host. A jump goes through another host first (a bastion).
t31e98c98 = Напряму до хоста. З проміжним хостом підключення спершу йде через інший хост (бастіон).

# Favorite: listed first
t7bd2a9c8 = Вибране: першим у списку

# Keep the shell on the host (tmux)
ta3e2fb16 = Зберігати оболонку на хості (tmux)

# In tmux, a connection made again finds the same shell, its programs still running: the phone may lose it in the background. tmux has to be on the host; without it, the shell is as usual.
t6b4d9cba = У tmux повторне підключення знаходить ту саму оболонку, а її програми й далі працюють: у фоні телефон може втратити з'єднання. На хості має бути tmux; без нього оболонка працює як зазвичай.

# Host keys
t2f5a3205 = Ключі хостів

# As in Settings
t46210079 = Як у налаштуваннях

# Accept new ones
tc99d0b88 = Приймати нові

# Known ones only
t2234971d = Лише відомі

# Keepalive (s)
t13e524f5 = Keepalive (с)

# as in Settings
tf8e77e19 = як у налаштуваннях

# Another session
t4d6f66b8 = Ще один сеанс

# Edit {name}
t4688b082 = Редагувати { $name }

# Waiting for somebody who manages it to give you its key.
t42b71640 = Очікування, поки хтось, хто керує колекцією, передасть вам її ключ.

# Add a host
t38d39c8f = Додати хост

# A collection has a new key
t0dc9c1a6 = Колекція має новий ключ

# Somebody lost access to {name}: its key is replaced. Change what they could read: they are listed above your hosts.
t4672bd05 = Хтось втратив доступ до колекції { $name }: її ключ замінено. Змініть те, що він міг прочитати: це перелічено над вашими хостами.

# Add one with +, or sync the hosts of your other devices.
tceb03600 = Додайте хост кнопкою + або синхронізуйте хости з інших ваших пристроїв.

# Give
t1978793c = Передати

# Give the key to {name}?
t51bb693b = Передати ключ користувачеві { $name }?

# Permission
t9bc44a22 = Право

# Access saved. Anybody newly granted waits for the key: give it from the key button.
tffdfd275 = Доступ збережено. Ті, кому доступ щойно надано, чекають на ключ: передайте його кнопкою з ключем.

# Access saved.
t59c55f0a = Доступ збережено.

# The connection was lost: the shell it opened again is a new one, and what ran in the old one has stopped.
tdd6ae665 = З'єднання втрачено: знову відкрита оболонка — нова, а те, що працювало в старій, зупинено.

# Turn it on for this host
tc65b7761 = Увімкнути для цього хоста

# On {host}, with its package manager:
t835c083f = На { $host } — через його менеджер пакетів:

# On the host, as its system installs it:
t8201e0c7 = На хості — так, як його встановлює система:

# Type it into the shell
t6e43a7cd = Ввести в оболонку

# Type the first one into the shell
ta492c163 = Ввести першу команду в оболонку

# Typed into the shell: press Enter to run it.
td263f566 = Введено в оболонку: натисніть Enter, щоб виконати.

# Install tmux
tb7e0554e = Встановити tmux

# Or another program
tffd505cb = Або інша програма

# Put its command in the host's Run after connecting.
t90547ea2 = Додає його команду в «Виконати після підключення» хоста.

# Don't suggest it for this host
t7fbbe969 = Не пропонувати для цього хоста

# From the next connection, {host} opens in tmux.
t79539125 = З наступного підключення { $host } відкривається в tmux.

# the Keychain said {status}
tc1738579 = в'язка ключів повернула { $status }

# Envs
tf645a165 = Середовища

# Part
te3596034 = Розділ

# Library
ta8532270 = Бібліотека

# No snippets yet. Make one with +, or sync those of your other devices.
tf81b77f9 = Сніпетів поки немає. Створіть сніпет кнопкою + або синхронізуйте сніпети з інших ваших пристроїв.

# No snippets for this host.
tbf3767c5 = Для цього хоста немає сніпетів.

# Browse the snippet library
t63787b2e = Переглянути бібліотеку сніпетів

# Filter snippets
tbb9b10c7 = Фільтр сніпетів

# Offered
t2bd643c4 = Доступний

# Everywhere
t327a596f = Скрізь

# Group: {group}
t0d904ce9 = Група: { $group }

# Host: {host}
t3fb3f6b3 = Хост: { $host }

# Press Enter after it
te4ce8331 = Натискати Enter після введення

# Command
tc67c8f52 = Команда

# {{name}} asks for a value when it runs; {{host}}, {{user}} and {{address}} come from the session.
td02256f4 = {"{{"}name{"}}"} запитує значення під час запуску; {"{{"}host{"}}"}, {"{{"}user{"}}"} і {"{{"}address{"}}"} беруться із сеансу.

# Runs with
te90c2175 = Виконується з

# Their variables are given to it alone, in a subshell, without showing their values.
t4ef64333 = Їхні змінні передаються лише йому, у підоболонці, без показу значень.

# No environments yet: variables kept in the vault, loaded into a session's shell without showing their values.
tbcdba796 = Середовищ поки немає: це змінні у сховищі, які завантажуються в оболонку сеансу без показу значень.

# Hide values
tab6d76ed = Сховати значення

# Show values
t68f568ba = Показати значення

# NAME=value, a line. A name with nothing after = keeps the value it has.
tae47acf2 = NAME=value, по одній на рядок. Ім'я, після = якого нічого немає, зберігає наявне значення.

# Values shown hide again after a minute, or when you leave the app.
t9608e14a = Показані значення знову ховаються через хвилину або коли ви виходите із застосунку.

# Not shown, of several lines: {names}. The desktop shows them.
tf0ef55de = Не показано, бо мають кілька рядків: { $names }. Їх показує настільний застосунок.

# Show the values of {name}
t02678451 = Показати значення { $name }

# No notes yet.
t4be168d5 = Нотаток поки немає.

# Untitled
t2e35a678 = Без назви

# this host
t4b4cbe3d = цей хост

# Delete this note?
t9d3e3253 = Видалити цю нотатку?

# Filter notes
tde67183a = Фільтр нотаток

# Markdown
tf651116c = Markdown

# Show a sensitive note
t905684dd = Показати конфіденційну нотатку

# For hosts…
t4d6ecc3d = Для хостів…

# Insert an image…
t2d3653b2 = Вставити зображення…

# Note
t1440c15d = Нотатка

# That image cannot be read.
tc5fceb9b = Не вдається прочитати це зображення.

# For hosts
t350fa483 = Для хостів

# Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your Mac counts here too.
t19519013 = Оплачується через ваш обліковий запис Apple і продовжується, доки ви не скасуєте її в App Store. Plus, куплений на Mac, діє і тут.

# Bold
t45768d96 = Жирний

# Italic
t8db0c08d = Курсив

# Strikethrough
t2504f1e4 = Закреслений

# Code
t795db914 = Код

# Link
t8e08e589 = Посилання

# Heading
tfc3003b5 = Заголовок

# Table
td70ceb7f = Таблиця

# Outdent
ta6a77b16 = Зменшити відступ

# Indent
t5f8d60db = Збільшити відступ

# Undo
t71fd4acf = Скасувати

# Redo
t7412e5e9 = Повторити

# Hide the keyboard
t5cadc433 = Сховати клавіатуру

# Not done
t0f88a146 = Не виконано

# Image
t590ca79a = Зображення

# Tip
t1d97162a = Порада

# Important
tc93c9dc5 = Важливо

# Warning
t37c4fc8f = Попередження

# Caution
tec06ed06 = Обережно

# No sessions open
t483ac645 = Немає відкритих сеансів

# Open one from Hosts.
t7a72807e = Відкрийте сеанс у розділі «Хости».

# Sessions
tb69a8aec = Сеанси

# Connect again
t05dc6981 = Підключитися знову

# {n} minute | {n} minutes
tf77c9aaa =
    { $n ->
        [one] { $n } хвилина
        [few] { $n } хвилини
        [many] { $n } хвилин
       *[other] { $n } хвилини
    }

# Lock
t71b42d62 = Блокування

# When shellwing starts, and after this long in the background, it hides until {biometry} or your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
taaa2c58c = Під час запуску shellwing, а також після такого часу у фоні, він ховається, доки { $biometry } або ваш код допуску не підтвердить, що це ви. Легкий захист для телефону, залишеного розблокованим: сеанси продовжують працювати у фоні.

# When shellwing starts, and after this long in the background, it hides until your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
t5b7bea20 = Під час запуску shellwing, а також після такого часу у фоні, він ховається, доки ваш код допуску не підтвердить, що це ви. Легкий захист для телефону, залишеного розблокованим: сеанси продовжують працювати у фоні.

# This phone has no passcode, so nothing could ask that it is you.
td366e372 = На цьому телефоні не задано код допуску, тож нічим підтвердити, що це ви.

# As the phone
t8ad2f046 = Як на телефоні

# Text size
t2c041143 = Розмір тексту

# History
t7d96597f = Історія

# Sessions opened after a change take it. A pinch on the terminal sizes its text too; the size is this phone's own.
tde3581cd = Зміна застосовується до сеансів, відкритих після неї. Розмір тексту також змінюється зведенням пальців у терміналі; він налаштовується лише для цього телефону.

# New host keys
t48a98987 = Нові ключі хостів

# Accept them
t2dd33559 = Приймати

# Refuse them
t2483aa25 = Відхиляти

# Every {n} second | Every {n} seconds
t0877f108 =
    { $n ->
        [one] Кожну { $n } секунду
        [few] Кожні { $n } секунди
        [many] Кожні { $n } секунд
       *[other] Кожні { $n } секунди
    }

# Connections
t25db363e = Підключення

# A host's own, in its editor, wins. A key that changed is always refused: forget the host in Known hosts to accept its new one.
t25360db5 = Налаштування хоста в його редакторі має перевагу. Змінений ключ завжди відхиляється: щоб прийняти новий, забудьте хост у розділі «Відомі хости».

# iOS stops an app soon after it leaves the screen, and its connections with it. Reconnect makes a lost one again by itself, waiting longer each time, and at once when you come back; a host's shell kept in tmux (in its editor) is found as it was.
t8012e2b7 = iOS зупиняє застосунок невдовзі після того, як він зникає з екрана, а разом із ним і його з'єднання. «Перепідключитися» саме відновлює втрачене з'єднання, щоразу чекаючи довше, і відразу, коли ви повертаєтеся; оболонка хоста, збережена в tmux (у його редакторі), залишається такою, як була.

# SSH keys
t7e7cad2b = Ключі SSH

# Saved passwords
tcdae5fca = Збережені паролі

# The vault is opening…
t12986dd4 = Сховище відкривається…

# Passwords and keys, encrypted on this phone; its key is in the iOS Keychain, on this phone only.
t8cae68cf = Паролі та ключі, зашифровані на цьому телефоні; ключ сховища — у в'язці ключів iOS, лише на цьому телефоні.

# Configuration
t1a5ee459 = Конфігурація

# hosts.toml, in the app's own folder
tcdaeae19 = hosts.toml, у власній папці застосунку

# Problem
t448c5c7c = Проблема

# No host keys known yet: a host's is kept the first time you connect.
ta5bda1d5 = Відомих ключів хостів поки немає: ключ хоста зберігається під час першого підключення.

# A hashed name
t97c138ac = Хешоване ім'я

# Forget the key of {host}?
t25034152 = Забути ключ { $host }?

# It is shown to check again the next time you connect.
t51c13890 = Під час наступного підключення його буде показано для перевірки.

# Filter by name
tbcb12ca7 = Фільтр за назвою

# {n} snippet added: run it from a session's Snippets key. | {n} snippets added: run them from a session's Snippets key.
tcc9793a7 =
    { $n ->
        [one] Додано { $n } сніпет: запускайте його клавішею «Сніпети» в сеансі.
        [few] Додано { $n } сніпети: запускайте їх клавішею «Сніпети» в сеансі.
        [many] Додано { $n } сніпетів: запускайте їх клавішею «Сніпети» в сеансі.
       *[other] Додано { $n } сніпета: запускайте їх клавішею «Сніпети» в сеансі.
    }

# Asked when it runs: {names}. Once added, it is yours to edit.
t2b67b8d3 = Запитується під час запуску: { $names }. Після додавання він ваш — редагуйте як завгодно.

# None yet: add one in Library › Envs.
te4d214e4 = Поки немає: додайте в Бібліотека › Середовища.

# Picked
t71962a99 = Вибрано

# shellwing may not use that folder.
t39f14b58 = shellwing не має доступу до цієї папки.

# This phone syncs there now. The recovery key opens the vault on your other devices: write it down.
t237ca793 = Тепер цей телефон синхронізується там. Ключ відновлення відкриває сховище на інших ваших пристроях: запишіть його.

# Place
t9ad2489c = Місце

# Last synced
t2d4f851d = Остання синхронізація

# not yet
t6d9d33dc = ще не було

# End-to-end encrypted: the place holds only what the vault's key opens. It syncs every minute while shellwing is open, and when something changes.
tac696b8b = Наскрізне шифрування: місце зберігає лише те, що відкривається ключем сховища. Синхронізація відбувається щохвилини, поки shellwing відкрито, а також у разі змін.

# {device} asks to join
tf44b389c = { $device } просить приєднатися

# Approve only if it shows {code}. It gets everything the vault holds: passwords, keys, snippets and hosts.
t329319cf = Підтверджуйте, лише якщо там показано { $code }. Пристрій отримає все, що є у сховищі: паролі, ключі, сніпети й хости.

# Devices asking
t49658daf = Запити пристроїв

# Stop syncing on this phone?
t7ca0b094 = Зупинити синхронізацію на цьому телефоні?

# The vault stays here, and the copy at the place stays for your other devices.
t7b47ff6d = Сховище залишиться тут, а копія в місці синхронізації залишиться для інших ваших пристроїв.

# Waiting for a device that syncs there…
tb119de8b = Очікування пристрою, який синхронізується там…

# Open shellwing on it: it asks whether to let this phone in.
t5b4d0d2f = Відкрийте на ньому shellwing: він запитає, чи впустити цей телефон.

# {device} answered
t89d183da = { $device } відповів

# Approve on {device} if it shows the same code.
tbc9bc44d = Підтвердьте на { $device }, якщо там показано той самий код.

# Joined: this phone syncs there now.
tfb82a94e = Приєднано: тепер цей телефон синхронізується там.

# Where
t91dad0f8 = Де

# Password or app password
t9cc53273 = Пароль або пароль застосунку

# Endpoint: https://s3.eu-west-1.amazonaws.com
t9deef30d = Endpoint: https://s3.eu-west-1.amazonaws.com

# Region (empty: auto)
t6689bdf6 = Регіон (порожньо: автоматично)

# Folder in the bucket (optional)
t7c04f452 = Папка в бакеті (необов'язково)

# Choose another folder…
tcba15eff = Вибрати іншу папку…

# Sync the vault
tff5adbd9 = Синхронізувати сховище

# Another device's vault is there. Join it to get its hosts, keys, passwords and snippets on this phone.
tfd5abd9b = Там уже є сховище іншого пристрою. Приєднайтеся до нього, щоб отримати його хости, ключі, паролі й сніпети на цьому телефоні.

# Pair with a device that syncs there
tb3c83579 = Сполучити з пристроєм, який синхронізується там

# Join
t30025399 = Приєднатися

# XXXX-XXXX-…, 13 groups of 4
t1d59283c = XXXX-XXXX-…, 13 груп по 4

# Join with the recovery key
t20a260d4 = Приєднатися за ключем відновлення

# The passphrase set on the other device
t71d27652 = Парольна фраза, задана на іншому пристрої

# Join with the passphrase
t97bef16c = Приєднатися за парольною фразою

# To start over instead
tbeb79b84 = Щоб почати заново

# shellwing did not start.
td364ab30 = shellwing не запустився.

# shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. On Windows, Linux and Android, use Google Drive.
t0b506582 = Власне сховище shellwing у вашому iCloud: ваші Mac, iPhone та iPad з тим самим Apple ID синхронізуються там. shellwing не бачить нічого іншого у вашому iCloud, а те, що він там зберігає, зашифровано. У Windows, Linux та Android використовуйте Google Drive.

# A hidden folder of shellwing's own in your Google account's Drive: every device signs in with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t6ffb5a15 = Прихована тека лише для shellwing на Диску вашого облікового запису Google: кожен пристрій входить із тим самим обліковим записом. shellwing більше нічого не бачить на вашому Диску, а те, що він там зберігає, зашифровано.

# A folder another device syncs in too, such as shellwing's in iCloud Drive.
t679b365b = Папка, яку синхронізує й інший пристрій, наприклад папка shellwing в iCloud Drive.

# A private repository on GitHub, GitLab, Gitea or your own server, by its https:// address, with a token that may push there (on GitHub, a fine-grained token with Contents: read and write). Each change is a commit. The token is kept in this phone's vault.
t9526bd07 = Приватний репозиторій на GitHub, GitLab, Gitea або вашому власному сервері за адресою https:// з токеном, який має право на push туди (на GitHub — fine-grained токен із дозволом Contents: read and write). Кожна зміна — це коміт. Токен зберігається в сховищі цього телефону.

# The password is kept in this phone's vault, never in the place.
t76c422df = Пароль зберігається в сховищі цього телефону, а не в місці синхронізації.

# Column {n}
tb3578e13 = Стовпець { $n }

# Row {n}
tf0d5ffc7 = Рядок { $n }

# Load an environment
tfd1fc961 = Завантажити середовище

# Keep it there
t3cd7dd37 = Залишити там

# Take it away now
te025e6eb = Прибрати зараз

# {name}, placed until the session ends
t7fad2b94 = { $name }, розміщено до завершення сеансу

# Unload {name}
t4f418d0b = Вивантажити { $name }

# {path} stays when the session ends.
t3ef97d99 = { $path } залишиться після завершення сеансу.

# {path} taken away.
tb65f4b23 = { $path } прибрано.

# Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this device: allow it only if you trust them.
t5e57676a = Підключено без того, що запитують ці хости з колекції організації. Це задають ті, хто може редагувати колекцію, і це діє на цьому пристрої: дозволяйте, лише якщо довіряєте їм.

# Save {offer} in the vault? It is tried first next time.
t3fd5ca20 = Зберегти { $offer } у сховищі? Наступного разу спершу буде спробувано його.

# Files (SFTP)…
tf423ea3c = Файли (SFTP)…

# Load an environment…
t8b267127 = Завантажити середовище…

# Notes…
te20662aa = Нотатки…

# Place a config file…
tdc9941e5 = Розмістити файл конфігурації…

# Install a key on this host…
te5f3e2ad = Встановити ключ на цей хост…

# Left
t92773890 = Ліворуч

# Up
t42f35940 = Угору

# Down
ta4995035 = Униз

# Right
t1e9e9f85 = Праворуч

# Show the keyboard
t6884a1b4 = Показати клавіатуру

# Keys in the vault
t9c92000f = Ключі у сховищі

# Make an Ed25519 key and install it
t1913ae2f = Створити ключ Ed25519 і встановити його

# A new key
t93b96abd = Новий ключ

# Kept in the vault, encrypted; only its public line goes to {host}.
teb44b03c = Зберігається у сховищі в зашифрованому вигляді; на { $host } надсилається лише рядок відкритого ключа.

# Install a key
td8f1fd20 = Встановити ключ

# {name} is on {host}: it signs in from now on.
tcc1f38f4 = { $name } встановлено на { $host }: відтепер вхід виконується з ним.

# {name} was on {host} already.
t1b42e91e = { $name } уже був на { $host }.

# Its passphrase opens it, or its recovery key (13 groups of four).
td54cf94c = Його відкриває парольна фраза або ключ відновлення (13 груп по чотири).

# No keys yet. Make one, then install it on a host from a session's menu: it signs in from then on, without a password.
td823bccd = Ключів поки немає. Створіть ключ, потім встановіть його на хост із меню сеансу: відтоді вхід виконуватиметься з ним, без пароля.

# Share
t4f856dd8 = Поділитися

# Hosts that sign in with it need another way in.
te6d5f68b = Хостам, на які ви входите з ним, знадобиться інший спосіб входу.

# Make a key
ta2572fcb = Створити ключ

# A new Ed25519 key
t97812638 = Новий ключ Ed25519

# Kept in the vault, encrypted, with your other secrets.
t698b5927 = Зберігається у сховищі в зашифрованому вигляді разом з іншими вашими секретами.

# Nothing saved yet. When a password typed in a session works, shellwing offers to keep it.
t8e21fd8c = Поки нічого не збережено. Коли пароль, введений у сеансі, спрацює, shellwing запропонує його зберегти.

# A key's passphrase
tdf0a144f = Парольна фраза ключа

# Forget {name}?
t5b101fa2 = Забути { $name }?

# It is asked for again next time.
t736fd9ad = Наступного разу його буде запитано знову.

# Write it down and keep it apart from this phone. It opens the vault where nothing else can.
t91c53986 = Запишіть його й зберігайте окремо від цього телефону. Він відкриває сховище, коли ніщо інше не може.

# Show the vault's recovery key
t45dffa07 = Показати ключ відновлення сховища

# Not confirmed: the key stays hidden.
t899a4de3 = Не підтверджено: ключ залишається прихованим.

# shellwing was not allowed its folder in Google Drive: sign in again and leave its box ticked
t795937df = shellwing не отримав дозволу на свою теку в Google Диску: увійдіть знову й залиште її прапорець позначеним

# Google did not give a token: {e}
t3897e44e = Google не видав токен: { $e }

# Google wants you to sign in again: Settings › Sync
tdc03152b = Google просить увійти знову: Налаштування › Синхронізація

# {n} session open | {n} sessions open
t113905d0 =
    { $n ->
        [one] Відкрито { $n } сеанс
        [few] Відкрито { $n } сеанси
        [many] Відкрито { $n } сеансів
       *[other] Відкрито { $n } сеансу
    }

# Close all
td20a2320 = Закрити всі

# Your fingerprint, face or screen lock unlocks it.
t218f9703 = Його розблоковує відбиток пальця, обличчя або блокування екрана.

# Keep sessions connected
t0bc12e52 = Не розривати сеанси

# While a session is open, a notification shows it and Android keeps it connected.
t1bfce276 = Поки сеанс відкритий, його показує сповіщення, і Android зберігає підключення.

# Battery use
taa2fc90d = Використання батареї

# Unrestricted: Android leaves the sessions alone.
tbc0972ef = Без обмежень: Android не чіпає сеанси.

# Optimized: Android may close the sessions in the background. Tap to allow unrestricted use.
tfabc103e = Оптимізовано: Android може закривати сеанси у фоні. Торкніться, щоб дозволити використання без обмежень.

# Choose the place your other devices sync with. Another place starts a vault of its own there, which they do not see.
te5bb2bfe = Виберіть місце, з яким синхронізуються ваші інші пристрої. В іншому місці буде створено окреме сховище, якого вони не бачитимуть.

# A folder another app keeps in step with your other devices, such as Syncthing or Nextcloud: shellwing keeps its files in a shellwing folder in it, encrypted.
tc61cfef5 = Папка, яку інший застосунок синхронізує з іншими вашими пристроями, як-от Syncthing чи Nextcloud: shellwing зберігає в ній свої файли в папці shellwing, у зашифрованому вигляді.

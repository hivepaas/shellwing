# shellwing in zh. Each message is found by its English, the
# comment above it; scripts/i18n.py keeps this file in step with the code.

# shellwing saves the files you download from your hosts in this folder.
te769830e = shellwing 会把你从主机下载的文件存到这个文件夹。

# Allow
t546d19d2 = 允许

# unknown client
t2b53b71c = 未知客户端

# over stdio
t33a24392 = 通过 stdio

# over HTTP
tca59252d = 通过 HTTP

# {n} call refused: no token, or one not known | {n} calls refused: no token, or one not known
t5601443e = 已拒绝 { $n } 次调用：没有令牌，或令牌未知

# token not known
tea390748 = 令牌未知

# waiting for you
t49268f5c = 等你确认

# running
t147eb74c = 正在运行

# exit 0
tf83c441d = 退出码 0

# exit {code}
te0c7c2fc = 退出码 { $code }

# ended by a signal
t450a0cd5 = 被信号终止

# did not run
tf05d1c4a = 未运行

# stopped
t6ee2f34e = 已停止

# may still run on its host
t7962a4e6 = 可能仍在主机上运行

# refused by you
t2fd484b3 = 你已拒绝

# All
t75afe364 = 全部

# Waiting for you
te8233afc = 等你确认

# Running
t452925ec = 正在运行

# Failed
t5579c3d4 = 失败

# No AI client has run a command yet.
td29d28d8 = 还没有 AI 客户端运行过命令。

# Nothing here.
ta7006e9a = 这里什么都没有。

# Stop all AI
tddf9c9cc = 停止所有 AI

# {size} of {most} MB kept on this computer
te9de4c17 = 本机已保留 { $size } / { $most } MB

# Show in folder
t63890d31 = 在文件夹中显示

# Clear…
t725be072 = 清除…

# Clear activity
t80bab37b = 清除活动

# Cancel
t35afca3b = 取消

# Clear AI activity?
t1d96272a = 清除 AI 活动？

# The commands AI ran and what they printed go, from this computer too. Those running or waiting for you stay.
t812504dc = AI 运行过的命令及其输出将被删除，包括本机上的记录。正在运行或等待你处理的命令会保留。

# {place} · from {from} to {to}
tc55cf2fb = { $place } · 从 { $from } 到 { $to }

# A client called shellwing with no token, or with one shellwing does not know: most often a client removed in Settings › AI whose config still has its old token, or a session started before its client was added again. Copy the client's config into it again and start it again, or take shellwing out of its config. Refused calls are kept here once a minute at most.
ta15d479a = 有客户端在没有令牌、或使用 shellwing 不认识的令牌的情况下调用了 shellwing：通常是在 设置 › AI 中移除的客户端，其配置里仍留着旧令牌；或是在客户端重新添加之前就已开始的会话。请把该客户端的配置重新复制进去并重启它，或从其配置中移除 shellwing。被拒绝的调用最多每分钟在此记录一次。

# {client} · {host} · started {when} · {job}
tafbed557 = { $client } · { $host } · 开始于 { $when } · { $job }

# The snippet {name}
t6e8860fa = 代码片段 { $name }

# {client} wants to reach {host}, and {shows} shows a host key not in known_hosts. Trust it only if it is that host's key, as its owner gave it to you: it is kept in known_hosts, and what waits for it goes on.
t8595135e = { $client } 想连接 { $host }，而 { $shows } 出示了一个不在 known_hosts 中的主机密钥。只有确认这是该主机的密钥（以其管理者提供的为准）时才信任它：它会保存到 known_hosts，等待它的操作随即继续。

# {client} wants to read your pane on {host}: the text programs printed, and what you typed at the prompt. Allowed, it may read it for {n} minutes; it types nothing.
taeedb0b4 = { $client } 想读取你在 { $host } 上的窗格：程序输出的文字，以及你在提示符处输入的内容。允许后，它可读取 { $n } 分钟；它不会输入任何东西。

# {client} wants to run this on {host} with sudo's password. It waits for you every time: type the password, which {client} never sees.
tb61899bb = { $client } 想用 sudo 密码在 { $host } 上运行这个。每次都会等你确认：请输入密码，{ $client } 永远看不到。

# {client} suggests this snippet for {host}. It waits for you: where risky ones wait, every snippet suggested does. Added, it is typed without Enter, for you to read before it runs.
tccc5ba87 = { $client } 为 { $host } 建议这个代码片段。它在等你确认：在“危险命令需确认”模式下，每个建议都需确认。添加后输入时不按 Enter，让你在运行前先阅读。

# {client} wants to add this to the notes about {host}. It waits for you: where risky ones wait, every addition to a note does.
tf83dfd33 = { $client } 想把这段内容添加到关于 { $host } 的笔记。它在等你确认：在“危险命令需确认”模式下，每次添加到笔记都需确认。

# {client} wants to run this snippet on {host}, with the environments {envs}. It waits for you every time: their values go in, though {client} never sees them, and what it prints goes back.
tc50e2e47 = { $client } 想在 { $host } 上以环境 { $envs } 运行这个代码片段。每次都会等你确认：其值会传入，但 { $client } 永远看不到；而它输出的内容会传回。

# {client} wants to run this snippet on {host}. It waits for you every time: it is typed without Enter, to be read first.
t67420739 = { $client } 想在 { $host } 上运行这个代码片段。每次都会等你确认：它输入时不按 Enter，需先阅读。

# {client} wants to copy this between this computer and {host}. It waits for you: where risky ones wait, every copy does.
tadb87f1e = { $client } 想在这台电脑与 { $host } 之间复制这个。它在等你确认：在“危险命令需确认”模式下，每次复制都需确认。

# {client} wants to write this on {host}. It waits for you: where risky ones wait, every write does.
t2b63bd77 = { $client } 想在 { $host } 上写入此内容。它在等你确认：在“危险命令需确认”模式下，每次写入都需确认。

# {client} wants to run this on {host}. It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t4a3d83a5 = { $client } 想在 { $host } 上运行此命令。它在等你确认：shellwing 无法判断它运行的是什么，因为其程序来自变量、另一条命令或管道。

# {client} wants to run this on {host}. It waits for you: its grant asks for every command.
t2a306810 = { $client } 想在 { $host } 上运行此命令。它在等你确认：其授权要求每条命令都需确认。

# {client} wants to run this on {host}. It waits for you: it has {words}, from the risky list.
t85e6d49e = { $client } 想在 { $host } 上运行此命令。它在等你确认：其中含有危险列表里的 { $words }。

# Trust and go on
tc457169b = 信任并继续

# Refuse it
tbea0b112 = 拒绝

# Add it
t6cac0f01 = 添加

# Remember it for {n} minute | Remember it for {n} minutes
t4f9d0788 =
    { $n ->
       *[other] 记住 { $n } 分钟
    }

# Run it
t72430853 = 运行

# Use the saved password
ta3f63985 = 使用已保存的密码

# Allow for 15 minutes
t6bdfbaf4 = 允许 15 分钟

# Run it, and this command again this session
t2efebee7 = 运行，并在本会话中再遇到此命令时也运行

# Stop
t4b7f7705 = 停止

# Copy output
t64749f61 = 复制输出

# connected over stdio and HTTP
t97b6d512 = 已通过 stdio 和 HTTP 连接

# connected over HTTP
td155a9e6 = 已通过 HTTP 连接

# connected over stdio
tbe5f3c4f = 已通过 stdio 连接

# Not connected yet: Claude Code reads its MCP servers when a session starts. Start a new session, or run /mcp in an open one and reconnect shellwing.
tafc1b3da = 尚未连接：Claude Code 在会话开始时读取其 MCP 服务器。请开始新会话，或在已打开的会话中运行 /mcp 并重新连接 shellwing。

# Not connected yet: a client reads its MCP servers when it starts. Start it again once this config is in.
t46c09cc3 = 尚未连接：客户端在启动时读取其 MCP 服务器。放入此配置后，请重新启动它。

# Not connected yet: {client} reads its MCP servers when it starts. Start it again once this config is in.
t2551707a = 尚未连接：{ $client } 在启动时读取其 MCP 服务器。放入此配置后，请重新启动它。

# Add this to {file}:
t314ece69 = 将以下内容添加到 { $file }：

# Add this to {file}, then press refresh in Customize › MCPs:
tca9c40e7 = 将此添加到 { $file }，然后在 Customize › MCPs 中点击刷新：

# Run this once in a terminal:
t2a18fdaf = 在终端中运行一次以下命令：

# In Claude Desktop, Settings › Developer › Edit Config, add this to claude_desktop_config.json:
td57f67eb = 在 Claude Desktop 的 Settings › Developer › Edit Config 中，将以下内容添加到 claude_desktop_config.json：

# In Cline, MCP Servers › Configure, add this to cline_mcp_settings.json:
t0ff991db = 在 Cline 的 MCP Servers › Configure 中，将以下内容添加到 cline_mcp_settings.json：

# A client that starts its MCP server itself, over stdio:
td4ff0be4 = 自行启动 MCP 服务器的客户端，通过 stdio：

# A client that takes an MCP server's address, over Streamable HTTP:
t5f0eb008 = 接受 MCP 服务器地址的客户端，通过 Streamable HTTP：

# Port {port} is used by another shellwing (its config: {config}): AI clients cannot reach this one over HTTP.
tb0328ba4 = 端口 { $port } 已被另一个 shellwing 占用（其配置：{ $config }）：AI 客户端无法通过 HTTP 访问这个 shellwing。

# Port {port} is used by another program: AI clients cannot reach shellwing over HTTP.
t82d31e03 = 端口 { $port } 已被其他程序占用：AI 客户端无法通过 HTTP 访问 shellwing。

# AI clients cannot reach shellwing over HTTP, on port {port}: {why}
t559ddcef = AI 客户端无法通过 HTTP 在端口 { $port } 访问 shellwing：{ $why }

# Run freely
t77cb7aab = 直接运行

# Commands run at once. Each is kept in AI activity, as it runs.
t1bfe0ae2 = 命令会立即运行。每条命令在运行时就会记录在 AI 活动中。

# Ask for risky ones
td43721d0 = 危险命令需确认

# A command with words from the list below waits for you; the rest run.
t846e6005 = 含有下方列表中词语的命令会等你确认；其余直接运行。

# Ask every time
t26ab736e = 每次都确认

# Each command waits until you allow it, or allow it for the session.
tdcef213b = 每条命令都会等到你允许它，或在本会话中允许它。

# Find a host
t5f515591 = 查找主机

# A command with these words waits
t1678b953 = 含有这些词语的命令会等待

# Try a command: sudo rm -f -r /srv/old
teae21d5e = 试一条命令：sudo rm -f -r /srv/old

# Local folders
t285839dd = 本地文件夹

# none: it copies no file to or from this computer
tffc89e05 = 无：不在这台电脑上复制任何文件

# Add folder…
t85f0d8d4 = 添加文件夹…

# Let the AI client use this folder
tf5add2cf = 允许 AI 客户端使用此文件夹

# AI clients
ta302119f = AI 客户端

# Agents that reach your hosts through shellwing, over MCP. They never see a key, a password or a passphrase: shellwing signs in for them.
t6c56bef3 = 通过 shellwing、经由 MCP 访问你的主机的智能体。它们永远看不到密钥、密码或密码短语：由 shellwing 代为登录。

# Add client
td53111fb = 添加客户端

# Which client?
t278d359e = 哪个客户端？

# No client yet: Add client lets one in.
t6815a21c = 还没有客户端：用“添加客户端”接入一个。

# token …{end}
t4a145d1b = 令牌 …{ $end }

# its config changed: copy it again
t7717ce5b = 其配置已变更：请重新复制

# paused
t0a1997cb = 已暂停

# last seen {when}
ta3577b28 = 上次连接 · { $when }

# not connected
tb83f675d = 未连接

# Resume
t454d1d8a = 恢复

# Pause
t44f9bf2d = 暂停

# Config
t6a12e0e7 = 配置

# Remove
t21a5901d = 移除

# Pause stops a client for now, and keeps its token and the hosts given it. Remove takes its token back.
t00a3399a = 暂停会让客户端暂时停用，并保留其令牌和已授权的主机。移除则会收回其令牌。

# (the token shown when it was added)
t9375386f = （添加时显示的令牌）

# Connection
t09ea4ff9 = 连接

# Started by the client (stdio)
t382762d3 = 由客户端启动（stdio）

# Over HTTP, shellwing has to be open when the client starts: if it is not, the client has no shellwing tools until it reconnects. Started by the client (stdio), it always has them, and is told to open shellwing.
t18e68d3c = 使用 HTTP 时，客户端启动时 shellwing 必须已打开：否则在重新连接之前，客户端没有 shellwing 的工具。由客户端启动（stdio）则始终可用，并会提示打开 shellwing。

# The HTTP endpoint is off: no client reaches it until it is on.
t4fd418c8 = HTTP 端点已关闭：开启之前，任何客户端都无法访问它。

# Turn it on
t931c2d84 = 开启

# Copy
t658f3664 = 复制

# The token shows this once: shellwing keeps only its hash. Remove takes it back.
t6ebf1609 = 令牌仅显示这一次：shellwing 只保存其哈希值。“移除”即可收回。

# The token is not kept, only its hash: to see one again, remove the client and add it again.
tf69e6847 = 令牌不会被保存，只保存其哈希值：要再次查看，请移除该客户端后重新添加。

# Listening at {url}
td11f0ae6 = 正在监听 { $url }

# Off: AI clients reach shellwing over stdio only.
ta723113b = 关闭：AI 客户端只能通过 stdio 访问 shellwing。

# Starting…
t73727cef = 正在启动…

# HTTP endpoint
t47bbeda2 = HTTP 端点

# For a client that takes a URL, or that runs where shellwing cannot be started (WSL, a container): MCP over HTTP, at this computer's 127.0.0.1. Each client still needs its token.
tedf80962 = 适用于接受 URL 的客户端，或运行在无法启动 shellwing 之处（WSL、容器）的客户端：通过 HTTP 的 MCP，位于此计算机的 127.0.0.1。每个客户端仍需要自己的令牌。

# Off
t0dc6b4aa = 关闭

# On
t60e47df0 = 开启

# Try again
t213e90fa = 再试一次

# Use another port
t2f3ad9d6 = 使用其他端口

# Port
te2c53cc6 = 端口

# Use it
t1e77da81 = 使用

# A port from 1024 to 65535.
tfd235465 = 1024 到 65535 之间的端口。

# On a computer shared with others, use stdio: any program here can reach a port, while only you can open stdio's socket.
t0658f1b7 = 在与他人共用的计算机上，请使用 stdio：这里的任何程序都能访问端口，而 stdio 的套接字只有你能打开。

# Port {port} is in use: it was not kept.
ta354086e = 端口 { $port } 已被占用：未保留。

# {given} of {most} hosts on Free
t6f4267ba = Free：已授权 { $given }/{ $most } 台主机

# Hosts given
t1ef9da69 = 已授权的主机

# A client reaches only these. Its commands run in the background, on a connection of their own, and each is kept in AI activity.
t396f69c1 = 客户端只能访问这些主机。其命令在后台通过独立的连接运行，每条都会记录在 AI 活动中。

# AI activity
t07e2f764 = AI 活动

# Take every one back
tb3911aec = 全部收回

# Give hosts…
t30b956e9 = 授权主机…

# No host is given to an AI client.
t654696aa = 尚未向 AI 客户端授权任何主机。

# {n} host | {n} hosts
t2489674e = { $n } 台主机

# {n} paused | {n} paused
t7fb84985 =
    { $n ->
       *[other] { $n } 台已暂停
    }

# Client paused
te9192f58 = 客户端已暂停

# Take all back
t4a2d0a34 = 全部收回

# in the background
t04874b67 = 在后台

# through a tab
t6bca7a6e = 通过标签页

# reads files
te3f10929 = 读取文件

# writes files
t0a7257de = 写入文件

# reads notes
tf5190423 = 读取笔记

# adds to notes
tc82ac79b = 添加到笔记

# uses snippets
ta3eb0945 = 使用代码片段

# while shellwing stays open
t938960ff = shellwing 保持打开期间

# until taken back
tba10b16b = 直到收回

# ended
t1a30bf3b = 已结束

# for {n} min more
t955674cd = 还剩 { $n } 分钟

# Paused
tde281feb = 已暂停

# Take back
t0650c681 = 收回

# Clear group
tc2447199 = 取消选择该组

# Select all
t6af21072 = 全选

# given already
t0912be5e = 已授权

# No host chosen yet.
t99637c8e = 尚未选择主机。

# {n} host chosen | {n} hosts chosen
tf9b0b9a0 =
    { $n ->
       *[other] 已选 { $n } 台主机
    }

# Clear
t04a57fc2 = 清除

# Keep the time left: {n} min
t3825b051 = 保留剩余时间：{ $n } 分钟

# Until I take it back
taacfb8db = 直到我收回

# While shellwing stays open
tdb1d179f = shellwing 保持打开期间

# 1 hour
t0c43fb4a = 1 小时

# 8 hours
t63affd14 = 8 小时

# Save
t4d2d5d68 = 保存

# Give access
te96c4c6e = 授予访问权限

# Give access to {n} host | Give access to {n} hosts
t58ec7fe6 =
    { $n ->
       *[other] 授权 { $n } 台主机
    }

# Hosts
tcf9aefb4 = 主机

# To
t41f59644 = 授权给

# For
t0f7e1b30 = 期限

# How
t644e442d = 方式

# In the background
t206da987 = 在后台

# On a connection of its own, with no tab. Each command and its output are in AI activity.
t4353fb5e = 使用独立的连接，不占用标签页。每条命令及其输出都会记录在 AI 活动中。

# Through a tab
tfe61838e = 通过标签页

# Typed into a tab to the host, in its shell, where you see it; a tab opens if none is. A password the host asks for there is yours to type.
ta797f7de = 输入到连接该主机的标签页的 shell 中，你能看到；如果没有这样的标签页，会打开一个。主机在那里要求的密码需由你自己输入。

# It may
t5c846351 = 允许

# Run commands
t65b79874 = 运行命令

# and see what they print
tef4e221a = 并查看其输出

# Read files
te1736866 = 读取文件

# list folders and read files, over SFTP
tf3b3e2e7 = 通过 SFTP 列出文件夹并读取文件

# Write files
tc9796e43 = 写入文件

# over SFTP; where risky ones wait, every write waits for you
t2d9c8c34 = 通过 SFTP；在“危险命令需确认”模式下，每次写入都会等你确认

# Read notes
t199095f4 = 读取笔记

# the notes about the host, but never a sensitive one
t422cccaf = 关于此主机的笔记，但绝不包括敏感笔记

# Add to notes
tb80fd9c4 = 添加到笔记

# a new note about the host, or more at the end of one; never changes what is there
tb972781e = 关于此主机的新笔记，或在笔记末尾追加内容；绝不更改已有内容

# Use snippets
t7dbb24e6 = 使用代码片段

# list the snippets offered for the host, and run one where it may run commands
t7b7c08af = 列出为此主机提供的代码片段，并在可运行命令时运行其中之一

# Commands
t971550f3 = 命令

# Given to {client} already: {hosts}. Giving them again replaces what they had; to change one alone, click it under Hosts given.
tbe5d1d91 = 已授权给 { $client }：{ $hosts }。再次授权将替换原有设置；如只想修改其中一台，请在“已授权的主机”中点击它。

# It never sees a key, a password or a passphrase: a host that would ask for one is refused, and one whose key is not known yet waits for you to trust it. A host's output can carry words meant to steer an agent: give hosts to one you trust with them.
t37801a34 = 它永远看不到密钥、密码或密码短语：需要其中任何一项的主机会被拒绝，尚不知道其密钥的主机则会等你信任它。主机的输出可能含有试图操纵智能体的文字：只把主机授权给你在这方面信任的智能体。

# {given} of {most} hosts on Free: take one back, or get Plus to give AI as many as you like.
td4cda0c4 = Free：已授权 { $given }/{ $most } 台主机。收回一台，或购买 Plus，即可向 AI 授权任意数量的主机。

# Subscribe
t006ab0a3 = 订阅

# Buy Plus
tafc5ca81 = 购买 Plus

# When AI runs a command
tc94fc353 = AI 运行命令时

# For hosts given from now on; each can be set apart in the table above. Every command is kept in AI activity, whichever this is.
t608375b2 = 适用于今后授权的主机；每台主机都可在上方表格中单独设置。无论选哪种，每条命令都会记录在 AI 活动中。

# Risky: a command with any of these, a line each, waits for you
te371b0dd = 危险：含有其中任何一项的命令会等你确认（每行一项）

# The usual list
tcc58d242 = 默认列表

# Lines of the usual list this one does not have: a click puts one in where the cursor is in the list, or at its end.
t99899f7d = 默认列表中有而此列表没有的行：点击一行即可将其插入列表中光标所在处，或列表末尾。

# Add them
t2ad0d606 = 添加

# It runs at once where risky ones wait: no line of the list is in it.
t3bec247c = 在危险命令需要等待的地方，它会立即运行：其中没有列表里的任何一行。

# It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t8810b528 = 它在等你确认：shellwing 无法判断它运行的是什么，因为其程序来自变量、另一条命令或管道。

# It waits for you: it has {words}, from the risky list.
tf2b709df = 它在等你确认：其中含有危险列表里的 { $words }。

# Kept on this computer, as plain text, in parts of {part} MB: what each command printed, its first 64 KB. When they are more than this, the oldest part goes. AI activity shows the last 1000, and clears them all.
tc60b799b = 以明文保存在本机，每 { $part } MB 一个文件：每条命令输出的前 64 KB。超过此值时，最旧的文件会被删除。AI 活动显示最近 1000 条，并可全部清除。

# At least {least} MB: {mb} MB is kept until then.
t4a3240e4 = 至少 { $least } MB：在此之前仍为 { $mb } MB。

# sudo's password
t056c2757 = sudo 密码

# An agent's command that needs sudo's password waits for you to type it, every time; it never sees it. Allowed, it may be kept for that agent on that host this long, at most {most} minutes; 0: never kept.
t1f477160 = 需要 sudo 密码的代理命令每次都会等你输入密码；代理永远看不到。允许后，可为该代理在该主机上记住这段时间，最多 { $most } 分钟；0 表示从不记住。

# minutes
tadbcc5ee = 分钟

# unlock its windows
t7c69953e = 解锁其窗口

# Confirm it is you to unlock shellwing.
t31ace1f1 = 请确认是你本人，以解锁 shellwing。

# Checking…
t87f62cb7 = 正在检查…

# Not confirmed: shellwing stays locked.
t1db04c44 = 未确认：shellwing 仍处于锁定状态。

# That is not the password.
t06b4bdb7 = 密码不正确。

# Cannot confirm it is you: {e}
t0a90c137 = 无法确认是你本人：{ $e }

# Windows Hello or your Windows password unlocks it.
tfe68d2e0 = 可使用 Windows Hello 或你的 Windows 密码解锁。

# Touch ID or your Mac's password unlocks it.
tdd855245 = 可使用 Touch ID 或你的 Mac 密码解锁。

# Your login password unlocks it.
t8eeb5228 = 可使用你的登录密码解锁。

# Unlock
t9c799975 = 解锁

# Quit shellwing
t8857c967 = 退出 shellwing

# shellwing is locked
t665c7b6c = shellwing 已锁定

# Your login password
t2348e42c = 你的登录密码

# shellwing is locked: unlock it in its main window.
tf4ae07e3 = shellwing 已锁定：请在其主窗口中解锁。

# {what} is not in the App Store's shellwing.
t26a3e825 = App Store 版的 shellwing 没有{ $what }。

# The local terminal
t3c0a6ff9 = 本地终端

# Daylight
t29cc3b47 = 日光

# Paper
tfea8bfd9 = 纸张

# Soft gray
t6d3b9d7c = 柔灰

# High contrast
tdc2a9fd1 = 高对比度

# Mist
td071b28c = 薄雾

# Sage
t5152348d = 鼠尾草

# Lavender
t40f6ad0e = 薰衣草

# Sand
t3e40cd83 = 沙色

# Dusk
t44655688 = 黄昏

# Neutral
te9330778 = 中性

# Graphite
tcc5f9dad = 石墨

# Midnight
tfc321421 = 午夜

# Slate
t9637e38e = 板岩

# Dim
t35691dd9 = 柔暗

# Deep sea
t372a2e54 = 深海

# Espresso
t77f4d515 = 浓缩咖啡

# Forest
t953ca480 = 森林

# Plum
t1d8d478b = 梅子

# An edit of {remote} was not written back to the server; the file is kept as {path}.
t62769e5b = 对 { $remote } 的修改未回写到服务器；文件保留为 { $path }。

# {n} edited file was not written back to the server; it is kept in Downloads: {files}. | {n} edited files were not written back to the server; they are kept in Downloads: {files}.
td8a345bd = { $n } 个已编辑的文件未回写到服务器，已保留在 Downloads 中：{ $files }。

# no editor command
tbf2a5d3a = 未设置编辑器命令

# no text editor found
t6256b3da = 未找到文本编辑器

# Name
t0fe07306 = 名称

# The connection ended.
tc85117e2 = 连接已断开。

# The connection ended while writing back.
t424caf2a = 回写时连接断开。

# Not connected.
tc9ec8929 = 未连接。

# Cannot make a folder to edit in: {err}
t4d82727e = 无法创建用于编辑的文件夹：{ $err }

# the text editor
t91cdab0c = 文本编辑器

# Cannot start {who}: {e}
tc39185d1 = 无法启动 { $who }：{ $e }

# Not connected: written back once it is.
t8345869d = 未连接：连接后将回写。

# Not written back: {e}
t6b172035 = 未回写：{ $e }

# Cannot move it to Downloads: {e}
t33407575 = 无法移动到 Downloads：{ $e }

# not written back to the server: discard your changes?
t1adcdad0 = 尚未回写到服务器：要放弃修改吗？

# opening…
t185c4e41 = 正在打开…

# in the editor; each save is written back
tcf8122af = 已在编辑器中打开；每次保存都会回写

# written back at {t}
t4a0a44e2 = 已于 { $t } 回写

# writing back…
ta2088cca = 正在回写…

# changed on the server since you opened it
tf8056821 = 打开后服务器上的文件已更改

# not on the server; moved to Downloads as {name}
tbc889b90 = 服务器上已不存在；已作为 { $name } 移至 Downloads

# Open
t538b10e9 = 打开

# Discard
t1e706c21 = 放弃

# Keep in Downloads
t3052af2e = 保留在 Downloads

# Show
t29742e5c = 显示

# Overwrite
t78ff0e92 = 覆盖

# Retry
t8036af59 = 重试

# Upload
t826f7f7c = 上传

# Not deleted: {err}
t74196840 = 未删除：{ $err }

# Edit in text editor
td8d39fb8 = 在文本编辑器中编辑

# Edit in {editor}
te44cd57b = 在 { $editor } 中编辑

# Open with default app
t5ef80ec5 = 用默认应用打开

# Download
t6964bb19 = 下载

# Download As…
t955e4fd1 = 下载为…

# New folder…
t4f4860f1 = 新建文件夹…

# Upload…
tb19d9b38 = 上传…

# Refresh
t0815aad4 = 刷新

# Copy path
tf165cb2b = 复制路径

# Rename…
t8628af0d = 重命名…

# Delete…
t2fed07aa = 删除…

# link
t0ddb0669 = 链接

# {percent}% · {rate}/s
td8a3a0d4 = { $percent }% · { $rate }/s

# starting…
t1a0ebe8f = 正在开始…

# already there
te2f6c72d = 已存在

# Merge
t8b725bc7 = 合并

# Replace
te4d54f63 = 替换

# Skip
tc197c7e2 = 跳过

# done · {size}
t38ca2d3b = 完成 · { $size }

# Files
te71d1b30 = 文件

# Home
t52f50eae = 主目录

# New folder
t1926d127 = 新建文件夹

# Rename {old}
t2a3708da = 重命名 { $old }

# Enter to save · Esc to cancel
t9abaa44e = Enter 保存 · Esc 取消

# Delete the folder {name} and everything in it?
t219d4be7 = 删除文件夹 { $name } 及其中的所有内容？

# Delete {name}?
t4397aaa4 = 删除 { $name }？

# Delete
t5797ea6a = 删除

# Opening SFTP…
t6c4d75a4 = 正在打开 SFTP…

# Loading…
tc4e2f181 = 正在加载…

# Empty folder.
t56515154 = 空文件夹。

# Right-click a file or folder for its actions; drop files here to upload them.
t1377d961 = 右键单击文件或文件夹可查看操作；将文件拖放到此处即可上传。

# Production
t89cb4f3a = 生产环境

# A name is needed.
tad1c356c = 需要填写名称。

# Another group has this name.
tc0f2f206 = 已有其他分组使用此名称。

# There is no config directory to save in.
t24dff34a = 没有可保存的配置目录。

# This group cannot be found in hosts.toml.
tbc9872ca = 在 hosts.toml 中找不到此分组。

# New group
tb7b3f75a = 新建分组

# Group in hosts.toml
tfc009326 = hosts.toml 中的分组

# Not saved yet
t8662a2eb = 尚未保存

# Same as the app
tf3e994b9 = 与应用相同

# Theme for its hosts
t9d045818 = 其主机的主题

# None
t304ff7fb = 无

# Certificates from
te7ecc3f7 = 证书来自

# No hosts yet. Choose this group in a host's editor.
t73e08796 = 还没有主机。请在主机编辑器中选择此分组。

# Choose the group in a host's editor to put the host in it.
t880fbefc = 在主机编辑器中选择该分组，即可将主机加入其中。

# {n} host: {names} | {n} hosts: {names}
t79084a5c = { $n } 台主机：{ $names }

# Group
t0574902c = 分组

# Color
te5b43cf8 = 颜色

# A host's own theme wins over its group's.
tad991bdd = 主机自身的主题优先于其分组的主题。

# Its hosts sign in with a certificate from this organization on your shellwing server, good for a few hours. Its admins choose the accounts you may log in as.
t441237fe = 其主机使用你的 shellwing 服务器上此组织的证书登录，证书有效期为几个小时。可以登录的账户由组织的管理员决定。

# Delete {title}?
ta14ea5b3 = 删除 { $title }？

# Delete {title}? Its {n} host stay. | Delete {title}? Its {n} hosts stay.
t7eb2e426 = 删除 { $title }？其中的 { $n } 台主机将保留。

# Automatic
t616a6784 = 自动

# Key file
t6ed7c612 = 密钥文件

# Password
t2cc30838 = 密码

# Agent only
t80e1a754 = 仅代理

# optional
t49c5d8f9 = 可选

# 10.0.0.5 or host.example.com
t685963cf = 10.0.0.5 或 host.example.com

# your login name
t62d0236a = 你的登录名

# a host here, an ssh alias, or user@host
tdcf5544b = 此处的主机、ssh 别名或 user@host

# Staging
tcb81d7c6 = 预发布环境

# Search icons
t024abc2b = 搜索图标

# Another host has this name.
te27e50cd = 已有其他主机使用此名称。

# No spaces.
t02933ecd = 不能包含空格。

# Another host uses this.
t946bf8e8 = 已被其他主机使用。

# An address is needed.
t140a0aeb = 需要填写地址。

# 1 to 65535.
t1bbc0d91 = 1 到 65535。

# Choose a key.
t6e8ece2a = 请选择密钥。

# Seconds, 0 to 3600 (0: none).
tc0567af7 = 秒数，0 到 3600（0：不启用）。

# A host cannot jump through itself.
t272071b9 = 主机不能通过自身跳转。

# Jump hosts or a command: one of them, not both.
t1a129586 = 跳板或命令只能选其一，不能同时使用。

# new key
t2aaac45a = 新密钥

# the vault is not open
t97a4b927 = 保险库未打开

# No key made: {e}
t4e14e42b = 未生成密钥：{ $e }

# A full path, such as /root/.ssh/id_ed25519.
ta80b048d = 完整路径，例如 /root/.ssh/id_ed25519。

# Its passphrase
t279e8bbb = 密钥的密码短语

# That passphrase does not open it.
t05c6a9c1 = 该密码短语无法打开它。

# {path} is not an OpenSSH private key.
te16bf944 = { $path } 不是 OpenSSH 私钥。

# Not copied: {e}
t03370a6b = 未复制：{ $e }

# Waiting for the password…
tc4be2aeb = 正在等待密码…

# Add to the vault
t236cfbb2 = 添加到保险库

# Read as administrator
t44c7c72e = 以管理员身份读取

# Key file, read as administrator
t023daf07 = 以管理员身份读取的密钥文件

# The system asks for an administrator's password, once. The key then goes into the vault as one of your own: from then on your vault keeps it, not the file's owner, and it syncs to your other devices.
tfd88dc14 = 系统会询问一次管理员密码。之后密钥会作为你自己的密钥放入保险库：从此由你的保险库保管，而不是文件的所有者，并同步到你的其他设备。

# This host cannot be found in hosts.toml.
ta0e18527 = 在 hosts.toml 中找不到此主机。

# You may connect to the hosts of {name}, not change them.
t90a5554d = 你可以连接 { $name } 中的主机，但不能更改它们。

# This host's collection is no longer synced here.
tdd3d6aa3 = 此主机所属的集合已不再在此同步。

# {name} copy
t0d616a81 = { $name } 副本

# Choose
t73c66160 = 选择

# Chosen here: the host is not asked which system it runs.
tcef39ba0 = 在此选择：不会询问主机运行的系统。

# Automatic: {system}
td31d5fc9 = 自动：{ $system }

# Seen on the host, which is asked again at most once a day.
tfafb596b = 由主机报告，每天最多再询问一次。

# The host would not say which system it runs. It is asked again at most once a day.
t65649443 = 主机未报告运行的系统。每天最多再询问一次。

# Shows the system the host runs, once it has connected.
t1cc0e6ad = 连接后显示主机运行的系统。

# Icon
t68e6cb10 = 图标

# Change
ta1de2fdd = 更改

# Systems
t39f411dd = 系统

# Cloud
tc0821b1e = 云

# Themes
tbf419633 = 主题

# No icon matches.
t23c804ac = 没有匹配的图标。

# host name
t8465975e = 主机名

# Reaches
t9a71395c = 到达

# Key
tcd1ac90c = 密钥

# Through
t2e38a41a = 经由

# Forwards
t5567756b = 转发

# It could not be read.
t54886f1b = 无法读取。

# From ~/.ssh/config
t85f5968b = 来自 ~/.ssh/config

# Host from ~/.ssh/config
t6a7dc843 = 来自 ~/.ssh/config 的主机

# shellwing reads this file but never writes to it. Edit it in your editor, or make a copy here to add a group, a theme, forwards or a saved password.
t509e342f = shellwing 会读取此文件，但从不写入。请在你的编辑器中编辑它，或在此处复制一份，以添加分组、主题、转发或保存的密码。

# Open config file
t54ea8995 = 打开配置文件

# Copy to my hosts
t72c32fa6 = 复制到我的主机

# New host
t5c18d08d = 新建主机

# Saved in hosts.toml
teae7befe = 保存在 hosts.toml 中

# Alias for the command line
ted5013c8 = 命令行别名

# Address
t700560f3 = 地址

# User
te0a63e12 = 用户

# Sign in
t744be623 = 登录

# {name} · in the vault · {kind}
tbf1c044e = { $name } · 在保险库中 · { $kind }

# Choose a key
t32d1fb40 = 选择密钥

# {name}   in the vault · {kind}
ta6d50f9b = { $name }   在保险库中 · { $kind }

# Another key file…
t6f4497c1 = 其他密钥文件…

# Key file as administrator…
t7c2b0195 = 以管理员身份读取密钥文件…

# + Generate a key for this host
ta1a39e38 = + 为此主机生成密钥

# + Generate a key for {host}
t2065d130 = + 为 { $host } 生成密钥

# the host
t39dac2c6 = 该主机

# {name} is new: {host} does not have it yet. Saving and installing signs in once another way (a password, say), then adds it.
t7ecf0d6d = { $name } 是新密钥：{ $host } 上还没有它。保存并安装时会先用其他方式（例如密码）登录一次，然后添加该密钥。

# Save and install on {host}
t1707b1d3 = 保存并安装到 { $host }

# This key is in your own vault: the others with access to {name} cannot sign in with it. Choose a key file they have, a password, or the organization's certificates.
t123028f6 = 此密钥在你自己的保险库中：有权访问 { $name } 的其他人无法用它登录。请选择他们拥有的密钥文件、密码或组织的证书。

# Tries the agent, then your keys in ~/.ssh and the vault, then asks for a password, like ssh.
t786a9bff = 先尝试代理，再尝试 ~/.ssh 和保险库中的密钥，最后询问密码，与 ssh 相同。

# Kept in the vault: no passphrase to ask for.
t74ee0f69 = 保存在保险库中：无需询问密码短语。

# Passphrase: asked for when needed, and can be saved in the vault.
tbdfc0bf6 = 密码短语：需要时询问，并可保存在保险库中。

# Asked for when connecting, and can be saved in the vault.
ta6140863 = 连接时询问，并可保存在保险库中。

# Uses the keys in your ssh-agent.
t3a4ba988 = 使用 ssh-agent 中的密钥。

# {name} (from the group)
t5d454f47 = { $name }（来自分组）

# Same as the group
t046bf19d = 与分组相同

# A certificate from the organization is tried first, before the way above.
t07c38387 = 会先尝试组织的证书，再用上面的方式。

# + Add jump
t3f09cb93 = + 添加跳板

# Route
td7d630be = 路由

# Jump through, in order
tfc8a9b1f = 依次经由以下跳板

# Enter adds what you typed · Esc stops adding
ta13c2c20 = Enter 添加输入内容 · Esc 停止添加

# Or through a command
t7ba76a07 = 或经由命令

# Its input and output carry the connection, as ssh's ProxyCommand: %h, %p, %r and %n are the host, port, user and name. It runs on computers, not phones.
t011a46a2 = 命令的输入和输出承载连接，如同 ssh 的 ProxyCommand：%h、%p、%r 和 %n 分别是主机、端口、用户和名称。在电脑上运行，手机上无法运行。

# + Add forward
tcfdf6ef4 = + 添加转发

# Port forwarding
tb033f949 = 端口转发

# Set up every time this host connects.
t0d74aaf9 = 每次连接此主机时建立。

# Sync
t89a71bba = 同步

# Keep on this device only
t20b0191f = 仅保留在此设备上

# Not synced: other devices do not see this host.
t657130a6 = 不同步：其他设备看不到此主机。

# Synced with your other devices when sync is on.
tb80f1c8f = 开启同步后，与你的其他设备同步。

# {n} (this host only)
tb6562d26 = { $n }（仅此主机）

# Organize
t6ddb17ec = 归类

# My hosts
tcb6506f0 = 我的主机

# Saved in
tf3fe99c3 = 保存位置

# Everybody with access to the collection sees it, end-to-end encrypted.
t4152ce3a = 有权访问该集合的所有人都能看到，端到端加密。

# Only you see it, on your devices.
t6f22a0a3 = 只有你能看到，仅在你的设备上。

# Saving moves it from {from} to {to}: it is deleted for everybody with access to {from}.
t4c0827d7 = 保存后会从 { $from } 移到 { $to }：有权访问 { $from } 的所有人都将看不到它。

# Saving moves it from {from} to {to}.
taf4375c8 = 保存后会从 { $from } 移到 { $to }。

# In the collection {name}: everybody with access to it sees it.
t98d877a2 = 位于集合 { $name } 中：有权访问它的所有人都能看到。

# Tags
t76bda0c0 = 标签

# + New group…
t9d11ac85 = + 新建分组…

# New group's name
t2e4cb82f = 新分组的名称

# Made when you save this host.
taf695c2c = 保存此主机时创建。

# Shown on the tab and the pane border
t090fc8f1 = 显示在标签页和窗格边框上

# Favorite: listed first in the host list
t527b0c5e = 收藏：在主机列表中排在最前

# Terminal
t93c562d1 = 终端

# Theme
t4eaf7c92 = 主题

# Run after connecting
t2b3c50ce = 连接后运行

# Typed into the shell once it is ready, after every connect and reconnect.
t2ac048fc = 每次连接和重新连接后，在 shell 就绪时输入。

# App setting
t4e528c40 = 跟随应用设置

# Ask
t7cfd61b2 = 询问

# Accept new
ta6e1de9b = 接受新密钥

# Strict
t6d561894 = 严格

# Always
tad4bbd04 = 总是

# Never
tb2ff2b29 = 从不

# none
tada7afdb = 无

# {s} s
te78896af = { $s } 秒

# Advanced
t60f3de7b = 高级

# Unknown host key
t57114866 = 未知主机密钥

# The app's setting is {app_key} now. A changed key is always refused.
t6669805b = 应用的设置当前为“{ $app_key }”。已更改的密钥始终会被拒绝。

# Session log
t54c8d181 = 会话日志

# Always: each session is logged to a file from its start. Never: not even when the app logs every session. The app logs {logs} now.
t9ccf92c6 = 总是：每个会话从开始起记录到文件。从不：即使应用记录所有会话也不记录。应用当前的设置：{ $logs }。

# every session
t4dbfb628 = 所有会话

# Keepalive
t3d5b35a9 = 保活

# Seconds between checks; 0: none. Empty: the app's setting ({app_alive}).
t66f5835d = 检查间隔秒数；0：不启用。留空：使用应用的设置（{ $app_alive }）。

# Forward my agent to this host
t80664148 = 将我的代理转发到此主机

# While you are connected, whoever is root on this host can sign in elsewhere with your keys too. Only for hosts you trust.
t741afb89 = 连接期间，此主机上拥有 root 权限的任何人也能用你的密钥登录其他地方。仅用于你信任的主机。

# From this host you could then git push or ssh further with the keys on this computer; they are never copied there.
t01f5f399 = 这样你就能在此主机上使用本机的密钥执行 git push 或继续 ssh；密钥不会被复制过去。

# X11 windows
td33b1f40 = X11 窗口

# As ~/.ssh/config
tff363503 = 按 ~/.ssh/config

# Untrusted
tb69519d9 = 不信任

# Trusted
t102c70dc = 信任

# Lets programs on the host open windows here, on an X server. Untrusted ones are kept from your other windows and keyboard; trusted ones are not, so only for hosts you trust.
t07477a92 = 让主机上的程序在此处的 X 服务器打开窗口。不信任的程序会与你的其他窗口和键盘隔离；信任的程序则不会，因此仅用于你信任的主机。

# Some fields need a look.
teaa35f1a = 部分字段需要检查。

# Delete {title} for everybody with access to {collection}?
t29fd2554 = 为有权访问 { $collection } 的所有人删除 { $title }？

# Delete {title} from hosts.toml?
t596a83da = 从 hosts.toml 中删除 { $title }？

# Duplicate
tfc330336 = 创建副本

# Save and connect
t83731197 = 保存并连接

# Command palette
td54729b1 = 命令面板

# New tab
td3a5555a = 新建标签页

# Close the pane
tc4b0686e = 关闭窗格

# Split right
t7c661b21 = 向右拆分

# Split down
t8ebf2909 = 向下拆分

# Pane to the left
tbf1cdf5c = 左侧窗格

# Pane to the right
tddc060a9 = 右侧窗格

# Pane above
t842141d6 = 上方窗格

# Pane below
t46005f86 = 下方窗格

# Next tab
tb7610e87 = 下一个标签页

# Previous tab
t2908a747 = 上一个标签页

# Go to tab 1–9
t412f3292 = 转到标签页 1–9

# Every tab, by host
td3226d58 = 按主机列出所有标签页

# Host list
t2c78c1d9 = 主机列表

# Find in the pane
t9dcfe91c = 在窗格中查找

# Type in every pane
t5938c30b = 在所有窗格中输入

# Settings
t4b058728 = 设置

# Next theme
t9f747e2d = 下一个主题

# Previous theme
t4c4139ed = 上一个主题

# Quit
tc7b3d356 = 退出

# Paste
tb34a0288 = 粘贴

# Larger text
t0acf4d25 = 放大文字

# Smaller text
t3c9ae792 = 缩小文字

# Text at its set size
tfd1aa132 = 恢复设定字号

# Scroll up a page
t3904cd21 = 向上滚动一页

# Scroll down a page
t6cd6ecda = 向下滚动一页

# Back to the bottom
t8f497cc3 = 回到底部

# {key} alone is for typing: hold Cmd, Ctrl or Option with it.
ta81ce4ca = 单独按 { $key } 用于输入文字：请同时按住 Cmd、Ctrl 或 Option。

# {key} alone is for typing: hold Ctrl or Alt with it.
t834f7024 = 单独按 { $key } 用于输入文字：请同时按住 Ctrl 或 Alt。

# {key} belongs to the system: it never reaches Shellwing.
tcf75feb6 = { $key } 由系统占用：永远不会传到 Shellwing。

# {key} is {what}, which cannot be changed.
t01906ac3 = { $key } 是“{ $what }”，无法更改。

# config.toml, [shortcuts]: no shortcut is named `{name}`.
t331b3467 = config.toml, [shortcuts]：没有名为 `{ $name }` 的快捷键。

# config.toml, [shortcuts] {name}: `{key}`: {error}
tb915b010 = config.toml, [shortcuts] { $name }：`{ $key }`：{ $error }

# config.toml, [shortcuts] {name}: {why}
t71adda1f = config.toml, [shortcuts] { $name }：{ $why }

# config.toml, [shortcuts]: `{key}` is given to both {kept} and {lost}; {kept} keeps it.
te833da37 = config.toml, [shortcuts]：`{ $key }` 同时分配给了 { $kept } 和 { $lost }；保留给 { $kept }。

# config.toml, [shortcuts] {name}: `{key}` does not fit; only go_to_tab takes `digit` (1 to 9), and it takes nothing else.
ta357f31b = config.toml, [shortcuts] { $name }：`{ $key }` 不适用；只有 go_to_tab 接受 `digit`（1 到 9），且它不接受其他任何值。

# Import
t573e0af4 = 导入

# No hosts in it.
tbb05fee9 = 其中没有主机。

# Looking for other SSH apps…
tb71f4415 = 正在查找其他 SSH 应用…

# No other SSH app with hosts was found here.
tecba4271 = 此电脑上没有找到其他包含主机的 SSH 应用。

# Import hosts
t956d1e67 = 导入主机

# Found on this computer
td811df9d = 在此电脑上找到

# Or a file another app exported
t9e7f0266 = 或其他应用导出的文件

# Choose a file or folder…
t379a2c2c = 选择文件或文件夹…

# PuTTY or KiTTY .reg, MobaXterm .mxtsessions, SecureCRT's XML or Sessions folder, Xshell .xts or Sessions folder, Tabby's config.yaml, an ssh config, or CSV with a header.
tf846074b = PuTTY 或 KiTTY 的 .reg、MobaXterm 的 .mxtsessions、SecureCRT 的 XML 或 Sessions 文件夹、Xshell 的 .xts 或 Sessions 文件夹、Tabby 的 config.yaml、ssh 配置，或带表头的 CSV。

# Passwords are not imported: a host asks for its own the first time, and offers to keep it in the vault.
t1b7a0685 = 不会导入密码：每台主机首次连接时会询问密码，并提议保存到保险库。

# Import from {app}
tb591e273 = 从 { $app } 导入

# {n} host checked, of {total}. | {n} hosts checked, of {total}.
t18f6360c = 已勾选 { $n } 台主机，共 { $total } 台。

# {was} here is another host: named apart.
t3dd0ab4e = 这里已有另一台名为 { $was } 的主机：已改用其他名称。

# Already here as {name}.
t536acaec = 已存在，名为 { $name }。

# Added: other hosts go through it.
te8d2ba16 = 已添加：其他主机经由它跳转。

# No group
t2721e1c1 = 无分组

# {n} left out | {n} left out
t1e072c4b = 已略过 { $n } 项

# This is not a file hosts can be imported from.
tad56c9e9 = 无法从此文件导入主机。

# {app} keeps this file encrypted, so it cannot be read here.
t63a77bb5 = { $app } 对此文件进行了加密，因此无法在这里读取。

# Cannot read it: {e}
t4fd94e68 = 无法读取：{ $e }

# Its key is PuTTY's .ppk: convert it with puttygen (OpenSSH format) to sign in with it.
t484769a7 = 其密钥是 PuTTY 的 .ppk：请用 puttygen 转换为 OpenSSH 格式后再用它登录。

# Its key {name} is in {app}'s own store: export it there, then add it under Keys.
t09682d64 = 其密钥 { $name } 保存在 { $app } 自己的存储中：请在那里导出，然后在“密钥”中添加。

# Its jump host {name} is not among the hosts: left out.
t00d9e5b4 = 其跳板主机 { $name } 不在主机列表中：已略过。

# {name}: not SSH ({protocol})
te0c47344 = { $name }：不是 SSH（{ $protocol }）

# {name}: no address
t9f701d25 = { $name }：没有地址

# Reading…
t6aad8485 = 正在读取…

# Back
tc2954bc2 = 返回

# Import {n} host | Import {n} hosts
t040b2da6 = 导入 { $n } 台主机

# Hide the password
te44ecfcb = 隐藏密码

# Show the password
t6d746fd8 = 显示密码

# Not read: the password was not given.
tf6b727a9 = 未读取：没有输入密码。

# Not read: the system did not allow it.
t0def7028 = 未读取：系统不允许。

# This system cannot ask for an administrator's password.
t8f851e9c = 此系统无法询问管理员密码。

# Not read: {why}
t9133669c = 未读取：{ $why }

# Ed25519 (recommended)
t7294b934 = Ed25519（推荐）

# A name, to tell your keys apart
t6c2bbece = 名称，用于区分你的密钥

# Copied the public key.
t66ef7116 = 已复制公钥。

# Not renamed: {e}
t836adf69 = 未重命名：{ $e }

# Servers that have its public key will not let it in from here any more, from any of your devices.
tf9cc53bc = 此后你的任何设备都无法再从这里用它登录拥有其公钥的服务器。

# {hosts} sign in with it: they will try the other ways (the agent, ~/.ssh, a password) instead. Servers that have its public key keep it until you remove it there.
t20cb489a = { $hosts } 使用它登录：这些主机将改为尝试其他方式（代理、~/.ssh、密码）。拥有其公钥的服务器会一直保留该公钥，直到你在服务器上将其删除。

# Deleted {name}.
t0c7abd07 = 已删除 { $name }。

# Not deleted: {e}
t12e9b880 = 未删除：{ $e }

# The two passphrases differ.
teb0402b1 = 两次输入的密码短语不一致。

# the key is not in the vault
t7ab0b044 = 该密钥不在保险库中

# the key does not read
t25447ed3 = 无法读取该密钥

# Written to {path} and its .pub.
td30d7d74 = 已写入 { $path } 及其 .pub 文件。

# Not written: {e}
t3ccd278a = 未写入：{ $e }

# Cannot read {path}: {e}
t7b24cd24 = 无法读取 { $path }：{ $e }

# Saved the passphrase of {file_name}: it is not asked for again.
t181d393f = 已保存 { $file_name } 的密码短语：不会再询问。

# Not saved: {e}
ta9354472 = 未保存：{ $e }

# {name} is in the vault now, and syncs to your other devices.
td3d8b162 = { $name } 已在保险库中，并会同步到你的其他设备。

# {name} is in the ssh-agent now, until it stops.
tf6d081d4 = { $name } 已加入 ssh-agent，直到其停止运行。

# Not added: {e}
t6ff07db9 = 未添加：{ $e }

# {name} is out of the ssh-agent.
t5ed55b5e = { $name } 已从 ssh-agent 中移除。

# Not removed: {e}
t7b4feb23 = 未移除：{ $e }

# The key is not in the vault.
t16ca2ffe = 该密钥不在保险库中。

# Forgot the passphrase of {path}: it is asked for again.
t4b242af5 = 已忘记 { $path } 的密码短语：下次会再次询问。

# Not forgotten: {e}
t0e3fb3a1 = 未能忘记：{ $e }

# not used by a host yet
t7a67a5ad = 尚未被主机使用

# used by {one}
tefe52e8f = 由 { $one } 使用

# used by {a}, {b}
t72e17f0a = 由 { $a }、{ $b } 使用

# used by {n} host | used by {n} hosts
tb629858a = 由 { $n } 台主机使用

# Copy public key
tccf653ee = 复制公钥

# Install on…
t0dfc84df = 安装到…

# no passphrase
ta9025922 = 无密码短语

# passphrase saved in the vault
t2c083e8e = 密码短语已保存在保险库中

# passphrase
t643fc8a5 = 密码短语

# also in the vault
t867e5d66 = 也在保险库中

# the same key as {path}
t0e1c7d80 = 与 { $path } 是同一密钥

# the same key as {name} in the vault
tdfa4ba60 = 与保险库中的 { $name } 是同一密钥

# only in the agent
t3c2bc198 = 仅在代理中

# the agent's key
t7e7cc13c = 代理的密钥

# (no comment)
t786863d8 = （无注释）

# Export to file…
t7b929ace = 导出到文件…

# A passphrase, or none
t79f95085 = 密码短语，或留空

# The passphrase again
tc3b3d2cc = 再次输入密码短语

# Remove from ssh-agent
td745f8e9 = 从 ssh-agent 中移除

# Add to ssh-agent
t44341cdb = 添加到 ssh-agent

# Copy to vault
t7ac5f049 = 复制到保险库

# Save its passphrase…
tf91e6d9a = 保存其密码短语…

# Forget its saved passphrase
tc70cfa3b = 忘记已保存的密码短语

# Generate a key
t1824e4f6 = 生成密钥

# Only for you, to tell your keys apart.
te5c40fac = 仅供你自己区分密钥。

# Type
td155d06d = 类型

# Ed25519 is short, fast and taken by OpenSSH 6.5 and later. RSA for very old servers.
t4146388b = Ed25519 短小、快速，OpenSSH 6.5 及更高版本均支持。RSA 适用于非常旧的服务器。

# Comment
t984f9ffe = 注释

# Written at the end of the public key: what a server's authorized_keys shows.
t2a1f71fd = 写在公钥末尾：即服务器的 authorized_keys 中显示的内容。

# Kept in the vault, encrypted, and synced to your other devices, so it needs no passphrase. To use it with ssh or git too, export it to a file, with a passphrase if you like.
t504dc243 = 加密保存在保险库中，并同步到你的其他设备，因此无需密码短语。若也要在 ssh 或 git 中使用，请将其导出到文件，可按需设置密码短语。

# Generating…
t12235a6b = 正在生成…

# Generate
tc75562b2 = 生成

# {name} is ready
t17060a6b = { $name } 已就绪

# A server lets this key in once its public key is in the server's ~/.ssh/authorized_keys. Install it on a host from here, or copy it into a web console (GitHub, GitLab, a cloud provider).
tb989d6aa = 服务器的 ~/.ssh/authorized_keys 中有此密钥的公钥后，就会允许它登录。可在此将其安装到主机，或复制到网页控制台（GitHub、GitLab、云服务商）。

# Public key
t9981f45f = 公钥

# Done
t8dd31791 = 完成

# Install on a host…
ta8313af0 = 安装到主机…

# Import a key file as administrator
t74d1b96b = 以管理员身份导入密钥文件

# Rename the key
t2c552c07 = 重命名密钥

# Rename
tc80631f3 = 重命名

# Export {name}
t78124df8 = 导出 { $name }

# Written as an OpenSSH key file, for ssh, git and other tools, with its .pub beside it. A passphrase locks the file; the key in the vault stays as it is.
teb4d5edb = 写为 OpenSSH 密钥文件，供 ssh、git 等工具使用，旁边附带 .pub 文件。密码短语用于锁定该文件；保险库中的密钥保持不变。

# Passphrase
t191a2dc5 = 密码短语

# Again
t58fb56ef = 再次输入

# Choose where…
t65990425 = 选择位置…

# Unlock {path}
ta8940d72 = 解锁 { $path }

# This key file has a passphrase. Type it to copy the key into the vault, where it needs none; the file stays as it is.
tc1aba63d = 此密钥文件设有密码短语。输入密码短语即可将密钥复制到保险库，在保险库中无需密码短语；文件本身保持不变。

# This key file has a passphrase. Type it to hand the key to the ssh-agent; the file stays as it is.
td51093f3 = 此密钥文件设有密码短语。输入密码短语即可将密钥交给 ssh-agent；文件本身保持不变。

# Save the passphrase of {path}
ta6e38b23 = 保存 { $path } 的密码短语

# Kept in the vault, encrypted, and synced: shellwing then signs in with this key without asking, here and on your other devices.
tf45d84f1 = 加密保存在保险库中并同步：此后 shellwing 在此设备和你的其他设备上都会直接用此密钥登录，无需询问。

# Asking the agent…
tabb2eee4 = 正在询问代理…

# No agent, or it holds no keys.
tcad7e01e = 没有代理，或代理中没有密钥。

# Keys
t602b32ed = 密钥

# Import key file…
t68acce01 = 导入密钥文件…

# As administrator…
t51b1ff28 = 以管理员身份…

# Generate key…
t0d000853 = 生成密钥…

# Keys for signing in to servers. Keys you generate or import here are kept in the vault, encrypted, and sync to your other devices.
t9da1da72 = 用于登录服务器的密钥。在此生成或导入的密钥会加密保存在保险库中，并同步到你的其他设备。

# The vault cannot be read: {p}
t650c9448 = 无法读取保险库：{ $p }

# In the vault
ta13ebcfd = 在保险库中

# synced · used only by shellwing
t0714e99d = 已同步 · 仅供 shellwing 使用

# None yet: generate one, or copy one of your key files here.
t95a0c0ba = 还没有：生成一个，或将你的某个密钥文件复制到这里。

# In ~/.ssh
t6420c141 = 在 ~/.ssh 中

# key files on this computer, shared with ssh and git
t77dbc96f = 此计算机上的密钥文件，与 ssh 和 git 共用

# No key files.
t4c7991a8 = 没有密钥文件。

# In ssh-agent
t98288f7c = 在 ssh-agent 中

# offered first when connecting
tc83ab408 = 连接时优先提供

# Hosts set to Automatic try the agent, then ~/.ssh, then the vault, then ask for a password.
t0d28103e = 设为“自动”的主机会先尝试代理，然后是 ~/.ssh，再是保险库，最后询问密码。

# Find a host, or type one to find hashed lines
te7877ac6 = 查找主机，或输入主机名以查找已哈希的行

# Cannot read known_hosts: {e}
t57b65f0a = 无法读取 known_hosts：{ $e }

# Removed line {line}: the next connection to it asks about its key. The file as it was is known_hosts.old.
tcea0bcc6 = 已删除第 { $line } 行：下次连接该主机时会询问其密钥。原文件保存为 known_hosts.old。

# No hosts yet: each one you trust is added here.
t72b46d71 = 还没有主机：你信任的每台主机都会添加到这里。

# None matches.
tc9b5b29c = 无匹配项。

# a hashed name
t87a3980c = 已哈希的名称

# {typed} (hashed)
t63339ce3 = { $typed }（已哈希）

# {names} and {hashed} hashed
ta6fa2480 = { $names } 及 { $hashed } 个已哈希的名称

# revoked
tb4e706f5 = 已吊销

# certificate authority
t5299ff65 = 证书颁发机构

# {fingerprint} · line {line}
t25339948 = { $fingerprint } · 第 { $line } 行

# Known hosts
tc951355f = 已知主机

# Open known_hosts
t61ed7186 = 打开 known_hosts

# The servers you trust, and their keys, from {path}: the same file ssh reads. A server showing another key is refused, and its pane says what changed. Removing one makes the next connection ask about it again.
tfb280692 = 你信任的服务器及其密钥，来自 { $path }：与 ssh 读取的是同一个文件。出示其他密钥的服务器会被拒绝，其窗格会说明发生了什么变化。移除某项后，下次连接时会再次询问。

# {n} key | {n} keys
tc219ff12 = { $n } 个密钥

# Snippet library
t1212f75d = 代码片段库

# Its tool (PostgreSQL)
tff6e50ee = 所属工具（PostgreSQL）

# Its task (Backup)
t301e1817 = 所属任务（备份）

# Both (PostgreSQL · Backup)
t116d70a6 = 两者（PostgreSQL · 备份）

# Find a command: a tool, a task, a word…
tc13a8368 = 查找命令：工具、任务、关键词…

# The vault is locked: unlock it in the main window.
te327c98e = 保险库已锁定：请在主窗口中解锁。

# {n} snippet added: run it from the palette. | {n} snippets added: run them from the palette.
t10cc86d5 =
    { $n ->
       *[other] 已添加 { $n } 个代码片段：可从命令面板运行。
    }

# Every task
t27417099 = 所有任务

# Not added yet
t18e34a9e = 尚未添加

# Every tool
t72ff8f76 = 所有工具

# Added
tb35c3185 = 已添加

# Nothing here: try other words, or every task.
ta46c06a7 = 这里什么都没有：换个词试试，或选择所有任务。

# Pick the {n} not added yet | Pick all {n} not added yet
tb7c21d1f =
    { $n ->
       *[other] 选择全部 { $n } 个尚未添加的
    }

# Pick the {n} shown | Pick all {n} shown
tbaef77d7 =
    { $n ->
       *[other] 选择显示的全部 { $n } 个
    }

# Makes changes
te471188d = 会做出更改

# Added ✓
t27d1ed36 = 已添加 ✓

# Added ×{n}
t9e411fdf = 已添加 ×{ $n }

# Click a command to see it, and adjust it before adding. Tick those to add.
t72e679a1 = 点击命令即可查看，并可在添加前调整。勾选要添加的命令。

# Docs ↗
tffd1857b = 文档 ↗

# Options
t353e0d45 = 选项

# Run with sudo
tf1d67ebb = 用 sudo 运行

# it needs root
t992a8383 = 需要 root

# Runs
t9a5f395b = 运行位置

# On the host
t1842b6cb = 在主机上

# In a Docker container: asks which
te04a8531 = 在 Docker 容器中：运行时询问哪个容器

# The files it reads or writes are the container's.
t33082a7c = 它读写的是容器内的文件。

# None: it asks, or goes without
tfc99399b = 无：由它自己询问，或不用密码

# It reads {var}: give it an environment that has it.
t1a1c7252 = 它会读取 { $var }：请为它指定包含 { $var } 的环境。

# has {var}
t4d81af7a = 含 { $var }

# None yet: add one in Settings › Environments.
t769ef9f6 = 暂无：请在 设置 › 环境 中添加。

# Asked when it runs: {names}. Once added, it is yours: edit it in its window.
tfc64bf52 = 运行时询问：{ $names }。添加后它就归你了：可在它的窗口中编辑。

# It makes changes: added, it is typed and waits for you to press Enter.
t4d1e2e14 = 会做出更改：添加后只输入命令，等你按 Enter 再运行。

# In your snippets once. | In your snippets {n} times.
t028f555a =
    { $n ->
       *[other] 已添加到你的代码片段 { $n } 次。
    }

# {n} picked | {n} picked
tf375b5ad =
    { $n ->
       *[other] 已选 { $n } 个
    }

# Tick the commands to add; each becomes a snippet of your own.
t71ce4a51 = 勾选要添加的命令；每条都会成为你自己的代码片段。

# Add {n} to my snippets | Add {n} to my snippets
t9489b24d =
    { $n ->
       *[other] 将 { $n } 个添加到我的代码片段
    }

# Add to my snippets
tacccc61d = 添加到我的代码片段

# File under
t7be2ad59 = 归类到

# No config directory to save to.
ta5f37ee4 = 没有可保存的配置目录。

# Theme `{want}` not found; using the default.
t1cda442a = 未找到主题 `{ $want }`；使用默认主题。

# {host} sets its own theme in hosts.toml; change it there.
tec1b7d01 = { $host } 在 hosts.toml 中设置了自己的主题；请在那里修改。

# Theme `{id}` not found.
tbae3cb18 = 未找到主题 `{ $id }`。

# Blue and slate
t35054fdd = 蓝色与石板灰

# Purple and pink
t6bae17ce = 紫色与粉色

# Green and teal
tfc91f0a1 = 绿色与青色

# Warm
t04a11b58 = 暖色

# Gradient
t993c73c5 = 渐变

# Gradient, light
td685ec1b = 渐变，浅色

# Light, cool
tf5e42e16 = 浅色，冷调

# Light, warm
tdd571ace = 浅色，暖调

# Your themes
tb2e83d5c = 你的主题

# About shellwing
t884dc61f = 关于 shellwing

# Settings…
t64d0d0b4 = 设置…

# Services
t63b30055 = 服务

# Hide shellwing
t0b646e04 = 隐藏 shellwing

# Hide Others
tb1ea29d0 = 隐藏其他

# Show All
ta23c130f = 全部显示

# Edit
tc2c76cb1 = 编辑

# Cut
t58e25863 = 剪切

# Select All
tcd7e3b12 = 全选

# Window
te78631fd = 窗口

# Minimize
tf0ffec5d = 最小化

# Zoom
t62399752 = 缩放

# Help
tb89df01a = 帮助

# shellwing Website
t2900a847 = shellwing 网站

# Image from {host}
t4b45629c = 来自 { $host } 的图片

# Loading the image…
t457184d7 = 正在加载图片…

# Image not synced yet
tf2f8e6ad = 图片尚未同步

# The image cannot be shown
teac0ac18 = 无法显示图片

# The pasted image
t10124f90 = 粘贴的图片

# {name} is too large to be an image here.
t6bd6209b = { $name } 太大，无法作为图片放在这里。

# {name} cannot be read: {e}
teff3eb8d = 无法读取 { $name }：{ $e }

# {name} is not an image that can be read.
t53d0e31f = { $name } 不是可读取的图片。

# {name} is too large an image ({width} × {height}).
tad4a609d = { $name } 图片太大（{ $width } × { $height }）。

# {host} is on a private network: its image was not downloaded.
tf2d8cf64 = { $host } 位于专用网络：未下载其图片。

# {name} could not be downloaded: {e}
t66ad539b = 无法下载 { $name }：{ $e }

# New note
t788c7123 = 新建笔记

# Title
t24d471a9 = 标题

# No category
t44662d06 = 无分类

# Write here; Markdown shows as you type.
t117b6c23 = 在此书写；Markdown 会在输入时显示。

# Copy Image
tf77eb889 = 复制图片

# Save Image As…
t4504c6b5 = 将图片另存为…

# It is not in the vault any more.
td11af590 = 它已不在保险库中。

# Images show in Markdown notes; this note is plain text.
tb31ba949 = 图片显示在 Markdown 笔记中；此笔记是纯文本。

# Images go in while the note is edited.
t6f2c9191 = 图片需在编辑笔记时插入。

# shellwing downloads them from {hosts}, which learn your address. They are then kept in the vault, encrypted, and the links in the note are replaced.
t4f35c5e2 = shellwing 从 { $hosts } 下载这些图片，这些服务器会得知你的地址。图片随后加密保存在保险库中，笔记中的链接会被替换。

# Some come over plain http: they could be altered on the way.
tfe0055bd = 部分图片通过未加密的 http 传输：可能在途中被篡改。

# Download the note's image from the web? | Download the note's {n} images from the web?
t81c8cf06 =
    { $n ->
       *[other] 从网络下载笔记中的 { $n } 张图片？
    }

# Export
te86349d3 = 导出

# Export the note?
t3fc8daf1 = 导出笔记？

# The note and its images are written as files, not encrypted: anyone who can read the folder can read them.
t599b6331 = 笔记及其图片将以未加密的文件写出：任何能读取该文件夹的人都能读取它们。

# Exported without an image not synced yet. | Exported without {n} images not synced yet.
t9b7fcb65 =
    { $n ->
       *[other] 已导出，缺少 { $n } 张尚未同步的图片。
    }

# Not exported: {e}
t9d93dffa = 未导出：{ $e }

# Insert
t0f317948 = 插入

# this note
t4545c373 = 这条笔记

# It goes from the vault, and from your other devices once they sync.
t3c6666da = 它将从保险库中删除，你的其他设备同步后也会删除。

# The vault's passphrase
tb66334ea = 保险库的密码短语

# Wrong passphrase.
t2ebec270 = 密码短语错误。

# For a host ▾
tfa622581 = 用于主机 ▾

# No hosts yet.
t71734b03 = 还没有主机。

# Saving…
tbd79b37d = 正在保存…

# Saved
t8a6979e4 = 已保存

# Plain text
tb7fc0ade = 纯文本

# Preview
tfdda4cf7 = 预览

# Sensitive
tf603feef = 敏感

# Show to AI
t2c763301 = 显示给 AI

# Download Image | Download {n} Images
t2594894c =
    { $n ->
       *[other] 下载 { $n } 张图片
    }

# Export…
tc8865b2d = 导出…

# Sensitive: its text shows once it is you.
tb81fab1b = 敏感：确认是你本人后才显示内容。

# Show the text
t0ff690fe = 显示内容

# Confirm it is you in the system's prompt…
t3ab56316 = 请在系统对话框中确认是你本人…

# No passphrase guards the vault, so anyone at this device can show it.
t41e36c52 = 保险库没有密码短语保护，因此任何使用此设备的人都能显示它。

# Insert into {pane}
t3d5eaffc = 插入到 { $pane }

# No shell to insert into
t825e7370 = 没有可插入的 shell

# Insert Image…
t012e861b = 插入图片…

# Copy as Markdown
t944799cd = 复制为 Markdown

# Turn into
t10726570 = 转换为

# Text
t3e142d5e = 文本

# Heading 1
ta590c41a = 标题 1

# Heading 2
ta490c287 = 标题 2

# Heading 3
ta390c0f4 = 标题 3

# Bulleted list
t1721be78 = 项目符号列表

# Numbered list
t910847bb = 编号列表

# To-do
t082e6fd6 = 待办事项

# Quote
t5abe5677 = 引用

# Callout
t10591ec3 = 标注

# Code block
t3026e515 = 代码块

# Insert row above
t2f1931cd = 在上方插入行

# Insert row below
t870e8f41 = 在下方插入行

# Duplicate row
te898fcce = 复制行

# Insert column left
tb49d3fc3 = 在左侧插入列

# Insert column right
t60f12dcc = 在右侧插入列

# Align left
tbdd22217 = 左对齐

# Align center
t76127b0f = 居中

# Align right
t1a76ce88 = 右对齐

# Grid style
t531d1674 = 网格样式

# Striped style
t10b52f0d = 条纹样式

# Header style
te7eb6c45 = 表头样式

# Minimal style
t70f1e7d5 = 极简样式

# Delete row
t33de1b52 = 删除行

# Delete column
tea682d34 = 删除列

# Delete table
t29ccb392 = 删除表格

# Untitled note
t4ce277c4 = 无标题笔记

# Recent
t50e888fe = 最近

# Snippets
t648fcbf7 = 代码片段

# Environments
t273b1ccb = 环境

# Config files
t16261310 = 配置文件

# Notes
t0ff01b6a = 笔记

# Actions
te65fb504 = 操作

# Find a host, or type user@host
t18f005c7 = 查找主机，或输入 user@host

# Find a saved password or passphrase
t8452d3bc = 查找已保存的密码或密码短语

# Find a theme
ta5e61028 = 查找主题

# Connect
tdb89a899 = 连接

# Connect to {typed}
t51c5c888 = 连接到 { $typed }

# a new address; a Host block in ~/.ssh/config applies
t69b58e6c = 新地址；会应用 ~/.ssh/config 中的 Host 块

# {n} more in the snippet library… | {n} more in the snippet library…
t51d15edf =
    { $n ->
       *[other] 代码片段库中还有 { $n } 条…
    }

# Enter again to forget
t850e9777 = 再按 Enter 忘记

# Nothing matches.
tf8e003c3 = 没有匹配项。

# ↑↓ move   Tab next group   Enter go to   {new_tab} new tab   Esc close   type > for actions only
tb494b680 = ↑↓ 移动   Tab 下一组   Enter 前往   { $new_tab } 新标签页   Esc 关闭   输入 > 仅显示操作

# ↑↓ preview   Enter keep   Esc go back
t60259b3c = ↑↓ 预览   Enter 保留   Esc 返回

# ↑↓ move   Enter twice forget   Esc close   secrets are never shown
tbc202ae0 = ↑↓ 移动   按两次 Enter 忘记   Esc 关闭   不会显示机密信息

# Enter copies   Esc close
t39061ccf = Enter 复制   Esc 关闭

# Enter answers   Esc cancels
tbfdc091c = Enter 回答   Esc 取消

# ↑↓ move   Enter choose   Esc cancel
te39c67c2 = ↑↓ 移动   Enter 选择   Esc 取消

# Find hosts
t1f19b271 = 查找主机

# sudo password
t6f1147fd = sudo 密码

# Run on hosts
t20ee87e4 = 在主机上运行

# Choose at least one host.
t98a361a0 = 请至少选择一台主机。

# Type a command or a script first.
tc08b2b46 = 请先输入命令或脚本。

# The script is larger than {kb} KB.
t3c583c57 = 脚本超过 { $kb } KB。

# none chosen
t23b63bc7 = 未选择

# {picked} of {all}
tb6c0f13d = { $picked }/{ $all }

# No hosts yet: add one in the host list.
tb1cb1380 = 还没有主机：请在主机列表中添加。

# chosen
t88efc3c3 = 手动选择

# from #!
te59619bf = 来自 #!

# default
t933b5bde = 默认

# Command or script
t9263b49e = 命令或脚本

# Open file…
teb1476db = 打开文件…

# From a snippet…
t5b2e9f81 = 从代码片段…

# From the first line
t4eea1d86 = 根据第一行

# No snippets yet.
ta1f34f58 = 还没有代码片段。

# At most
tc4220f87 = 最多同时

# at once
t73078e59 = 台

# Give up after
t72dfc173 = 超过

# seconds
t66b6cdea = 秒后放弃

# One host first, the rest when you say
t2dc320ca = 先在一台主机上运行，其余等你确认

# Cmd+Enter runs
tc5c50a00 = 按 Cmd+Enter 运行

# Ctrl+Enter runs
t1e0dc7f1 = 按 Ctrl+Enter 运行

# Run
t8d57e66a = 运行

# Run on {n} host | Run on {n} hosts
t9f3562b2 =
    { $n ->
       *[other] 在 { $n } 台主机上运行
    }

# Run it on {first} first, then the other {n}?
tdeeed76d = 先在 { $first } 上运行，再在其余 { $n } 台上运行？

# Run it on {n} host? | Run it on {n} hosts?
t15434ee6 =
    { $n ->
       *[other] 在 { $n } 台主机上运行？
    }

# {interpreter}, {n} line | {interpreter}, {n} lines
t8077e5da =
    { $n ->
       *[other] { $interpreter }，{ $n } 行
    }

# signing in to {n} of {all}…
t6d7d8e5a = 正在登录 { $all } 台中的 { $n } 台…

# {n} of {all} signed in
t11ab0d58 = { $all } 台中已登录 { $n } 台

# at most {n} at once
td03e9105 = 最多同时 { $n } 台

# Signing in: asked now, once
t41418846 = 登录：现在询问，仅此一次

# {target}'s password, again: that one was refused
t39e81801 = { $target } 的密码，请重新输入：上一个被拒绝了

# {target}'s password
t8989af6d = { $target } 的密码

# The passphrase of {key}
tb9a076ee = { $key } 的密码短语

# A host key never seen before: {algorithm} {fingerprint}
t064ebede = 从未见过的主机密钥：{ $algorithm } { $fingerprint }

# Leave it out
taaff8ec9 = 排除

# Trust it
tf80adc72 = 信任

# OK
t85e4b82f = 好

# {host} is left out: {why}
ta0fb8060 = { $host } 已排除：{ $why }

# sudo password, for every host
tf9f4ad8f = sudo 密码，用于所有主机

# The same on every host
t09beea56 = 所有主机相同

# The script uses sudo: the password goes to each host with it, for sudo there to read, never on a command line, in a file or in what is shown. It is forgotten once the run starts.
t893beb5f = 脚本使用了 sudo：密码会随脚本发送到每台主机，供那里的 sudo 读取，绝不会出现在命令行、文件或显示的内容中。运行一开始就会忘记它。

# Run on {host}
t53629f2b = 在 { $host } 上运行

# started {when}
t0addf546 = 开始于 { $when }

# ran at {when}
tc1949fbd = 运行于 { $when }

# Again on the {n} that failed | Again on the {n} that failed
t40c7552d =
    { $n ->
       *[other] 在失败的 { $n } 台上重新运行
    }

# Run again
t7e879b86 = 再次运行

# {n} ok
t230daddb = { $n } 台成功

# {n} failed
t747c50a8 = { $n } 台失败

# {n} to go
t9b6bf176 = 还剩 { $n } 台

# {n} stopped
td3275eca = { $n } 台已停止

# By output
t58a5f0b1 = 按输出

# By host
ta32dd06e = 按主机

# The first host is done. The other {n} wait for you.
tdc76953e = 第一台主机已完成。其余 { $n } 台在等你确认。

# Run on the other {n} | Run on the other {n}
t4cc1f343 =
    { $n ->
       *[other] 在其余 { $n } 台上运行
    }

# Still going
t1099eee7 = 仍在运行

# Stopped before they ended
t0c0b45b9 = 结束前已停止

# It printed more than {mb} MB: the rest is not kept.
t3b5e54ea = 输出超过 { $mb } MB：其余部分不会保留。

# Open a tab
t85019429 = 打开标签页

# Given up on after {s} seconds.
tf245d128 = { $s } 秒后已放弃。

# sudo did not take the password
tb2c3fb01 = sudo 未接受密码

# sudo asked for a password
t31a388e9 = sudo 要求输入密码

# did not connect
t7efff279 = 未能连接

# given up on
t4eec5298 = 已放弃

# signing in
t727e0a33 = 正在登录

# asks something
tf96d1b57 = 需要输入

# signed in
t1a42c214 = 已登录

# left out
t73aeedd4 = 已排除

# waiting
teeda06a8 = 等待中

# sudo refused
tdd8b1f54 = sudo 拒绝

# sudo takes no askpass
teac38fc7 = sudo 不接受 askpass

# An old sudo-rs: the password cannot reach it. The host's classic sudo takes it.
tb15d7c10 = 旧版 sudo-rs：密码无法传给它。主机上的传统 sudo 可以接受。

# What each host says shows here, grouped by output.
taede9a2c = 每台主机的输出会显示在这里，按输出分组。

# It runs as ssh host 'command' would, with no terminal, read whole before it starts, so nothing in it reads the rest of it. sudo's password is asked once, before it runs; anything else that asks (a y/n) gets no answer.
t82319ee2 = 它像 ssh host 'command' 那样运行：没有终端，开始前会完整读入，因此其中的任何命令都不会读到其余部分。sudo 的密码在运行前询问一次；其他任何询问（如 y/n）都不会得到回答。

# About
t58e096de = 关于

# © {year} HivePaaS. The shellwing name and logo are trademarks of HivePaaS.
ta956e96f = © { $year } HivePaaS。shellwing 名称和标志是 HivePaaS 的商标。

# A native SSH client for Linux, macOS and Windows.
t182e3bec = 适用于 Linux、macOS 和 Windows 的原生 SSH 客户端。

# Version {version} · {os} {arch}
t6bead5ae = 版本 { $version } · { $os } { $arch }

# Copy version info
t3d37483c = 复制版本信息

# Copied: {info}
t183c7f9f = 已复制：{ $info }

# Updates
t483075a5 = 更新

# The App Store keeps shellwing up to date.
tdd0bcfd9 = App Store 会让 shellwing 保持最新。

# Rate shellwing
t6ed327fe = 为 shellwing 评分

# This build has no release keys, so it cannot tell of updates.
t378182cb = 此版本没有发布密钥，因此无法提示更新。

# shellwing {version} is ready
t3f4cfe3f = shellwing { $version } 已就绪

# It is installed when you quit, or now with Restart.
t6fecac86 = 退出时安装，或点击“重新启动”立即安装。

# Restart now
t54001a7c = 立即重新启动

# shellwing {version}
tfc977e10 = shellwing { $version }

# Looking for a newer version…
tf1905fe9 = 正在检查新版本…

# shellwing {version} is out
t5b33836c = shellwing { $version } 已发布

# Run these in a terminal. They check the download against the signed list of releases, and sudo asks for your password.
t98b9753c = 请在终端中运行这些命令。它们会根据已签名的版本列表校验下载内容，sudo 会询问你的密码。

# Copied.
t53842cb1 = 已复制。

# Open in a local terminal
t556d080c = 在本地终端中打开

# Skip this version
t2c33d756 = 跳过此版本

# How to update
t3603428f = 如何更新

# Download and install
t1a99173f = 下载并安装

# {by} updates it: {command}
tdf2cab9c = 通过 { $by } 更新：{ $command }

# {by} updates it.
t84b27295 = 通过 { $by } 更新。

# It is downloaded and checked, then installed when you quit.
tb46c0678 = 下载并校验后，在退出时安装。

# Download the package for your system, and install it with {tool}.
tb4036d6e = 下载适用于你系统的软件包，然后用 { $tool } 安装。

# Download it, and install it in place of this one.
t39312eae = 下载后安装，替换当前版本。

# The download failed: {why}
t5e96c075 = 下载失败：{ $why }

# The last look failed: {why}
td122a092 = 上次检查失败：{ $why }

# Up to date (looked {when}).
t4665ef60 = 已是最新版本（上次检查：{ $when }）。

# Not looked yet.
t5a3ba058 = 尚未检查。

# This is a beta: you are told of newer betas, and of the release that follows them.
t1d6a96bc = 这是测试版：会通知你更新的测试版，以及其后的正式版。

# This is a release: you are told of newer releases, not of betas.
t9d2d8250 = 这是正式版：会通知你更新的正式版，但不通知测试版。

# Check now
t4f0e0677 = 立即检查

# Look for updates once a day
tcc27ace1 = 每天检查一次更新

# It reads the list of releases from GitHub, and believes it only when its signatures verify. Nothing is downloaded or installed without you.
t258cdfd9 = 从 GitHub 读取版本列表，仅在其签名验证通过时才采信。未经你的同意，不会下载或安装任何内容。

# Visit shellwing.app
t1d2ed540 = 访问 shellwing.app

# Report a problem
t7b1728e7 = 报告问题

# Release notes
tc52ab62f = 发行说明

# Open source
ta04619ce = 开源

# shellwing is free and open source, under the GPL-3.0-or-later license. Read the code, build it yourself, report a problem or send a fix.
tcde8081b = shellwing 是免费的开源软件，采用 GPL-3.0-or-later 许可证。欢迎阅读代码、自行构建、报告问题或提交修复。

# A native HTTP(S) debugging proxy that keeps up with big sessions.
t86e5ad3e = 原生 HTTP(S) 调试代理，大型会话也能跟上。

# See, pause and change every request your apps make: mobile and desktop apps, servers and AI agents.
tb382bdc2 = 查看、暂停并修改应用发出的每个请求：移动和桌面应用、服务器以及 AI 智能体。

# Visit tracewing.app
t4668641f = 访问 tracewing.app

# A file archiver that puts every core to work and opens archives safely.
t5d2a9fa0 = 让每个核心都投入工作、安全打开压缩包的文件压缩工具。

# ZIP, 7z, RAR, tar and more, on macOS, Windows and Linux.
tc05c7ec9 = ZIP、7z、RAR、tar 等格式，支持 macOS、Windows 和 Linux。

# Visit packwing.app
t11cbc28f = 访问 packwing.app

# From the same author
te0bcddcb = 同一作者的作品

# Open source · Apache-2.0
tf33a768c = 开源 · Apache-2.0

# A self-hosted platform for your apps, built on Docker Swarm
t92f3d8ce = 基于 Docker Swarm 的自托管应用平台

# On your servers
te5da903f = 在你的服务器上

# Deploy from Git or a Docker image, with domains and automatic TLS, logs, metrics and scaling across a cluster.
t1671a837 = 从 Git 或 Docker 镜像部署，自带域名与自动 TLS、日志、指标，并可在集群中扩展。

# On your own computer
t75086b1c = 在你自己的电脑上

# Install it on your own computer in place of Docker Desktop or Portainer, and still get full app management on top.
te7416212 = 可直接装在本机，替代 Docker Desktop 或 Portainer，同时提供完整的应用管理功能。

# 300+ one-click apps
t6a770b0a = 300+ 一键应用

# Deploy on push
tb0bfc3e9 = 推送即部署

# Pull request previews
t4e4180fc = 拉取请求预览

# Automatic TLS
t9e9776ed = 自动 TLS

# Live logs and metrics
tebe3a172 = 实时日志和指标

# Functions
t69d796ee = 函数

# Visit hivepaas.com
t0632975a = 访问 hivepaas.com

# You might also like HivePaaS, from the same author: an open-source, self-hosted alternative to Heroku, Render and Coolify.
t1f5d9e97 = 你可能也会喜欢同一作者的 HivePaaS：一个开源、自托管的 Heroku、Render 和 Coolify 替代方案。

# Press a digit from 1 to 9 with the keys to hold, such as {example}: the digit picks the tab.
t78f1fce3 = 在按住修饰键的同时按 1 到 9 中的数字，例如 { $example }：数字用于选择标签页。

# Reset
t0ac8a560 = 重置

# Every shortcut back to its own keys?
t0990da9d = 将所有快捷键恢复为默认按键？

# Reset all
t3c3d9373 = 全部重置

# Keyboard
t27d1a714 = 键盘

# Window shortcuts never reach the remote host. Click a key to change it and press the new one (Esc stops); + gives a shortcut one more key, × takes one away. They are kept in config.toml, under [shortcuts].
t1bbd6fbd = 窗口快捷键不会发送到远程主机。点击一个按键，再按下新的按键即可更改（Esc 停止）；+ 为快捷键再添加一个按键，× 移除一个。它们保存在 config.toml 的 [shortcuts] 下。

# In a pane, cannot be changed
t8cb028d3 = 窗格内，不可更改

# Use it anyway
t52386b1a = 仍然使用

# Swap
te519d36e = 交换

# {key} is {what}'s. Swap: {what} gets {old}.
t6f1711d7 = { $key } 已分配给“{ $what }”。交换：“{ $what }”改用 { $old }。

# Move it here
t8c848ead = 移到这里

# {key} is {what}'s. Move it here: {what} loses it.
t010b909d = { $key } 已分配给“{ $what }”。移到这里：“{ $what }”将不再使用 { $key }。

# Programs in the terminal use {key} (as Ctrl+R searches the shell's history, Alt+B goes back a word): taken here, they never get it.
t13aa6dfa = 终端中的程序会用到 { $key }（例如 Ctrl+R 搜索 shell 历史记录，Alt+B 后退一个单词）：在这里占用后，它们将再也收不到 { $key }。

# Press keys…
t2b545ab4 = 请按键…

# License
t38e70ee4 = 许可证

# Plus, monthly, from the App Store
tbaef90af = Plus，按月，来自 App Store

# Plus, yearly, from the App Store
t0c9b32d6 = Plus，按年，来自 App Store

# Renews {day}
t83e9c94f = { $day } 续订

# Ends {day}
t34a7f3d3 = { $day } 结束

# Current
tb3d0c37a = 有效

# Your subscription
t28aa1e33 = 你的订阅

# Manage Subscription
t11820d57 = 管理订阅

# Your other devices
t347df3d7 = 你的其他设备

# Link the subscription to an account on the portal, in your browser: its key then works in shellwing on your other devices, and renews with the subscription. Only the App Store's record of the subscription is sent.
tde84d8f9 = 在浏览器中把订阅关联到门户上的账户：其密钥之后可在你其他设备上的 shellwing 中使用，并随订阅续订。只会发送 App Store 对这项订阅的记录。

# Use Plus on your other devices
tecf0e2cd = 在其他设备上使用 Plus

# Not linked: {why}
taa104503 = 未关联：{ $why }

# {yearly} a year, or {monthly} a month
t4341aaa0 = 每年 { $yearly }，或每月 { $monthly }

# Not sold in your country's App Store
t589a9b3c = 你所在国家或地区的 App Store 未销售

# Subscribe for a year
tbd520104 = 订阅一年

# Subscribe for a month
tf3cf4d6d = 订阅一个月

# Waiting for approval: Plus is yours once it is given.
t1916aaf7 = 等待批准：批准后即可使用 Plus。

# The App Store found no subscription of yours to restore.
ta4460358 = App Store 没有找到可恢复的订阅。

# The App Store said: {why}
t63db2287 = App Store 回复：{ $why }

# Plans
t88c56053 = 方案

# Coming soon
t91ee7fb9 = 即将推出

# Restore Purchases
t8ade61c5 = 恢复购买

# Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your iPhone counts here too.
t92e6e85d = 通过你的 Apple 账户付款，并持续续订，直到你在 App Store 取消。在 iPhone 上购买的 Plus 在这里也有效。

# shellwing {plan}, a trial
tba91ceb2 = shellwing { $plan }（试用）

# shellwing {plan}
t1473b1a3 = shellwing { $plan }

# Your key
tef1ffe45 = 你的密钥

# Issued to
t44ef5cad = 持有人

# Valid
td2661011 = 有效期

# Seats
t8f706321 = 席位

# Manage subscription
ta4d53e37 = 管理订阅

# Asking for a newer key…
t4f3129ec = 正在请求更新的密钥…

# The last refresh failed: {why}
t983c8222 = 上次刷新失败：{ $why }

# Ask for a newer key once a day
te0f1a844 = 每天请求一次更新的密钥

# It sends the key alone to the portal it came from, so that a renewal, a change of plan or a cancel reaches this device within a day. Off, the key lasts to its end.
tea0c1e7d = 只会把密钥发送到签发它的门户，这样续订、更换方案或取消订阅会在一天内反映到此设备。关闭后，密钥一直有效到期满。

# $1.99 a month, or $19.99 a year
t2b071dec = 每月 $1.99，或每年 $19.99

# Or try it free for 14 days, once, from the same page.
tc858f7b6 = 也可以在同一页面免费试用 14 天，仅限一次。

# Enter a key
tcff591bd = 输入密钥

# The key was emailed to you, and is on your account's page. Paste it whole: line breaks do not matter. It stays on this device: each of yours takes it once.
td0b781e2 = 密钥已通过电子邮件发送给你，也可以在你的账户页面中找到。请完整粘贴：换行无关紧要。它只保存在此设备上：你的每台设备各输入一次。

# Activate
t3b8f0190 = 激活

# Open the vault to keep a key on this device.
t72582353 = 打开保险库，才能在此设备上保存密钥。

# Paste your license key first.
t3a7a91f5 = 请先粘贴你的许可证密钥。

# General
t5561fd0b = 通用

# Appearance
t31018b9f = 外观

# SSH and security
t699a801a = SSH 与安全

# Vault
td432914f = 保险库

# AI
t23d5135f = AI

# Off Apple devices, iCloud asks more: you sign in to your Apple ID in the browser, with its password and code, and again whenever Apple ends the sign-in. It syncs slower than on a Mac or iPhone, and a first sync of a big vault takes minutes.
t607f81d5 = 在 Apple 设备之外，iCloud 要求更多：你需要在浏览器中用密码和验证码登录 Apple 账户，每当 Apple 结束登录时还要再登录一次。同步速度比在 Mac 或 iPhone 上慢，大型保险库的首次同步需要几分钟。

# Its password (an app password, where it has them)
t22e462e2 = 该服务的密码（如支持应用专用密码，请使用它）

# none: the top of the bucket
t863402f7 = 留空：存储桶的根目录

# Its secret
t5709e2db = 对应的秘密访问密钥

# https://github.com/you/vault.git, or git@github.com:you/vault.git
t367f2cde = https://github.com/you/vault.git，或 git@github.com:you/vault.git

# its default
t7a9ad2ec = 默认分支

# one that may push there
t4399d721 = 可以推送到那里的令牌

# none: git signs in as it does for you
ta76cffea = 留空：git 按你平时的方式登录

# any (Gitea: yours)
t97f35ca8 = 任意（Gitea：你的用户名）

# The address the browser shows
te5cbb3fd = 浏览器显示的地址

# choose a folder
tcaf5dc69 = 选择文件夹

# Fill in the server's address.
tce72be65 = 请填写服务器地址。

# The address starts with https://.
t2ed84724 = 地址须以 https:// 开头。

# Fill in the address, the user and the password.
t164fba4d = 请填写地址、用户和密码。

# Fill in the endpoint, the bucket, the access key and its secret.
t03a28947 = 请填写端点、存储桶、访问密钥及其秘密访问密钥。

# The endpoint starts with https://.
t64b883b1 = 端点须以 https:// 开头。

# Fill in the repository's address.
t5a34e5a8 = 请填写仓库地址。

# The git built into shellwing reaches a repository over HTTPS: its https:// address.
tc591a707 = shellwing 内置的 git 通过 HTTPS 访问仓库：请使用其 https:// 地址。

# Fill in a token: the git built into shellwing signs in with one.
tbeeaf8d8 = 请填写令牌：shellwing 内置的 git 用令牌登录。

# {shell} (yours)
tb016dc00 = { $shell }（你的）

# e.g. code -n, or /path/to/editor --flag
t455dc834 = 例如 code -n，或 /path/to/editor --flag

# Paste your license key
t3c4da5cf = 粘贴你的许可证密钥

# Keep logs here
t18df5c77 = 将日志保存在此处

# Cannot sign in: {e}
tf98212fb = 无法登录:{ $e }

# That is another Apple ID than the one this vault syncs with: sign in with that one.
t313429f3 = 这个 Apple 账户与此保险库同步所用的不同：请用那个账户登录。

# No iCloud sign-in in that: paste the whole address the browser shows after signing in.
tbe35dd99 = 其中没有 iCloud 登录信息：请粘贴登录后浏览器显示的完整地址。

# If the browser did not come back to shellwing after you signed in, copy the address it shows and paste it here.
t7822a154 = 如果登录后浏览器没有回到 shellwing，请复制它显示的地址并粘贴到这里。

# git {version} is installed: Connect again.
t92082827 = 已安装 git { $version }：请重新连接。

# When Apple's installer is done, Connect again.
t2a710b03 = Apple 的安装程序完成后，请重新连接。

# git was not installed: {e}
t7a63a93e = 未安装 git：{ $e }

# Default ({font})
ta4f51a30 = 默认（{ $font }）

# Default (the system's)
te8f5418b = 默认（系统字体）

# Font
ta77a5eb0 = 字体

# App text
t3b9aa6d3 = 应用文字

# Tabs, the host list, the palette, panels and this page.
t494aba4f = 标签页、主机列表、命令面板、各面板以及此页面。

# Size
ta6478e7c = 大小

# Given
t6aa6fc16 = 已允许

# Not given
t36c438c3 = 未允许

# Forget
t6e3fab8c = 忘记

# Forgotten: shellwing asks for it again at its next start.
t1e7b87f0 = 已移除：shellwing 下次启动时会再询问。

# Give access…
t2944867e = 允许访问…

# Folders
t542fed8a = 文件夹

# The App Store's shellwing reaches only the folders you give it, and keeps them from one start to the next.
t7b03139b = App Store 版的 shellwing 只能访问你允许的文件夹，并在之后每次启动时保留。

# Downloads
t539307de = 下载

# The system's
t520575b7 = 系统默认

# Custom…
ta391dade = 自定义…

# The file's path is added at the end. Enter saves.
tdd20b80e = 文件路径会追加在末尾。按 Enter 保存。

# As the system ({language})
t4956cc50 = 跟随系统（{ $language }）

# Language
t9a73db9b = 语言

# shellwing's own words: menus, Settings, questions and notices. What the terminal shows is the server's. This device's own: it does not sync.
t74b71048 = shellwing 自身的文字：菜单、设置、提问和通知。终端中显示的内容来自服务器。仅对此设备生效：不会同步。

# Text editor for remote files
tdc31a941 = 远程文件的文本编辑器

# Edit in text editor, in the Files panel, opens a copy with it and writes the file back each time you save. The system's is the desktop's app for plain text.
t3110b5e8 = 在“文件”面板中选择“在文本编辑器中编辑”，会用它打开一份副本，并在每次保存时回写文件。“系统默认”即桌面环境中用于纯文本的应用。

# Open the last tabs at start
tf7087aa7 = 启动时打开上次的标签页

# When shellwing starts without a host, it opens the tabs and splits it had.
t2b27326b = shellwing 在未指定主机的情况下启动时，会打开上次的标签页和拆分窗格。

# Hosts from another app
tffafddac = 来自其他应用的主机

# PuTTY, KiTTY, MobaXterm, SecureCRT, Xshell, Tabby, ~/.ssh/config or a CSV file: their hosts, groups, jump hosts and forwards, shown first to choose from. Passwords are not imported.
tdd2c4842 = PuTTY、KiTTY、MobaXterm、SecureCRT、Xshell、Tabby、~/.ssh/config 或 CSV 文件：其中的主机、分组、跳板主机和端口转发会先列出供你选择。不会导入密码。

# Import…
tecc08160 = 导入…

# These settings, for this device. Edits in the file apply at once.
ta0344de9 = 此设备的这些设置。在文件中所做的修改会立即生效。

# Hosts and groups. Synced. No secrets.
t4f70346f = 主机和分组。会同步。不含机密信息。

# Your own themes.
t69ba4c4a = 你自己的主题。

# Passwords and passphrases, encrypted.
te7f92b47 = 密码和密码短语，已加密。

# System keychain
t6e83d178 = 系统钥匙串

# The vault's unlock key.
tdda85be9 = 保险库的解锁密钥。

# Where settings live
tf63ebef5 = 设置的存储位置

# Open folder
t713a842f = 打开文件夹

# System
t8f3184bc = 跟随系统

# Dark
t45570065 = 深色

# Light
t8ad2f8cf = 浅色

# Block
tbd074002 = 方块

# Bar
tdbbc7dba = 竖线

# Underline
t9a85011f = 下划线

# When scrolling
t3d08a81e = 滚动时

# Terminal text
t77332e04 = 终端文字

# Line height
t64697aa2 = 行高

# Cursor
t558a502f = 光标

# Scrollbar
ta18bd919 = 滚动条

# Padding at the sides
tb8eb2bd4 = 左右边距

# Top and bottom
t56cbbc10 = 上下边距

# Mode
t534e7732 = 模式

# The system is light now.
t50316f27 = 系统当前为浅色。

# The system is dark now.
t03050ee1 = 系统当前为深色。

# App colors
tfb1bbe48 = 应用颜色

# The app's own: the title bar, the host list, panels and menus. The terminal takes its theme's.
t04d02208 = 应用自己的颜色：标题栏、主机列表、面板和菜单。终端使用其主题的颜色。

# Terminal theme, light
t7d52a2a4 = 终端主题（浅色）

# Terminal theme, dark
tf112a1cc = 终端主题（深色）

# The terminal's, while the app is light; the dark mode keeps its own. A host can have its own in its editor.
t0b71dd99 = 应用为浅色时终端使用的主题；深色模式保留自己的主题。主机可在其编辑器中单独设置。

# The terminal's, while the app is dark; the light mode keeps its own. A host can have its own in its editor.
te0303bcd = 应用为深色时终端使用的主题；浅色模式保留自己的主题。主机可在其编辑器中单独设置。

# Open themes folder
t64678e0b = 打开主题文件夹

# A .toml file there is a theme of your own.
t39d886ba = 该文件夹中的 .toml 文件即为你自己的主题。

# The app's accent from the theme
t44bdb829 = 使用主题的强调色作为应用强调色

# The logo, what is chosen and the main buttons take the theme's accent color, in place of the app's blue. One too close to the app's background is not taken.
tb5bd008b = 徽标、选中项和主要按钮将使用主题的强调色，代替应用的蓝色。与应用背景过于接近的颜色不会被采用。

# {k} k
t450902df = { $k } k

# Reconnect
tcf289b06 = 重新连接

# Close
tcd86acc3 = 关闭

# Scrollback
tc94c2be7 = 回滚缓冲区

# Lines kept per pane, now {lines}. More uses more memory; new tabs get it.
tc5513217 = 每个窗格保留的行数，当前为 { $lines }。行数越多占用内存越多；对新标签页生效。

# When a connection drops
ted68d834 = 连接断开时

# Reconnect tries again by itself, waiting longer each time. After exit, Enter connects again.
t0b750ede = “重新连接”会自动重试，每次等待更久。退出后，按 Enter 可再次连接。

# Local shell
tef7cec6a = 本地 shell

# The App Store's shellwing has no local terminal: macOS keeps it in a sandbox, where a shell would not see this Mac's files. The shellwing downloaded from shellwing.app has one.
tba8e7b20 = App Store 版的 shellwing 没有本地终端：macOS 把它放在沙盒里，shell 在那里看不到这台 Mac 的文件。从 shellwing.app 下载的 shellwing 有。

# Not in the App Store's shellwing
tabc20fb7 = App Store 版的 shellwing 没有

# What a local terminal runs (This computer, in the host list), with its arguments. Empty: your own shell. Enter saves; new local tabs get it.
t235223ca = 本地终端（主机列表中的“此计算机”）运行的程序及其参数。留空：使用你自己的 shell。按 Enter 保存；对新的本地标签页生效。

# Raw
ta689aa91 = 原始

# Change…
t16f90b63 = 更改…

# Use the default
tb4d20336 = 使用默认值

# Session logs
t6a227ff6 = 会话日志

# Log every session
t31c190d6 = 记录每个会话

# From its start, to a file of its own. A host can say otherwise in its editor, and Start Logging in a pane's menu logs it from then on.
t8375a4d9 = 从会话开始起，记录到单独的文件。主机可在其编辑器中另行设置；在窗格菜单中选择“开始记录”，会从那时起记录该会话。

# Format
tffb0ff72 = 格式

# Text: the lines as they were left, colors gone; what full-screen programs (vim, htop) draw is left out. Raw: every byte as it came, which cat or less -R shows in color.
taebfec38 = 文本：保留最终显示的行，去除颜色；全屏程序（vim、htop）绘制的内容不包含在内。原始：按原样保存每个字节，可用 cat 或 less -R 以彩色查看。

# The time on each line
t2324a143 = 每行显示时间

# Each line of a text log starts with the date and time it was written.
taf5ab76c = 文本日志的每一行都以写入时的日期和时间开头。

# Folder
t06357afd = 文件夹

# Logs go to {folder}. Only you can read them: they hold whatever the sessions showed.
t6395d795 = 日志保存到 { $folder }。只有你能读取：其中包含会话显示过的所有内容。

# No folder for logs: choose one.
tc4affc27 = 没有日志文件夹：请选择一个。

# Found. Its keys are tried first.
tc1d15743 = 已找到。会优先尝试其中的密钥。

# Not found (SSH_AUTH_SOCK is not set).
tb9e9f472 = 未找到（未设置 SSH_AUTH_SOCK）。

# Refuse
t9bcada35 = 拒绝

# Unknown host keys
t2534790f = 未知主机密钥

# Ask shows the fingerprint and sends nothing until you accept it. Accept new records it and goes on; Refuse turns it away. A changed key is always refused. A host can have its own in its editor.
t2abc37ff = “询问”会显示指纹，在你接受之前不发送任何内容。“接受新密钥”会记录密钥并继续；“拒绝”会拒绝连接。已更改的密钥始终会被拒绝。主机可在其编辑器中单独设置。

# A check every so often, so idle connections are not dropped and dead ones are noticed after 3 misses. Now {now}. A host's own (or its ServerAliveInterval) wins.
t1b853e51 = 每隔一段时间检查一次，使空闲连接不被断开，并在连续 3 次无响应后发现失效的连接。当前为 { $now }。主机自身的设置（或其 ServerAliveInterval）优先。

# off
tab3a8a0a = 关闭

# known_hosts file
t2e38efc6 = known_hosts 文件

# Shared with ssh. shellwing adds the keys you trust.
t43d70395 = 与 ssh 共用。shellwing 会添加你信任的密钥。

# ssh config file
t70767f0d = ssh 配置文件

# Read only. Its hosts show in the host list.
tc5c7d789 = 只读。其中的主机显示在主机列表中。

# Agent
tf5a4f646 = 代理

# Keys in ssh-agent (Pageant or the OpenSSH agent on Windows).
t28b5b26a = ssh-agent 中的密钥（Windows 上为 Pageant 或 OpenSSH 代理）。

# Sync settings too
ta578f67d = 同时同步设置

# The look (dark or light, themes, fonts), the terminal's and SSH's defaults, and logging. Each device keeps its own sync folder, log folder, local shell, editor and keyboard shortcuts.
t27d3016a = 外观（深色或浅色、主题、字体）、终端和 SSH 的默认设置以及日志记录。每台设备各自保留同步文件夹、日志文件夹、本地 shell、编辑器和快捷键。

# Let a passphrase join new devices
t6906cf2c = 允许用密码短语加入新设备

# A new device that syncs the same place types it instead of the recovery key or being approved here. It is kept there, sealed by the passphrase: anyone who can read the place can try to guess it, so it has to be hard to guess.
t637858c5 = 同步到同一位置的新设备可输入此密码短语，而无需恢复密钥或在此处批准。它保存在该位置，由密码短语密封：任何能读取该位置的人都可以尝试猜测，因此必须难以猜到。

# Hosts kept on this device only (in their editor) stay out of it.
t06079f7b = 设为仅保留在此设备上的主机（在其编辑器中设置）不包含在内。

# Where to sync
taa6d7944 = 同步到哪里

# When it syncs
t4849994e = 同步时

# Or a place of your own
t7b88a644 = 或者用你自己的位置

# Hosts, saved passwords, keys and snippets travel through a folder another app syncs (iCloud Drive, Syncthing, Dropbox), a WebDAV server, S3-compatible storage or Git. Everything there is encrypted with your recovery key; the server never sees a secret.
t99dee6c8 = 主机、已保存的密码、密钥和代码片段通过其他应用同步的文件夹（iCloud Drive、Syncthing、Dropbox）、WebDAV 服务器、S3 兼容存储或 Git 传输。其中的所有内容都用你的恢复密钥加密；服务器永远看不到任何机密信息。

# With {shown}
tabf6bc68 = 与 { $shown } 同步

# Sign in to iCloud again
t1bb0a9e4 = 重新登录 iCloud

# Show the recovery key
t16f62979 = 显示恢复密钥

# Stop syncing
t59fdbd70 = 停止同步

# Your place
t63cb5f41 = 你的位置

# A folder
te84ceb50 = 文件夹

# S3-compatible
tdfb04144 = S3 兼容

# shellwing server
t5fee1d8d = shellwing 服务器

# Sign in to iCloud
tdce120f8 = 登录 iCloud

# Use iCloud
tffdd46ac = 使用 iCloud

# Sign in with Google
t5f146018 = 使用 Google 登录

# Sign in with Microsoft
t6f1ccc7d = 使用 Microsoft 登录

# Sign in with Dropbox
t3d35f56b = 使用 Dropbox 登录

# iCloud Drive, Syncthing, a Dropbox or OneDrive folder, a network share.
tc7eed334 = iCloud Drive、Syncthing、Dropbox 或 OneDrive 文件夹、网络共享。

# Choose a folder…
t6268d49f = 选择文件夹…

# Nextcloud, ownCloud, Synology, Koofr, Fastmail: the address of a folder there.
t5f763441 = Nextcloud、ownCloud、Synology、Koofr、Fastmail：其中某个文件夹的地址。

# AWS S3, Cloudflare R2, Backblaze B2, MinIO, Wasabi: a bucket, and a key that can read and write it.
t179167f5 = AWS S3、Cloudflare R2、Backblaze B2、MinIO、Wasabi：一个存储桶，以及可读写它的访问密钥。

# Endpoint
t27e7d69c = 端点

# Region (if it asks for one)
t23e4c7d3 = 区域（如需要）

# Bucket
te34e3557 = 存储桶

# Folder in the bucket
t4c3f6707 = 存储桶中的文件夹

# Access key
t837b43b8 = 访问密钥

# Secret key
t47252d7a = 秘密访问密钥

# A hidden folder of shellwing's own in your Google account's Drive: you sign in in the browser, on each device with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t1497df80 = 位于你 Google 账号云端硬盘中、shellwing 专用的隐藏文件夹:在浏览器中登录,每台设备都使用同一个账号。shellwing 看不到你云端硬盘中的其他内容,它在那里保存的内容都经过加密。

# On the phones too: Android and iPhone.
t1edf3b7f = 手机上也可使用:Android 和 iPhone。

# A folder of shellwing's own in your OneDrive, Apps › shellwing: you sign in in the browser, on each device with the same Microsoft account. shellwing sees nothing else in your OneDrive, and what it keeps there is encrypted.
t0b6ce2b1 = 位于你 OneDrive 中、shellwing 专用的文件夹(Apps › shellwing):在浏览器中登录,每台设备都使用同一个 Microsoft 账户。shellwing 看不到你 OneDrive 中的其他内容,它在那里保存的内容都经过加密。

# A personal Microsoft account; work and school accounts are not supported yet.
t494d4ea3 = 个人 Microsoft 账户;暂不支持工作或学校账户。

# A folder of shellwing's own in your Dropbox, Apps › shellwing: you sign in in the browser, on each device with the same Dropbox account. shellwing sees nothing else in your Dropbox, and what it keeps there is encrypted.
tb2cb90fd = 位于你 Dropbox 中、shellwing 专用的文件夹(Apps › shellwing):在浏览器中登录,每台设备都使用同一个 Dropbox 账户。shellwing 看不到你 Dropbox 中的其他内容,它在那里保存的内容都经过加密。

# shellwing's own storage in your iCloud, reached through Apple's web service: your Macs, iPhones and iPads signed in to the same Apple ID sync there too. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted.
t7bc8c95e = 你的 iCloud 中专属 shellwing 的存储空间，通过 Apple 的网络服务访问：用同一个 Apple 账户登录的 Mac、iPhone 和 iPad 也会在这里同步。shellwing 看不到你 iCloud 中的其他内容，存放在这里的内容都经过加密。

# shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. Windows and Linux reach it too, signing in in the browser.
t2589344a = 你的 iCloud 中专属 shellwing 的存储空间：用同一个 Apple 账户登录的 Mac、iPhone 和 iPad 会在这里同步。shellwing 看不到你 iCloud 中的其他内容，存放在这里的内容都经过加密。Windows 和 Linux 也能通过浏览器登录来使用。

# A shellwing server your company or you run: you sign in in the browser. It keeps your data encrypted and never has your keys.
t16c496e4 = 由你或公司运营的 shellwing 服务器:在浏览器中登录。它以加密形式保存你的数据,且绝不持有你的密钥。

# This computer's git ({version})
t3d37179d = 这台电脑的 git（{ $version }）

# This computer's git
t9fe8b3ac = 这台电脑的 git

# Built into shellwing
tf9b92fd6 = shellwing 内置

# A private repository on GitHub, GitLab, Gitea or your own server. Each change is a commit.
t71022442 = GitHub、GitLab、Gitea 或你自己服务器上的私有仓库。每次更改都是一次提交。

# Git keeps every version: images in notes stay in the repository's history, encrypted, even after they are removed, so it only grows.
t7d448954 = Git 会保留每个版本：笔记中的图片即使被移除，也会以加密形式留在仓库历史中，因此仓库只会越来越大。

# Git
tb6b5540b = Git

# shellwing's own git: over HTTPS, signed in with a token. The system's git is not used, even where there is one, nor its sign-ins and SSH keys.
t1f77937d = shellwing 自带的 git：通过 HTTPS，用令牌登录。即使系统装有 git 也不会使用，也不使用它的登录信息和 SSH 密钥。

# It signs in as it does for you: its credential manager, your SSH keys and agent.
tc7858704 = 它按你平时的方式登录：凭据管理器、你的 SSH 密钥和代理。

# Repository
te763c8b5 = 仓库

# Branch
ta3e27665 = 分支

# Token
t3a355bd2 = 令牌

# Token (if git cannot sign in by itself)
t7919b94b = 令牌（如果 git 无法自行登录）

# The token's user
tb1ad1226 = 令牌的用户

# The password, secret key or token stays on this device, in the vault; other devices sign in with their own.
t2527393b = 密码、秘密访问密钥或令牌保留在此设备的保险库中；其他设备使用各自的凭据登录。

# Installing git…
t77685894 = 正在安装 git…

# Sign in in your browser, then come back here.
t53007abd = 请在浏览器中登录,然后回到这里。

# Session logs need Plus: on Free, no session is logged, whatever is set here. Logs written before stay.
t0f6a434c = 会话日志需要 Plus：使用 Free 时，无论这里如何设置，都不会记录任何会话。之前写入的日志会保留。

# See the plans
td4a315e7 = 查看方案

# Syncing through {service} needs Plus. Free syncs through a folder, WebDAV, S3, Git or a shellwing server.
tc5d1e980 = 通过 { $service } 同步需要 Plus。Free 可通过文件夹、WebDAV、S3、Git 或 shellwing 服务器同步。

# macOS installs it with Apple's Command Line Tools, in a dialog of its own.
t4d2669ba = macOS 会通过 Apple 的 Command Line Tools 安装，并弹出单独的对话框。

# Install git…
te826846c = 安装 git…

# Windows installs it with winget, and asks to allow it.
t1f4d87c1 = Windows 会使用 winget 安装，并请求你允许。

# Download git
te5143d09 = 下载 git

# Install it in a terminal, then Connect again:
t6e62c13a = 请在终端中安装，然后重新连接：

# Install a newer git (git-scm.com), then Connect again.
t9a84a209 = 请安装更新版本的 git（git-scm.com），然后重新连接。

# None saved yet.
t0c60ecfc = 尚未保存任何内容。

# {n} saved. | {n} saved.
t2764bcb7 = 已保存 { $n } 项。

# The vault is not open.
t3636924b = 保险库未打开。

# Locked: its passphrase or recovery key opens it.
t351c2ed0 = 已锁定：可用其密码短语或恢复密钥打开。

# Not open.
tcd6d61d0 = 未打开。

# In the system keychain, and kept by a passphrase too.
tc986f88d = 保存在系统钥匙串中，同时受密码短语保护。

# Kept by its passphrase: typed when shellwing starts.
t31c62b2e = 受密码短语保护：shellwing 启动时输入。

# In the system keychain.
te1cb09c0 = 保存在系统钥匙串中。

# Open, but nothing keeps its key: set a passphrase.
teba6e9a1 = 已打开，但其密钥没有任何保护：请设置密码短语。

# Unlock…
tc671ed6b = 解锁…

# Change the passphrase…
t9653b30a = 更改密码短语…

# Set a passphrase…
tc40202f8 = 设置密码短语…

# Lock now
t1aa78686 = 立即锁定

# Ask for it at every start
t1535bdfc = 每次启动时询问

# Remove the passphrase
tc153db4a = 移除密码短语

# Keep it in the system keychain
tc01bbcf0 = 保存在系统钥匙串中

# {m} min
t7eebb6a4 = { $m } 分钟

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until Touch ID or your Mac's password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
ta9231ed4 = shellwing 启动时，以及超过这段时间没有按键或点击时，其窗口会隐藏，直到 Touch ID 或你的 Mac 密码确认是你本人。这是针对忘记锁屏的轻量防护：会话仍在后台继续运行。

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until Windows Hello or your Windows password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
t34186d03 = shellwing 启动时，以及超过这段时间没有按键或点击时，其窗口会隐藏，直到 Windows Hello 或你的 Windows 密码确认是你本人。这是针对忘记锁屏的轻量防护：会话仍在后台继续运行。

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until your login password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
teb40e26b = shellwing 启动时，以及超过这段时间没有按键或点击时，其窗口会隐藏，直到你的登录密码确认是你本人。这是针对忘记锁屏的轻量防护：会话仍在后台继续运行。

# Lock shellwing when away
t7ad7e7d1 = 离开时锁定 shellwing

# Saved passwords and passphrases
t4b07c4a2 = 已保存的密码和密码短语

# Offered for saving after you type one that works, and tried before asking next time. Kept in vault.db, encrypted.
ta9eeda13 = 输入有效的密码或密码短语后会提示保存，下次询问前会先尝试已保存的。加密保存在 vault.db 中。

# Manage…
t4f2e18b6 = 管理…

# The vault's key
td09ac71d = 保险库的密钥

# What opens vault.db. A passphrase keeps it where there is no system keychain (or as well as one); the recovery key always opens it, if the passphrase is forgotten or the keychain loses it.
t6a54a5a7 = 用于打开 vault.db。密码短语可在没有系统钥匙串的地方保护它（也可与钥匙串同时使用）；如果忘记了密码短语或钥匙串丢失了密钥，恢复密钥始终可以打开它。

# From shellwing.app
te789423d = 来自 shellwing.app

# Copies the hosts, settings and vault of the shellwing downloaded from shellwing.app on this Mac: they take the place of what is here when shellwing starts again, and what is here is kept beside them. shellwing.app keeps its own.
t6052b22d = 复制这台 Mac 上从 shellwing.app 下载的 shellwing 的主机、设置和保险库：shellwing 下次启动时会取代这里现有的内容，现有内容则保留在旁边。shellwing.app 会保留它自己的。

# Use the vault from shellwing.app…
t070f28a3 = 使用 shellwing.app 的保险库…

# When the vault is locked, {name} opens it, as its passphrase does (which still works). The fingers enrolled now: adding one stops it, until it is turned on again. Needs a signed build of shellwing.
t056f7fb9 = 保险库锁定时，{ $name } 可将其打开，与密码短语的作用相同（密码短语仍然有效）。仅限当前已录入的指纹：添加新指纹会使其停用，直到再次开启。需要已签名的 shellwing 版本。

# When the vault is locked, {name} (a fingerprint, the face or this device's PIN) opens it, as its passphrase does (which still works). The key is kept by this device's security chip.
t0baa8f35 = 保险库锁定时，{ $name }（指纹、面容或此设备的 PIN）可将其打开，与密码短语的作用相同（密码短语仍然有效）。密钥由此设备的安全芯片保存。

# Unlock with {name}
t7c964cc4 = 使用 { $name } 解锁

# Lock when idle
ta18da274 = 空闲时锁定

# After this long without a key pressed or a click, the vault locks until its passphrase is typed. Only while the system keychain does not hold its key: each start asks for the passphrase then.
tf6c5f76d = 超过这段时间没有按键或点击，保险库会锁定，直到输入其密码短语。仅在系统钥匙串未保存其密钥时生效：此时每次启动都会询问密码短语。

# Open config.toml
t07a52335 = 打开 config.toml

# Filter by name, tag or address
t84bd523e = 按名称、标签或地址筛选

# connected
t54eed4d0 = 已连接

# connecting
t5fb60aa7 = 正在连接

# connection lost
te76d62e9 = 连接中断

# could not connect
t87553579 = 无法连接

# closed
tebee50c5 = 已关闭

# One command, many hosts
t05dcb762 = 一条命令，多台主机

# What AI clients run
t81fb801a = AI 客户端运行的命令

# ACTIONS
t62d7de84 = 操作

# Cmd+click to add or take away
t36133970 = Cmd+click 添加或移除

# Ctrl+click to add or take away
t47785603 = Ctrl+click 添加或移除

# Give to AI…
ta74a1e27 = 授权给 AI…

# Run on the {n} host of {group} | Run on the {n} hosts of {group}
t4ecd858a =
    { $n ->
       *[other] 在 { $group } 的 { $n } 台主机上运行
    }

# No hosts yet
ta58f36ff = 还没有主机

# No host matches.
t2a8f8871 = 没有匹配的主机。

# No hosts yet. Add one, or Host blocks to ~/.ssh/config.
tbbe50baa = 还没有主机。添加一台，或在 ~/.ssh/config 中添加 Host 块。

# Import hosts from another app…
tb00d665f = 从其他应用导入主机…

# Give access to ~/.ssh…
te934cb9e = 允许访问 ~/.ssh…

# + Host
t0e963f08 = + 主机

# + Group
t9585c651 = + 分组

# HOSTS
t0d325d34 = 主机

# New snippet
tff3f7838 = 新建代码片段

# What it does, to find it in the palette
td9b8e02f = 用途说明，便于在命令面板中查找

# A name and a command are needed.
t7f4c69bb = 需要填写名称和命令。

# this snippet
t155d1e08 = 这个代码片段

# Every host
t77846bfe = 所有主机

# A group ▾
tcd864ec5 = 某个分组 ▾

# One host ▾
t1864f915 = 某台主机 ▾

# Offered for
tbafebe63 = 适用于

# No groups yet: make one in the host list.
t31c54e54 = 还没有分组：请在主机列表中创建。

# The palette lists it in panes of those hosts only.
t66336218 = 命令面板仅在这些主机的窗格中列出它。

# (deleted)
tb7bba50b = （已删除）

# + Add
ta0ef59dd = + 添加

# Environments it needs
tebd9fda9 = 所需环境

# {n} variable | {n} variables
te4598f62 =
    { $n ->
       *[other] { $n } 个变量
    }

# It runs in a subshell that has their variables; they go when it ends.
td5ccd9da = 它在带有这些变量的子 shell 中运行；子 shell 结束后变量随之消失。

# Values
t8d4d225b = 值

# from the pane's host
t0607dcd8 = 来自窗格的主机

# asked when it runs
t8ee70b94 = 运行时询问

# {{host}}, {{user}} and {{address}} are filled in; any other {{name}} is asked for when it runs.
t482910da = {"{{"}host{"}}"}、{"{{"}user{"}}"} 和 {"{{"}address{"}}"} 会自动填入；其他 {"{{"}name{"}}"} 会在运行时询问。

# Run it: press Enter after typing it
t32122ee4 = 运行：输入后按 Enter

# Off: it is typed, and waits for you to read it.
t2ccc04b4 = 关闭：只输入命令，等你看过再说。

# {n} line | {n} lines
t5c4bb67a =
    { $n ->
       *[other] { $n } 行
    }

# Run in {pane}
t27e0e0f9 = 在 { $pane } 中运行

# Connect a tab in the main window to run it there.
tc580324f = 在主窗口中连接一个标签页，才能在那里运行。

# {n} byte | {n} bytes
te8f231ba =
    { $n ->
       *[other] { $n } 字节
    }

# {n} MB
t3258fa2a = { $n } MB

# {n} KB
te253ff0c = { $n } KB

# The file's text
t7fb1322b = 文件的文本

# What it is, such as kube prod
t2c4b7067 = 它是什么，例如 kube prod

# It is not text, or longer than {max} KB: replace it from a file instead.
t70f95162 = 它不是文本，或超过 { $max } KB：请改为从文件替换。

# Where it goes: a path from / or from ~/, such as ~/.kube/config.
t2b706ff4 = 放置位置：以 / 或 ~/ 开头的路径，例如 ~/.kube/config。

# Where it goes: a file's path, not a folder's.
t0038f509 = 放置位置：文件的路径，而不是文件夹的路径。

# Permissions: three octal digits, such as 600.
t5dde13fd = 权限：三位八进制数字，例如 600。

# {size}, not text
t5956f56a = { $size }，非文本

# Edit…
t8e7efcd7 = 编辑…

# It goes from the vault, and from your other devices once they sync. Where it was placed, it stays.
t9903435f = 它将从保险库中删除，你的其他设备同步后也会删除。已放置的地方会保留。

# Choose a file…
t28a576c9 = 选择文件…

# {file}: {size}, kept as it is
t9e564235 = { $file }：{ $size }，按原样读取

# Content
tc1679f62 = 内容

# Text up to {edited} is edited here; any file up to {max} can be taken from this computer.
t992520da = 不超过 { $edited } 的文本可在此编辑；不超过 { $max } 的任何文件都可从这台电脑导入。

# Until the tab closes
t5ad5ff54 = 直到标签页关闭

# To stay
t89fb6375 = 保留

# When placed
t82fcea82 = 放置时

# What placing it offers first, for Enter: taken away when the tab closes, or left on the host.
t9867bbe6 = 放置时首先提供的方式（按 Enter 选择）：标签页关闭时移除，或留在主机上。

# The palette offers to place it in panes of those hosts only.
tdc9acac2 = 命令面板只会在这些主机的窗格中提供放置它。

# Where it goes on the host
taf38972d = 在主机上的放置位置

# Permissions
t8700fd83 = 权限

# New config file
td0fa9fed = 新建配置文件

# Edit config file
t56c9aeed = 编辑配置文件

# Category
tafb3e591 = 分类

# The vault's passphrase, to show the values
teecb1d4f = 保险库的密码短语，用于显示值

# No passphrase guards the vault, so anyone at this device can show them. Show the values?
tc7928fa4 = 保险库没有密码短语保护，因此任何使用此设备的人都能显示它们。要显示值吗？

# value
t425ed3ca = 值

# What they are for, such as AWS production
tb620b1e5 = 用途，例如 AWS 生产环境

# {name} is not a variable's name.
tdd2c4c4b = { $name } 不是有效的变量名。

# {name} is there twice.
te1458d84 = { $name } 重复了。

# {name} has no value.
t387a8908 = { $name } 没有值。

# Add a variable: a name and its value.
t6150163b = 添加一个变量：名称和值。

# The clipboard holds no NAME=value lines.
tbf497c49 = 剪贴板中没有 NAME=value 行。

# Not NAME=value: {e}
t65a67e1e = 不是 NAME=value 格式：{ $e }

# needed by {n} snippet | needed by {n} snippets
t79d75da2 =
    { $n ->
       *[other] { $n } 个代码片段需要
    }

# Its variables go from the vault, and from your other devices once they sync. Shells it is loaded in keep them until unloaded.
td2d90383 = 其变量将从保险库中删除，你的其他设备同步后也会删除。已加载它的 shell 会保留这些变量，直到卸载。

# The palette offers to load it in panes of those hosts only.
t67715aad = 命令面板只会在这些主机的窗格中提供加载它。

# Variables
t7996f062 = 变量

# Add a variable
tf53dee25 = 添加变量

# Paste a .env file
tf0c57252 = 粘贴 .env 文件

# A value can take several lines: Enter starts another, {save} saves.
ta46f6540 = 值可以有多行：Enter 换行，{ $save } 保存。

# New environment
tf3955dbc = 新建环境

# Edit environment
t79646cbc = 编辑环境

# sensitive
ta2bd2f4f = 敏感

# Start from the library
t401f9cb9 = 从代码片段库开始

# {n} ready commands for {tools} and more: check a server, back it up, clean it, test it. Pick the ones you want; they become your own snippets, to edit as you like.
tffb7b170 = { $n } 条现成命令，适用于 { $tools } 等：检查服务器、备份、清理、测试。挑选你想要的，它们会成为你自己的代码片段，可随意编辑。

# Open the library
t79d7b3ad = 打开代码片段库

# from the library
td908f0d1 = 来自代码片段库

# from {client}
t541be172 = 来自 { $client }

# typed, not run
td4e41905 = 仅输入，不运行

# with {envs}
tba31f3bb = 使用 { $envs }

# None yet.
t786bc275 = 还没有。

# Library…
t3d769c8c = 代码片段库…

# New snippet…
tec3111a4 = 新建代码片段…

# New environment…
t0c42d278 = 新建环境…

# New config file…
t58dfdc93 = 新建配置文件…

# New note…
tdad71f9d = 新建笔记…

# Variables for the shell, such as an API's keys, kept encrypted in the vault and synced with it. Load one into a pane from the palette ({chord}, under Environments) or the pane's menu, and unload it when done; or let a snippet that needs it have it for itself alone.
t7baa8160 = 供 shell 使用的变量，例如某个 API 的密钥，加密保存在保险库中并随之同步。可从命令面板（{ $chord }，在“环境”下）或窗格菜单将其加载到窗格中，用完后卸载；也可以只让需要它的代码片段单独使用。

# Commands you run often. Run one from the palette ({chord}, then type its name): Enter runs it in the pane, {alt} in every pane of the tab. Kept in the vault, so they sync with your hosts.
tb1ca142d = 常用的命令。从命令面板运行（按 { $chord }，然后输入名称）：Enter 在当前窗格中运行，{ $alt } 在该标签页的所有窗格中运行。保存在保险库中，因此会随主机一起同步。

# Free text, kept encrypted in the vault and synced with it: what a server is for, how to restart it, codes to keep. Each opens in a window of its own, from here or the palette ({chord}, under Notes); plain text or Markdown, saved as you type.
t5a3830ee = 自由文本，加密保存在保险库中并随之同步：服务器的用途、如何重启、需要保存的代码。每条笔记都在独立窗口中打开，可从这里或命令面板（{ $chord }，笔记）打开；纯文本或 Markdown，输入时自动保存。

# Files to place on hosts, such as ~/.kube/config or ~/.aws/credentials, kept encrypted in the vault and synced with it. Place one from the palette ({chord}, under Config files) or the pane's menu: until the tab closes, or to stay.
ta84c0f04 = 要放置到主机上的文件，例如 ~/.kube/config 或 ~/.aws/credentials，加密保存在保险库中并随之同步。可从命令面板（{ $chord }，在“配置文件”下）或窗格菜单放置：直到标签页关闭，或永久保留。

# More in the library: {n} not added yet › | More in the library: {n} not added yet ›
tf7e18b27 =
    { $n ->
       *[other] 代码片段库中还有 { $n } 条未添加 ›
    }

# While loaded, the server can read them
te60c8275 = 加载期间，服务器可以读取它们

# Values are sent with the echo off and kept out of the shell's history, but a shell that has them holds them in its memory: whoever has root on that server, or runs as your user there, can read them until they are unloaded or the shell ends.
t87b5db80 = 值在关闭回显的情况下发送，也不会进入 shell 历史记录，但持有它们的 shell 会将其保存在内存中：在该服务器上拥有 root 权限的人，或以你的用户身份在那里运行的程序，可以在卸载或 shell 结束前读取它们。

# Load them on servers you trust, unload them when done, and prefer keys that expire or can do little, such as short-lived tokens or a role with only what the work needs.
t16991c40 = 请只在你信任的服务器上加载，用完后卸载，并优先使用会过期或权限很小的密钥，例如短期令牌或仅具备工作所需权限的角色。

# A placed file is on the server's disk, with its permissions: whoever has root there can read it until it is removed. Place secrets on servers you trust, until the tab closes.
t1d5d16cc = 放置的文件位于服务器磁盘上，并带有其权限：在该服务器上拥有 root 权限的人在文件被移除前都能读取它。请只在你信任的服务器上放置机密，并且只放到标签页关闭为止。

# {{host}}, {{user}} and {{address}} are filled in for the pane's host; any other {{name}} is asked for when the snippet runs.
t95cfcc45 = {"{{"}host{"}}"}、{"{{"}user{"}}"} 和 {"{{"}address{"}}"} 会按窗格的主机自动填入；其他 {"{{"}name{"}}"} 会在代码片段运行时询问。

# The App Store has no subscription of yours to link.
t9dee58ba = App Store 中没有你可关联的订阅。

# {n} password | {n} passwords
tf07ec59c = { $n } 个密码

# {n} snippet | {n} snippets
t4a5f7c7a = { $n } 个代码片段

# {n} environment | {n} environments
t97db2cda =
    { $n ->
       *[other] { $n } 个环境
    }

# {n} config file | {n} config files
tc9aa46c2 =
    { $n ->
       *[other] { $n } 个配置文件
    }

# {n} note | {n} notes
t9adc29da =
    { $n ->
       *[other] { $n } 条笔记
    }

# NOT SYNCING
t7c7f0ba3 = 未同步

# Your hosts on every device. Just sign in.
t88dd5f11 = 你的主机，在每台设备上。只需登录。

# Hosts, passwords, keys and snippets stay on this computer for now.
td2cff7db = 主机、密码、密钥和代码片段目前只在这台电脑上。

# See shellwing cloud
t88cbb4e0 = 了解 shellwing cloud

# A folder, WebDAV, S3 or Git of your own:
t42ad626a = 使用你自己的文件夹、WebDAV、S3 或 Git：

# Settings › Sync
t6790eaeb = 设置 › 同步

# SYNC
t476c685a = 同步

# Open Settings › Sync
tbef0fba1 = 打开 设置 › 同步

# With {place} · {how}
t9b0b52b1 = { $place } · { $how }

# With {place}
t6c9fa51a = 与 { $place } 同步

# Synced · {when}
ta250b3ba = 已同步 · { $when }

# Set up
t43c06abc = 配置

# Syncing…
t8ad2ae06 = 正在同步…

# Not synced
t4d1a6724 = 未同步

# Paused: the vault is locked
tfff0fb2a = 已暂停：保险库已锁定

# With {place}, once it is open
tf75bc464 = 与 { $place } 同步，待保险库打开后进行

# Sync through {service} needs Plus
t62388dc7 = 通过 { $service } 同步需要 Plus

# Nothing syncs until a key is back. The vault and {place} are left as they are.
t5f79de7f = 在密钥恢复之前，不会同步任何内容。保险库和 { $place } 保持原样。

# Renew
t9a23808e = 续订

# Sync now
ta34dd8fe = 立即同步

# Hosts, saved passwords, keys and snippets follow you to every computer.
t025d99af = 主机、已保存的密码、密钥和代码片段随你到每台计算机。

# Nothing to set up: no folder, no server, no key to type on a new device.
tde7b1d58 = 无需任何设置：在新设备上不用文件夹、不用服务器、不用输入密钥。

# Encrypted on your devices: shellwing never sees your secrets.
t35aecaf3 = 在你的设备上加密：shellwing 永远看不到你的机密信息。

# Create an account
td7f6c093 = 创建账户

# or continue with
t2f60c9bf = 或使用以下方式继续

# Your hosts on every device, through a place you choose.
t4c93dc54 = 通过你选择的位置，让你的主机出现在每台设备上。

# Hosts, saved passwords, keys and snippets follow you to every device.
t692b2012 = 主机、已保存的密码、密钥和代码片段随你到每台设备。

# End-to-end encrypted: everything is encrypted on your device, with your vault's key, before it leaves.
t8c0f4059 = 端到端加密：所有内容在离开你的设备之前，都会用保险库的密钥在设备上加密。

# The place keeps only encrypted files: neither it nor whoever runs it sees a host, a password or a key.
tfb9f74c2 = 那个位置只保存加密后的文件：无论它还是运营它的人，都看不到任何主机、密码或密钥。

# Rather not keep it yourself?
t616f184a = 不想自己保管？

# shellwing cloud keeps it for you: sign in on each device, and that is all. Still end-to-end encrypted.
t81dee99e = shellwing cloud 替你保管：在每台设备上登录即可。仍然端到端加密。

# shellwing cloud is coming: signing in opens with it.
t8de35792 = shellwing cloud 即将推出：届时将开放登录。

# {n} host · coming soon | {n} hosts · coming soon
t08904d1a = { $n } 台主机 · 即将推出

# unlimited · coming soon
t7c4d88dd = 不限数量 · 即将推出

# just now
ta715ef0f = 刚刚

# a minute ago
t85ac693d = 1 分钟前

# {n} minute ago | {n} minutes ago
t6c7302d6 = { $n } 分钟前

# an hour ago
t84377069 = 1 小时前

# {n} hour ago | {n} hours ago
t137b052e = { $n } 小时前

# {n} day ago | {n} days ago
tb9fa7744 = { $n } 天前

# Find a tab: host, user, title
t187bd0b5 = 查找标签页：主机、用户、标题

# {n} tab | {n} tabs
t09a24eca = { $n } 个标签页

# {n} pane | {n} panes
tb53e7b62 = { $n } 个窗格

# this tab
tfd01d10a = 此标签页

# Tab {number}
te154cf6f = 标签页 { $number }

# No tab matches.
t9b01e94e = 没有匹配的标签页。

# ↑↓ choose
t983339a6 = ↑↓ 选择

# Enter go to it
td90b12ab = Enter 转到

# Cmd+W close it
t6246d272 = Cmd+W 关闭

# Ctrl+W close it
t82a6adaf = Ctrl+W 关闭

# Find
t3e1cd17a = 查找

# Invalid pattern
t5b9dcaca = 无效的模式

# No results
tdd4785bc = 无结果

# {current} of {total}{more}
ta6206114 = { $current }/{ $total }{ $more }

# {total} found{more}
t59fb4764 = 找到 { $total }{ $more } 个

# ↓ Back to bottom (Shift+End)
t5a2b7304 = ↓ 回到底部（Shift+End）

# A full-screen program is running in this pane: leave it, then try again.
t20301272 = 此窗格中正在运行全屏程序：请先退出，然后重试。

# Removed {n} file. | Removed {n} files.
t0f179fa4 =
    { $n ->
       *[other] 已移除 { $n } 个文件。
    }

# Not kept: {e}
tc12e4203 = 未保存：{ $e }

# {path} stays when the tab closes.
t4d349d57 = 标签页关闭后 { $path } 仍会保留。

# {n} file stays when the tab closes. | {n} files stay when the tab closes.
t500558bd =
    { $n ->
       *[other] 标签页关闭后 { $n } 个文件仍会保留。
    }

# What was there before is {path}.
td07a4718 = 原来的文件现在是 { $path }。

# {name} is loaded into this shell.
t5bc879d1 = { $name } 已加载到此 shell。

# Log saved: {path}
tcc43a8d9 = 日志已保存：{ $path }

# Logging to {path}
td2342a94 = 正在记录到 { $path }

# Cannot log: {e}
tb673f869 = 无法记录：{ $e }

# Saved as HTML: {path}
t21558f46 = 已保存为 HTML：{ $path }

# Saved as text: {path}
t17977298 = 已保存为文本：{ $path }

# Keep
t555cbe68 = 保留

# logging
t897ecb9e = 正在记录

# listening
t77104bea = 接收输入

# Installing {key} on {host}…
t9e6d8462 = 正在将 { $key } 安装到 { $host }…

# the connection ended
t36d02558 = 连接已断开

# {key} is installed on {host}.
t4ae79143 = { $key } 已安装到 { $host }。

# {host} has {key} already.
t12a2b3c2 = { $host } 上已有 { $key }。

# {key} was not installed on {host}: {why}
t25610553 = { $key } 未能安装到 { $host }：{ $why }

# Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this computer: allow it only if you trust them.
t108152c1 = 已连接，但未采用组织集合中这些主机所要求的设置。这些设置由可编辑该集合的人设定，并会在这台电脑上生效：仅在你信任他们时才允许。

# Not now
t2c3d6fce = 暂不

# Allow and reconnect
t6f3784ee = 允许并重新连接

# {key} is installed on {host}. Sign in to {host} with it from now on?
ta04e62fb = { $key } 已安装到 { $host }。今后使用它登录 { $host } 吗？

# Use it for {host}
t704df588 = 用于 { $host }

# Match case (Alt+C)
t692d685e = 区分大小写（Alt+C）

# Regular expression (Alt+R)
tc1b10302 = 正则表达式（Alt+R）

# Drop to type their paths
t65840017 = 松开以输入它们的路径

# Drop to upload to {dir}
ta7f589b0 = 松开以上传到 { $dir }

# Drop to upload to the home folder
t1514f805 = 松开以上传到主文件夹

# The Files panel browses a server over SFTP; this pane is a shell on this computer.
t0e83f1c9 = “文件”面板通过 SFTP 浏览服务器；此窗格是本机上的 shell。

# Saved in the vault.
t0d69c4e6 = 已保存到保险库。

# Save the password for {target} in the vault?
tceb19137 = 将 { $target } 的密码保存到保险库？

# Save the passphrase of {key_path} in the vault?
tc75d3456 = 将 { $key_path } 的密码短语保存到保险库？

# The host key for {host} has changed.
t1e510d66 = { $host } 的主机密钥已更改。

# If the server was reinstalled or its key replaced, trust the new key. If you do not know why it changed, do not: someone may be between you and the server, reading what you send.
t26f8b8a1 = 如果服务器重装过或更换了密钥，请信任新密钥。如果你不清楚它为何变化，请不要信任：可能有人位于你和服务器之间，读取你发送的内容。

# Known
t3f42d62c = 已知

# {old}  (known_hosts line {line})
t8797a1b8 = { $old }  （known_hosts 第 { $line } 行）

# Now
t8b3dc597 = 当前

# Trust the new key and connect
t48aebd90 = 信任新密钥并连接

# Not trusted: {e}
tdfcff622 = 未信任：{ $e }

# Connection lost. Trying again in {seconds} s (attempt {attempt} of {attempts}).
t63f1b6c3 = 连接已断开。{ $seconds } 秒后重试（第 { $attempt } 次，共 { $attempts } 次）。

# Gave up after {n} attempt. Enter tries again. | Gave up after {n} attempts. Enter tries again.
t446dfb2c = 尝试 { $n } 次后放弃。按 Enter 重试。

# Connection lost. Enter tries again.
t1ca41f48 = 连接已断开。按 Enter 重试。

# {why}. Enter starts it again.
tcad1f44f = { $why }。按 Enter 重新启动。

# {why}. Enter reconnects.
t9788f089 = { $why }。按 Enter 重新连接。

# Could not connect. Enter tries again.
tfbba91f8 = 无法连接。按 Enter 重试。

# Stop (Esc)
t47aaed65 = 停止（Esc）

# Start again (Enter)
tbfd489be = 重新启动（Enter）

# Reconnect (Enter)
t06029ac3 = 重新连接（Enter）

# Font size {size}
t3fc7bcbc = 字体大小 { $size }

# The pasted text could run commands. Paste again within 5 s to send it anyway.
t6e9aeddb = 粘贴的文本可能会执行命令。5 秒内再次粘贴即可照常发送。

# Logging stopped: {e}
t435e7ac0 = 记录已停止：{ $e }

# Command Palette…
t14aa6ff7 = 命令面板…

# Snippets…
t2b3c5b61 = 代码片段…

# Load Environment…
td34b2cc0 = 加载环境…

# Place Config File…
t49f82f0c = 放置配置文件…

# Keep a File in the Vault…
t25c07703 = 将文件保存到保险库…

# Keep {names} on the host
t80142336 = 将 { $names } 保留在主机上

# Remove {names}
t4efeb00b = 删除 { $names }

# Unload {names}
t362b9a48 = 卸载 { $names }

# Find…
t1ecb565a = 查找…

# Hide Files
t55bc30ae = 隐藏文件面板

# Browse Files (SFTP)
tf41b1da0 = 浏览文件（SFTP）

# Forward a Port…
te7550adc = 转发端口…

# Save Output as Text…
tffbf1682 = 将输出保存为文本…

# Save Output as HTML…
t30c151b0 = 将输出保存为 HTML…

# with colors
te0d866bb = 带颜色

# Stop Logging
td281e470 = 停止记录

# Start Logging
t72c41b76 = 开始记录

# Stop AI Reading This Pane
t9880e65f = 停止让 AI 读取此窗格

# Let AI Read This Pane…
ta9b9606a = 让 AI 读取此窗格…

# Split Right
t50db06c1 = 向右拆分

# Split Down
t1165de29 = 向下拆分

# Close Pane
t21a947cf = 关闭窗格

# {client} may read this pane · {n} min left
ta9958111 = { $client } 可读取此窗格 · 剩余 { $n } 分钟

# {client} wants to reach {host}, whose host key is not in known_hosts: AI activity has it, waiting for you.
tb7c4470c = { $client } 想连接 { $host }，但其主机密钥不在 known_hosts 中：它已在 AI 活动中等你确认。

# {client} wants to run a command on {host}: AI activity has it, waiting for you.
tc4369c9f = { $client } 想在 { $host } 上运行一条命令：它已在 AI 活动中等你确认。

# Paused: {client} waits until you let it go on.
t56154080 = 已暂停：{ $client } 会一直等待，直到你让它继续。

# {client} is using this tab: {n} command so far. | {client} is using this tab: {n} commands so far.
ta805a0f4 =
    { $n ->
       *[other] { $client } 正在使用此标签页：目前已运行 { $n } 条命令。
    }

# Let it go on
t6f36d148 = 继续

# Take access back
td619baa7 = 收回访问权限

# No AI client is let in yet: Settings › AI adds one.
tdabeeb56 = 尚未添加 AI 客户端：在 设置 › AI 中添加。

# Let an AI client read this pane for {n} minutes?
t5bc3e821 = 让 AI 客户端读取此窗格 { $n } 分钟？

# It reads the pane's text: what programs printed, and what you typed at the prompt. It types nothing. You can stop it at any time.
tbabe0f81 = 它会读取窗格的文字：程序的输出，以及你在提示符处输入的内容。它不会输入任何东西。你随时可以停止。

# Config files · {category}
t59edc3e9 = 配置文件 · { $category }

# placed: Enter places it again
taf8f6d41 = 已放置：按 Enter 再次放置

# {name} · {size} · permissions {mode}
ta22bb64e = { $name } · { $size } · 权限 { $mode }

# Where on {host}
t0f76d445 = 在 { $host } 上的位置

# Cannot place {name}: {e}
t1383f29b = 无法放置 { $name }：{ $e }

# Replace the one placed here until the tab closes
t5ca1c37e = 替换此处已放置的文件，直到标签页关闭

# What was there before still comes back when the tab closes.
t55130ddc = 之前的文件会在标签页关闭时恢复。

# Keep the one placed here
t840a8b5a = 保留此处已放置的文件

# It stays when the tab closes.
tb2bc8f3b = 标签页关闭后它仍会保留。

# {path} holds it already.
t3ec4172b = { $path } 已包含它。

# Place it to stay
t698a38cf = 放置并保留

# Place it until the tab closes
t19537c52 = 放置到标签页关闭为止

# Then it is taken away.
t1302797a = 之后它会被移除。

# Replace it, keeping the old one
tc95f7291 = 替换，并保留旧文件

# As {path}
tfb10a76a = 为 { $path }

# Replace it
t1e17fc0c = 替换

# The one there now is gone.
t7fa127b9 = 现有的文件将消失。

# Replace the file there until the tab closes
t7e646019 = 替换那里的文件，直到标签页关闭

# The one there now is set aside, and comes back when the tab closes.
t8c121382 = 现有的文件会被移到一旁，并在标签页关闭时恢复。

# {path} is there already…
td716b366 = { $path } 已存在…

# Place at {path}…
tdcc97a76 = 放置到 { $path }…

# Placed {name} at {path} until the tab closes.
t59328aae = 已将 { $name } 放置到 { $path }，直到标签页关闭。

# Placed {name} at {path}.
tfce33e2b = 已将 { $name } 放置到 { $path }。

# Took away {n} config file left here from before. | Took away {n} config files left here from before.
ta674430e =
    { $n ->
       *[other] 已移除之前遗留的 { $n } 个配置文件。
    }

# Left {path} as it is: it changed since it was placed.
tccbb9d92 = { $path } 保持原样：它在放置后已被更改。

# Kept encrypted as a config file, for this host, up to {max} KB.
tf7742770 = 加密保存为此主机的配置文件，最多 { $max } KB。

# A file on {host} to keep in the vault
t63904f7b = { $host } 上要保存到保险库的文件

# Kept {path} in the vault: see Settings › Config files.
t8589664d = 已将 { $path } 保存到保险库：请参阅 设置 › 配置文件。

# Removing the config files placed…
tbd123099 = 正在移除已放置的配置文件…

# shellwing {plan} is yours on this device.
t747af1aa = 此设备已启用 shellwing { $plan }。

# The license key is removed from this device.
t30d0a5c0 = 已从此设备移除许可证密钥。

# The vault is not open: open it to keep a license key.
tf741233b = 保险库未打开：请打开它以保存许可证密钥。

# Cannot keep the license key: {e}
t38dd3fb5 = 无法保存许可证密钥：{ $e }

# Open a tab first
t6460fddf = 请先打开一个标签页

# Connect first
t0b55252f = 请先连接

# Notes for {host}
ta77bd589 = { $host } 的笔记

# Notes · {category}
tbb112cdf = 笔记 · { $category }

# The window closed.
t26993482 = 窗口已关闭。

# its collection's settings for {names} wait until you allow them, on a tab to it
t3306232b = 其集合的 { $names } 设置需先在连接到它的标签页中允许

# Stop and close
tb789bdac = 停止并关闭

# Close the tab?
tc626ae98 = 关闭标签页？

# It is still running: closing stops it on the hosts it has not ended on.
t853369a2 = 仍在运行：关闭会在尚未结束的主机上将其停止。

# the system's package manager
t11465c20 = 系统包管理器

# the App Store
ta8cbd72e = App Store

# the Microsoft Store
t1df799a1 = Microsoft Store

# shellwing {version} is out: {by} updates it ({command}).
t270e30ba = shellwing { $version } 已发布：通过 { $by } 更新（{ $command }）。

# shellwing {version} is out: {by} updates it.
t34c8e3f2 = shellwing { $version } 已发布：通过 { $by } 更新。

# No folder to download to.
t2bfc1370 = 没有可用于下载的文件夹。

# shellwing {version} is ready: it is installed when you quit, or now with Restart.
t4cc4357e = shellwing { $version } 已就绪：退出时安装，或点击“重新启动”立即安装。

# Restart to update
tbbbbda26 = 重启以更新

# Update available
t676409df = 有可用更新

# Downloading… {got} of {total}
taee668c2 = 正在下载… { $got } / { $total }

# Downloading… {got}
t4873b921 = 正在下载… { $got }

# New host…
t13806b73 = 新建主机…

# Manage access…
t4003f650 = 管理访问权限…

# Give its key…
t5f2231e7 = 发放密钥…

# Secrets to change…
tdba41f83 = 需更改的机密…

# shellwing reads your SSH config and keys from this folder, and adds the hosts you trust to known_hosts.
tca1caced = shellwing 会从这个文件夹读取你的 SSH 配置和密钥，并把你信任的主机加入 known_hosts。

# shellwing syncs your vault through this folder.
t43080182 = shellwing 通过这个文件夹同步你的保险库。

# shellwing keeps session logs in this folder.
t376f3374 = shellwing 把会话日志存在这个文件夹。

# shellwing copies your hosts, settings and vault from this folder, shellwing.app's. shellwing.app keeps them too.
tf6a02287 = shellwing 会从这个文件夹（shellwing.app 的文件夹）复制你的主机、设置和保险库。shellwing.app 也会保留它们。

# Copied. Quit shellwing and open it again: it opens with the vault from shellwing.app.
t3d64bce0 = 已复制。退出 shellwing 再重新打开，就会使用 shellwing.app 的保险库。

# Copied, without its key: quit shellwing and open it again, then open the vault with its passphrase or recovery key.
tc0528c95 = 已复制，但没有它的密钥：退出 shellwing 再重新打开，然后用密码短语或恢复密钥打开保险库。

# Over SSH only
t14e43465 = 仅限 SSH

# Snippets · {category}
t85f58d76 = 代码片段 · { $category }

# Enter · Alt+Enter: {n} pane | Enter · Alt+Enter: {n} panes
t3bbceccc = Enter · Alt+Enter：{ $n } 个窗格

# Snippet library…
tff254ce3 = 代码片段库…

# {n} ready command to add | {n} ready commands to add
t134e12f0 =
    { $n ->
       *[other] { $n } 条可添加的现成命令
    }

# Open a tab first · Alt+Enter: add…
tcd0bb8f7 = 请先打开一个标签页 · Alt+Enter：添加…

# Enter types it · Alt+Enter: add…
t7556b445 = Enter 输入 · Alt+Enter：添加…

# Library · {tool}
t8f5c1ee7 = 代码片段库 · { $tool }

# Open a tab first: a snippet runs in the focused pane.
t45260fd2 = 请先打开一个标签页：代码片段在选中的窗格中运行。

# in this pane
t57139bb8 = 在此窗格中

# in {n} pane | in {n} panes
tca97c422 = 在 { $n } 个窗格中

# {snippet} · {panes} · {name} ({at} of {total})
t6748f755 = { $snippet } · { $panes } · { $name }（{ $at }/{ $total }）

# Will run
teaaf5750 = 将运行

# An environment this needs was deleted: edit the snippet.
tb37e7456 = 此片段需要的某个环境已被删除：请编辑该代码片段。

# loaded: Enter loads it again
t1a97d76a = 已加载：按 Enter 可再次加载

# Split the tab first: there is one pane to type in.
t72699bd1 = 请先拆分标签页：当前只有一个窗格可输入。

# Close the pane?
tf2b43783 = 关闭窗格？

# The connection to {one} is open; closing ends it.
t7958d376 = 与 { $one } 的连接处于打开状态；关闭将断开连接。

# {n} connection is open; closing ends it. | {n} connections are open; closing ends them.
tbac763bb = { $n } 个连接处于打开状态；关闭将断开这些连接。

# Not allowed: {e}
t839d4e8b = 未能允许：{ $e }

# Cannot open a terminal: {e}
t3ffc1c98 = 无法打开终端：{ $e }

# shellwing cannot lock here: this system has no way to ask that it is you.
t222eeef4 = shellwing 无法在此锁定：此系统无法确认是你本人。

# A connection is open; quitting closes it.
tf3732b18 = 有一个连接处于打开状态；退出将关闭它。

# {n} connection is open; quitting closes it. | {n} connections are open; quitting closes them.
td41065cb = { $n } 个连接处于打开状态；退出将关闭这些连接。

# Restart
t2f44ed8c = 重新启动

# Restart to install the update?
tdab4b0cf = 重新启动以安装更新？

# Quit shellwing?
tfa31f588 = 退出 shellwing？

# Syncing the notes before quitting…
tb66945de = 正在退出前同步笔记…

# Choose a host on the left to connect.
tf7759ebb = 在左侧选择一台主机以连接。

# Unlock the vault…
tdf659182 = 解锁保险库…

# Snippets, environments and config files are in it.
t1646a763 = 代码片段、环境和配置文件都在其中。

# Another tab to {title}
ta46c00f0 = 再开一个连接到 { $title } 的标签页

# Split right, to {title}
tef0930dc = 向右拆分，连接到 { $title }

# Split down, to {title}
tfe6ae2e4 = 向下拆分，连接到 { $title }

# Close the tab
t1c6c1637 = 关闭标签页

# Stop typing in every pane
tfa86f71a = 停止在所有窗格中输入

# Type in every pane of this tab
t047bdf97 = 在此标签页的所有窗格中输入

# All {count} tabs, by host…
t4780291e = 全部 { $count } 个标签页，按主机…

# Find in {title}…
t9f86553f = 在 { $title } 中查找…

# Save the output of {title} as text…
t8947128e = 将 { $title } 的输出保存为文本…

# Save the output of {title} as HTML, with colors…
t1c2d8b8c = 将 { $title } 的输出保存为 HTML（带颜色）…

# Stop logging {title}
t87730020 = 停止记录 { $title }

# Log {title} to a file
t2f1b2b25 = 将 { $title } 记录到文件

# Hide the files
td567c539 = 隐藏文件面板

# Files on {title}
t13c5bc91 = { $title } 上的文件

# Forward a port through {title}…
t9f033387 = 通过 { $title } 转发端口…

# Unload environment: {names}
tbe80f7b5 = 卸载环境：{ $names }

# Run on hosts…
t8ceaeff0 = 在主机上运行…

# Change theme…
t85a401b4 = 更换主题…

# Hide the host list
td7560c88 = 隐藏主机列表

# Show the host list
t4754a8f9 = 显示主机列表

# Saved passwords and passphrases…
tdfc17c92 = 已保存的密码和密码短语…

# Lock the vault
tc05449a1 = 锁定保险库

# Lock shellwing
ta4580143 = 锁定 shellwing

# Sync now with {place}
t8aad97ad = 立即与 { $place } 同步

# Secrets to change in {name}…
t6dbdbc5f = { $name } 中需更改的机密…

# Somebody who lost access could read them
t19bcc0de = 已失去访问权限的人可以读取它们

# Manage access to {name}…
t56bf0afe = 管理 { $name } 的访问权限…

# Who may connect, edit or manage it
t63fb49f5 = 谁可以连接、编辑或管理它

# Give the key of {name}…
t57ffca8e = 发放 { $name } 的密钥…

# To the people granted it who wait for it
tee158d1d = 发给已获授权并在等待的人

# Sync passwords with a folder…
t74de6b57 = 与文件夹同步密码…

# Sync passwords with a server…
tc73a9bf6 = 与服务器同步密码…

# Restart to install shellwing {version}
taadea299 = 重新启动以安装 shellwing { $version }

# shellwing {version} is out…
tab699ac8 = shellwing { $version } 已发布…

# Check for updates
t70ad7706 = 检查更新

# New group…
t2c0113fa = 新建分组…

# Undo import from {app}
t971f8deb = 撤销从 { $app } 的导入

# Edit host {name}…
te6b404e6 = 编辑主机 { $name }…

# Edit hosts.toml
tbfa1762c = 编辑 hosts.toml

# Edit config.toml
tf108a14d = 编辑 config.toml

# No snippet for this host: add one in Settings › Snippets.
tdd2847bb = 此主机没有代码片段：请在 设置 › 代码片段 中添加。

# No config file for this host: add one in Settings › Config files.
t4b38a37d = 此主机没有配置文件：请在 设置 › 配置文件 中添加。

# No environment for this host: add one in Settings › Environments.
t1b95315b = 此主机没有环境：请在 设置 › 环境 中添加。

# This host uses the theme `{t}` from hosts.toml; change it there.
td55512c8 = 此主机使用 hosts.toml 中的主题 `{ $t }`；请在那里修改。

# Synced {n} change from other devices. | Synced {n} changes from other devices.
tffe9e6a0 = 已从其他设备同步 { $n } 项更改。

# A note was changed on two devices: the other version is kept as {title}.
t9024ea9c = 一条笔记在两台设备上都被修改了：另一个版本已保留为 { $title }。

# {n} note was changed on two devices: the other version is kept beside it. | {n} notes were changed on two devices: the other versions are kept beside them.
tbe970732 = { $n } 条笔记在两台设备上都被修改了：另一个版本已分别保留在旁边。

# Somebody lost access to {name}: its key is replaced. Change what they could read: Secrets to change in {name}, in the palette.
t6b22b8e8 = 有人已失去对 { $name } 的访问权限：其密钥已更换。请更改对方可读取的内容：在命令面板中使用“{ $name } 中需更改的机密”。

# Somebody lost access to {name}: its key is replaced.
t189f91dc = 有人已失去对 { $name } 的访问权限：其密钥已更换。

# Another device started over at {place}: this device stopped syncing there. Connect again in Settings › Sync to join the vault there.
tc6181798 = 另一台设备已在 { $place } 重新开始:此设备已停止同步到那里。请在“设置 › 同步”中重新连接,以加入那里的保险库。

# Sync: {e}
t8cb8c8c3 = 同步：{ $e }

# The other device refused to let this one in.
t1d4ed983 = 另一台设备拒绝了此设备加入。

# No device let this one in within 10 minutes. Ask again, or use the recovery key.
t410f845d = 10 分钟内没有设备允许此设备加入。请重新请求，或使用恢复密钥。

# Pairing: {e}
te7df26f8 = 配对：{ $e }

# Let {device} into this vault?
tfab743ab = 允许 { $device } 加入此保险库？

# It gets everything the vault holds: passwords, keys, snippets and hosts. Approve only if {device} shows the code {code}.
tc6029096 = 它将获得保险库中的所有内容：密码、密钥、代码片段和主机。仅当 { $device } 显示代码 { $code } 时才批准。

# Approve
te6edf55a = 批准

# The vault is locked
t78b7a6ee = 保险库已锁定

# Its passphrase opens it, or its recovery key (13 groups of four). Esc leaves it locked: Unlock the vault, in the palette, asks again.
t5eb207c8 = 可用其密码短语或恢复密钥（13 组，每组 4 个字符）打开。按 Esc 保持锁定：在命令面板中选择“解锁保险库”可再次询问。

# The system keychain lost the vault's key
t444b9525 = 系统钥匙串丢失了保险库的密钥

# Its recovery key (13 groups of four) opens it, and puts the key back in the keychain.
ta628efeb = 其恢复密钥（13 组，每组 4 个字符）可以打开它，并将密钥放回钥匙串。

# {name} is asking
ta753cd6b = { $name } 正在请求

# Or type the passphrase here.
tb78be92d = 或在此输入密码短语。

# The vault's passphrase, or its recovery key
t81044cdb = 保险库的密码短语或恢复密钥

# The recovery key
tbaa8dc18 = 恢复密钥

# The vault is open.
t3773d56a = 保险库已打开。

# Not opened that way: {e}
t7693053c = 未能以此方式打开：{ $e }

# Type it again
ta4c19926 = 再次输入

# To be sure of it.
te7d01782 = 以确保无误。

# There is no system keychain to keep the vault's key
t04970b55 = 没有可保存保险库密钥的系统钥匙串

# A passphrase keeps it instead: you type it when shellwing starts. At least {min} characters. Esc: no saved passwords, keys or sync this time.
t2fd0f1b3 = 改用密码短语保护：shellwing 启动时输入。至少 { $min } 个字符。按 Esc：本次不使用已保存的密码、密钥和同步。

# A passphrase for the vault
t25841dd8 = 保险库的密码短语

# It opens the vault where the system keychain cannot. At least {min} characters.
tf7ebf632 = 在系统钥匙串无法打开保险库时用它打开。至少 { $min } 个字符。

# Easy to guess: strength {strength} of 4
tfef8d16e = 容易猜到：强度 { $strength }/4

# Someone with this computer's files could find it and open the vault. Type it again to keep it, or type a stronger one instead: several unrelated words work well.
t1c53c624 = 拿到这台电脑文件的人可能猜出它并打开保险库。再次输入即可保留，或改为输入更强的密码短语：多个不相关的单词效果很好。

# For this computer only
t74f54351 = 仅限这台电脑

# It keeps the vault's key here, and never leaves it. What syncs is sealed with other keys: the recovery key, and the sync passphrase if one is set.
t2b0ec831 = 它在这里保护保险库的密钥，且永远不会离开这台电脑。同步的数据由其他密钥封存：恢复密钥，以及已设置的同步密码短语。

# A passphrase
tf2500b30 = 密码短语

# That does not open it: {e}.
tdcd34ef8 = 无法打开：{ $e }。

# The vault stays locked: {e}
t05ea3b39 = 保险库仍处于锁定状态：{ $e }

# Too short: at least {min} characters.
tff7b3675 = 太短：至少需要 { $min } 个字符。

# The two were not the same.
t60aece29 = 两次输入不一致。

# Recovery key
t02904a59 = 恢复密钥

# Enter copies
t4cc7b1ae = Enter 复制

# Write this key down and keep it safe.
t86925e9b = 请记下此密钥并妥善保管。

# It opens the vault if the passphrase is forgotten; Settings › Vault shows it again.
t1de04861 = 忘记密码短语时可用它打开保险库；可在“设置 › 保险库”中再次查看。

# The vault is ready; its passphrase keeps it.
t41eb3235 = 保险库已就绪，由密码短语保护。

# The passphrase opens the vault too now.
tb612b2c2 = 现在密码短语也能打开保险库。

# No passphrase set: {e}
t41c038bf = 未设置密码短语：{ $e }

# A passphrase that joins new devices
tde75a705 = 用于加入新设备的密码短语

# Typed on a new device that syncs the same folder, instead of the recovery key. Anyone who can read the folder can try to guess it: four or more unrelated words, at least {min} characters.
t703339bb = 在同步同一文件夹的新设备上输入，代替恢复密钥。任何能读取该文件夹的人都可以尝试猜测：请使用四个或更多不相关的单词，至少 { $min } 个字符。

# A sync passphrase
ta0a73805 = 同步密码短语

# {place} lets a passphrase join its vault
t2ac4c55f = { $place } 允许用密码短语加入其保险库

# The one set on a device that syncs (Settings › Sync). Secrets saved here are kept and merged.
t14a40721 = 即在某台同步设备上设置的密码短语（“设置 › 同步”）。此处保存的机密信息会保留并合并。

# The sync passphrase
t9fb2f5f5 = 同步密码短语

# Too easy to guess (strength {strength} of 4; 3 is needed). Several unrelated words work well.
tb51562c6 = 太容易猜到（强度 { $strength }/4，需要达到 3）。多个不相关的单词效果很好。

# Not set: this device does not sync.
t3aadb1e5 = 未设置：此设备未同步。

# Setting the sync passphrase…
tbf6d3ccf = 正在设置同步密码短语…

# New devices can join with the sync passphrase now.
t2bd178bc = 新设备现在可以使用同步密码短语加入。

# Not set: {e}
t8229a0e7 = 未设置：{ $e }

# Joining…
taa884c51 = 正在加入…

# Cannot join: {e}
t6d9d6813 = 无法加入：{ $e }

# Approve it on a device that syncs
t70c052c8 = 在同步设备上批准

# That device asks whether to let this one in; you check both show the same code.
tb533a5e4 = 该设备会询问是否允许此设备加入；请核对两边显示的代码是否相同。

# Type the recovery key
te9ca27fa = 输入恢复密钥

# The 13 groups of four from when syncing started.
t23f96b77 = 开始同步时显示的 13 组 4 字符代码。

# Type the sync passphrase
t8cd53b17 = 输入同步密码短语

# The one a device that syncs set to let new devices join.
taf23bf2b = 由某台同步设备设置、用于允许新设备加入的密码短语。

# Start over here
taae11fcb = 在这里重新开始

# Delete the vault there, for every device, and sync this one instead.
t2f052f15 = 删除那里的保险库(对所有设备),改为同步这个保险库。

# {folder} holds a vault from another device: join it
t3ef84906 = { $folder } 中有另一台设备的保险库：加入它

# It is deleted for every device. The devices that sync there stop syncing, and join the vault from here again. What each device holds stays on it.
t4724ef65 = 它会对所有设备删除。同步到那里的设备会停止同步,并从这里重新加入保险库。每台设备上的内容仍会保留在该设备上。

# Delete and start over
t09c44b27 = 删除并重新开始

# Delete the vault at {place}?
tf1213c1e = 要删除 { $place } 的保险库吗?

# Starting over…
t977f653f = 正在重新开始…

# Cannot sync: {e}
td3aecb42 = 无法同步：{ $e }

# Code {code}
t0e7c074b = 代码 { $code }

# {device} asks whether to let this device in. Approve there if it shows this same code.
t24c15ff5 = { $device } 正在询问是否允许此设备加入。如果它显示相同的代码，请在那台设备上批准。

# Waiting for a device that syncs
t6e41520f = 正在等待同步设备

# Open shellwing on a device that syncs this folder: it asks whether to let this one in. Esc cancels.
ted2b04ee = 在同步此文件夹的设备上打开 shellwing：它会询问是否允许此设备加入。按 Esc 取消。

# Sync with this folder
t8eb0599a = 与此文件夹同步

# Cannot keep the password: {e}
tcf7fa2ce = 无法保存密码：{ $e }

# it is still opening
tdc19bf2a = 仍在打开中

# Cannot sync: the vault: {why}.
tad5847da = 无法同步：保险库：{ $why }。

# This vault synced with another Microsoft account here
t2a5f6a77 = 此保险库曾在这里与另一个 Microsoft 账户同步

# Your devices sync through one Microsoft account's OneDrive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t09c91085 = 你的设备通过同一个 Microsoft 账户的 OneDrive 同步。如果你指的是之前使用的账户,请改用该账户登录;{ $account } 是另一个账户,你的其他设备不在那里。

# Not connected: another Microsoft account.
teaa1105d = 未连接：另一个 Microsoft 账户。

# This vault synced with another Dropbox account here
t6eac4fcd = 此保险库曾在这里与另一个 Dropbox 账户同步

# Your devices sync through one Dropbox account. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t6eefe9fd = 你的设备通过同一个 Dropbox 账户同步。如果你指的是之前使用的账户,请改用该账户登录;{ $account } 是另一个账户,你的其他设备不在那里。

# Not connected: another Dropbox account.
t50118333 = 未连接：另一个 Dropbox 账户。

# This vault synced with another Google account here
t034ab2ca = 此保险库曾在这里与另一个 Google 账号同步

# Your devices sync through one Google account's Drive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t081948c0 = 你的设备通过同一个 Google 账号的云端硬盘同步。如果你指的是之前使用的账号,请改用该账号登录;{ $account } 是另一个账号,你的其他设备不在那里。

# Not connected: another Google account.
t49ca10e8 = 未连接：另一个 Google 账号。

# Use {account}
t6031bd93 = 使用 { $account }

# Connecting to {place}…
tea99befd = 正在连接到 { $place }…

# What the vault keeps there is encrypted, but anyone can see how many hosts it holds and when your devices sync. A private repository is safer.
t5376e59a = 保险库存放在那里的内容是加密的，但任何人都能看到其中有多少台主机，以及你的设备何时同步。私有仓库更安全。

# Use another repository
tbbd1ade5 = 使用其他仓库

# Anyone can read this repository
t8df04abb = 任何人都能读取此仓库

# Not connected: anyone can read this repository.
t649a5b7d = 未连接：任何人都能读取此仓库。

# Connecting…
t4d2cf951 = 正在连接…

# The vault: {why}.
t775cecf8 = 保险库：{ $why }。

# Joined: this device syncs with {place}.
t8992145b = 已加入：此设备现在与 { $place } 同步。

# Cannot save where the vault syncs: {e}
t7eec807c = 无法保存到保险库的同步位置：{ $e }

# {folder} holds a vault from another device.
tccddb8cb = { $folder } 中有另一台设备的保险库。

# Type its recovery key to share it. Secrets saved here are kept and merged.
t7915bff9 = 输入其恢复密钥以共享该保险库。此处保存的机密信息会保留并合并。

# That recovery key does not open it.
t2418fa69 = 该恢复密钥无法打开它。

# Check each group of four; letters and case do not need to be exact.
t6a984230 = 请检查每组 4 个字符；易混淆的字符和大小写不必完全准确。

# Recovery key: XXXX-XXXX-…
t931d6f73 = 恢复密钥：XXXX-XXXX-…

# Connected
t7bf69370 = 已连接

# Other hosts · connected first
t63758b2c = 其他主机 · 已连接的在前

# Install {key} on…
t80b2a794 = 将 { $key } 安装到…

# {key} goes on here once connected.
t02f786c3 = 连接后会将 { $key } 安装到这里。

# no config directory
t33e2c7cb = 没有配置目录

# {host} signs in with {key} from now on.
t054dfae0 = 今后 { $host } 将使用 { $key } 登录。

# Cannot edit hosts.toml: {e}
t917924da = 无法编辑 hosts.toml：{ $e }

# Saved {name}.
t966c9f6d = 已保存 { $name }。

# Collections need syncing with a shellwing server.
t2c569ab8 = 集合需要与 shellwing 服务器同步。

# Cannot list who waits: {e}
t27666c65 = 无法列出等待者：{ $e }

# Fingerprint {fingerprint}: compare it with the one on their Profile page, then give.
te5720513 = 指纹 { $fingerprint }：请与对方个人资料页面上的指纹核对，然后再发放。

# Suspended in the organization: they can have it once they are back.
t52d41370 = 已在组织中停用：恢复后即可获得。

# Has no encryption key yet: they sync the shellwing app with the server once.
t7c7319f3 = 尚无加密密钥：需要对方将 shellwing 应用与服务器同步一次。

# Everybody with access holds the key.
td9e661ee = 所有有权访问的人都已持有密钥。

# Give the key of {name} to whom?
t2cdda213 = 将 { $name } 的密钥发放给谁？

# Cannot read who has access: {e}
t5566362d = 无法读取谁有访问权限：{ $e }

# {permission}, a group
t7a59c6dc = { $permission }，组

# Grant somebody…
td007775d = 授予某人访问权限…

# A person or a group of the organization
tf1974207 = 组织中的个人或组

# Who has access to {name}
t7a73df49 = 谁有权访问 { $name }

# Owner: has Manage already
t430fba35 = 所有者：已拥有“管理”权限

# Suspended: has it once active again
td816223c = 已停用：恢复后即可获得

# A group: everybody in it
t185fe798 = 组：其中的所有人

# Everybody of the organization has access already.
t65fbe8e5 = 组织中的所有人都已有访问权限。

# Grant {name} to whom?
tc1a460bb = 将 { $name } 的访问权限授予谁？

# {detail} · now
t9ca9aebd = { $detail } · 当前

# Take access away
t095b309e = 撤销访问权限

# The collection gets a new key, which they never have
tf16d52b6 = 集合将获得一个新密钥，对方永远无法得到

# What may {who} do in {name}?
tcfce5912 = { $who } 可以在 { $name } 中做什么？

# {who} no longer has access to {name}.
tc39eb663 = { $who } 已不再有权访问 { $name }。

# {who} has {permission} on {name} now.
tf84e42da = { $who } 现在拥有 { $name } 的“{ $permission }”权限。

# {who} has {permission} on {name}. Give them its key once they wait for it: Give the key of {name}, in the palette.
t73393a50 = { $who } 拥有 { $name } 的“{ $permission }”权限。对方等待密钥时，请发放给对方：在命令面板中使用“发放 { $name } 的密钥”。

# Access was not changed: {e}
tdf3aeb2c = 访问权限未更改：{ $e }

# All changed: take this list away
tc0346301 = 已全部更改：移除此清单

# Change each where it is used, then here in the collection.
t4e94b74c = 先在每个使用之处更改，再在此集合中更改。

# Somebody who lost access to {name} could read these: change them
t4bd96d3f = 已失去 { $name } 访问权限的人可以读取这些：请更改它们

# {name} has the key of {collection} now.
t4dd83f7b = { $name } 现在已持有 { $collection } 的密钥。

# The key was not given: {e}
t9260982f = 密钥未发放：{ $e }

# Saved the group {name}.
t58507cbd = 已保存分组 { $name }。

# Deleted the group {name}.
t2dbe70db = 已删除分组 { $name }。

# Imported {n} host from {app}. | Imported {n} hosts from {app}.
t57e0e370 = 已从 { $app } 导入 { $n } 台主机。

# {n} left out. | {n} left out.
t96ae7881 = 已略过 { $n } 项。

# The palette can undo it.
t21bfdf84 = 可以在命令面板中撤销。

# The import from {app} is undone.
t5f37b9b7 = 已撤销从 { $app } 的导入。

# Session logs need Plus.
t02e04eec = 会话日志需要 Plus。

# Port 8080 here reaches localhost:80 as the server sees it.
t51796bc3 = 本机的 8080 端口可访问服务器视角下的 localhost:80。

# Port 9000 on the server reaches localhost:3000 here.
t79226dc9 = 服务器上的 9000 端口可访问本机的 localhost:3000。

# A SOCKS proxy on port 1080 here; connections go out from the server.
t8be5905e = 本机 1080 端口上的 SOCKS 代理；连接从服务器发出。

# For this tab, until it is closed
tfe049b9e = 仅用于此标签页，直到其关闭

# To forward on every connection, add it to the host's forward list in hosts.toml.
te97c1f00 = 若要每次连接都转发，请将其添加到 hosts.toml 中该主机的转发列表。

# Syncing. Write this key down and keep it safe.
t967ce868 = 正在同步。请记下此密钥并妥善保管。

# The key of the synced vault.
te0a56fe7 = 已同步保险库的密钥。

# Another device needs it to join; it also opens the vault if this device is lost.
ta32e11fd = 其他设备加入时需要它；如果此设备丢失，它也能打开保险库。

# the vault is still opening
t0cf7277a = 保险库仍在打开中

# No saved passwords: {why}.
tf97d3647 = 没有已保存的密码：{ $why }。

# Password for {target}
t2cd4c302 = { $target } 的密码

# Enter to forget
t7512451f = Enter 忘记

# Passphrase of {key_path}
t328fcceb = { $key_path } 的密码短语

# Cannot read the vault: {e}
taee646ba = 无法读取保险库：{ $e }

# Nothing saved yet: after a password works, the pane offers to save it.
t586cd916 = 尚未保存任何内容：密码验证通过后，窗格会提示保存。

# Pairing cancelled.
t9bf01ace = 配对已取消。

# Cannot take the list away: {e}
t65900621 = 无法移除清单：{ $e }

# Forgotten.
te8ff7bb9 = 已忘记。

# Theme: {name}
ted8446cd = 主题：{ $name }

# Cannot read the key: {e}
t744465b3 = 无法读取密钥：{ $e }

# the system keychain does not hold the vault's key: without a passphrase, only the recovery key would open it
td554dbfe = 系统钥匙串中没有保险库的密钥：如果没有密码短语，只有恢复密钥能打开它

# The vault opens with the system keychain alone now.
t5426fdee = 现在仅凭系统钥匙串即可打开保险库。

# Passphrase kept: {e}.
tcc4fe4d2 = 密码短语已保留：{ $e }。

# Presence
t834965a4 = 本人验证

# {name} opens the vault now, as its passphrase does.
t30f109d1 = { $name } 现在可以打开保险库，与密码短语的作用相同。

# {name} no longer opens the vault.
t92f8fdac = { $name } 不再能打开保险库。

# The vault is locked.
tc91b8040 = 保险库已锁定。

# The vault cannot lock: the system keychain opens it, or it has no passphrase.
t2e6801fd = 保险库无法锁定：系统钥匙串可打开它，或它没有密码短语。

# The vault's key is out of the system keychain: each start asks for the passphrase.
tc8dd0fb9 = 保险库的密钥已从系统钥匙串移除：每次启动都会询问密码短语。

# The key stays in the keychain: {e}.
tdbb24cfc = 密钥仍保留在钥匙串中：{ $e }。

# New devices join with the recovery key, or by approving them.
t4b5eba19 = 新设备可通过恢复密钥或经批准加入。

# Not stopped: {e}
t3ea0b584 = 未停止：{ $e }

# The system keychain keeps the vault's key now.
tbdfd4327 = 系统钥匙串现在保存保险库的密钥。

# Stopped syncing. What is there and the secrets here are kept.
t4ba0ed42 = 已停止同步。同步位置中的内容和此处的机密信息均保留。

# Cannot create the file: {e}
te92446ce = 无法创建文件：{ $e }

# No config directory.
t16df9b1f = 没有配置目录。

# The vault locked: {n} minute without use. | The vault locked: {n} minutes without use.
t9abc648a = 保险库已锁定：{ $n } 分钟未使用。

# Passwords cannot be saved: {p}
t1ce3459e = 无法保存密码：{ $p }

# this computer
t7d16e2ca = 此计算机

# Local terminal
t50537e20 = 本地终端

# Typing goes to {listening} of {n} pane. Click a pane's badge to leave it out or bring it back. | Typing goes to {listening} of {n} panes. Click a pane's badge to leave it out or bring it back.
t3023d2ae = 输入将发送到 { $n } 个窗格中的 { $listening } 个。点击窗格的标记可将其排除或重新加入。

# Stop ({keys})
t6ae11828 = 停止（{ $keys }）

# This computer
tfa0d176a = 此计算机

# Favorites
t7c2c53ba = 收藏

# read only
t0d7ec241 = 只读

# waiting for its key
tb827ed42 = 等待密钥

# Shared · {org}
t280d0e57 = 共享 · { $org }

# Shared
teb0bbef4 = 共享

# find a host, connect, run an action
t4b795631 = 查找主机、连接、执行操作

# a new tab
t8ed35e75 = 新建标签页

# close the tab
teb891a97 = 关闭标签页

# next tab
ta7702de7 = 下一个标签页

# go to a tab
tf70ede40 = 转到标签页

# show or hide the host list
t9489dcc2 = 显示或隐藏主机列表

# Choose a host on the left to connect
t8354c717 = 在左侧选择一台主机以连接

# or press {keys} to find one, or to connect to user@host
t4f67c373 = 或按 { $keys } 查找主机，或连接到 user@host

# Added by {client}, {date}
t54bde893 = 由 { $client } 添加，{ $date }

# Connects to its hosts; cannot change them
t316bd4ec = 连接到其中的主机；不能更改它们

# Changes its hosts
t8d9014d3 = 更改其中的主机

# Manage
td7aff116 = 管理

# Edits, grants access and gives the key
t7c52884e = 编辑、授予访问权限并发放密钥

# Shared in {org}: everybody granted it sees its hosts, end-to-end encrypted.
t2b0a441e = 在 { $org } 中共享：所有获得访问权限的人都能看到其主机，端到端加密。

# Shared in an organization: everybody granted it sees its hosts, end-to-end encrypted.
tb7742f20 = 在组织中共享：所有获得访问权限的人都能看到其主机，端到端加密。

# Runs a command on this computer to connect: {command}
tb315c6bd = 在这台电脑上运行命令以建立连接：{ $command }

# Goes through {hosts} first, as this computer knows them
t819b0018 = 先经过 { $hosts }（按这台电脑上的设置）

# Forwards ports: {forward}
tde2adb5a = 转发端口：{ $forward }

# Lets the host use your ssh-agent while connected
t848bef88 = 连接期间允许主机使用你的 ssh-agent

# Lets its programs open windows here and read your keyboard (trusted X11)
ted3d4c0e = 允许其程序在此打开窗口并读取你的键盘输入（受信任的 X11）

# Lets its programs open windows here (X11)
t7d003faa = 允许其程序在此打开窗口（X11）

# Takes the host's key the first time without asking you
tbda4f1d9 = 首次连接时不询问就接受主机的密钥

# Types a command into its shell once connected: {command}
t0a40f947 = 连接后在其 shell 中输入命令：{ $command }

# Name: another host has this name.
tcf956656 = 名称：已有其他主机使用此名称。

# Alias: another host uses this.
t6d4194b8 = 别名：已有其他主机使用此别名。

# The command is {size} KB; {max} KB at most.
ta78b9fbd = 命令为 { $size } KB；最多 { $max } KB。

# {name}: a name takes {max} characters at most.
t190cce46 = { $name }：名称最多 { $max } 个字符。

# {name} is {size} KB; a value takes {max} KB at most.
t8a0064ca = { $name } 为 { $size } KB；每个值最多 { $max } KB。

# {count} variables; {max} at most.
t1c9f770c = 共 { $count } 个变量；最多 { $max } 个。

# The variables come to {size} KB; {max} KB at most.
tdbf76954 = 变量合计 { $size } KB；最多 { $max } KB。

# The file is {size} KB; {max} KB at most.
tf2bc7ef2 = 文件为 { $size } KB；最多 { $max } KB。

# The note is {size} KB; {max} KB at most.
td5e1ea7c = 笔记为 { $size } KB；最多 { $max } KB。

# The image is {size} KB; {max} KB at most.
t7bb41ed9 = 图片为 { $size } KB；最多 { $max } KB。

# The note's images come to {size} MB; {max} MB at most.
t085c57f3 = 笔记的图片共 { $size } MB；最多 { $max } MB。

# Not an image that can be kept: a PNG or a JPEG.
tccae79a4 = 不是可保存的图片：仅支持 PNG 或 JPEG。

# The shell did not take the variables: it is not at its prompt, or not a POSIX shell (sh, bash, zsh).
ta1a9b215 = shell 未接受这些变量：它不在提示符处，或不是 POSIX shell（sh、bash、zsh）。

# It has no variables.
t0993a534 = 它没有变量。

# With the ones loaded, that comes to {size} KB; a shell takes {max} KB at most: unload one first.
t3883bd87 = 加上已加载的，共 { $size } KB；一个 shell 最多 { $max } KB：请先卸载一个。

# Server
t6d7302f2 = 服务器

# Database
tf09430d8 = 数据库

# Web
t72645431 = 网页

# Container
tb23d4718 = 容器

# Firewall
tce907b11 = 防火墙

# Router
t922ed124 = 路由器

# Storage
t34eddf06 = 存储

# Home network
t674f73a8 = 家庭网络

# Compute
t5bc0161a = 计算

# Mail
t53707c4e = 邮件

# Desktop
t64215c53 = 台式机

# Bastion
tad4e4b8f = 跳板机

# Test
t2ffcbe05 = 测试

# Sync through a folder, WebDAV, S3, Git or a shellwing server; up to {count} hosts given to AI.
tdb330614 = 通过文件夹、WebDAV、S3、Git 或 shellwing 服务器同步；最多 { $count } 台主机授权给 AI。

# Sync through Google Drive, OneDrive, iCloud and Dropbox too, and AI and session logs without limits.
t6ac3c7f4 = 还可通过 Google Drive、OneDrive、iCloud 和 Dropbox 同步，AI 和会话日志不限量。

# Plus, with shellwing cloud.
tec960429 = Plus 的全部功能，外加 shellwing cloud。

# Pro for an organization, by the person.
td589724e = 面向组织的 Pro，按人计费。

# Trial, until {day}
te47bf0ad = 试用，至 { $day }

# Until {day}
t78539927 = 至 { $day }

# Ended {day}: it keeps working until {until}.
taa03ef53 = 已于 { $day } 到期：在 { $until } 前仍可使用。

# Ended {day}: Free since {since}.
t2339fb55 = 已于 { $day } 到期：自 { $since } 起为 Free。

# This is not a valid shellwing license key.
tb120175c = 这不是有效的 shellwing 许可证密钥。

# this device syncs with no shellwing server: connect one in Settings › Sync
t10561845 = 此设备未与任何 shellwing 服务器同步：请在“设置 › 同步”中连接一个

# this device is not signed in to the server: connect again in Settings › Sync
t0ce953a7 = 此设备未登录服务器：请在“设置 › 同步”中重新连接

# every host
t444612de = 所有主机

# changes arrive at once
tef9f1437 = 更改即时送达

# connecting; checked every minute meanwhile
t58ac831c = 正在连接；在此期间每分钟检查一次

# checked every 30 seconds while open
t2933ae50 = 打开时每 30 秒检查一次

# busy; checked again in {n} minute | busy; checked again in {n} minutes
tb198727a =
    { $n ->
       *[other] 繁忙；{ $n } 分钟后再次检查
    }

# checked every minute
tb90fdfdb = 每分钟检查一次

# its password is not saved on this device: connect again in Settings › Sync
td2fdfc60 = 此设备上未保存其密码：请在“设置 › 同步”中重新连接

# {title} (from {device})
t63a0d436 = { $title }（来自 { $device }）

# {title} (from another device)
t0e55da75 = { $title }（来自另一台设备）

# hosts not synced: {e}
te7d5212e = 主机未同步：{ $e }

# settings not synced: {e}
tf8592ea2 = 设置未同步：{ $e }

# settings not written: {e}
t60f438b7 = 设置未写入：{ $e }

# hosts not written: {e}
t00f3a4eb = 主机未写入：{ $e }

# Where it goes: a file's path from / or from ~/, such as ~/.kube/config.
t37ca034c = 放置位置：以 / 或 ~/ 开头的文件路径，例如 ~/.kube/config。

# Nothing is at {path}.
ta5cf42ea = { $path } 处没有任何内容。

# This host is not one of yours to change.
t0f1f752a = 这台主机不是你的，无法更改。

# This host runs a command after connecting: add tmux to it in the host's settings.
t0885207b = 这台主机连接后会运行一条命令：请在主机设置中把 tmux 加入该命令。

# They do not wait for its key any more.
tf982de37 = 对方已不再等待密钥。

# Address: an address is needed.
t3f9c8dd7 = 地址：必须填写地址。

# Address: no spaces.
t1a9d2c69 = 地址：不能包含空格。

# Alias: no spaces.
t240468fd = 别名：不能包含空格。

# Port: 1 to 65535.
t48e7bff2 = 端口：1 到 65535。

# User: no spaces.
t7b146164 = 用户：不能包含空格。

# Key: choose a key.
t96503d0f = 密钥：请选择密钥。

# Keepalive: seconds, 0 to 3600 (0: none).
t868fa0cd = 保活：秒数，0 到 3600（0：不启用）。

# Jump: a host cannot jump through itself.
tf5b576a7 = 跳板：主机不能通过自身跳转。

# Forward {forward}: {e}
t575e8c34 = 转发 { $forward }：{ $e }

# the password for {target}
t33a923dd = { $target } 的密码

# the passphrase of {path}
t847f4536 = { $path } 的密码短语

# A full-screen program is running: leave it, then try again.
t1dca493f = 正在运行全屏程序：请先退出，然后重试。

# iCloud did not send a sign-in back: sign in again.
t74f14cc8 = iCloud 没有发回登录:请重新登录。

# Another device started over at {place}: this phone stopped syncing there. Connect again to join the vault there.
tcf615a6b = 另一台设备已在 { $place } 重新开始:此手机已停止同步到那里。请重新连接,以加入那里的保险库。

# iCloud is not available here.
t7f6937e9 = 此处无法使用 iCloud。

# The vault is locked: open it in Settings, under Vault.
t7c6654d9 = 保险库已锁定：请在“设置”的“保险库”中打开。

# A native SSH client for iPhone, iPad, Android, Linux, macOS and Windows.
tbe5acf9e = 适用于 iPhone、iPad、Android、Linux、macOS 和 Windows 的原生 SSH 客户端。

# Copied
t8dc21305 = 已复制

# Unlock shellwing
t25d6e4bc = 解锁 shellwing

# {biometry} or your passcode unlocks it.
t22b7de26 = 可使用 { $biometry } 或你的设备密码解锁。

# Your passcode unlocks it.
t22c93782 = 可使用你的设备密码解锁。

# {n} session stays connected underneath. | {n} sessions stay connected underneath.
t8f2f0709 =
    { $n ->
       *[other] 仍有 { $n } 个会话在后台保持连接。
    }

# iCloud is restricted on this device.
tbb1215bb = 此设备上的 iCloud 受到限制。

# iCloud is not available right now: check that you are signed in, in the Settings app.
t5bc6f50e = 目前无法使用 iCloud：请在“设置”App 中确认你已登录。

# This device is not signed in to iCloud: sign in in the Settings app, then try again.
t5e3a886e = 此设备未登录 iCloud：请在“设置”App 中登录，然后重试。

# No config files yet: files kept in the vault (a kubeconfig, an .npmrc), placed on a host from a session.
t773e80be = 还没有配置文件：配置文件是保存在保险库中的文件（例如 kubeconfig、.npmrc），可从会话中放置到主机上。

# stays
t6210bca9 = 保留

# Placed to stay
t326d488a = 放置后保留

# Placed, it stays when the session ends.
t596dc3ba = 放置后，会话结束时它仍会保留。

# Placed, it is taken away when the session ends.
tcb169849 = 放置后，会话结束时它会被移除。

# Binary, {size}: kept as it is.
td3506722 = 二进制文件，{ $size }：按原样保存。

# Replace from Files…
t910b03ca = 从“文件”替换…

# Only a text file can be imported here.
t94955dee = 此处只能导入文本文件。

# Permissions: three digits from 0 to 7, such as 600.
tad710134 = 权限：三位 0 到 7 的数字，例如 600。

# No config files for this host. Keep them in Library › Files.
t31aa06de = 此主机没有配置文件。请在“资料库 › 文件”中保存。

# Place a config file
t2bd139bb = 放置配置文件

# Replace the one placed until the session ends
t72427900 = 替换已放置的文件，直到会话结束

# Place it until the session ends
tf442be28 = 放置到会话结束为止

# Replace it until the session ends
t96406163 = 替换，直到会话结束

# Cannot place {name}: {error}
t816e11b0 = 无法放置 { $name }：{ $error }

# {name} is at {path} until the session ends.
t10182ed5 = { $name } 已放置到 { $path }，直到会话结束。

# {name} is at {path}.
t3b2e2230 = { $name } 已放置到 { $path }。

# If the vault syncs, it goes from your other devices too.
t3c800198 = 如果保险库正在同步，它也会从你的其他设备上删除。

# The folder and everything in it are deleted on {host}.
t200fdede = 将删除 { $host } 上的此文件夹及其中的所有内容。

# It is deleted on {host}.
td57ed776 = 将从 { $host } 上删除它。

# Upload from Files…
t3efaa7bd = 从“文件”上传…

# Hidden files
t3f0de492 = 隐藏文件

# Add
t9dc3aa14 = 添加

# Make
t486bedcf = 创建

# Download the folder
t1c6b8ca2 = 下载此文件夹

# Keep in the vault
t08dcb490 = 保存到保险库

# Copy the path
t095d064e = 复制路径

# A name without /, please.
t7055c52a = 请输入不含 / 的名称。

# Making {name}…
t431597d3 = 正在创建 { $name }…

# Renaming…
t87125000 = 正在重命名…

# Deleting {name}…
ta17d02e6 = 正在删除 { $name }…

# {name} deleted.
tf36570a5 = 已删除 { $name }。

# Downloading {name}…
t49917320 = 正在下载 { $name }…

# Opening {name}…
t24b03450 = 正在打开 { $name }…

# Uploading {name}…
t763593ef = 正在上传 { $name }…

# Uploading {n} item… | Uploading {n} items…
t4d21b20c =
    { $n ->
       *[other] 正在上传 { $n } 项…
    }

# {name} uploaded.
t0b81da1e = 已上传 { $name }。

# {n} item uploaded. | {n} items uploaded.
tbf7cc840 =
    { $n ->
       *[other] 已上传 { $n } 项。
    }

# Keeping {name}…
tbb0f5ffb = 正在保存 { $name }…

# {name} is in the vault: Library › Files.
t71be4d4c = { $name } 已保存到保险库：见“资料库 › 文件”。

# {path} changed on {host} since it was opened.
ta4924204 = { $path } 在打开后已在 { $host } 上被更改。

# Replace it with this
tf329d9b0 = 用此版本替换

# Not saved: {error}
t2fe29775 = 未保存：{ $error }

# A host's own theme wins over its group's. Choose the group in a host's editor to put the host in it.
t3ff468c2 = 主机自身的主题优先于其分组的主题。在主机编辑器中选择该分组，即可将主机加入其中。

# Delete {group}?
t6801beba = 删除 { $group }？

# Delete {group}? Its {n} host stays, in no group. | Delete {group}? Its {n} hosts stay, in no group.
t8d5eff39 =
    { $n ->
       *[other] 删除 { $group }？其中的 { $n } 台主机会保留，但不再属于任何分组。
    }

# No color
te96206b1 = 无颜色

# as the server says
ta204abe7 = 由服务器决定

# Alias
t22e1f2f7 = 别名

# Make a key for this host
tfc47113a = 为此主机生成密钥

# Make a key for {host}
tc4091336 = 为 { $host } 生成密钥

# {name} is new: the host does not have it yet. Connect once another way (a password), then install it from the session's menu.
t14c6a565 = { $name } 是新密钥：主机上还没有它。请先用其他方式（密码）连接一次，然后从会话菜单中安装它。

# Tries the keys in the vault, then asks for a password, like ssh.
t4c5dd8b2 = 先尝试保险库中的密钥，再询问密码，与 ssh 相同。

# A key file of another device: this phone signs in with the vault's keys.
t85abc601 = 另一台设备上的密钥文件：此手机使用保险库中的密钥登录。

# Uses the keys in an ssh-agent: a desktop's; a phone has none.
t4b96b415 = 使用 ssh-agent 中的密钥：仅桌面设备有，手机上没有。

# Add a jump
t16c79e2d = 添加跳板

# Straight to the host. A jump goes through another host first (a bastion).
t31e98c98 = 直接连接到主机。跳板会先经由另一台主机（堡垒机）。

# Favorite: listed first
t7bd2a9c8 = 收藏：排在最前

# Keep the shell on the host (tmux)
ta3e2fb16 = 在主机上保留 shell（tmux）

# In tmux, a connection made again finds the same shell, its programs still running: the phone may lose it in the background. tmux has to be on the host; without it, the shell is as usual.
t6b4d9cba = 使用 tmux 时，重新连接会回到同一个 shell，其中的程序仍在运行：手机在后台可能会断开连接。主机上需要有 tmux；没有它，shell 照常工作。

# Host keys
t2f5a3205 = 主机密钥

# As in Settings
t46210079 = 跟随设置

# Accept new ones
tc99d0b88 = 接受新密钥

# Known ones only
t2234971d = 仅限已知密钥

# Keepalive (s)
t13e524f5 = 保活（秒）

# as in Settings
tf8e77e19 = 跟随设置

# Another session
t4d6f66b8 = 再开一个会话

# Edit {name}
t4688b082 = 编辑 { $name }

# Waiting for somebody who manages it to give you its key.
t42b71640 = 正在等待该集合的管理者向你发放密钥。

# Add a host
t38d39c8f = 添加主机

# A collection has a new key
t0dc9c1a6 = 某个集合有了新的密钥

# Somebody lost access to {name}: its key is replaced. Change what they could read: they are listed above your hosts.
t4672bd05 = 有人已失去对 { $name } 的访问权限：其密钥已更换。请更改对方可读取的内容：它们列在你的主机上方。

# Add one with +, or sync the hosts of your other devices.
tceb03600 = 用 + 添加，或同步你其他设备上的主机。

# Give
t1978793c = 发放

# Give the key to {name}?
t51bb693b = 将密钥发放给 { $name }？

# Permission
t9bc44a22 = 权限

# Access saved. Anybody newly granted waits for the key: give it from the key button.
tffdfd275 = 已保存访问权限。新获授权的人会等待密钥：请通过密钥按钮发放。

# Access saved.
t59c55f0a = 已保存访问权限。

# The connection was lost: the shell it opened again is a new one, and what ran in the old one has stopped.
tdd6ae665 = 连接已中断：重新打开的 shell 是新的，旧 shell 中运行的内容已停止。

# Turn it on for this host
tc65b7761 = 为此主机开启

# On {host}, with its package manager:
t835c083f = 在 { $host } 上，用它的包管理器：

# On the host, as its system installs it:
t8201e0c7 = 在主机上，按其系统的安装方式：

# Type it into the shell
t6e43a7cd = 输入到 shell

# Type the first one into the shell
ta492c163 = 将第一条输入到 shell

# Typed into the shell: press Enter to run it.
td263f566 = 已输入到 shell：按 Enter 运行。

# Install tmux
tb7e0554e = 安装 tmux

# Or another program
tffd505cb = 或其他程序

# Put its command in the host's Run after connecting.
t90547ea2 = 将其命令放入主机的“连接后运行”。

# Don't suggest it for this host
t7fbbe969 = 不再为此主机建议

# From the next connection, {host} opens in tmux.
t79539125 = 从下次连接起，{ $host } 将在 tmux 中打开。

# the Keychain said {status}
tc1738579 = 钥匙串返回了 { $status }

# Envs
tf645a165 = 环境

# Part
te3596034 = 栏目

# Library
ta8532270 = 资料库

# No snippets yet. Make one with +, or sync those of your other devices.
tf81b77f9 = 还没有代码片段。用 + 新建，或同步你其他设备上的代码片段。

# No snippets for this host.
tbf3767c5 = 此主机没有代码片段。

# Browse the snippet library
t63787b2e = 浏览代码片段库

# Filter snippets
tbb9b10c7 = 筛选代码片段

# Offered
t2bd643c4 = 适用于

# Everywhere
t327a596f = 所有主机

# Group: {group}
t0d904ce9 = 分组：{ $group }

# Host: {host}
t3fb3f6b3 = 主机：{ $host }

# Press Enter after it
te4ce8331 = 输入后按 Enter

# Command
tc67c8f52 = 命令

# {{name}} asks for a value when it runs; {{host}}, {{user}} and {{address}} come from the session.
td02256f4 = {"{{"}name{"}}"} 会在运行时询问值；{"{{"}host{"}}"}、{"{{"}user{"}}"} 和 {"{{"}address{"}}"} 来自会话。

# Runs with
te90c2175 = 运行时使用的环境

# Their variables are given to it alone, in a subshell, without showing their values.
t4ef64333 = 其变量只在子 shell 中单独提供给它，且不显示变量值。

# No environments yet: variables kept in the vault, loaded into a session's shell without showing their values.
tbcdba796 = 还没有环境：环境是保存在保险库中的变量，可加载到会话的 shell 中，且不显示其值。

# Hide values
tab6d76ed = 隐藏值

# Show values
t68f568ba = 显示值

# NAME=value, a line. A name with nothing after = keeps the value it has.
tae47acf2 = 每行一个 NAME=value。= 后为空的名称保留原有的值。

# Values shown hide again after a minute, or when you leave the app.
t9608e14a = 显示的值会在一分钟后，或你离开应用时再次隐藏。

# Not shown, of several lines: {names}. The desktop shows them.
tf0ef55de = 因有多行而未显示：{ $names }。桌面版可以显示它们。

# Show the values of {name}
t02678451 = 显示 { $name } 的值

# No notes yet.
t4be168d5 = 还没有笔记。

# Untitled
t2e35a678 = 无标题

# this host
t4b4cbe3d = 此主机

# Delete this note?
t9d3e3253 = 删除这条笔记？

# Filter notes
tde67183a = 筛选笔记

# Markdown
tf651116c = Markdown

# Show a sensitive note
t905684dd = 显示敏感笔记

# For hosts…
t4d6ecc3d = 适用主机…

# Insert an image…
t2d3653b2 = 插入图片…

# Note
t1440c15d = 笔记

# That image cannot be read.
tc5fceb9b = 无法读取该图片。

# For hosts
t350fa483 = 适用主机

# Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your Mac counts here too.
t19519013 = 通过你的 Apple 账户付款，并持续续订，直到你在 App Store 取消。在 Mac 上购买的 Plus 在这里也有效。

# Bold
t45768d96 = 粗体

# Italic
t8db0c08d = 斜体

# Strikethrough
t2504f1e4 = 删除线

# Code
t795db914 = 代码

# Link
t8e08e589 = 链接

# Heading
tfc3003b5 = 标题

# Table
td70ceb7f = 表格

# Outdent
ta6a77b16 = 减少缩进

# Indent
t5f8d60db = 增加缩进

# Undo
t71fd4acf = 撤销

# Redo
t7412e5e9 = 重做

# Hide the keyboard
t5cadc433 = 隐藏键盘

# Not done
t0f88a146 = 未完成

# Image
t590ca79a = 图片

# Tip
t1d97162a = 提示

# Important
tc93c9dc5 = 重要

# Warning
t37c4fc8f = 警告

# Caution
tec06ed06 = 注意

# No sessions open
t483ac645 = 没有打开的会话

# Open one from Hosts.
t7a72807e = 请从“主机”中打开一个。

# Sessions
tb69a8aec = 会话

# Connect again
t05dc6981 = 重新连接

# {n} minute | {n} minutes
tf77c9aaa =
    { $n ->
       *[other] { $n } 分钟
    }

# Lock
t71b42d62 = 锁定

# When shellwing starts, and after this long in the background, it hides until {biometry} or your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
taaa2c58c = shellwing 启动时，以及在后台超过这段时间后，它会隐藏，直到 { $biometry } 或你的设备密码确认是你本人。这是针对手机未锁屏的轻量防护：会话仍在后台继续运行。

# When shellwing starts, and after this long in the background, it hides until your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
t5b7bea20 = shellwing 启动时，以及在后台超过这段时间后，它会隐藏，直到你的设备密码确认是你本人。这是针对手机未锁屏的轻量防护：会话仍在后台继续运行。

# This phone has no passcode, so nothing could ask that it is you.
td366e372 = 此手机未设置设备密码，因此无法确认是你本人。

# As the phone
t8ad2f046 = 跟随手机

# Text size
t2c041143 = 文字大小

# History
t7d96597f = 历史记录

# Sessions opened after a change take it. A pinch on the terminal sizes its text too; the size is this phone's own.
tde3581cd = 更改后新打开的会话才会采用。在终端上双指捏合也可调整文字大小；该大小仅对此手机生效。

# New host keys
t48a98987 = 新主机密钥

# Accept them
t2dd33559 = 接受

# Refuse them
t2483aa25 = 拒绝

# Every {n} second | Every {n} seconds
t0877f108 =
    { $n ->
       *[other] 每 { $n } 秒
    }

# Connections
t25db363e = 连接

# A host's own, in its editor, wins. A key that changed is always refused: forget the host in Known hosts to accept its new one.
t25360db5 = 主机在其编辑器中的设置优先。已更改的密钥始终会被拒绝：请在“已知主机”中忘记该主机，以接受其新密钥。

# iOS stops an app soon after it leaves the screen, and its connections with it. Reconnect makes a lost one again by itself, waiting longer each time, and at once when you come back; a host's shell kept in tmux (in its editor) is found as it was.
t8012e2b7 = iOS 会在应用离开屏幕后不久将其停止，连接也随之断开。“重新连接”会自动恢复断开的连接，每次等待更久，你回来时立即连接；保留在 tmux 中的主机 shell（在主机编辑器中设置）会保持原样。

# SSH keys
t7e7cad2b = SSH 密钥

# Saved passwords
tcdae5fca = 已保存的密码

# The vault is opening…
t12986dd4 = 保险库正在打开…

# Passwords and keys, encrypted on this phone; its key is in the iOS Keychain, on this phone only.
t8cae68cf = 密码和密钥加密保存在此手机上；其密钥位于 iOS 钥匙串中，仅保存在此手机上。

# Configuration
t1a5ee459 = 配置

# hosts.toml, in the app's own folder
tcdaeae19 = hosts.toml，位于应用自己的文件夹中

# Problem
t448c5c7c = 问题

# No host keys known yet: a host's is kept the first time you connect.
ta5bda1d5 = 还没有已知的主机密钥：首次连接时会保存主机的密钥。

# A hashed name
t97c138ac = 已哈希的名称

# Forget the key of {host}?
t25034152 = 忘记 { $host } 的密钥？

# It is shown to check again the next time you connect.
t51c13890 = 下次连接时会再次显示，供你核对。

# Filter by name
tbcb12ca7 = 按名称筛选

# {n} snippet added: run it from a session's Snippets key. | {n} snippets added: run them from a session's Snippets key.
tcc9793a7 =
    { $n ->
       *[other] 已添加 { $n } 个代码片段：可在会话中通过“代码片段”键运行。
    }

# Asked when it runs: {names}. Once added, it is yours to edit.
t2b67b8d3 = 运行时询问：{ $names }。添加后它就归你了，可以随意编辑。

# None yet: add one in Library › Envs.
te4d214e4 = 暂无：请在 资料库 › 环境 中添加。

# Picked
t71962a99 = 已选

# shellwing may not use that folder.
t39f14b58 = shellwing 无权使用该文件夹。

# This phone syncs there now. The recovery key opens the vault on your other devices: write it down.
t237ca793 = 此手机现在会同步到那里。恢复密钥可在你的其他设备上打开保险库：请把它记下来。

# Place
t9ad2489c = 位置

# Last synced
t2d4f851d = 上次同步

# not yet
t6d9d33dc = 尚未同步

# End-to-end encrypted: the place holds only what the vault's key opens. It syncs every minute while shellwing is open, and when something changes.
tac696b8b = 端到端加密：该位置只保存保险库密钥才能打开的内容。shellwing 打开时每分钟同步一次，有更改时也会同步。

# {device} asks to join
tf44b389c = { $device } 请求加入

# Approve only if it shows {code}. It gets everything the vault holds: passwords, keys, snippets and hosts.
t329319cf = 仅当它显示 { $code } 时才批准。它将获得保险库中的所有内容：密码、密钥、代码片段和主机。

# Devices asking
t49658daf = 请求加入的设备

# Stop syncing on this phone?
t7ca0b094 = 在此手机上停止同步？

# The vault stays here, and the copy at the place stays for your other devices.
t7b47ff6d = 保险库仍保留在这里，该位置的副本也会保留，供你的其他设备使用。

# Waiting for a device that syncs there…
tb119de8b = 正在等待在那里同步的设备…

# Open shellwing on it: it asks whether to let this phone in.
t5b4d0d2f = 在那台设备上打开 shellwing：它会询问是否允许此手机加入。

# {device} answered
t89d183da = { $device } 已回应

# Approve on {device} if it shows the same code.
tbc9bc44d = 如果 { $device } 显示相同的代码，请在那台设备上批准。

# Joined: this phone syncs there now.
tfb82a94e = 已加入：此手机现在会同步到那里。

# Where
t91dad0f8 = 存放位置

# Password or app password
t9cc53273 = 密码或应用专用密码

# Endpoint: https://s3.eu-west-1.amazonaws.com
t9deef30d = 端点：https://s3.eu-west-1.amazonaws.com

# Region (empty: auto)
t6689bdf6 = 区域（留空：自动）

# Folder in the bucket (optional)
t7c04f452 = 存储桶中的文件夹（可选）

# Choose another folder…
tcba15eff = 选择其他文件夹…

# Sync the vault
tff5adbd9 = 同步保险库

# Another device's vault is there. Join it to get its hosts, keys, passwords and snippets on this phone.
tfd5abd9b = 那里有另一台设备的保险库。加入它，即可在此手机上获得其主机、密钥、密码和代码片段。

# Pair with a device that syncs there
tb3c83579 = 与在那里同步的设备配对

# Join
t30025399 = 加入

# XXXX-XXXX-…, 13 groups of 4
t1d59283c = XXXX-XXXX-…，13 组，每组 4 个字符

# Join with the recovery key
t20a260d4 = 用恢复密钥加入

# The passphrase set on the other device
t71d27652 = 在另一台设备上设置的密码短语

# Join with the passphrase
t97bef16c = 用密码短语加入

# To start over instead
tbeb79b84 = 若要改为重新开始

# shellwing did not start.
td364ab30 = shellwing 未能启动。

# shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. On Windows, Linux and Android, use Google Drive.
t0b506582 = 你的 iCloud 中专属 shellwing 的存储空间：用同一个 Apple 账户登录的 Mac、iPhone 和 iPad 会在这里同步。shellwing 看不到你 iCloud 中的其他内容，存放在这里的内容都经过加密。在 Windows、Linux 和 Android 上，请使用 Google Drive。

# A hidden folder of shellwing's own in your Google account's Drive: every device signs in with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t6ffb5a15 = 位于你 Google 账号云端硬盘中、shellwing 专用的隐藏文件夹:每台设备都使用同一个账号登录。shellwing 看不到你云端硬盘中的其他内容,它在那里保存的内容都经过加密。

# A folder another device syncs in too, such as shellwing's in iCloud Drive.
t679b365b = 其他设备也在其中同步的文件夹，例如 iCloud Drive 中 shellwing 的文件夹。

# A private repository on GitHub, GitLab, Gitea or your own server, by its https:// address, with a token that may push there (on GitHub, a fine-grained token with Contents: read and write). Each change is a commit. The token is kept in this phone's vault.
t9526bd07 = GitHub、GitLab、Gitea 或你自己服务器上的私有仓库，通过其 https:// 地址和一个可以推送到那里的令牌访问（在 GitHub 上，使用对 Contents 有读写权限的细粒度令牌）。每次更改都是一次提交。令牌保存在这部手机的保险库中。

# The password is kept in this phone's vault, never in the place.
t76c422df = 密码保存在这部手机的保险库中，绝不会存放在同步位置。

# Column {n}
tb3578e13 = 第 { $n } 列

# Row {n}
tf0d5ffc7 = 第 { $n } 行

# Load an environment
tfd1fc961 = 加载环境

# Keep it there
t3cd7dd37 = 保留在那里

# Take it away now
te025e6eb = 立即移除

# {name}, placed until the session ends
t7fad2b94 = { $name }，已放置到会话结束为止

# Unload {name}
t4f418d0b = 卸载 { $name }

# {path} stays when the session ends.
t3ef97d99 = 会话结束后 { $path } 仍会保留。

# {path} taken away.
tb65f4b23 = 已移除 { $path }。

# Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this device: allow it only if you trust them.
t5e57676a = 已连接，但未采用组织集合中这些主机所要求的设置。这些设置由可编辑该集合的人设定，并会在这台设备上生效：仅在你信任他们时才允许。

# Save {offer} in the vault? It is tried first next time.
t3fd5ca20 = 将 { $offer } 保存到保险库？下次会先尝试它。

# Files (SFTP)…
tf423ea3c = 文件 (SFTP)…

# Load an environment…
t8b267127 = 加载环境…

# Notes…
te20662aa = 笔记…

# Place a config file…
tdc9941e5 = 放置配置文件…

# Install a key on this host…
te5f3e2ad = 在此主机上安装密钥…

# Left
t92773890 = 左

# Up
t42f35940 = 上

# Down
ta4995035 = 下

# Right
t1e9e9f85 = 右

# Show the keyboard
t6884a1b4 = 显示键盘

# Keys in the vault
t9c92000f = 保险库中的密钥

# Make an Ed25519 key and install it
t1913ae2f = 生成 Ed25519 密钥并安装

# A new key
t93b96abd = 新密钥

# Kept in the vault, encrypted; only its public line goes to {host}.
teb44b03c = 加密保存在保险库中；只有其公钥行会发送到 { $host }。

# Install a key
td8f1fd20 = 安装密钥

# {name} is on {host}: it signs in from now on.
tcc1f38f4 = { $name } 已安装到 { $host }：今后将用它登录。

# {name} was on {host} already.
t1b42e91e = { $host } 上已有 { $name }。

# Its passphrase opens it, or its recovery key (13 groups of four).
td54cf94c = 可用其密码短语或恢复密钥（13 组，每组 4 个字符）打开。

# No keys yet. Make one, then install it on a host from a session's menu: it signs in from then on, without a password.
td823bccd = 还没有密钥。请生成一个，然后从会话菜单中将其安装到主机上：此后无需密码即可用它登录。

# Share
t4f856dd8 = 共享

# Hosts that sign in with it need another way in.
te6d5f68b = 用它登录的主机将需要另一种登录方式。

# Make a key
ta2572fcb = 生成密钥

# A new Ed25519 key
t97812638 = 新的 Ed25519 密钥

# Kept in the vault, encrypted, with your other secrets.
t698b5927 = 与你的其他机密信息一起加密保存在保险库中。

# Nothing saved yet. When a password typed in a session works, shellwing offers to keep it.
t8e21fd8c = 还没有保存任何内容。在会话中输入的密码有效时，shellwing 会提议保存它。

# A key's passphrase
tdf0a144f = 密钥的密码短语

# Forget {name}?
t5b101fa2 = 忘记 { $name }？

# It is asked for again next time.
t736fd9ad = 下次会再次询问。

# Write it down and keep it apart from this phone. It opens the vault where nothing else can.
t91c53986 = 请把它记下来，并与此手机分开保管。在其他方式都无法打开保险库时，它可以打开。

# Show the vault's recovery key
t45dffa07 = 显示保险库的恢复密钥

# Not confirmed: the key stays hidden.
t899a4de3 = 未确认：密钥保持隐藏。

# shellwing was not allowed its folder in Google Drive: sign in again and leave its box ticked
t795937df = shellwing 未获准使用它在 Google 云端硬盘中的文件夹:请重新登录,并保持该项为勾选状态

# Google did not give a token: {e}
t3897e44e = Google 未提供令牌:{ $e }

# Google wants you to sign in again: Settings › Sync
tdc03152b = Google 要求你重新登录:设置 › 同步

# {n} session open | {n} sessions open
t113905d0 =
    { $n ->
       *[other] { $n } 个会话已打开
    }

# Close all
td20a2320 = 全部关闭

# Your fingerprint, face or screen lock unlocks it.
t218f9703 = 用指纹、面容或屏幕锁定解锁。

# Keep sessions connected
t0bc12e52 = 保持会话连接

# While a session is open, a notification shows it and Android keeps it connected.
t1bfce276 = 有会话打开时，会有一条通知显示它，Android 会保持它的连接。

# Battery use
taa2fc90d = 电池用量

# Unrestricted: Android leaves the sessions alone.
tbc0972ef = 不受限制：Android 不会关闭会话。

# Optimized: Android may close the sessions in the background. Tap to allow unrestricted use.
tfabc103e = 已优化：Android 可能会在后台关闭会话。点按以允许不受限制地使用。

# Choose the place your other devices sync with. Another place starts a vault of its own there, which they do not see.
te5bb2bfe = 请选择你其他设备同步的位置。选择其他位置会在那里创建一个独立的保险库，其他设备看不到。

# A folder another app keeps in step with your other devices, such as Syncthing or Nextcloud: shellwing keeps its files in a shellwing folder in it, encrypted.
tc61cfef5 = 由其他应用（例如 Syncthing 或 Nextcloud）与你其他设备保持同步的文件夹：shellwing 会把文件加密后放在其中的 shellwing 文件夹。

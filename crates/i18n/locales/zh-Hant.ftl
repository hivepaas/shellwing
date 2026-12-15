# shellwing in traditional Chinese (Taiwan). Each message is found by its English, the
# comment above it; scripts/i18n.py keeps this file in step with the code.

# shellwing saves the files you download from your hosts in this folder.
te769830e = shellwing 會把你從主機下載的檔案存到這個資料夾。

# Allow
t546d19d2 = 允許

# unknown client
t2b53b71c = 未知用戶端

# over stdio
t33a24392 = 透過 stdio

# over HTTP
tca59252d = 透過 HTTP

# {n} call refused: no token, or one not known | {n} calls refused: no token, or one not known
t5601443e = 已拒絕 { $n } 次呼叫：沒有權杖，或權杖不明

# token not known
tea390748 = 權杖不明

# waiting for you
t49268f5c = 正在等你

# running
t147eb74c = 正在執行

# exit 0
tf83c441d = 結束代碼 0

# exit {code}
te0c7c2fc = 結束代碼 { $code }

# ended by a signal
t450a0cd5 = 因訊號而結束

# did not run
tf05d1c4a = 未能執行

# stopped
t6ee2f34e = 已停止

# may still run on its host
t7962a4e6 = 可能仍在主機上執行

# refused by you
t2fd484b3 = 已被你拒絕

# All
t75afe364 = 全部

# Waiting for you
te8233afc = 正在等你

# Running
t452925ec = 正在執行

# Failed
t5579c3d4 = 失敗

# No AI client has run a command yet.
td29d28d8 = 還沒有 AI 用戶端執行過指令。

# Nothing here.
ta7006e9a = 這裡什麼都沒有。

# Stop all AI
tddf9c9cc = 停止所有 AI

# {size} of {most} MB kept on this computer
te9de4c17 = 本機已保留 { $size } / { $most } MB

# Show in folder
t63890d31 = 在資料夾中顯示

# Clear…
t725be072 = 清除…

# Clear activity
t80bab37b = 清除活動

# Cancel
t35afca3b = 取消

# Clear AI activity?
t1d96272a = 清除 AI 活動？

# The commands AI ran and what they printed go, from this computer too. Those running or waiting for you stay.
t812504dc = AI 執行過的命令及其輸出將被刪除，包括本機上的紀錄。正在執行或等待你處理的命令會保留。

# {place} · from {from} to {to}
tc55cf2fb = { $place } · 從 { $from } 到 { $to }

# A client called shellwing with no token, or with one shellwing does not know: most often a client removed in Settings › AI whose config still has its old token, or a session started before its client was added again. Copy the client's config into it again and start it again, or take shellwing out of its config. Refused calls are kept here once a minute at most.
ta15d479a = 有用戶端在沒有權杖、或使用 shellwing 不認得的權杖的情況下呼叫了 shellwing：通常是在 設定 › AI 中移除的用戶端，其設定裡仍留著舊權杖；或是在用戶端重新加入之前就已開始的工作階段。請把該用戶端的設定重新複製進去並重新啟動它，或從其設定中移除 shellwing。被拒絕的呼叫最多每分鐘在此記錄一次。

# {client} · {host} · started {when} · {job}
tafbed557 = { $client } · { $host } · 開始於 { $when } · { $job }

# The snippet {name}
t6e8860fa = 程式碼片段 { $name }

# {client} wants to reach {host}, and {shows} shows a host key not in known_hosts. Trust it only if it is that host's key, as its owner gave it to you: it is kept in known_hosts, and what waits for it goes on.
t8595135e = { $client } 想連線到 { $host }，而 { $shows } 出示了一個不在 known_hosts 中的主機金鑰。只有確認這是該主機的金鑰（以其管理者提供的為準）時才信任它：它會儲存到 known_hosts，等待它的作業隨即繼續。

# {client} wants to read your pane on {host}: the text programs printed, and what you typed at the prompt. Allowed, it may read it for {n} minutes; it types nothing.
taeedb0b4 = { $client } 想讀取你在 { $host } 上的窗格：程式輸出的文字，以及你在提示字元輸入的內容。允許後，它可讀取 { $n } 分鐘；它不會輸入任何東西。

# {client} wants to run this on {host} with sudo's password. It waits for you every time: type the password, which {client} never sees.
tb61899bb = { $client } 想用 sudo 密碼在 { $host } 上執行這個。每次都會等你確認：請輸入密碼，{ $client } 永遠看不到。

# {client} suggests this snippet for {host}. It waits for you: where risky ones wait, every snippet suggested does. Added, it is typed without Enter, for you to read before it runs.
tccc5ba87 = { $client } 為 { $host } 建議這個程式碼片段。它正在等你確認：在「有風險時詢問」模式下，每個建議都要詢問。新增後輸入時不按 Enter，讓你在執行前先閱讀。

# {client} wants to add this to the notes about {host}. It waits for you: where risky ones wait, every addition to a note does.
tf83dfd33 = { $client } 想把這段內容新增到關於 { $host } 的筆記。它正在等你確認：在「有風險時詢問」模式下，每次新增至筆記都要詢問。

# {client} wants to run this snippet on {host}, with the environments {envs}. It waits for you every time: their values go in, though {client} never sees them, and what it prints goes back.
tc50e2e47 = { $client } 想在 { $host } 上以環境 { $envs } 執行這個程式碼片段。每次都會等你確認：其值會傳入，但 { $client } 永遠看不到；而它輸出的內容會回傳。

# {client} wants to run this snippet on {host}. It waits for you every time: it is typed without Enter, to be read first.
t67420739 = { $client } 想在 { $host } 上執行這個程式碼片段。每次都會等你確認：它輸入時不按 Enter，需先閱讀。

# {client} wants to copy this between this computer and {host}. It waits for you: where risky ones wait, every copy does.
tadb87f1e = { $client } 想在這台電腦與 { $host } 之間複製這個。它正在等你確認：在「有風險時詢問」模式下，每次複製都要詢問。

# {client} wants to write this on {host}. It waits for you: where risky ones wait, every write does.
t2b63bd77 = { $client } 想在 { $host } 上寫入此內容。它正在等你確認：在「有風險時詢問」模式下，每次寫入都要詢問。

# {client} wants to run this on {host}. It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t4a3d83a5 = { $client } 想在 { $host } 上執行此指令。它正在等你確認：shellwing 無法判斷它執行的是什麼，因為其程式來自變數、另一個指令或管線。

# {client} wants to run this on {host}. It waits for you: its grant asks for every command.
t2a306810 = { $client } 想在 { $host } 上執行此指令。它正在等你確認：其授權設定為每個指令都要詢問。

# {client} wants to run this on {host}. It waits for you: it has {words}, from the risky list.
t85e6d49e = { $client } 想在 { $host } 上執行此指令。它正在等你確認：其中含有 { $words }，屬於風險清單。

# Trust and go on
tc457169b = 信任並繼續

# Refuse it
tbea0b112 = 拒絕

# Add it
t6cac0f01 = 新增

# Remember it for {n} minute | Remember it for {n} minutes
t4f9d0788 =
    { $n ->
       *[other] 記住 { $n } 分鐘
    }

# Run it
t72430853 = 執行

# Use the saved password
ta3f63985 = 使用已儲存的密碼

# Allow for 15 minutes
t6bdfbaf4 = 允許 15 分鐘

# Run it, and this command again this session
t2efebee7 = 執行，並在此工作階段內允許此指令再次執行

# Stop
t4b7f7705 = 停止

# Copy output
t64749f61 = 複製輸出

# connected over stdio and HTTP
t97b6d512 = 已透過 stdio 和 HTTP 連線

# connected over HTTP
td155a9e6 = 已透過 HTTP 連線

# connected over stdio
tbe5f3c4f = 已透過 stdio 連線

# Not connected yet: Claude Code reads its MCP servers when a session starts. Start a new session, or run /mcp in an open one and reconnect shellwing.
tafc1b3da = 尚未連線：Claude Code 在工作階段開始時讀取其 MCP 伺服器。請開始新的工作階段，或在已開啟的工作階段中執行 /mcp 並重新連線 shellwing。

# Not connected yet: a client reads its MCP servers when it starts. Start it again once this config is in.
t46c09cc3 = 尚未連線：用戶端在啟動時讀取其 MCP 伺服器。放入此設定後，請重新啟動它。

# Not connected yet: {client} reads its MCP servers when it starts. Start it again once this config is in.
t2551707a = 尚未連線：{ $client } 在啟動時讀取其 MCP 伺服器。放入此設定後，請重新啟動它。

# Add this to {file}:
t314ece69 = 將以下內容加入 { $file }：

# Add this to {file}, then press refresh in Customize › MCPs:
tca9c40e7 = 將此加入 { $file }，然後在 Customize › MCPs 中按重新整理：

# Run this once in a terminal:
t2a18fdaf = 在終端機中執行一次此指令：

# In Claude Desktop, Settings › Developer › Edit Config, add this to claude_desktop_config.json:
td57f67eb = 在 Claude Desktop 的 Settings › Developer › Edit Config 中，將以下內容加入 claude_desktop_config.json：

# In Cline, MCP Servers › Configure, add this to cline_mcp_settings.json:
t0ff991db = 在 Cline 的 MCP Servers › Configure 中，將以下內容加入 cline_mcp_settings.json：

# A client that starts its MCP server itself, over stdio:
td4ff0be4 = 自行透過 stdio 啟動其 MCP 伺服器的用戶端：

# A client that takes an MCP server's address, over Streamable HTTP:
t5f0eb008 = 接受 MCP 伺服器位址的用戶端，透過 Streamable HTTP：

# Port {port} is used by another shellwing (its config: {config}): AI clients cannot reach this one over HTTP.
tb0328ba4 = 連接埠 { $port } 已被另一個 shellwing 使用（其設定：{ $config }）：AI 用戶端無法透過 HTTP 連到這一個。

# Port {port} is used by another program: AI clients cannot reach shellwing over HTTP.
t82d31e03 = 連接埠 { $port } 已被其他程式使用：AI 用戶端無法透過 HTTP 連到 shellwing。

# AI clients cannot reach shellwing over HTTP, on port {port}: {why}
t559ddcef = AI 用戶端無法透過 HTTP 在連接埠 { $port } 連到 shellwing：{ $why }

# Run freely
t77cb7aab = 自由執行

# Commands run at once. Each is kept in AI activity, as it runs.
t1bfe0ae2 = 指令會立即執行。每個指令在執行時都會保留在「AI 活動」中。

# Ask for risky ones
td43721d0 = 有風險時詢問

# A command with words from the list below waits for you; the rest run.
t846e6005 = 含有下方清單中文字的指令會等你確認；其餘直接執行。

# Ask every time
t26ab736e = 每次都詢問

# Each command waits until you allow it, or allow it for the session.
tdcef213b = 每個指令都會等到你允許，或在整個工作階段內允許。

# Find a host
t5f515591 = 尋找主機

# A command with these words waits
t1678b953 = 含有這些文字的指令會等待

# Try a command: sudo rm -f -r /srv/old
teae21d5e = 試一條指令：sudo rm -f -r /srv/old

# Local folders
t285839dd = 本機資料夾

# none: it copies no file to or from this computer
tffc89e05 = 無：不在這台電腦上複製任何檔案

# Add folder…
t85f0d8d4 = 新增資料夾…

# Let the AI client use this folder
tf5add2cf = 允許 AI 用戶端使用此資料夾

# AI clients
ta302119f = AI 用戶端

# Agents that reach your hosts through shellwing, over MCP. They never see a key, a password or a passphrase: shellwing signs in for them.
t6c56bef3 = 透過 shellwing、經由 MCP 連到你主機的代理程式。它們絕不會看到金鑰、密碼或密碼片語：shellwing 會代為登入。

# Add client
td53111fb = 新增用戶端

# Which client?
t278d359e = 哪個用戶端？

# No client yet: Add client lets one in.
t6815a21c = 還沒有用戶端：「新增用戶端」可讓一個用戶端加入。

# token …{end}
t4a145d1b = 權杖 …{ $end }

# its config changed: copy it again
t7717ce5b = 其設定已變更：請重新複製

# paused
t0a1997cb = 已暫停

# last seen {when}
ta3577b28 = 上次連線 · { $when }

# not connected
tb83f675d = 未連線

# Resume
t454d1d8a = 恢復

# Pause
t44f9bf2d = 暫停

# Config
t6a12e0e7 = 設定檔

# Remove
t21a5901d = 移除

# Pause stops a client for now, and keeps its token and the hosts given it. Remove takes its token back.
t00a3399a = 暫停會讓用戶端暫時停用，並保留其權杖與已授權的主機。移除則會撤銷其權杖。

# (the token shown when it was added)
t9375386f = （新增時顯示的權杖）

# Connection
t09ea4ff9 = 連線

# Started by the client (stdio)
t382762d3 = 由用戶端啟動（stdio）

# Over HTTP, shellwing has to be open when the client starts: if it is not, the client has no shellwing tools until it reconnects. Started by the client (stdio), it always has them, and is told to open shellwing.
t18e68d3c = 使用 HTTP 時，用戶端啟動時 shellwing 必須已開啟：否則在重新連線之前，用戶端沒有 shellwing 的工具。由用戶端啟動（stdio）則一律可用，並會提示開啟 shellwing。

# The HTTP endpoint is off: no client reaches it until it is on.
t4fd418c8 = HTTP 端點已關閉：開啟之前，沒有用戶端能連到它。

# Turn it on
t931c2d84 = 開啟

# Copy
t658f3664 = 複製

# The token shows this once: shellwing keeps only its hash. Remove takes it back.
t6ebf1609 = 權杖只會顯示這一次：shellwing 只保留其雜湊值。「移除」會撤銷它。

# The token is not kept, only its hash: to see one again, remove the client and add it again.
tf69e6847 = 權杖不會保留，只保留其雜湊值：若要再次查看，請移除用戶端後重新新增。

# Listening at {url}
td11f0ae6 = 正在監聽 { $url }

# Off: AI clients reach shellwing over stdio only.
ta723113b = 關閉：AI 用戶端只能透過 stdio 連到 shellwing。

# Starting…
t73727cef = 正在啟動…

# HTTP endpoint
t47bbeda2 = HTTP 端點

# For a client that takes a URL, or that runs where shellwing cannot be started (WSL, a container): MCP over HTTP, at this computer's 127.0.0.1. Each client still needs its token.
tedf80962 = 適用於接受 URL 的用戶端，或在無法啟動 shellwing 的地方（WSL、容器）執行的用戶端：透過 HTTP 的 MCP，位於這台電腦的 127.0.0.1。每個用戶端仍需要自己的權杖。

# Off
t0dc6b4aa = 關閉

# On
t60e47df0 = 開啟

# Try again
t213e90fa = 再試一次

# Use another port
t2f3ad9d6 = 使用其他連接埠

# Port
te2c53cc6 = 連接埠

# Use it
t1e77da81 = 使用

# A port from 1024 to 65535.
tfd235465 = 1024 到 65535 之間的連接埠。

# On a computer shared with others, use stdio: any program here can reach a port, while only you can open stdio's socket.
t0658f1b7 = 在與他人共用的電腦上，請使用 stdio：這裡的任何程式都能連到連接埠，而 stdio 的通訊端只有你能開啟。

# Port {port} is in use: it was not kept.
ta354086e = 連接埠 { $port } 正在使用中：未予保留。

# {given} of {most} hosts on Free
t6f4267ba = Free：已授權 { $given }/{ $most } 台主機

# Hosts given
t1ef9da69 = 已授權的主機

# A client reaches only these. Its commands run in the background, on a connection of their own, and each is kept in AI activity.
t396f69c1 = 用戶端只能連到這些主機。其指令在背景中、透過各自的連線執行，且每個指令都會保留在「AI 活動」中。

# AI activity
t07e2f764 = AI 活動

# Take every one back
tb3911aec = 全部撤銷

# Give hosts…
t30b956e9 = 授權主機…

# No host is given to an AI client.
t654696aa = 沒有授權給 AI 用戶端的主機。

# {n} host | {n} hosts
t2489674e =
    { $n ->
       *[other] { $n } 台主機
    }

# {n} paused | {n} paused
t7fb84985 =
    { $n ->
       *[other] { $n } 台已暫停
    }

# Client paused
te9192f58 = 用戶端已暫停

# Take all back
t4a2d0a34 = 全部撤銷

# in the background
t04874b67 = 在背景

# through a tab
t6bca7a6e = 透過分頁

# reads files
te3f10929 = 讀取檔案

# writes files
t0a7257de = 寫入檔案

# reads notes
tf5190423 = 讀取筆記

# adds to notes
tc82ac79b = 新增至筆記

# uses snippets
ta3eb0945 = 使用程式碼片段

# while shellwing stays open
t938960ff = shellwing 開啟期間

# until taken back
tba10b16b = 直到撤銷

# ended
t1a30bf3b = 已結束

# for {n} min more
t955674cd = 還剩 { $n } 分鐘

# Paused
tde281feb = 已暫停

# Take back
t0650c681 = 撤銷

# Clear group
tc2447199 = 取消選取此群組

# Select all
t6af21072 = 全選

# given already
t0912be5e = 已授權

# No host chosen yet.
t99637c8e = 尚未選擇主機。

# {n} host chosen | {n} hosts chosen
tf9b0b9a0 =
    { $n ->
       *[other] 已選擇 { $n } 台主機
    }

# Clear
t04a57fc2 = 清除

# Keep the time left: {n} min
t3825b051 = 保留剩餘時間：{ $n } 分鐘

# Until I take it back
taacfb8db = 直到我撤銷

# While shellwing stays open
tdb1d179f = shellwing 開啟期間

# 1 hour
t0c43fb4a = 1 小時

# 8 hours
t63affd14 = 8 小時

# Save
t4d2d5d68 = 儲存

# Give access
te96c4c6e = 授予存取權

# Give access to {n} host | Give access to {n} hosts
t58ec7fe6 =
    { $n ->
       *[other] 授權 { $n } 台主機
    }

# Hosts
tcf9aefb4 = 主機

# To
t41f59644 = 授權給

# For
t0f7e1b30 = 期限

# How
t644e442d = 方式

# In the background
t206da987 = 在背景

# On a connection of its own, with no tab. Each command and its output are in AI activity.
t4353fb5e = 使用各自的連線，不開分頁。每個指令及其輸出都會保留在「AI 活動」中。

# Through a tab
tfe61838e = 透過分頁

# Typed into a tab to the host, in its shell, where you see it; a tab opens if none is. A password the host asks for there is yours to type.
ta797f7de = 輸入到連往該主機之分頁的 shell 中，你看得到；若沒有這樣的分頁，會開啟一個。主機在那裡要求的密碼由你自己輸入。

# It may
t5c846351 = 允許

# Run commands
t65b79874 = 執行指令

# and see what they print
tef4e221a = 並查看其輸出

# Read files
te1736866 = 讀取檔案

# list folders and read files, over SFTP
tf3b3e2e7 = 透過 SFTP 列出資料夾並讀取檔案

# Write files
tc9796e43 = 寫入檔案

# over SFTP; where risky ones wait, every write waits for you
t2d9c8c34 = 透過 SFTP；在「有風險時詢問」模式下，每次寫入都會等你確認

# Read notes
t199095f4 = 讀取筆記

# the notes about the host, but never a sensitive one
t422cccaf = 關於此主機的筆記，但絕不包括敏感筆記

# Add to notes
tb80fd9c4 = 新增至筆記

# a new note about the host, or more at the end of one; never changes what is there
tb972781e = 關於此主機的新筆記，或在筆記末尾追加內容；絕不更改既有內容

# Use snippets
t7dbb24e6 = 使用程式碼片段

# list the snippets offered for the host, and run one where it may run commands
t7b7c08af = 列出為此主機提供的程式碼片段，並在可執行命令時執行其中之一

# Commands
t971550f3 = 指令

# Given to {client} already: {hosts}. Giving them again replaces what they had; to change one alone, click it under Hosts given.
tbe5d1d91 = 已授權給 { $client }：{ $hosts }。再次授權會取代原有設定；如只想修改其中一台，請在「已授權的主機」中點選它。

# It never sees a key, a password or a passphrase: a host that would ask for one is refused, and one whose key is not known yet waits for you to trust it. A host's output can carry words meant to steer an agent: give hosts to one you trust with them.
t37801a34 = 它絕不會看到金鑰、密碼或密碼片語：會要求這些的主機會被拒絕，主機金鑰仍未知的主機則會等你信任它。主機的輸出可能含有意圖操控代理程式的文字：只把主機授權給你放心託付的用戶端。

# {given} of {most} hosts on Free: take one back, or get Plus to give AI as many as you like.
td4cda0c4 = Free：已授權 { $given }/{ $most } 台主機。撤銷一台，或購買 Plus，即可授權任意數量的主機給 AI。

# Subscribe
t006ab0a3 = 訂閱

# Buy Plus
tafc5ca81 = 購買 Plus

# When AI runs a command
tc94fc353 = AI 執行指令時

# For hosts given from now on; each can be set apart in the table above. Every command is kept in AI activity, whichever this is.
t608375b2 = 適用於今後授權的主機；每台主機可在上方表格中個別設定。無論選擇哪一項，每個指令都會保留在「AI 活動」中。

# Risky: a command with any of these, a line each, waits for you
te371b0dd = 風險：含有以下任一項（每行一項）的指令會等你確認

# The usual list
tcc58d242 = 預設清單

# Lines of the usual list this one does not have: a click puts one in where the cursor is in the list, or at its end.
t99899f7d = 預設清單中有而此清單沒有的行：點一下即可將其插入清單中游標所在處，或清單末尾。

# Add them
t2ad0d606 = 加入

# It runs at once where risky ones wait: no line of the list is in it.
t3bec247c = 在風險指令需要等待的地方，它會立即執行：其中沒有清單裡的任何一行。

# It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t8810b528 = 它正在等你確認：shellwing 無法判斷它執行的是什麼，因為其程式來自變數、另一個指令或管線。

# It waits for you: it has {words}, from the risky list.
tf2b709df = 它正在等你確認：其中含有 { $words }，屬於風險清單。

# Kept on this computer, as plain text, in parts of {part} MB: what each command printed, its first 64 KB. When they are more than this, the oldest part goes. AI activity shows the last 1000, and clears them all.
tc60b799b = 以純文字保存在本機，每 { $part } MB 一個檔案：每個命令輸出的前 64 KB。超過此值時，最舊的檔案會被刪除。AI 活動顯示最近 1000 個，並可全部清除。

# At least {least} MB: {mb} MB is kept until then.
t4a3240e4 = 至少 { $least } MB：在此之前仍為 { $mb } MB。

# sudo's password
t056c2757 = sudo 密碼

# An agent's command that needs sudo's password waits for you to type it, every time; it never sees it. Allowed, it may be kept for that agent on that host this long, at most {most} minutes; 0: never kept.
t1f477160 = 需要 sudo 密碼的代理命令每次都會等你輸入密碼；代理永遠看不到。允許後，可為該代理在該主機上記住這段時間，最多 { $most } 分鐘；0 表示從不記住。

# minutes
tadbcc5ee = 分鐘

# unlock its windows
t7c69953e = 解鎖其視窗

# Confirm it is you to unlock shellwing.
t31ace1f1 = 請確認是你本人，以解鎖 shellwing。

# Checking…
t87f62cb7 = 正在檢查…

# Not confirmed: shellwing stays locked.
t1db04c44 = 未確認：shellwing 仍保持鎖定。

# That is not the password.
t06b4bdb7 = 密碼不正確。

# Cannot confirm it is you: {e}
t0a90c137 = 無法確認是你本人：{ $e }

# Windows Hello or your Windows password unlocks it.
tfe68d2e0 = 可使用 Windows Hello 或你的 Windows 密碼解鎖。

# Touch ID or your Mac's password unlocks it.
tdd855245 = 可使用 Touch ID 或你的 Mac 密碼解鎖。

# Your login password unlocks it.
t8eeb5228 = 可使用你的登入密碼解鎖。

# Unlock
t9c799975 = 解鎖

# Quit shellwing
t8857c967 = 結束 shellwing

# shellwing is locked
t665c7b6c = shellwing 已鎖定

# Your login password
t2348e42c = 你的登入密碼

# shellwing is locked: unlock it in its main window.
tf4ae07e3 = shellwing 已鎖定：請在其主視窗中解鎖。

# {what} is not in the App Store's shellwing.
t26a3e825 = App Store 版的 shellwing 沒有{ $what }。

# The local terminal
t3c0a6ff9 = 本機終端機

# Daylight
t29cc3b47 = 日光

# Paper
tfea8bfd9 = 紙張

# Soft gray
t6d3b9d7c = 柔灰

# High contrast
tdc2a9fd1 = 高對比

# Mist
td071b28c = 薄霧

# Sage
t5152348d = 鼠尾草

# Lavender
t40f6ad0e = 薰衣草

# Sand
t3e40cd83 = 沙色

# Dusk
t44655688 = 黃昏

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
t77f4d515 = 濃縮咖啡

# Forest
t953ca480 = 森林

# Plum
t1d8d478b = 梅子

# An edit of {remote} was not written back to the server; the file is kept as {path}.
t62769e5b = 對 { $remote } 的修改未寫回伺服器；檔案已保留為 { $path }。

# {n} edited file was not written back to the server; it is kept in Downloads: {files}. | {n} edited files were not written back to the server; they are kept in Downloads: {files}.
td8a345bd =
    { $n ->
       *[other] { $n } 個已編輯的檔案未寫回伺服器，已保留在 Downloads 中：{ $files }。
    }

# no editor command
tbf2a5d3a = 未設定編輯器指令

# no text editor found
t6256b3da = 找不到文字編輯器

# Name
t0fe07306 = 名稱

# The connection ended.
tc85117e2 = 連線已中斷。

# The connection ended while writing back.
t424caf2a = 寫回時連線中斷。

# Not connected.
tc9ec8929 = 未連線。

# Cannot make a folder to edit in: {err}
t4d82727e = 無法建立用於編輯的資料夾：{ $err }

# the text editor
t91cdab0c = 文字編輯器

# Cannot start {who}: {e}
tc39185d1 = 無法啟動 { $who }：{ $e }

# Not connected: written back once it is.
t8345869d = 未連線：連線後將寫回。

# Not written back: {e}
t6b172035 = 未寫回：{ $e }

# Cannot move it to Downloads: {e}
t33407575 = 無法移至 Downloads：{ $e }

# not written back to the server: discard your changes?
t1adcdad0 = 尚未寫回伺服器：要捨棄修改嗎？

# opening…
t185c4e41 = 正在開啟…

# in the editor; each save is written back
tcf8122af = 已在編輯器中開啟；每次儲存都會寫回

# written back at {t}
t4a0a44e2 = 已於 { $t } 寫回

# writing back…
ta2088cca = 正在寫回…

# changed on the server since you opened it
tf8056821 = 開啟後伺服器上的檔案已變更

# not on the server; moved to Downloads as {name}
tbc889b90 = 伺服器上已不存在；已以 { $name } 移至 Downloads

# Open
t538b10e9 = 開啟

# Discard
t1e706c21 = 捨棄

# Keep in Downloads
t3052af2e = 保留在 Downloads

# Show
t29742e5c = 顯示

# Overwrite
t78ff0e92 = 覆寫

# Retry
t8036af59 = 重試

# Upload
t826f7f7c = 上傳

# Not deleted: {err}
t74196840 = 未刪除：{ $err }

# Edit in text editor
td8d39fb8 = 在文字編輯器中編輯

# Edit in {editor}
te44cd57b = 在 { $editor } 中編輯

# Open with default app
t5ef80ec5 = 以預設應用程式開啟

# Download
t6964bb19 = 下載

# Download As…
t955e4fd1 = 下載為…

# New folder…
t4f4860f1 = 新增資料夾…

# Upload…
tb19d9b38 = 上傳…

# Refresh
t0815aad4 = 重新整理

# Copy path
tf165cb2b = 複製路徑

# Rename…
t8628af0d = 重新命名…

# Delete…
t2fed07aa = 刪除…

# link
t0ddb0669 = 連結

# {percent}% · {rate}/s
td8a3a0d4 = { $percent }% · { $rate }/s

# starting…
t1a0ebe8f = 正在開始…

# already there
te2f6c72d = 已存在

# Merge
t8b725bc7 = 合併

# Replace
te4d54f63 = 取代

# Skip
tc197c7e2 = 略過

# done · {size}
t38ca2d3b = 完成 · { $size }

# Files
te71d1b30 = 檔案

# Home
t52f50eae = 家目錄

# New folder
t1926d127 = 新增資料夾

# Rename {old}
t2a3708da = 重新命名 { $old }

# Enter to save · Esc to cancel
t9abaa44e = Enter 儲存 · Esc 取消

# Delete the folder {name} and everything in it?
t219d4be7 = 要刪除資料夾 { $name } 及其中的所有內容嗎？

# Delete {name}?
t4397aaa4 = 要刪除 { $name } 嗎？

# Delete
t5797ea6a = 刪除

# Opening SFTP…
t6c4d75a4 = 正在開啟 SFTP…

# Loading…
tc4e2f181 = 正在載入…

# Empty folder.
t56515154 = 空資料夾。

# Right-click a file or folder for its actions; drop files here to upload them.
t1377d961 = 在檔案或資料夾上按右鍵可查看操作；將檔案拖放到這裡即可上傳。

# Production
t89cb4f3a = 正式環境

# A name is needed.
tad1c356c = 必須填寫名稱。

# Another group has this name.
tc0f2f206 = 已有其他群組使用此名稱。

# There is no config directory to save in.
t24dff34a = 沒有可儲存的設定目錄。

# This group cannot be found in hosts.toml.
tbc9872ca = 在 hosts.toml 中找不到此群組。

# New group
tb7b3f75a = 新增群組

# Group in hosts.toml
tfc009326 = hosts.toml 中的群組

# Not saved yet
t8662a2eb = 尚未儲存

# Same as the app
tf3e994b9 = 與應用程式相同

# Theme for its hosts
t9d045818 = 其主機的主題

# None
t304ff7fb = 無

# Certificates from
te7ecc3f7 = 憑證來自

# No hosts yet. Choose this group in a host's editor.
t73e08796 = 還沒有主機。請在主機編輯器中選擇此群組。

# Choose the group in a host's editor to put the host in it.
t880fbefc = 在主機編輯器中選擇此群組，即可將主機加入其中。

# {n} host: {names} | {n} hosts: {names}
t79084a5c =
    { $n ->
       *[other] { $n } 台主機：{ $names }
    }

# Group
t0574902c = 群組

# Color
te5b43cf8 = 顏色

# A host's own theme wins over its group's.
tad991bdd = 主機本身的主題優先於其群組的主題。

# Its hosts sign in with a certificate from this organization on your shellwing server, good for a few hours. Its admins choose the accounts you may log in as.
t441237fe = 其主機使用你的 shellwing 伺服器上此組織的憑證登入，憑證有效期為幾個小時。可以登入的帳號由組織的管理員決定。

# Delete {title}?
ta14ea5b3 = 要刪除 { $title } 嗎？

# Delete {title}? Its {n} host stay. | Delete {title}? Its {n} hosts stay.
t7eb2e426 =
    { $n ->
       *[other] 要刪除 { $title } 嗎？其中的 { $n } 台主機將保留。
    }

# Automatic
t616a6784 = 自動

# Key file
t6ed7c612 = 金鑰檔案

# Password
t2cc30838 = 密碼

# Agent only
t80e1a754 = 僅代理程式

# optional
t49c5d8f9 = 選填

# 10.0.0.5 or host.example.com
t685963cf = 10.0.0.5 或 host.example.com

# your login name
t62d0236a = 你的登入名稱

# a host here, an ssh alias, or user@host
tdcf5544b = 此處的主機、ssh 別名或 user@host

# Staging
tcb81d7c6 = 預備環境

# Search icons
t024abc2b = 搜尋圖示

# Another host has this name.
te27e50cd = 已有其他主機使用此名稱。

# No spaces.
t02933ecd = 不能包含空格。

# Another host uses this.
t946bf8e8 = 已被其他主機使用。

# An address is needed.
t140a0aeb = 必須填寫位址。

# 1 to 65535.
t1bbc0d91 = 1 到 65535。

# Choose a key.
t6e8ece2a = 請選擇金鑰。

# Seconds, 0 to 3600 (0: none).
tc0567af7 = 秒數，0 到 3600（0：不啟用）。

# A host cannot jump through itself.
t272071b9 = 主機不能經由自身跳轉。

# Jump hosts or a command: one of them, not both.
t1a129586 = 跳板或命令只能擇一，不能同時使用。

# new key
t2aaac45a = 新金鑰

# the vault is not open
t97a4b927 = 保險庫未開啟

# No key made: {e}
t4e14e42b = 未產生金鑰：{ $e }

# A full path, such as /root/.ssh/id_ed25519.
ta80b048d = 完整路徑，例如 /root/.ssh/id_ed25519。

# Its passphrase
t279e8bbb = 金鑰的密碼片語

# That passphrase does not open it.
t05c6a9c1 = 此密碼片語無法開啟它。

# {path} is not an OpenSSH private key.
te16bf944 = { $path } 不是 OpenSSH 私鑰。

# Not copied: {e}
t03370a6b = 未複製：{ $e }

# Waiting for the password…
tc4be2aeb = 正在等待密碼…

# Add to the vault
t236cfbb2 = 加入保險庫

# Read as administrator
t44c7c72e = 以管理員身分讀取

# Key file, read as administrator
t023daf07 = 以管理員身分讀取的金鑰檔案

# The system asks for an administrator's password, once. The key then goes into the vault as one of your own: from then on your vault keeps it, not the file's owner, and it syncs to your other devices.
tfd88dc14 = 系統會詢問一次管理員密碼。之後金鑰會以你自己的金鑰身分放進保險庫：從此由你的保險庫保管，而不是檔案的擁有者，並同步到你的其他裝置。

# This host cannot be found in hosts.toml.
ta0e18527 = 在 hosts.toml 中找不到此主機。

# You may connect to the hosts of {name}, not change them.
t90a5554d = 你可以連線至 { $name } 中的主機，但不能變更它們。

# This host's collection is no longer synced here.
tdd3d6aa3 = 此主機所屬的集合已不再於此同步。

# {name} copy
t0d616a81 = { $name } 副本

# Choose
t73c66160 = 選擇

# Chosen here: the host is not asked which system it runs.
tcef39ba0 = 在此選擇：不會詢問主機執行的系統。

# Automatic: {system}
td31d5fc9 = 自動：{ $system }

# Seen on the host, which is asked again at most once a day.
tfafb596b = 由主機回報，每天最多再詢問一次。

# The host would not say which system it runs. It is asked again at most once a day.
t65649443 = 主機未回報執行的系統。每天最多再詢問一次。

# Shows the system the host runs, once it has connected.
t1cc0e6ad = 連線後顯示主機執行的系統。

# Icon
t68e6cb10 = 圖示

# Change
ta1de2fdd = 變更

# Systems
t39f411dd = 系統

# Cloud
tc0821b1e = 雲端

# Themes
tbf419633 = 主題

# No icon matches.
t23c804ac = 沒有符合的圖示。

# host name
t8465975e = 主機名稱

# Reaches
t9a71395c = 到達

# Key
tcd1ac90c = 金鑰

# Through
t2e38a41a = 經由

# Forwards
t5567756b = 轉送

# It could not be read.
t54886f1b = 無法讀取。

# From ~/.ssh/config
t85f5968b = 來自 ~/.ssh/config

# Host from ~/.ssh/config
t6a7dc843 = 來自 ~/.ssh/config 的主機

# shellwing reads this file but never writes to it. Edit it in your editor, or make a copy here to add a group, a theme, forwards or a saved password.
t509e342f = shellwing 會讀取此檔案，但從不寫入。請在你的編輯器中編輯它，或在這裡複製一份，以新增群組、主題、轉送或已儲存的密碼。

# Open config file
t54ea8995 = 開啟設定檔

# Copy to my hosts
t72c32fa6 = 複製到我的主機

# New host
t5c18d08d = 新增主機

# Saved in hosts.toml
teae7befe = 儲存在 hosts.toml 中

# Alias for the command line
ted5013c8 = 命令列別名

# Address
t700560f3 = 位址

# User
te0a63e12 = 使用者

# Sign in
t744be623 = 登入

# {name} · in the vault · {kind}
tbf1c044e = { $name } · 在保險庫中 · { $kind }

# Choose a key
t32d1fb40 = 選擇金鑰

# {name}   in the vault · {kind}
ta6d50f9b = { $name }   在保險庫中 · { $kind }

# Another key file…
t6f4497c1 = 其他金鑰檔案…

# Key file as administrator…
t7c2b0195 = 以管理員身分讀取金鑰檔案…

# + Generate a key for this host
ta1a39e38 = + 為此主機產生金鑰

# + Generate a key for {host}
t2065d130 = + 為 { $host } 產生金鑰

# the host
t39dac2c6 = 該主機

# {name} is new: {host} does not have it yet. Saving and installing signs in once another way (a password, say), then adds it.
t7ecf0d6d = { $name } 是新金鑰：{ $host } 上還沒有它。儲存並安裝時，會先以其他方式（例如密碼）登入一次，然後再新增此金鑰。

# Save and install on {host}
t1707b1d3 = 儲存並安裝到 { $host }

# This key is in your own vault: the others with access to {name} cannot sign in with it. Choose a key file they have, a password, or the organization's certificates.
t123028f6 = 此金鑰在你自己的保險庫中：具備 { $name } 存取權的其他人無法用它登入。請選擇他們擁有的金鑰檔案、密碼或組織的憑證。

# Tries the agent, then your keys in ~/.ssh and the vault, then asks for a password, like ssh.
t786a9bff = 先嘗試代理程式，再嘗試 ~/.ssh 和保險庫中的金鑰，最後詢問密碼，與 ssh 相同。

# Kept in the vault: no passphrase to ask for.
t74ee0f69 = 保存在保險庫中：無需詢問密碼片語。

# Passphrase: asked for when needed, and can be saved in the vault.
tbdfc0bf6 = 密碼片語：需要時詢問，並可儲存在保險庫中。

# Asked for when connecting, and can be saved in the vault.
ta6140863 = 連線時詢問，並可儲存在保險庫中。

# Uses the keys in your ssh-agent.
t3a4ba988 = 使用 ssh-agent 中的金鑰。

# {name} (from the group)
t5d454f47 = { $name }（來自群組）

# Same as the group
t046bf19d = 與群組相同

# A certificate from the organization is tried first, before the way above.
t07c38387 = 會先嘗試組織的憑證，再用上面的方式。

# + Add jump
t3f09cb93 = + 新增跳板

# Route
td7d630be = 路由

# Jump through, in order
tfc8a9b1f = 依序經由以下跳板

# Enter adds what you typed · Esc stops adding
ta13c2c20 = Enter 新增輸入的內容 · Esc 停止新增

# Or through a command
t7ba76a07 = 或經由命令

# Its input and output carry the connection, as ssh's ProxyCommand: %h, %p, %r and %n are the host, port, user and name. It runs on computers, not phones.
t011a46a2 = 命令的輸入與輸出承載連線，如同 ssh 的 ProxyCommand：%h、%p、%r 和 %n 分別是主機、連接埠、使用者和名稱。在電腦上執行，手機上無法執行。

# + Add forward
tcfdf6ef4 = + 新增轉送

# Port forwarding
tb033f949 = 連接埠轉送

# Set up every time this host connects.
t0d74aaf9 = 每次連線到此主機時建立。

# Sync
t89a71bba = 同步

# Keep on this device only
t20b0191f = 僅保留在此裝置上

# Not synced: other devices do not see this host.
t657130a6 = 不同步：其他裝置看不到此主機。

# Synced with your other devices when sync is on.
tb80f1c8f = 開啟同步後，會與你的其他裝置同步。

# {n} (this host only)
tb6562d26 = { $n }（僅此主機）

# Organize
t6ddb17ec = 分類

# My hosts
tcb6506f0 = 我的主機

# Saved in
tf3fe99c3 = 儲存位置

# Everybody with access to the collection sees it, end-to-end encrypted.
t4152ce3a = 具備該集合存取權的所有人都能看到，端對端加密。

# Only you see it, on your devices.
t6f22a0a3 = 只有你能看到，僅在你的裝置上。

# Saving moves it from {from} to {to}: it is deleted for everybody with access to {from}.
t4c0827d7 = 儲存後會從 { $from } 移到 { $to }：具備 { $from } 存取權的所有人都將看不到它。

# Saving moves it from {from} to {to}.
taf4375c8 = 儲存後會從 { $from } 移到 { $to }。

# In the collection {name}: everybody with access to it sees it.
t98d877a2 = 位於集合 { $name } 中：具備其存取權的所有人都能看到。

# Tags
t76bda0c0 = 標籤

# + New group…
t9d11ac85 = + 新增群組…

# New group's name
t2e4cb82f = 新群組的名稱

# Made when you save this host.
taf695c2c = 儲存此主機時建立。

# Shown on the tab and the pane border
t090fc8f1 = 顯示在分頁和窗格邊框上

# Favorite: listed first in the host list
t527b0c5e = 我的最愛：在主機清單中排在最前面

# Terminal
t93c562d1 = 終端機

# Theme
t4eaf7c92 = 主題

# Run after connecting
t2b3c50ce = 連線後執行

# Typed into the shell once it is ready, after every connect and reconnect.
t2ac048fc = 每次連線和重新連線後，在 shell 就緒時輸入。

# App setting
t4e528c40 = 依應用程式設定

# Ask
t7cfd61b2 = 詢問

# Accept new
ta6e1de9b = 接受新金鑰

# Strict
t6d561894 = 嚴格

# Always
tad4bbd04 = 一律

# Never
tb2ff2b29 = 永不

# none
tada7afdb = 無

# {s} s
te78896af = { $s } 秒

# Advanced
t60f3de7b = 進階

# Unknown host key
t57114866 = 未知的主機金鑰

# The app's setting is {app_key} now. A changed key is always refused.
t6669805b = 應用程式目前的設定為「{ $app_key }」。已變更的金鑰一律會被拒絕。

# Session log
t54c8d181 = 工作階段記錄

# Always: each session is logged to a file from its start. Never: not even when the app logs every session. The app logs {logs} now.
t9ccf92c6 = 一律：每個工作階段從開始起就記錄到檔案。永不：即使應用程式記錄所有工作階段也不記錄。應用程式目前記錄：{ $logs }。

# every session
t4dbfb628 = 所有工作階段

# Keepalive
t3d5b35a9 = 保持連線

# Seconds between checks; 0: none. Empty: the app's setting ({app_alive}).
t66f5835d = 檢查間隔秒數；0：不啟用。留空：使用應用程式的設定（{ $app_alive }）。

# Forward my agent to this host
t80664148 = 將我的代理程式轉送到此主機

# While you are connected, whoever is root on this host can sign in elsewhere with your keys too. Only for hosts you trust.
t741afb89 = 連線期間，此主機上任何擁有 root 權限的人也能用你的金鑰登入其他地方。僅用於你信任的主機。

# From this host you could then git push or ssh further with the keys on this computer; they are never copied there.
t01f5f399 = 這樣你就能在此主機上使用這台電腦的金鑰執行 git push 或繼續 ssh；金鑰永遠不會被複製過去。

# X11 windows
td33b1f40 = X11 視窗

# As ~/.ssh/config
tff363503 = 依 ~/.ssh/config

# Untrusted
tb69519d9 = 不信任

# Trusted
t102c70dc = 信任

# Lets programs on the host open windows here, on an X server. Untrusted ones are kept from your other windows and keyboard; trusted ones are not, so only for hosts you trust.
t07477a92 = 讓主機上的程式在此處的 X 伺服器開啟視窗。不信任的程式會與你的其他視窗和鍵盤隔離；信任的程式則不會，因此僅用於你信任的主機。

# Some fields need a look.
teaa35f1a = 部分欄位需要檢查。

# Delete {title} for everybody with access to {collection}?
t29fd2554 = 要為具備 { $collection } 存取權的所有人刪除 { $title } 嗎？

# Delete {title} from hosts.toml?
t596a83da = 要從 hosts.toml 中刪除 { $title } 嗎？

# Duplicate
tfc330336 = 建立副本

# Save and connect
t83731197 = 儲存並連線

# Command palette
td54729b1 = 命令面板

# New tab
td3a5555a = 新增分頁

# Close the pane
tc4b0686e = 關閉窗格

# Split right
t7c661b21 = 向右分割

# Split down
t8ebf2909 = 向下分割

# Pane to the left
tbf1cdf5c = 左側窗格

# Pane to the right
tddc060a9 = 右側窗格

# Pane above
t842141d6 = 上方窗格

# Pane below
t46005f86 = 下方窗格

# Next tab
tb7610e87 = 下一個分頁

# Previous tab
t2908a747 = 上一個分頁

# Go to tab 1–9
t412f3292 = 前往分頁 1–9

# Every tab, by host
td3226d58 = 依主機列出所有分頁

# Host list
t2c78c1d9 = 主機清單

# Find in the pane
t9dcfe91c = 在窗格中尋找

# Type in every pane
t5938c30b = 在所有窗格中輸入

# Settings
t4b058728 = 設定

# Next theme
t9f747e2d = 下一個主題

# Previous theme
t4c4139ed = 上一個主題

# Quit
tc7b3d356 = 結束

# Paste
tb34a0288 = 貼上

# Larger text
t0acf4d25 = 放大文字

# Smaller text
t3c9ae792 = 縮小文字

# Text at its set size
tfd1aa132 = 恢復設定的文字大小

# Scroll up a page
t3904cd21 = 向上捲動一頁

# Scroll down a page
t6cd6ecda = 向下捲動一頁

# Back to the bottom
t8f497cc3 = 回到底部

# {key} alone is for typing: hold Cmd, Ctrl or Option with it.
ta81ce4ca = 單獨按 { $key } 用於輸入文字：請同時按住 Cmd、Ctrl 或 Option。

# {key} alone is for typing: hold Ctrl or Alt with it.
t834f7024 = 單獨按 { $key } 用於輸入文字：請同時按住 Ctrl 或 Alt。

# {key} belongs to the system: it never reaches Shellwing.
tcf75feb6 = { $key } 由系統佔用：永遠不會傳到 Shellwing。

# {key} is {what}, which cannot be changed.
t01906ac3 = { $key } 是「{ $what }」，無法變更。

# config.toml, [shortcuts]: no shortcut is named `{name}`.
t331b3467 = config.toml, [shortcuts]：沒有名為 `{ $name }` 的快速鍵。

# config.toml, [shortcuts] {name}: `{key}`: {error}
tb915b010 = config.toml, [shortcuts] { $name }：`{ $key }`：{ $error }

# config.toml, [shortcuts] {name}: {why}
t71adda1f = config.toml, [shortcuts] { $name }：{ $why }

# config.toml, [shortcuts]: `{key}` is given to both {kept} and {lost}; {kept} keeps it.
te833da37 = config.toml, [shortcuts]：`{ $key }` 同時指派給了 { $kept } 和 { $lost }；保留給 { $kept }。

# config.toml, [shortcuts] {name}: `{key}` does not fit; only go_to_tab takes `digit` (1 to 9), and it takes nothing else.
ta357f31b = config.toml, [shortcuts] { $name }：`{ $key }` 不適用；只有 go_to_tab 接受 `digit`（1 到 9），且它不接受其他任何值。

# Import
t573e0af4 = 匯入

# No hosts in it.
tbb05fee9 = 其中沒有主機。

# Looking for other SSH apps…
tb71f4415 = 正在尋找其他 SSH 應用程式…

# No other SSH app with hosts was found here.
tecba4271 = 在這台電腦上找不到其他含有主機的 SSH 應用程式。

# Import hosts
t956d1e67 = 匯入主機

# Found on this computer
td811df9d = 在這台電腦上找到

# Or a file another app exported
t9e7f0266 = 或其他應用程式匯出的檔案

# Choose a file or folder…
t379a2c2c = 選擇檔案或資料夾…

# PuTTY or KiTTY .reg, MobaXterm .mxtsessions, SecureCRT's XML or Sessions folder, Xshell .xts or Sessions folder, Tabby's config.yaml, an ssh config, or CSV with a header.
tf846074b = PuTTY 或 KiTTY 的 .reg、MobaXterm 的 .mxtsessions、SecureCRT 的 XML 或 Sessions 資料夾、Xshell 的 .xts 或 Sessions 資料夾、Tabby 的 config.yaml、ssh 設定檔，或含標題列的 CSV。

# Passwords are not imported: a host asks for its own the first time, and offers to keep it in the vault.
t1b7a0685 = 不會匯入密碼：每台主機第一次連線時會詢問密碼，並提議將其保存在保險庫中。

# Import from {app}
tb591e273 = 從 { $app } 匯入

# {n} host checked, of {total}. | {n} hosts checked, of {total}.
t18f6360c =
    { $n ->
       *[other] 已勾選 { $n } 台主機，共 { $total } 台。
    }

# {was} here is another host: named apart.
t3dd0ab4e = 這裡已有另一台名為 { $was } 的主機：已改用其他名稱。

# Already here as {name}.
t536acaec = 已存在，名稱為 { $name }。

# Added: other hosts go through it.
te8d2ba16 = 已新增：其他主機經由它跳轉。

# No group
t2721e1c1 = 無群組

# {n} left out | {n} left out
t1e072c4b =
    { $n ->
       *[other] 已略過 { $n } 項
    }

# This is not a file hosts can be imported from.
tad56c9e9 = 無法從此檔案匯入主機。

# {app} keeps this file encrypted, so it cannot be read here.
t63a77bb5 = { $app } 將此檔案加密，因此無法在這裡讀取。

# Cannot read it: {e}
t4fd94e68 = 無法讀取：{ $e }

# Its key is PuTTY's .ppk: convert it with puttygen (OpenSSH format) to sign in with it.
t484769a7 = 其金鑰是 PuTTY 的 .ppk：請用 puttygen 轉換為 OpenSSH 格式後再用它登入。

# Its key {name} is in {app}'s own store: export it there, then add it under Keys.
t09682d64 = 其金鑰 { $name } 存放在 { $app } 自己的儲存區中：請在那裡匯出，然後在「金鑰」中新增。

# Its jump host {name} is not among the hosts: left out.
t00d9e5b4 = 其跳板主機 { $name } 不在主機清單中：已略過。

# {name}: not SSH ({protocol})
te0c47344 = { $name }：不是 SSH（{ $protocol }）

# {name}: no address
t9f701d25 = { $name }：沒有位址

# Reading…
t6aad8485 = 正在讀取…

# Back
tc2954bc2 = 返回

# Import {n} host | Import {n} hosts
t040b2da6 =
    { $n ->
       *[other] 匯入 { $n } 台主機
    }

# Hide the password
te44ecfcb = 隱藏密碼

# Show the password
t6d746fd8 = 顯示密碼

# Not read: the password was not given.
tf6b727a9 = 未讀取：沒有輸入密碼。

# Not read: the system did not allow it.
t0def7028 = 未讀取：系統不允許。

# This system cannot ask for an administrator's password.
t8f851e9c = 這個系統無法詢問管理員密碼。

# Not read: {why}
t9133669c = 未讀取：{ $why }

# Ed25519 (recommended)
t7294b934 = Ed25519（建議）

# A name, to tell your keys apart
t6c2bbece = 名稱，用於區分你的金鑰

# Copied the public key.
t66ef7116 = 已複製公鑰。

# Not renamed: {e}
t836adf69 = 未重新命名：{ $e }

# Servers that have its public key will not let it in from here any more, from any of your devices.
tf9cc53bc = 此後你的任何裝置都無法再從這裡用它登入擁有其公鑰的伺服器。

# {hosts} sign in with it: they will try the other ways (the agent, ~/.ssh, a password) instead. Servers that have its public key keep it until you remove it there.
t20cb489a = { $hosts } 使用它登入：這些主機將改為嘗試其他方式（代理程式、~/.ssh、密碼）。擁有其公鑰的伺服器會一直保留該公鑰，直到你在伺服器上將其移除。

# Deleted {name}.
t0c7abd07 = 已刪除 { $name }。

# Not deleted: {e}
t12e9b880 = 未刪除：{ $e }

# The two passphrases differ.
teb0402b1 = 兩次輸入的密碼片語不一致。

# the key is not in the vault
t7ab0b044 = 該金鑰不在保險庫中

# the key does not read
t25447ed3 = 無法讀取該金鑰

# Written to {path} and its .pub.
td30d7d74 = 已寫入 { $path } 及其 .pub 檔案。

# Not written: {e}
t3ccd278a = 未寫入：{ $e }

# Cannot read {path}: {e}
t7b24cd24 = 無法讀取 { $path }：{ $e }

# Saved the passphrase of {file_name}: it is not asked for again.
t181d393f = 已儲存 { $file_name } 的密碼片語：不會再詢問。

# Not saved: {e}
ta9354472 = 未儲存：{ $e }

# {name} is in the vault now, and syncs to your other devices.
td3d8b162 = { $name } 現已在保險庫中，並會同步到你的其他裝置。

# {name} is in the ssh-agent now, until it stops.
tf6d081d4 = { $name } 已加入 ssh-agent，直到其停止執行為止。

# Not added: {e}
t6ff07db9 = 未新增：{ $e }

# {name} is out of the ssh-agent.
t5ed55b5e = { $name } 已從 ssh-agent 中移除。

# Not removed: {e}
t7b4feb23 = 未移除：{ $e }

# The key is not in the vault.
t16ca2ffe = 該金鑰不在保險庫中。

# Forgot the passphrase of {path}: it is asked for again.
t4b242af5 = 已忘記 { $path } 的密碼片語：下次會再次詢問。

# Not forgotten: {e}
t0e3fb3a1 = 未能忘記：{ $e }

# not used by a host yet
t7a67a5ad = 尚未被任何主機使用

# used by {one}
tefe52e8f = 由 { $one } 使用

# used by {a}, {b}
t72e17f0a = 由 { $a }、{ $b } 使用

# used by {n} host | used by {n} hosts
tb629858a =
    { $n ->
       *[other] 由 { $n } 台主機使用
    }

# Copy public key
tccf653ee = 複製公鑰

# Install on…
t0dfc84df = 安裝到…

# no passphrase
ta9025922 = 無密碼片語

# passphrase saved in the vault
t2c083e8e = 密碼片語已儲存在保險庫中

# passphrase
t643fc8a5 = 密碼片語

# also in the vault
t867e5d66 = 也在保險庫中

# the same key as {path}
t0e1c7d80 = 與 { $path } 是同一個金鑰

# the same key as {name} in the vault
tdfa4ba60 = 與保險庫中的 { $name } 是同一個金鑰

# only in the agent
t3c2bc198 = 僅在代理程式中

# the agent's key
t7e7cc13c = 代理程式的金鑰

# (no comment)
t786863d8 = （無註解）

# Export to file…
t7b929ace = 匯出到檔案…

# A passphrase, or none
t79f95085 = 密碼片語，或留空

# The passphrase again
tc3b3d2cc = 再次輸入密碼片語

# Remove from ssh-agent
td745f8e9 = 從 ssh-agent 中移除

# Add to ssh-agent
t44341cdb = 加入 ssh-agent

# Copy to vault
t7ac5f049 = 複製到保險庫

# Save its passphrase…
tf91e6d9a = 儲存其密碼片語…

# Forget its saved passphrase
tc70cfa3b = 忘記已儲存的密碼片語

# Generate a key
t1824e4f6 = 產生金鑰

# Only for you, to tell your keys apart.
te5c40fac = 僅供你自己區分金鑰。

# Type
td155d06d = 類型

# Ed25519 is short, fast and taken by OpenSSH 6.5 and later. RSA for very old servers.
t4146388b = Ed25519 短小、快速，OpenSSH 6.5 及更新版本均支援。RSA 適用於非常舊的伺服器。

# Comment
t984f9ffe = 註解

# Written at the end of the public key: what a server's authorized_keys shows.
t2a1f71fd = 寫在公鑰末尾：即伺服器的 authorized_keys 中顯示的內容。

# Kept in the vault, encrypted, and synced to your other devices, so it needs no passphrase. To use it with ssh or git too, export it to a file, with a passphrase if you like.
t504dc243 = 加密保存在保險庫中，並同步到你的其他裝置，因此不需要密碼片語。若也要在 ssh 或 git 中使用，請將其匯出成檔案，可視需要設定密碼片語。

# Generating…
t12235a6b = 正在產生…

# Generate
tc75562b2 = 產生

# {name} is ready
t17060a6b = { $name } 已就緒

# A server lets this key in once its public key is in the server's ~/.ssh/authorized_keys. Install it on a host from here, or copy it into a web console (GitHub, GitLab, a cloud provider).
tb989d6aa = 伺服器的 ~/.ssh/authorized_keys 中有此金鑰的公鑰後，就會允許它登入。可在這裡將其安裝到主機，或複製到網頁主控台（GitHub、GitLab、雲端服務供應商）。

# Public key
t9981f45f = 公鑰

# Done
t8dd31791 = 完成

# Install on a host…
ta8313af0 = 安裝到主機…

# Import a key file as administrator
t74d1b96b = 以管理員身分匯入金鑰檔案

# Rename the key
t2c552c07 = 重新命名金鑰

# Rename
tc80631f3 = 重新命名

# Export {name}
t78124df8 = 匯出 { $name }

# Written as an OpenSSH key file, for ssh, git and other tools, with its .pub beside it. A passphrase locks the file; the key in the vault stays as it is.
teb4d5edb = 寫為 OpenSSH 金鑰檔案，供 ssh、git 等工具使用，旁邊附帶 .pub 檔案。密碼片語用於鎖定該檔案；保險庫中的金鑰保持不變。

# Passphrase
t191a2dc5 = 密碼片語

# Again
t58fb56ef = 再次輸入

# Choose where…
t65990425 = 選擇位置…

# Unlock {path}
ta8940d72 = 解鎖 { $path }

# This key file has a passphrase. Type it to copy the key into the vault, where it needs none; the file stays as it is.
tc1aba63d = 此金鑰檔案設有密碼片語。輸入密碼片語即可將金鑰複製到保險庫，在保險庫中不需要密碼片語；檔案本身保持不變。

# This key file has a passphrase. Type it to hand the key to the ssh-agent; the file stays as it is.
td51093f3 = 此金鑰檔案設有密碼片語。輸入密碼片語即可將金鑰交給 ssh-agent；檔案本身保持不變。

# Save the passphrase of {path}
ta6e38b23 = 儲存 { $path } 的密碼片語

# Kept in the vault, encrypted, and synced: shellwing then signs in with this key without asking, here and on your other devices.
tf45d84f1 = 加密保存在保險庫中並同步：此後 shellwing 在此裝置和你的其他裝置上，都會直接用此金鑰登入，不再詢問。

# Asking the agent…
tabb2eee4 = 正在詢問代理程式…

# No agent, or it holds no keys.
tcad7e01e = 沒有代理程式，或代理程式中沒有金鑰。

# Keys
t602b32ed = 金鑰

# Import key file…
t68acce01 = 匯入金鑰檔案…

# As administrator…
t51b1ff28 = 以管理員身分…

# Generate key…
t0d000853 = 產生金鑰…

# Keys for signing in to servers. Keys you generate or import here are kept in the vault, encrypted, and sync to your other devices.
t9da1da72 = 用於登入伺服器的金鑰。在這裡產生或匯入的金鑰會加密保存在保險庫中，並同步到你的其他裝置。

# The vault cannot be read: {p}
t650c9448 = 無法讀取保險庫：{ $p }

# In the vault
ta13ebcfd = 在保險庫中

# synced · used only by shellwing
t0714e99d = 已同步 · 僅供 shellwing 使用

# None yet: generate one, or copy one of your key files here.
t95a0c0ba = 還沒有：產生一個，或將你的某個金鑰檔案複製到這裡。

# In ~/.ssh
t6420c141 = 在 ~/.ssh 中

# key files on this computer, shared with ssh and git
t77dbc96f = 這台電腦上的金鑰檔案，與 ssh 和 git 共用

# No key files.
t4c7991a8 = 沒有金鑰檔案。

# In ssh-agent
t98288f7c = 在 ssh-agent 中

# offered first when connecting
tc83ab408 = 連線時優先提供

# Hosts set to Automatic try the agent, then ~/.ssh, then the vault, then ask for a password.
t0d28103e = 設為「自動」的主機會先嘗試代理程式，然後是 ~/.ssh，再來是保險庫，最後詢問密碼。

# Find a host, or type one to find hashed lines
te7877ac6 = 尋找主機，或輸入主機名稱以尋找已雜湊的行

# Cannot read known_hosts: {e}
t57b65f0a = 無法讀取 known_hosts：{ $e }

# Removed line {line}: the next connection to it asks about its key. The file as it was is known_hosts.old.
tcea0bcc6 = 已移除第 { $line } 行：下次連線到該主機時會詢問其金鑰。原檔案保存為 known_hosts.old。

# No hosts yet: each one you trust is added here.
t72b46d71 = 還沒有主機：你信任的每台主機都會加到這裡。

# None matches.
tc9b5b29c = 沒有符合的項目。

# a hashed name
t87a3980c = 已雜湊的名稱

# {typed} (hashed)
t63339ce3 = { $typed }（已雜湊）

# {names} and {hashed} hashed
ta6fa2480 = { $names } 及 { $hashed } 個已雜湊的名稱

# revoked
tb4e706f5 = 已撤銷

# certificate authority
t5299ff65 = 憑證授權單位

# {fingerprint} · line {line}
t25339948 = { $fingerprint } · 第 { $line } 行

# Known hosts
tc951355f = 已知主機

# Open known_hosts
t61ed7186 = 開啟 known_hosts

# The servers you trust, and their keys, from {path}: the same file ssh reads. A server showing another key is refused, and its pane says what changed. Removing one makes the next connection ask about it again.
tfb280692 = 你信任的伺服器及其金鑰，來自 { $path }：與 ssh 讀取的是同一個檔案。出示其他金鑰的伺服器會被拒絕，其窗格會說明有哪些變化。移除某項後，下次連線時會再次詢問。

# {n} key | {n} keys
tc219ff12 =
    { $n ->
       *[other] { $n } 個金鑰
    }

# Snippet library
t1212f75d = 程式碼片段庫

# Its tool (PostgreSQL)
tff6e50ee = 所屬工具（PostgreSQL）

# Its task (Backup)
t301e1817 = 所屬任務（備份）

# Both (PostgreSQL · Backup)
t116d70a6 = 兩者（PostgreSQL · 備份）

# Find a command: a tool, a task, a word…
tc13a8368 = 尋找指令：工具、任務、關鍵字…

# The vault is locked: unlock it in the main window.
te327c98e = 保險庫已鎖定：請在主視窗中解鎖。

# {n} snippet added: run it from the palette. | {n} snippets added: run them from the palette.
t10cc86d5 =
    { $n ->
       *[other] 已新增 { $n } 個程式碼片段：可從命令面板執行。
    }

# Every task
t27417099 = 所有任務

# Not added yet
t18e34a9e = 尚未新增

# Every tool
t72ff8f76 = 所有工具

# Added
tb35c3185 = 已新增

# Nothing here: try other words, or every task.
ta46c06a7 = 這裡什麼都沒有：換個關鍵字試試，或選擇所有任務。

# Pick the {n} not added yet | Pick all {n} not added yet
tb7c21d1f =
    { $n ->
       *[other] 選取全部 { $n } 個尚未新增的
    }

# Pick the {n} shown | Pick all {n} shown
tbaef77d7 =
    { $n ->
       *[other] 選取顯示的全部 { $n } 個
    }

# Makes changes
te471188d = 會進行變更

# Added ✓
t27d1ed36 = 已新增 ✓

# Added ×{n}
t9e411fdf = 已新增 ×{ $n }

# Click a command to see it, and adjust it before adding. Tick those to add.
t72e679a1 = 按一下指令即可查看，並可在新增前調整。勾選要新增的指令。

# Docs ↗
tffd1857b = 文件 ↗

# Options
t353e0d45 = 選項

# Run with sudo
tf1d67ebb = 以 sudo 執行

# it needs root
t992a8383 = 需要 root

# Runs
t9a5f395b = 執行位置

# On the host
t1842b6cb = 在主機上

# In a Docker container: asks which
te04a8531 = 在 Docker 容器中：執行時詢問哪個容器

# The files it reads or writes are the container's.
t33082a7c = 它讀寫的是容器內的檔案。

# None: it asks, or goes without
tfc99399b = 無：由指令自行詢問，或不使用密碼

# It reads {var}: give it an environment that has it.
t1a1c7252 = 它會讀取 { $var }：請為它指定含有 { $var } 的環境。

# has {var}
t4d81af7a = 含 { $var }

# None yet: add one in Settings › Environments.
t769ef9f6 = 還沒有：請在 設定 › 環境 中新增。

# Asked when it runs: {names}. Once added, it is yours: edit it in its window.
tfc64bf52 = 執行時詢問：{ $names }。新增後它就屬於你了：可在它的視窗中編輯。

# It makes changes: added, it is typed and waits for you to press Enter.
t4d1e2e14 = 會進行變更：新增後只會輸入指令，等你按 Enter 才執行。

# In your snippets once. | In your snippets {n} times.
t028f555a =
    { $n ->
       *[other] 已新增到你的程式碼片段 { $n } 次。
    }

# {n} picked | {n} picked
tf375b5ad =
    { $n ->
       *[other] 已選取 { $n } 個
    }

# Tick the commands to add; each becomes a snippet of your own.
t71ce4a51 = 勾選要新增的指令；每個指令都會成為你自己的程式碼片段。

# Add {n} to my snippets | Add {n} to my snippets
t9489b24d =
    { $n ->
       *[other] 將 { $n } 個新增到我的程式碼片段
    }

# Add to my snippets
tacccc61d = 新增到我的程式碼片段

# File under
t7be2ad59 = 歸類到

# No config directory to save to.
ta5f37ee4 = 沒有可儲存的設定目錄。

# Theme `{want}` not found; using the default.
t1cda442a = 找不到主題 `{ $want }`；改用預設主題。

# {host} sets its own theme in hosts.toml; change it there.
tec1b7d01 = { $host } 在 hosts.toml 中設定了自己的主題；請在那裡修改。

# Theme `{id}` not found.
tbae3cb18 = 找不到主題 `{ $id }`。

# Blue and slate
t35054fdd = 藍色與石板灰

# Purple and pink
t6bae17ce = 紫色與粉紅色

# Green and teal
tfc91f0a1 = 綠色與藍綠色

# Warm
t04a11b58 = 暖色

# Gradient
t993c73c5 = 漸層

# Gradient, light
td685ec1b = 漸層，淺色

# Light, cool
tf5e42e16 = 淺色，冷色調

# Light, warm
tdd571ace = 淺色，暖色調

# Your themes
tb2e83d5c = 你的主題

# About shellwing
t884dc61f = 關於 shellwing

# Settings…
t64d0d0b4 = 設定…

# Services
t63b30055 = 服務

# Hide shellwing
t0b646e04 = 隱藏 shellwing

# Hide Others
tb1ea29d0 = 隱藏其他

# Show All
ta23c130f = 顯示全部

# Edit
tc2c76cb1 = 編輯

# Cut
t58e25863 = 剪下

# Select All
tcd7e3b12 = 全選

# Window
te78631fd = 視窗

# Minimize
tf0ffec5d = 縮到最小

# Zoom
t62399752 = 縮放

# Help
tb89df01a = 輔助說明

# shellwing Website
t2900a847 = shellwing 網站

# Image from {host}
t4b45629c = 來自 { $host } 的圖片

# Loading the image…
t457184d7 = 正在載入圖片…

# Image not synced yet
tf2f8e6ad = 圖片尚未同步

# The image cannot be shown
teac0ac18 = 無法顯示圖片

# The pasted image
t10124f90 = 貼上的圖片

# {name} is too large to be an image here.
t6bd6209b = { $name } 太大，無法作為圖片放在這裡。

# {name} cannot be read: {e}
teff3eb8d = 無法讀取 { $name }：{ $e }

# {name} is not an image that can be read.
t53d0e31f = { $name } 不是可讀取的圖片。

# {name} is too large an image ({width} × {height}).
tad4a609d = { $name } 圖片太大（{ $width } × { $height }）。

# {host} is on a private network: its image was not downloaded.
tf2d8cf64 = { $host } 位於私人網路：未下載其圖片。

# {name} could not be downloaded: {e}
t66ad539b = 無法下載 { $name }：{ $e }

# New note
t788c7123 = 新增筆記

# Title
t24d471a9 = 標題

# No category
t44662d06 = 無分類

# Write here; Markdown shows as you type.
t117b6c23 = 在這裡書寫；Markdown 會在輸入時呈現效果。

# Copy Image
tf77eb889 = 複製圖片

# Save Image As…
t4504c6b5 = 將圖片另存為…

# It is not in the vault any more.
td11af590 = 它已不在保險庫中。

# Images show in Markdown notes; this note is plain text.
tb31ba949 = 圖片只會顯示在 Markdown 筆記中；此筆記是純文字。

# Images go in while the note is edited.
t6f2c9191 = 圖片需在編輯筆記時插入。

# shellwing downloads them from {hosts}, which learn your address. They are then kept in the vault, encrypted, and the links in the note are replaced.
t4f35c5e2 = shellwing 會從 { $hosts } 下載這些圖片，這些伺服器會得知你的位址。圖片隨後會加密保存在保險庫中，筆記中的連結也會被取代。

# Some come over plain http: they could be altered on the way.
tfe0055bd = 部分圖片透過未加密的 http 傳輸：可能在傳輸途中遭到竄改。

# Download the note's image from the web? | Download the note's {n} images from the web?
t81c8cf06 =
    { $n ->
       *[other] 要從網路下載筆記中的 { $n } 張圖片嗎？
    }

# Export
te86349d3 = 匯出

# Export the note?
t3fc8daf1 = 要匯出筆記嗎？

# The note and its images are written as files, not encrypted: anyone who can read the folder can read them.
t599b6331 = 筆記及其圖片會以未加密的檔案寫出：任何能讀取該資料夾的人都能讀取它們。

# Exported without an image not synced yet. | Exported without {n} images not synced yet.
t9b7fcb65 =
    { $n ->
       *[other] 已匯出，但缺少 { $n } 張尚未同步的圖片。
    }

# Not exported: {e}
t9d93dffa = 未匯出：{ $e }

# Insert
t0f317948 = 插入

# this note
t4545c373 = 這則筆記

# It goes from the vault, and from your other devices once they sync.
t3c6666da = 它將從保險庫中刪除，你的其他裝置同步後也會刪除。

# The vault's passphrase
tb66334ea = 保險庫的密碼片語

# Wrong passphrase.
t2ebec270 = 密碼片語錯誤。

# For a host ▾
tfa622581 = 用於主機 ▾

# No hosts yet.
t71734b03 = 還沒有主機。

# Saving…
tbd79b37d = 正在儲存…

# Saved
t8a6979e4 = 已儲存

# Plain text
tb7fc0ade = 純文字

# Preview
tfdda4cf7 = 預覽

# Sensitive
tf603feef = 敏感

# Show to AI
t2c763301 = 顯示給 AI

# Download Image | Download {n} Images
t2594894c =
    { $n ->
       *[other] 下載 { $n } 張圖片
    }

# Export…
tc8865b2d = 匯出…

# Sensitive: its text shows once it is you.
tb81fab1b = 敏感：確認是你本人後才會顯示內容。

# Show the text
t0ff690fe = 顯示內容

# Confirm it is you in the system's prompt…
t3ab56316 = 請在系統對話框中確認是你本人…

# No passphrase guards the vault, so anyone at this device can show it.
t41e36c52 = 保險庫沒有密碼片語保護，因此任何使用此裝置的人都能顯示它。

# Insert into {pane}
t3d5eaffc = 插入到 { $pane }

# No shell to insert into
t825e7370 = 沒有可插入的 shell

# Insert Image…
t012e861b = 插入圖片…

# Copy as Markdown
t944799cd = 複製為 Markdown

# Turn into
t10726570 = 轉換為

# Text
t3e142d5e = 文字

# Heading 1
ta590c41a = 標題 1

# Heading 2
ta490c287 = 標題 2

# Heading 3
ta390c0f4 = 標題 3

# Bulleted list
t1721be78 = 項目符號清單

# Numbered list
t910847bb = 編號清單

# To-do
t082e6fd6 = 待辦事項

# Quote
t5abe5677 = 引言

# Callout
t10591ec3 = 標註

# Code block
t3026e515 = 程式碼區塊

# Insert row above
t2f1931cd = 在上方插入列

# Insert row below
t870e8f41 = 在下方插入列

# Duplicate row
te898fcce = 複製列

# Insert column left
tb49d3fc3 = 在左側插入欄

# Insert column right
t60f12dcc = 在右側插入欄

# Align left
tbdd22217 = 靠左對齊

# Align center
t76127b0f = 置中

# Align right
t1a76ce88 = 靠右對齊

# Grid style
t531d1674 = 格線樣式

# Striped style
t10b52f0d = 條紋樣式

# Header style
te7eb6c45 = 標題列樣式

# Minimal style
t70f1e7d5 = 極簡樣式

# Delete row
t33de1b52 = 刪除列

# Delete column
tea682d34 = 刪除欄

# Delete table
t29ccb392 = 刪除表格

# Untitled note
t4ce277c4 = 未命名筆記

# Recent
t50e888fe = 最近使用

# Snippets
t648fcbf7 = 程式碼片段

# Environments
t273b1ccb = 環境

# Config files
t16261310 = 設定檔

# Notes
t0ff01b6a = 筆記

# Actions
te65fb504 = 動作

# Find a host, or type user@host
t18f005c7 = 尋找主機，或輸入 user@host

# Find a saved password or passphrase
t8452d3bc = 尋找已儲存的密碼或密碼片語

# Find a theme
ta5e61028 = 尋找主題

# Connect
tdb89a899 = 連線

# Connect to {typed}
t51c5c888 = 連線到 { $typed }

# a new address; a Host block in ~/.ssh/config applies
t69b58e6c = 新位址；會套用 ~/.ssh/config 中的 Host 區塊

# {n} more in the snippet library… | {n} more in the snippet library…
t51d15edf =
    { $n ->
       *[other] 程式碼片段庫中還有 { $n } 個…
    }

# Enter again to forget
t850e9777 = 再按一次 Enter 即可忘記

# Nothing matches.
tf8e003c3 = 沒有符合的項目。

# ↑↓ move   Tab next group   Enter go to   {new_tab} new tab   Esc close   type > for actions only
tb494b680 = ↑↓ 移動   Tab 下一組   Enter 前往   { $new_tab } 新分頁   Esc 關閉   輸入 > 僅顯示動作

# ↑↓ preview   Enter keep   Esc go back
t60259b3c = ↑↓ 預覽   Enter 保留   Esc 返回

# ↑↓ move   Enter twice forget   Esc close   secrets are never shown
tbc202ae0 = ↑↓ 移動   按兩次 Enter 忘記   Esc 關閉   絕不顯示機密資訊

# Enter copies   Esc close
t39061ccf = Enter 複製   Esc 關閉

# Enter answers   Esc cancels
tbfdc091c = Enter 回答   Esc 取消

# ↑↓ move   Enter choose   Esc cancel
te39c67c2 = ↑↓ 移動   Enter 選擇   Esc 取消

# Find hosts
t1f19b271 = 尋找主機

# sudo password
t6f1147fd = sudo 密碼

# Run on hosts
t20ee87e4 = 在多台主機上執行

# Choose at least one host.
t98a361a0 = 請至少選擇一台主機。

# Type a command or a script first.
tc08b2b46 = 請先輸入指令或指令碼。

# The script is larger than {kb} KB.
t3c583c57 = 指令碼超過 { $kb } KB。

# none chosen
t23b63bc7 = 未選擇

# {picked} of {all}
tb6c0f13d = { $picked }/{ $all }

# No hosts yet: add one in the host list.
tb1cb1380 = 還沒有主機：請在主機清單中新增。

# chosen
t88efc3c3 = 已選擇

# from #!
te59619bf = 來自 #!

# default
t933b5bde = 預設

# Command or script
t9263b49e = 指令或指令碼

# Open file…
teb1476db = 開啟檔案…

# From a snippet…
t5b2e9f81 = 從程式碼片段…

# From the first line
t4eea1d86 = 依第一行

# No snippets yet.
ta1f34f58 = 還沒有程式碼片段。

# At most
tc4220f87 = 最多

# at once
t73078e59 = 台同時執行

# Give up after
t72dfc173 = 等待

# seconds
t66b6cdea = 秒後放棄

# One host first, the rest when you say
t2dc320ca = 先在一台主機上執行，其餘待你確認

# Cmd+Enter runs
tc5c50a00 = Cmd+Enter 執行

# Ctrl+Enter runs
t1e0dc7f1 = Ctrl+Enter 執行

# Run
t8d57e66a = 執行

# Run on {n} host | Run on {n} hosts
t9f3562b2 =
    { $n ->
       *[other] 在 { $n } 台主機上執行
    }

# Run it on {first} first, then the other {n}?
tdeeed76d = 要先在 { $first } 上執行，再在其餘 { $n } 台主機上執行嗎？

# Run it on {n} host? | Run it on {n} hosts?
t15434ee6 =
    { $n ->
       *[other] 要在 { $n } 台主機上執行嗎？
    }

# {interpreter}, {n} line | {interpreter}, {n} lines
t8077e5da =
    { $n ->
       *[other] { $interpreter }，{ $n } 行
    }

# signing in to {n} of {all}…
t6d7d8e5a = 正在登入 { $n }/{ $all } 台主機…

# {n} of {all} signed in
t11ab0d58 = 已登入 { $n }/{ $all } 台

# at most {n} at once
td03e9105 = 最多 { $n } 台同時執行

# Signing in: asked now, once
t41418846 = 登入：現在一次問完

# {target}'s password, again: that one was refused
t39e81801 = { $target } 的密碼，請重新輸入：剛才的密碼被拒絕

# {target}'s password
t8989af6d = { $target } 的密碼

# The passphrase of {key}
tb9a076ee = { $key } 的密碼片語

# A host key never seen before: {algorithm} {fingerprint}
t064ebede = 從未見過的主機金鑰：{ $algorithm } { $fingerprint }

# Leave it out
taaff8ec9 = 排除

# Trust it
tf80adc72 = 信任此金鑰

# OK
t85e4b82f = 好

# {host} is left out: {why}
ta0fb8060 = { $host } 已排除：{ $why }

# sudo password, for every host
tf9f4ad8f = sudo 密碼，適用於所有主機

# The same on every host
t09beea56 = 所有主機皆相同

# The script uses sudo: the password goes to each host with it, for sudo there to read, never on a command line, in a file or in what is shown. It is forgotten once the run starts.
t893beb5f = 指令碼使用了 sudo：密碼會隨指令碼傳送到每台主機，供該主機上的 sudo 讀取，絕不會出現在命令列、檔案或顯示的內容中。開始執行後即會忘記密碼。

# Run on {host}
t53629f2b = 在 { $host } 上執行

# started {when}
t0addf546 = 開始於 { $when }

# ran at {when}
tc1949fbd = 執行於 { $when }

# Again on the {n} that failed | Again on the {n} that failed
t40c7552d =
    { $n ->
       *[other] 在失敗的 { $n } 台主機上重新執行
    }

# Run again
t7e879b86 = 重新執行

# {n} ok
t230daddb = { $n } 台成功

# {n} failed
t747c50a8 = { $n } 台失敗

# {n} to go
t9b6bf176 = 還剩 { $n } 台

# {n} stopped
td3275eca = { $n } 台已停止

# By output
t58a5f0b1 = 依輸出

# By host
ta32dd06e = 依主機

# The first host is done. The other {n} wait for you.
tdc76953e = 第一台主機已完成。其餘 { $n } 台正在等你。

# Run on the other {n} | Run on the other {n}
t4cc1f343 =
    { $n ->
       *[other] 在其餘 { $n } 台主機上執行
    }

# Still going
t1099eee7 = 仍在執行

# Stopped before they ended
t0c0b45b9 = 在結束前已停止

# It printed more than {mb} MB: the rest is not kept.
t3b5e54ea = 輸出超過 { $mb } MB：其餘部分不會保留。

# Open a tab
t85019429 = 開啟分頁

# Given up on after {s} seconds.
tf245d128 = { $s } 秒後已放棄。

# sudo did not take the password
tb2c3fb01 = sudo 未接受密碼

# sudo asked for a password
t31a388e9 = sudo 要求輸入密碼

# did not connect
t7efff279 = 未能連線

# given up on
t4eec5298 = 已放棄

# signing in
t727e0a33 = 正在登入

# asks something
tf96d1b57 = 正在詢問

# signed in
t1a42c214 = 已登入

# left out
t73aeedd4 = 已排除

# waiting
teeda06a8 = 正在等待

# sudo refused
tdd8b1f54 = sudo 已拒絕

# sudo takes no askpass
teac38fc7 = sudo 不接受 askpass

# An old sudo-rs: the password cannot reach it. The host's classic sudo takes it.
tb15d7c10 = 舊版 sudo-rs：密碼無法傳給它。主機上的傳統 sudo 可以接受。

# What each host says shows here, grouped by output.
taede9a2c = 每台主機的輸出會顯示在這裡，依輸出分組。

# It runs as ssh host 'command' would, with no terminal, read whole before it starts, so nothing in it reads the rest of it. sudo's password is asked once, before it runs; anything else that asks (a y/n) gets no answer.
t82319ee2 = 它的執行方式如同 ssh host 'command'：沒有終端機，開始前會完整讀入，因此其中的內容不會讀取其餘部分。sudo 的密碼會在執行前詢問一次；其他任何詢問（例如 y/n）都不會得到回答。

# About
t58e096de = 關於

# © {year} HivePaaS. The shellwing name and logo are trademarks of HivePaaS.
ta956e96f = © { $year } HivePaaS。shellwing 名稱和標誌是 HivePaaS 的商標。

# A native SSH client for Linux, macOS and Windows.
t182e3bec = 適用於 Linux、macOS 和 Windows 的原生 SSH 用戶端。

# Version {version} · {os} {arch}
t6bead5ae = 版本 { $version } · { $os } { $arch }

# Copy version info
t3d37483c = 複製版本資訊

# Copied: {info}
t183c7f9f = 已複製：{ $info }

# Updates
t483075a5 = 更新

# The App Store keeps shellwing up to date.
tdd0bcfd9 = App Store 會讓 shellwing 保持最新。

# Rate shellwing
t6ed327fe = 為 shellwing 評分

# This build has no release keys, so it cannot tell of updates.
t378182cb = 此版本沒有發行金鑰，因此無法通知更新。

# shellwing {version} is ready
t3f4cfe3f = shellwing { $version } 已就緒

# It is installed when you quit, or now with Restart.
t6fecac86 = 會在結束時安裝，或按「重新啟動」立即安裝。

# Restart now
t54001a7c = 立即重新啟動

# shellwing {version}
tfc977e10 = shellwing { $version }

# Looking for a newer version…
tf1905fe9 = 正在檢查新版本…

# shellwing {version} is out
t5b33836c = shellwing { $version } 已發布

# Run these in a terminal. They check the download against the signed list of releases, and sudo asks for your password.
t98b9753c = 請在終端機中執行這些指令。它們會根據已簽署的版本清單驗證下載內容，sudo 會詢問你的密碼。

# Copied.
t53842cb1 = 已複製。

# Open in a local terminal
t556d080c = 在本機終端機中開啟

# Skip this version
t2c33d756 = 略過此版本

# How to update
t3603428f = 如何更新

# Download and install
t1a99173f = 下載並安裝

# {by} updates it: {command}
tdf2cab9c = 透過 { $by } 更新：{ $command }

# {by} updates it.
t84b27295 = 透過 { $by } 更新。

# It is downloaded and checked, then installed when you quit.
tb46c0678 = 下載並驗證後，會在結束時安裝。

# Download the package for your system, and install it with {tool}.
tb4036d6e = 下載適用於你系統的套件，然後用 { $tool } 安裝。

# Download it, and install it in place of this one.
t39312eae = 下載後安裝，取代目前的版本。

# The download failed: {why}
t5e96c075 = 下載失敗：{ $why }

# The last look failed: {why}
td122a092 = 上次檢查失敗：{ $why }

# Up to date (looked {when}).
t4665ef60 = 已是最新版本（上次檢查：{ $when }）。

# Not looked yet.
t5a3ba058 = 尚未檢查。

# This is a beta: you are told of newer betas, and of the release that follows them.
t1d6a96bc = 這是測試版：會通知你較新的測試版，以及隨後推出的正式版。

# This is a release: you are told of newer releases, not of betas.
t9d2d8250 = 這是正式版：會通知你較新的正式版，但不會通知測試版。

# Check now
t4f0e0677 = 立即檢查

# Look for updates once a day
tcc27ace1 = 每天檢查一次更新

# It reads the list of releases from GitHub, and believes it only when its signatures verify. Nothing is downloaded or installed without you.
t258cdfd9 = 會從 GitHub 讀取版本清單，且僅在簽章驗證通過時才採信。未經你同意，不會下載或安裝任何內容。

# Visit shellwing.app
t1d2ed540 = 前往 shellwing.app

# Report a problem
t7b1728e7 = 回報問題

# Release notes
tc52ab62f = 版本資訊

# Open source
ta04619ce = 開放原始碼

# shellwing is free and open source, under the GPL-3.0-or-later license. Read the code, build it yourself, report a problem or send a fix.
tcde8081b = shellwing 是免費的開放原始碼軟體，採用 GPL-3.0-or-later 授權條款。歡迎閱讀程式碼、自行建置、回報問題或提交修正。

# A native HTTP(S) debugging proxy that keeps up with big sessions.
t86e5ad3e = 原生 HTTP(S) 除錯代理，大型工作階段也跟得上。

# See, pause and change every request your apps make: mobile and desktop apps, servers and AI agents.
tb382bdc2 = 查看、暫停並修改應用程式發出的每個請求：行動與桌面應用程式、伺服器以及 AI 代理。

# Visit tracewing.app
t4668641f = 前往 tracewing.app

# A file archiver that puts every core to work and opens archives safely.
t5d2a9fa0 = 讓每個核心都投入運作、安全開啟封存檔的檔案壓縮工具。

# ZIP, 7z, RAR, tar and more, on macOS, Windows and Linux.
tc05c7ec9 = ZIP、7z、RAR、tar 等格式，支援 macOS、Windows 和 Linux。

# Visit packwing.app
t11cbc28f = 前往 packwing.app

# From the same author
te0bcddcb = 同一作者的作品

# Open source · Apache-2.0
tf33a768c = 開放原始碼 · Apache-2.0

# A self-hosted platform for your apps, built on Docker Swarm
t92f3d8ce = 以 Docker Swarm 為基礎的自架應用程式平台

# On your servers
te5da903f = 在你的伺服器上

# Deploy from Git or a Docker image, with domains and automatic TLS, logs, metrics and scaling across a cluster.
t1671a837 = 從 Git 或 Docker 映像檔部署，內建網域與自動 TLS、記錄、指標，並可在叢集中擴展。

# On your own computer
t75086b1c = 在你自己的電腦上

# Install it on your own computer in place of Docker Desktop or Portainer, and still get full app management on top.
te7416212 = 可直接安裝在你自己的電腦上，取代 Docker Desktop 或 Portainer，同時提供完整的應用程式管理功能。

# 300+ one-click apps
t6a770b0a = 300+ 一鍵安裝應用程式

# Deploy on push
tb0bfc3e9 = 推送即部署

# Pull request previews
t4e4180fc = Pull Request 預覽

# Automatic TLS
t9e9776ed = 自動 TLS

# Live logs and metrics
tebe3a172 = 即時記錄與指標

# Functions
t69d796ee = 函式

# Visit hivepaas.com
t0632975a = 前往 hivepaas.com

# You might also like HivePaaS, from the same author: an open-source, self-hosted alternative to Heroku, Render and Coolify.
t1f5d9e97 = 你可能也會喜歡同一作者的 HivePaaS：一個開放原始碼、可自架的 Heroku、Render 和 Coolify 替代方案。

# Press a digit from 1 to 9 with the keys to hold, such as {example}: the digit picks the tab.
t78f1fce3 = 按住修飾鍵的同時按 1 到 9 中的數字，例如 { $example }：數字用於選擇分頁。

# Reset
t0ac8a560 = 重設

# Every shortcut back to its own keys?
t0990da9d = 要將所有快速鍵恢復為預設按鍵嗎？

# Reset all
t3c3d9373 = 全部重設

# Keyboard
t27d1a714 = 鍵盤

# Window shortcuts never reach the remote host. Click a key to change it and press the new one (Esc stops); + gives a shortcut one more key, × takes one away. They are kept in config.toml, under [shortcuts].
t1bbd6fbd = 視窗快速鍵永遠不會傳送到遠端主機。按一下按鍵，再按下新的按鍵即可變更（Esc 停止）；+ 為快速鍵再多加一個按鍵，× 移除一個。它們保存在 config.toml 的 [shortcuts] 下。

# In a pane, cannot be changed
t8cb028d3 = 窗格內，無法變更

# Use it anyway
t52386b1a = 仍要使用

# Swap
te519d36e = 交換

# {key} is {what}'s. Swap: {what} gets {old}.
t6f1711d7 = { $key } 已指派給「{ $what }」。交換：「{ $what }」改用 { $old }。

# Move it here
t8c848ead = 移到這裡

# {key} is {what}'s. Move it here: {what} loses it.
t010b909d = { $key } 已指派給「{ $what }」。移到這裡：「{ $what }」將不再使用 { $key }。

# Programs in the terminal use {key} (as Ctrl+R searches the shell's history, Alt+B goes back a word): taken here, they never get it.
t13aa6dfa = 終端機中的程式會用到 { $key }（例如 Ctrl+R 搜尋 shell 歷史記錄，Alt+B 往回移一個單字）：在這裡佔用後，它們將再也收不到 { $key }。

# Press keys…
t2b545ab4 = 請按下按鍵…

# License
t38e70ee4 = 授權

# Plus, monthly, from the App Store
tbaef90af = Plus，按月，來自 App Store

# Plus, yearly, from the App Store
t0c9b32d6 = Plus，按年，來自 App Store

# Renews {day}
t83e9c94f = { $day } 續訂

# Ends {day}
t34a7f3d3 = { $day } 結束

# Current
tb3d0c37a = 有效

# Your subscription
t28aa1e33 = 你的訂閱

# Manage Subscription
t11820d57 = 管理訂閱

# Your other devices
t347df3d7 = 你的其他裝置

# Link the subscription to an account on the portal, in your browser: its key then works in shellwing on your other devices, and renews with the subscription. Only the App Store's record of the subscription is sent.
tde84d8f9 = 在瀏覽器中將訂閱連結到入口網站的帳號：其金鑰之後可在你其他裝置上的 shellwing 使用，並隨訂閱續訂。只會傳送 App Store 對這項訂閱的紀錄。

# Use Plus on your other devices
tecf0e2cd = 在其他裝置使用 Plus

# Not linked: {why}
taa104503 = 未連結：{ $why }

# {yearly} a year, or {monthly} a month
t4341aaa0 = 每年 { $yearly }，或每月 { $monthly }

# Not sold in your country's App Store
t589a9b3c = 你所在國家或地區的 App Store 未販售

# Subscribe for a year
tbd520104 = 訂閱一年

# Subscribe for a month
tf3cf4d6d = 訂閱一個月

# Waiting for approval: Plus is yours once it is given.
t1916aaf7 = 等待核准：核准後即可使用 Plus。

# The App Store found no subscription of yours to restore.
ta4460358 = App Store 找不到可恢復的訂閱。

# The App Store said: {why}
t63db2287 = App Store 回覆：{ $why }

# Plans
t88c56053 = 方案

# Coming soon
t91ee7fb9 = 即將推出

# Restore Purchases
t8ade61c5 = 恢復購買項目

# Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your iPhone counts here too.
t92e6e85d = 透過你的 Apple 帳號付款，並持續續訂，直到你在 App Store 取消。在 iPhone 上購買的 Plus 在這裡也有效。

# shellwing {plan}, a trial
tba91ceb2 = shellwing { $plan }（試用）

# shellwing {plan}
t1473b1a3 = shellwing { $plan }

# Your key
tef1ffe45 = 你的金鑰

# Issued to
t44ef5cad = 持有人

# Valid
td2661011 = 有效期限

# Seats
t8f706321 = 席位

# Manage subscription
ta4d53e37 = 管理訂閱

# Asking for a newer key…
t4f3129ec = 正在要求較新的金鑰…

# The last refresh failed: {why}
t983c8222 = 上次重新整理失敗：{ $why }

# Ask for a newer key once a day
te0f1a844 = 每天要求一次較新的金鑰

# It sends the key alone to the portal it came from, so that a renewal, a change of plan or a cancel reaches this device within a day. Off, the key lasts to its end.
tea0c1e7d = 只會把金鑰傳送到核發它的入口網站，讓續訂、變更方案或取消訂閱在一天內反映到此裝置。關閉後，金鑰會一直有效到期滿。

# $1.99 a month, or $19.99 a year
t2b071dec = 每月 $1.99，或每年 $19.99

# Or try it free for 14 days, once, from the same page.
tc858f7b6 = 也可以在同一頁面免費試用 14 天，僅限一次。

# Enter a key
tcff591bd = 輸入金鑰

# The key was emailed to you, and is on your account's page. Paste it whole: line breaks do not matter. It stays on this device: each of yours takes it once.
td0b781e2 = 金鑰已透過電子郵件寄給你，也可以在你的帳戶頁面中找到。請完整貼上：換行沒有關係。它只保存在此裝置上：你的每台裝置各輸入一次。

# Activate
t3b8f0190 = 啟用

# Open the vault to keep a key on this device.
t72582353 = 開啟保險庫，才能在此裝置上保存金鑰。

# Paste your license key first.
t3a7a91f5 = 請先貼上你的授權金鑰。

# General
t5561fd0b = 一般

# Appearance
t31018b9f = 外觀

# SSH and security
t699a801a = SSH 與安全性

# Vault
td432914f = 保險庫

# AI
t23d5135f = AI

# Off Apple devices, iCloud asks more: you sign in to your Apple ID in the browser, with its password and code, and again whenever Apple ends the sign-in. It syncs slower than on a Mac or iPhone, and a first sync of a big vault takes minutes.
t607f81d5 = 在 Apple 裝置以外，iCloud 要求更多：你要在瀏覽器中以密碼和驗證碼登入 Apple 帳號，每當 Apple 結束登入時還要再登入一次。同步速度比在 Mac 或 iPhone 上慢，大型保險庫的首次同步需要幾分鐘。

# Its password (an app password, where it has them)
t22e462e2 = 該服務的密碼（若支援應用程式密碼，請使用應用程式密碼）

# none: the top of the bucket
t863402f7 = 留空：儲存貯體的根目錄

# Its secret
t5709e2db = 對應的私密存取金鑰

# https://github.com/you/vault.git, or git@github.com:you/vault.git
t367f2cde = https://github.com/you/vault.git，或 git@github.com:you/vault.git

# its default
t7a9ad2ec = 預設分支

# one that may push there
t4399d721 = 可推送到那裡的權杖

# none: git signs in as it does for you
ta76cffea = 留空：git 以你平常的方式登入

# any (Gitea: yours)
t97f35ca8 = 任意（Gitea：你的使用者名稱）

# The address the browser shows
te5cbb3fd = 瀏覽器顯示的網址

# choose a folder
tcaf5dc69 = 選擇資料夾

# Fill in the server's address.
tce72be65 = 請填寫伺服器位址。

# The address starts with https://.
t2ed84724 = 網址須以 https:// 開頭。

# Fill in the address, the user and the password.
t164fba4d = 請填寫網址、使用者和密碼。

# Fill in the endpoint, the bucket, the access key and its secret.
t03a28947 = 請填寫端點、儲存貯體、存取金鑰及其私密存取金鑰。

# The endpoint starts with https://.
t64b883b1 = 端點須以 https:// 開頭。

# Fill in the repository's address.
t5a34e5a8 = 請填寫存放庫的網址。

# The git built into shellwing reaches a repository over HTTPS: its https:// address.
tc591a707 = shellwing 內建的 git 透過 HTTPS 存取存放庫：請使用其 https:// 網址。

# Fill in a token: the git built into shellwing signs in with one.
tbeeaf8d8 = 請填寫權杖：shellwing 內建的 git 以權杖登入。

# {shell} (yours)
tb016dc00 = { $shell }（你的）

# e.g. code -n, or /path/to/editor --flag
t455dc834 = 例如 code -n，或 /path/to/editor --flag

# Paste your license key
t3c4da5cf = 貼上你的授權金鑰

# Keep logs here
t18df5c77 = 將記錄保存在此處

# Cannot sign in: {e}
tf98212fb = 無法登入:{ $e }

# That is another Apple ID than the one this vault syncs with: sign in with that one.
t313429f3 = 這個 Apple 帳號與此保險庫同步所用的不同：請用那個帳號登入。

# No iCloud sign-in in that: paste the whole address the browser shows after signing in.
tbe35dd99 = 其中沒有 iCloud 登入資訊：請貼上登入後瀏覽器顯示的完整網址。

# If the browser did not come back to shellwing after you signed in, copy the address it shows and paste it here.
t7822a154 = 如果登入後瀏覽器沒有回到 shellwing，請複製它顯示的網址並貼到這裡。

# git {version} is installed: Connect again.
t92082827 = 已安裝 git { $version }：請重新連線。

# When Apple's installer is done, Connect again.
t2a710b03 = Apple 的安裝程式完成後，請重新連線。

# git was not installed: {e}
t7a63a93e = 未安裝 git：{ $e }

# Default ({font})
ta4f51a30 = 預設（{ $font }）

# Default (the system's)
te8f5418b = 預設（系統字型）

# Font
ta77a5eb0 = 字型

# App text
t3b9aa6d3 = 應用程式文字

# Tabs, the host list, the palette, panels and this page.
t494aba4f = 分頁、主機清單、命令面板、各面板以及此頁面。

# Size
ta6478e7c = 大小

# Given
t6aa6fc16 = 已允許

# Not given
t36c438c3 = 未允許

# Forget
t6e3fab8c = 忘記

# Forgotten: shellwing asks for it again at its next start.
t1e7b87f0 = 已移除：shellwing 下次啟動時會再詢問。

# Give access…
t2944867e = 允許存取…

# Folders
t542fed8a = 資料夾

# The App Store's shellwing reaches only the folders you give it, and keeps them from one start to the next.
t7b03139b = App Store 版的 shellwing 只能存取你允許的資料夾，並在之後每次啟動時保留。

# Downloads
t539307de = 下載項目

# The system's
t520575b7 = 系統預設

# Custom…
ta391dade = 自訂…

# The file's path is added at the end. Enter saves.
tdd20b80e = 檔案路徑會附加在末尾。按 Enter 儲存。

# As the system ({language})
t4956cc50 = 依系統設定（{ $language }）

# Language
t9a73db9b = 語言

# shellwing's own words: menus, Settings, questions and notices. What the terminal shows is the server's. This device's own: it does not sync.
t74b71048 = shellwing 本身的文字：選單、設定、提問和通知。終端機中顯示的內容來自伺服器。僅對此裝置生效：不會同步。

# Text editor for remote files
tdc31a941 = 遠端檔案的文字編輯器

# Edit in text editor, in the Files panel, opens a copy with it and writes the file back each time you save. The system's is the desktop's app for plain text.
t3110b5e8 = 在「檔案」面板中選擇「在文字編輯器中編輯」，會用它開啟一份副本，並在每次儲存時寫回檔案。「系統預設」即桌面環境中用於純文字的應用程式。

# Open the last tabs at start
tf7087aa7 = 啟動時開啟上次的分頁

# When shellwing starts without a host, it opens the tabs and splits it had.
t2b27326b = shellwing 在未指定主機的情況下啟動時，會開啟上次的分頁和分割窗格。

# Hosts from another app
tffafddac = 來自其他應用程式的主機

# PuTTY, KiTTY, MobaXterm, SecureCRT, Xshell, Tabby, ~/.ssh/config or a CSV file: their hosts, groups, jump hosts and forwards, shown first to choose from. Passwords are not imported.
tdd2c4842 = PuTTY、KiTTY、MobaXterm、SecureCRT、Xshell、Tabby、~/.ssh/config 或 CSV 檔案：其中的主機、群組、跳板主機和連接埠轉送會先列出供你選擇。不會匯入密碼。

# Import…
tecc08160 = 匯入…

# These settings, for this device. Edits in the file apply at once.
ta0344de9 = 此裝置的這些設定。在檔案中所做的修改會立即生效。

# Hosts and groups. Synced. No secrets.
t4f70346f = 主機和群組。會同步。不含機密資訊。

# Your own themes.
t69ba4c4a = 你自己的主題。

# Passwords and passphrases, encrypted.
te7f92b47 = 密碼和密碼片語，已加密。

# System keychain
t6e83d178 = 系統鑰匙圈

# The vault's unlock key.
tdda85be9 = 保險庫的解鎖金鑰。

# Where settings live
tf63ebef5 = 設定的儲存位置

# Open folder
t713a842f = 開啟資料夾

# System
t8f3184bc = 依系統

# Dark
t45570065 = 深色

# Light
t8ad2f8cf = 淺色

# Block
tbd074002 = 方塊

# Bar
tdbbc7dba = 直線

# Underline
t9a85011f = 底線

# When scrolling
t3d08a81e = 捲動時

# Terminal text
t77332e04 = 終端機文字

# Line height
t64697aa2 = 行高

# Cursor
t558a502f = 游標

# Scrollbar
ta18bd919 = 捲軸

# Padding at the sides
tb8eb2bd4 = 左右邊距

# Top and bottom
t56cbbc10 = 上下邊距

# Mode
t534e7732 = 模式

# The system is light now.
t50316f27 = 系統目前為淺色。

# The system is dark now.
t03050ee1 = 系統目前為深色。

# App colors
tfb1bbe48 = 應用程式顏色

# The app's own: the title bar, the host list, panels and menus. The terminal takes its theme's.
t04d02208 = 應用程式自己的顏色：標題列、主機清單、面板和選單。終端機使用其主題的顏色。

# Terminal theme, light
t7d52a2a4 = 終端機主題（淺色）

# Terminal theme, dark
tf112a1cc = 終端機主題（深色）

# The terminal's, while the app is light; the dark mode keeps its own. A host can have its own in its editor.
t0b71dd99 = 應用程式為淺色時終端機使用的主題；深色模式保留自己的主題。主機可在其編輯器中另外設定。

# The terminal's, while the app is dark; the light mode keeps its own. A host can have its own in its editor.
te0303bcd = 應用程式為深色時終端機使用的主題；淺色模式保留自己的主題。主機可在其編輯器中另外設定。

# Open themes folder
t64678e0b = 開啟主題資料夾

# A .toml file there is a theme of your own.
t39d886ba = 該資料夾中的 .toml 檔案就是你自己的主題。

# The app's accent from the theme
t44bdb829 = 以主題的強調色作為應用程式強調色

# The logo, what is chosen and the main buttons take the theme's accent color, in place of the app's blue. One too close to the app's background is not taken.
tb5bd008b = 標誌、選取的項目和主要按鈕會改用主題的強調色，取代應用程式的藍色。與應用程式背景過於接近的顏色不會被採用。

# {k} k
t450902df = { $k } k

# Reconnect
tcf289b06 = 重新連線

# Close
tcd86acc3 = 關閉

# Scrollback
tc94c2be7 = 回捲緩衝區

# Lines kept per pane, now {lines}. More uses more memory; new tabs get it.
tc5513217 = 每個窗格保留的行數，目前為 { $lines }。行數越多，使用的記憶體越多；對新分頁生效。

# When a connection drops
ted68d834 = 連線中斷時

# Reconnect tries again by itself, waiting longer each time. After exit, Enter connects again.
t0b750ede = 「重新連線」會自動重試，每次等待更久。結束後，按 Enter 可再次連線。

# Local shell
tef7cec6a = 本機 shell

# The App Store's shellwing has no local terminal: macOS keeps it in a sandbox, where a shell would not see this Mac's files. The shellwing downloaded from shellwing.app has one.
tba8e7b20 = App Store 版的 shellwing 沒有本機終端機：macOS 把它放在沙盒裡，shell 在那裡看不到這台 Mac 的檔案。從 shellwing.app 下載的 shellwing 有。

# Not in the App Store's shellwing
tabc20fb7 = App Store 版的 shellwing 沒有

# What a local terminal runs (This computer, in the host list), with its arguments. Empty: your own shell. Enter saves; new local tabs get it.
t235223ca = 本機終端機（主機清單中的「這台電腦」）執行的程式及其參數。留空：使用你自己的 shell。按 Enter 儲存；對新的本機分頁生效。

# Raw
ta689aa91 = 原始

# Change…
t16f90b63 = 變更…

# Use the default
tb4d20336 = 使用預設值

# Session logs
t6a227ff6 = 工作階段記錄

# Log every session
t31c190d6 = 記錄每個工作階段

# From its start, to a file of its own. A host can say otherwise in its editor, and Start Logging in a pane's menu logs it from then on.
t8375a4d9 = 從工作階段開始起，記錄到單獨的檔案。主機可在其編輯器中另行設定；在窗格選單中選擇「開始記錄」，會從那時起記錄該工作階段。

# Format
tffb0ff72 = 格式

# Text: the lines as they were left, colors gone; what full-screen programs (vim, htop) draw is left out. Raw: every byte as it came, which cat or less -R shows in color.
taebfec38 = 文字：保留最終顯示的行，去除顏色；全螢幕程式（vim、htop）繪製的內容不包含在內。原始：依原樣保存每個位元組，可用 cat 或 less -R 以彩色檢視。

# The time on each line
t2324a143 = 每行顯示時間

# Each line of a text log starts with the date and time it was written.
taf5ab76c = 文字記錄的每一行都以寫入時的日期和時間開頭。

# Folder
t06357afd = 資料夾

# Logs go to {folder}. Only you can read them: they hold whatever the sessions showed.
t6395d795 = 記錄會儲存到 { $folder }。只有你能讀取：其中包含工作階段顯示過的所有內容。

# No folder for logs: choose one.
tc4affc27 = 沒有記錄資料夾：請選擇一個。

# Found. Its keys are tried first.
tc1d15743 = 已找到。會優先嘗試其中的金鑰。

# Not found (SSH_AUTH_SOCK is not set).
tb9e9f472 = 找不到（未設定 SSH_AUTH_SOCK）。

# Refuse
t9bcada35 = 拒絕

# Unknown host keys
t2534790f = 未知的主機金鑰

# Ask shows the fingerprint and sends nothing until you accept it. Accept new records it and goes on; Refuse turns it away. A changed key is always refused. A host can have its own in its editor.
t2abc37ff = 「詢問」會顯示指紋，在你接受之前不會傳送任何內容。「接受新金鑰」會記錄金鑰並繼續；「拒絕」會拒絕連線。已變更的金鑰一律會被拒絕。主機可在其編輯器中另外設定。

# A check every so often, so idle connections are not dropped and dead ones are noticed after 3 misses. Now {now}. A host's own (or its ServerAliveInterval) wins.
t1b853e51 = 每隔一段時間檢查一次，讓閒置連線不會被中斷，並在連續 3 次沒有回應後偵測出失效的連線。目前為 { $now }。主機本身的設定（或其 ServerAliveInterval）優先。

# off
tab3a8a0a = 關閉

# known_hosts file
t2e38efc6 = known_hosts 檔案

# Shared with ssh. shellwing adds the keys you trust.
t43d70395 = 與 ssh 共用。shellwing 會加入你信任的金鑰。

# ssh config file
t70767f0d = ssh 設定檔

# Read only. Its hosts show in the host list.
tc5c7d789 = 唯讀。其中的主機會顯示在主機清單中。

# Agent
tf5a4f646 = 代理程式

# Keys in ssh-agent (Pageant or the OpenSSH agent on Windows).
t28b5b26a = ssh-agent 中的金鑰（Windows 上為 Pageant 或 OpenSSH 代理程式）。

# Sync settings too
ta578f67d = 同時同步設定

# The look (dark or light, themes, fonts), the terminal's and SSH's defaults, and logging. Each device keeps its own sync folder, log folder, local shell, editor and keyboard shortcuts.
t27d3016a = 外觀（深色或淺色、主題、字型）、終端機和 SSH 的預設設定以及記錄功能。每台裝置各自保留同步資料夾、記錄資料夾、本機 shell、編輯器和快速鍵。

# Let a passphrase join new devices
t6906cf2c = 允許以密碼片語加入新裝置

# A new device that syncs the same place types it instead of the recovery key or being approved here. It is kept there, sealed by the passphrase: anyone who can read the place can try to guess it, so it has to be hard to guess.
t637858c5 = 同步到同一位置的新裝置可輸入此密碼片語，而不必使用復原金鑰或在這裡核准。它保存在該位置，由密碼片語密封：任何能讀取該位置的人都可以嘗試猜測，因此必須難以猜中。

# Hosts kept on this device only (in their editor) stay out of it.
t06079f7b = 設為僅保留在此裝置上的主機（在其編輯器中設定）不包含在內。

# Where to sync
taa6d7944 = 同步到哪裡

# When it syncs
t4849994e = 同步時

# Or a place of your own
t7b88a644 = 或使用你自己的位置

# Hosts, saved passwords, keys and snippets travel through a folder another app syncs (iCloud Drive, Syncthing, Dropbox), a WebDAV server, S3-compatible storage or Git. Everything there is encrypted with your recovery key; the server never sees a secret.
t99dee6c8 = 主機、已儲存的密碼、金鑰和程式碼片段會透過其他應用程式同步的資料夾（iCloud Drive、Syncthing、Dropbox）、WebDAV 伺服器、S3 相容儲存空間或 Git 傳輸。其中的所有內容都以你的復原金鑰加密；伺服器永遠看不到任何機密資訊。

# With {shown}
tabf6bc68 = 與 { $shown } 同步

# Sign in to iCloud again
t1bb0a9e4 = 重新登入 iCloud

# Show the recovery key
t16f62979 = 顯示復原金鑰

# Stop syncing
t59fdbd70 = 停止同步

# Your place
t63cb5f41 = 你的位置

# A folder
te84ceb50 = 資料夾

# S3-compatible
tdfb04144 = S3 相容

# shellwing server
t5fee1d8d = shellwing 伺服器

# Sign in to iCloud
tdce120f8 = 登入 iCloud

# Use iCloud
tffdd46ac = 使用 iCloud

# Sign in with Google
t5f146018 = 使用 Google 登入

# Sign in with Microsoft
t6f1ccc7d = 使用 Microsoft 登入

# Sign in with Dropbox
t3d35f56b = 使用 Dropbox 登入

# iCloud Drive, Syncthing, a Dropbox or OneDrive folder, a network share.
tc7eed334 = iCloud Drive、Syncthing、Dropbox 或 OneDrive 資料夾、網路共用資料夾。

# Choose a folder…
t6268d49f = 選擇資料夾…

# Nextcloud, ownCloud, Synology, Koofr, Fastmail: the address of a folder there.
t5f763441 = Nextcloud、ownCloud、Synology、Koofr、Fastmail：其中某個資料夾的網址。

# AWS S3, Cloudflare R2, Backblaze B2, MinIO, Wasabi: a bucket, and a key that can read and write it.
t179167f5 = AWS S3、Cloudflare R2、Backblaze B2、MinIO、Wasabi：一個儲存貯體，以及可讀寫它的存取金鑰。

# Endpoint
t27e7d69c = 端點

# Region (if it asks for one)
t23e4c7d3 = 區域（如有需要）

# Bucket
te34e3557 = 儲存貯體

# Folder in the bucket
t4c3f6707 = 儲存貯體中的資料夾

# Access key
t837b43b8 = 存取金鑰

# Secret key
t47252d7a = 私密存取金鑰

# A hidden folder of shellwing's own in your Google account's Drive: you sign in in the browser, on each device with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t1497df80 = 位於你 Google 帳戶雲端硬碟中、shellwing 專用的隱藏資料夾:在瀏覽器中登入,每部裝置都使用同一個帳戶。shellwing 看不到你雲端硬碟中的其他內容,它在那裡保存的內容都經過加密。

# On the phones too: Android and iPhone.
t1edf3b7f = 手機上也可使用:Android 與 iPhone。

# A folder of shellwing's own in your OneDrive, Apps › shellwing: you sign in in the browser, on each device with the same Microsoft account. shellwing sees nothing else in your OneDrive, and what it keeps there is encrypted.
t0b6ce2b1 = 位於你 OneDrive 中、shellwing 專用的資料夾(Apps › shellwing):在瀏覽器中登入,每部裝置都使用同一個 Microsoft 帳戶。shellwing 看不到你 OneDrive 中的其他內容,它在那裡保存的內容都經過加密。

# A personal Microsoft account; work and school accounts are not supported yet.
t494d4ea3 = 個人 Microsoft 帳戶;尚不支援公司或學校帳戶。

# A folder of shellwing's own in your Dropbox, Apps › shellwing: you sign in in the browser, on each device with the same Dropbox account. shellwing sees nothing else in your Dropbox, and what it keeps there is encrypted.
tb2cb90fd = 位於你 Dropbox 中、shellwing 專用的資料夾(Apps › shellwing):在瀏覽器中登入,每部裝置都使用同一個 Dropbox 帳戶。shellwing 看不到你 Dropbox 中的其他內容,它在那裡保存的內容都經過加密。

# shellwing's own storage in your iCloud, reached through Apple's web service: your Macs, iPhones and iPads signed in to the same Apple ID sync there too. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted.
t7bc8c95e = 你的 iCloud 中專屬 shellwing 的儲存空間，透過 Apple 的網路服務存取：以相同 Apple 帳號登入的 Mac、iPhone 和 iPad 也會在此同步。shellwing 看不到你 iCloud 中的其他內容，存放在這裡的內容都經過加密。

# shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. Windows and Linux reach it too, signing in in the browser.
t2589344a = 你的 iCloud 中專屬 shellwing 的儲存空間：以相同 Apple 帳號登入的 Mac、iPhone 和 iPad 會在此同步。shellwing 看不到你 iCloud 中的其他內容，存放在這裡的內容都經過加密。Windows 和 Linux 也能透過瀏覽器登入來使用。

# A shellwing server your company or you run: you sign in in the browser. It keeps your data encrypted and never has your keys.
t16c496e4 = 由你或公司營運的 shellwing 伺服器:在瀏覽器中登入。它以加密形式保存你的資料,且絕不持有你的金鑰。

# This computer's git ({version})
t3d37179d = 這部電腦的 git（{ $version }）

# This computer's git
t9fe8b3ac = 這部電腦的 git

# Built into shellwing
tf9b92fd6 = shellwing 內建

# A private repository on GitHub, GitLab, Gitea or your own server. Each change is a commit.
t71022442 = GitHub、GitLab、Gitea 或你自己伺服器上的私人存放庫。每次變更都是一次提交。

# Git keeps every version: images in notes stay in the repository's history, encrypted, even after they are removed, so it only grows.
t7d448954 = Git 會保留每個版本：筆記中的圖片即使被移除，也會以加密形式留在存放庫的歷史記錄中，因此存放庫只會越來越大。

# Git
tb6b5540b = Git

# shellwing's own git: over HTTPS, signed in with a token. The system's git is not used, even where there is one, nor its sign-ins and SSH keys.
t1f77937d = shellwing 自己的 git：透過 HTTPS，以權杖登入。即使系統裝有 git 也不會使用，也不使用它的登入資訊和 SSH 金鑰。

# It signs in as it does for you: its credential manager, your SSH keys and agent.
tc7858704 = 它會以你平常的方式登入：認證管理員、你的 SSH 金鑰和代理程式。

# Repository
te763c8b5 = 存放庫

# Branch
ta3e27665 = 分支

# Token
t3a355bd2 = 權杖

# Token (if git cannot sign in by itself)
t7919b94b = 權杖（如果 git 無法自行登入）

# The token's user
tb1ad1226 = 權杖的使用者

# The password, secret key or token stays on this device, in the vault; other devices sign in with their own.
t2527393b = 密碼、私密存取金鑰或權杖會保留在此裝置的保險庫中；其他裝置會使用各自的認證資訊登入。

# Installing git…
t77685894 = 正在安裝 git…

# Sign in in your browser, then come back here.
t53007abd = 請在瀏覽器中登入,然後回到這裡。

# Session logs need Plus: on Free, no session is logged, whatever is set here. Logs written before stay.
t0f6a434c = 工作階段記錄需要 Plus：使用 Free 時，無論這裡如何設定，都不會記錄任何工作階段。先前寫入的記錄會保留。

# See the plans
td4a315e7 = 查看方案

# Syncing through {service} needs Plus. Free syncs through a folder, WebDAV, S3, Git or a shellwing server.
tc5d1e980 = 透過 { $service } 同步需要 Plus。Free 可透過資料夾、WebDAV、S3、Git 或 shellwing 伺服器同步。

# macOS installs it with Apple's Command Line Tools, in a dialog of its own.
t4d2669ba = macOS 會透過 Apple 的 Command Line Tools 安裝，並跳出單獨的對話框。

# Install git…
te826846c = 安裝 git…

# Windows installs it with winget, and asks to allow it.
t1f4d87c1 = Windows 會使用 winget 安裝，並請你允許。

# Download git
te5143d09 = 下載 git

# Install it in a terminal, then Connect again:
t6e62c13a = 請在終端機中安裝，然後重新連線：

# Install a newer git (git-scm.com), then Connect again.
t9a84a209 = 請安裝較新版本的 git（git-scm.com），然後重新連線。

# None saved yet.
t0c60ecfc = 尚未儲存任何項目。

# {n} saved. | {n} saved.
t2764bcb7 =
    { $n ->
       *[other] 已儲存 { $n } 項。
    }

# The vault is not open.
t3636924b = 保險庫未開啟。

# Locked: its passphrase or recovery key opens it.
t351c2ed0 = 已鎖定：可用其密碼片語或復原金鑰開啟。

# Not open.
tcd6d61d0 = 未開啟。

# In the system keychain, and kept by a passphrase too.
tc986f88d = 保存在系統鑰匙圈中，同時受密碼片語保護。

# Kept by its passphrase: typed when shellwing starts.
t31c62b2e = 受密碼片語保護：shellwing 啟動時輸入。

# In the system keychain.
te1cb09c0 = 保存在系統鑰匙圈中。

# Open, but nothing keeps its key: set a passphrase.
teba6e9a1 = 已開啟，但其金鑰沒有任何保護：請設定密碼片語。

# Unlock…
tc671ed6b = 解鎖…

# Change the passphrase…
t9653b30a = 變更密碼片語…

# Set a passphrase…
tc40202f8 = 設定密碼片語…

# Lock now
t1aa78686 = 立即鎖定

# Ask for it at every start
t1535bdfc = 每次啟動時詢問

# Remove the passphrase
tc153db4a = 移除密碼片語

# Keep it in the system keychain
tc01bbcf0 = 保存在系統鑰匙圈中

# {m} min
t7eebb6a4 = { $m } 分鐘

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until Touch ID or your Mac's password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
ta9231ed4 = shellwing 啟動時，以及超過這段時間沒有按鍵或點按時，其視窗會隱藏，直到 Touch ID 或你的 Mac 密碼確認是你本人。這是針對螢幕未鎖定時的輕量防護：工作階段仍會在背景繼續執行。

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until Windows Hello or your Windows password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
t34186d03 = shellwing 啟動時，以及超過這段時間沒有按鍵或點按時，其視窗會隱藏，直到 Windows Hello 或你的 Windows 密碼確認是你本人。這是針對螢幕未鎖定時的輕量防護：工作階段仍會在背景繼續執行。

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until your login password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
teb40e26b = shellwing 啟動時，以及超過這段時間沒有按鍵或點按時，其視窗會隱藏，直到你的登入密碼確認是你本人。這是針對螢幕未鎖定時的輕量防護：工作階段仍會在背景繼續執行。

# Lock shellwing when away
t7ad7e7d1 = 離開時鎖定 shellwing

# Saved passwords and passphrases
t4b07c4a2 = 已儲存的密碼和密碼片語

# Offered for saving after you type one that works, and tried before asking next time. Kept in vault.db, encrypted.
ta9eeda13 = 輸入有效的密碼或密碼片語後會提示儲存，下次詢問前會先嘗試已儲存的。加密保存在 vault.db 中。

# Manage…
t4f2e18b6 = 管理…

# The vault's key
td09ac71d = 保險庫的金鑰

# What opens vault.db. A passphrase keeps it where there is no system keychain (or as well as one); the recovery key always opens it, if the passphrase is forgotten or the keychain loses it.
t6a54a5a7 = 用於開啟 vault.db。密碼片語可在沒有系統鑰匙圈的地方保護它（也可與鑰匙圈同時使用）；如果忘記了密碼片語或鑰匙圈遺失了金鑰，復原金鑰都能開啟它。

# From shellwing.app
te789423d = 來自 shellwing.app

# Copies the hosts, settings and vault of the shellwing downloaded from shellwing.app on this Mac: they take the place of what is here when shellwing starts again, and what is here is kept beside them. shellwing.app keeps its own.
t6052b22d = 複製這台 Mac 上從 shellwing.app 下載的 shellwing 的主機、設定與保險庫：shellwing 下次啟動時會取代這裡現有的內容，現有內容則保留在旁邊。shellwing.app 會保留它自己的。

# Use the vault from shellwing.app…
t070f28a3 = 使用 shellwing.app 的保險庫…

# When the vault is locked, {name} opens it, as its passphrase does (which still works). The fingers enrolled now: adding one stops it, until it is turned on again. Needs a signed build of shellwing.
t056f7fb9 = 保險庫鎖定時，{ $name } 可將其開啟，與密碼片語的作用相同（密碼片語仍然有效）。僅限目前已登錄的指紋：新增指紋會使其停用，直到再次開啟。需要已簽署的 shellwing 版本。

# When the vault is locked, {name} (a fingerprint, the face or this device's PIN) opens it, as its passphrase does (which still works). The key is kept by this device's security chip.
t0baa8f35 = 保險庫鎖定時，{ $name }（指紋、臉部或此裝置的 PIN）可將其開啟，與密碼片語的作用相同（密碼片語仍然有效）。金鑰由此裝置的安全晶片保存。

# Unlock with {name}
t7c964cc4 = 使用 { $name } 解鎖

# Lock when idle
ta18da274 = 閒置時鎖定

# After this long without a key pressed or a click, the vault locks until its passphrase is typed. Only while the system keychain does not hold its key: each start asks for the passphrase then.
tf6c5f76d = 超過這段時間沒有按鍵或點按，保險庫就會鎖定，直到輸入其密碼片語為止。僅在系統鑰匙圈未保存其金鑰時生效：此時每次啟動都會詢問密碼片語。

# Open config.toml
t07a52335 = 開啟 config.toml

# Filter by name, tag or address
t84bd523e = 依名稱、標籤或位址篩選

# connected
t54eed4d0 = 已連線

# connecting
t5fb60aa7 = 正在連線

# connection lost
te76d62e9 = 連線中斷

# could not connect
t87553579 = 無法連線

# closed
tebee50c5 = 已關閉

# One command, many hosts
t05dcb762 = 一個指令，多台主機

# What AI clients run
t81fb801a = AI 用戶端執行的內容

# ACTIONS
t62d7de84 = 動作

# Cmd+click to add or take away
t36133970 = Cmd+click 可加入或移除

# Ctrl+click to add or take away
t47785603 = Ctrl+click 可加入或移除

# Give to AI…
ta74a1e27 = 授權給 AI…

# Run on the {n} host of {group} | Run on the {n} hosts of {group}
t4ecd858a =
    { $n ->
       *[other] 在 { $group } 的 { $n } 台主機上執行
    }

# No hosts yet
ta58f36ff = 還沒有主機

# No host matches.
t2a8f8871 = 沒有符合的主機。

# No hosts yet. Add one, or Host blocks to ~/.ssh/config.
tbbe50baa = 還沒有主機。請新增一台，或在 ~/.ssh/config 中加入 Host 區塊。

# Import hosts from another app…
tb00d665f = 從其他應用程式匯入主機…

# Give access to ~/.ssh…
te934cb9e = 允許存取 ~/.ssh…

# + Host
t0e963f08 = + 主機

# + Group
t9585c651 = + 群組

# HOSTS
t0d325d34 = 主機

# New snippet
tff3f7838 = 新增程式碼片段

# What it does, to find it in the palette
td9b8e02f = 用途說明，方便在命令面板中尋找

# A name and a command are needed.
t7f4c69bb = 需要填寫名稱和指令。

# this snippet
t155d1e08 = 這個程式碼片段

# Every host
t77846bfe = 所有主機

# A group ▾
tcd864ec5 = 某個群組 ▾

# One host ▾
t1864f915 = 某台主機 ▾

# Offered for
tbafebe63 = 適用於

# No groups yet: make one in the host list.
t31c54e54 = 還沒有群組：請在主機清單中建立。

# The palette lists it in panes of those hosts only.
t66336218 = 命令面板只會在這些主機的窗格中列出它。

# (deleted)
tb7bba50b = （已刪除）

# + Add
ta0ef59dd = + 新增

# Environments it needs
tebd9fda9 = 所需環境

# {n} variable | {n} variables
te4598f62 =
    { $n ->
       *[other] { $n } 個變數
    }

# It runs in a subshell that has their variables; they go when it ends.
td5ccd9da = 它會在帶有這些變數的子 shell 中執行；子 shell 結束後，變數也隨之消失。

# Values
t8d4d225b = 值

# from the pane's host
t0607dcd8 = 來自窗格的主機

# asked when it runs
t8ee70b94 = 執行時詢問

# {{host}}, {{user}} and {{address}} are filled in; any other {{name}} is asked for when it runs.
t482910da = {"{{"}host{"}}"}、{"{{"}user{"}}"} 和 {"{{"}address{"}}"} 會自動填入；其他 {"{{"}name{"}}"} 會在執行時詢問。

# Run it: press Enter after typing it
t32122ee4 = 執行：輸入後按 Enter

# Off: it is typed, and waits for you to read it.
t2ccc04b4 = 關閉：只輸入指令，等你看過再執行。

# {n} line | {n} lines
t5c4bb67a =
    { $n ->
       *[other] { $n } 行
    }

# Run in {pane}
t27e0e0f9 = 在 { $pane } 中執行

# Connect a tab in the main window to run it there.
tc580324f = 請在主視窗中讓一個分頁連線，才能在那裡執行。

# {n} byte | {n} bytes
te8f231ba =
    { $n ->
       *[other] { $n } 位元組
    }

# {n} MB
t3258fa2a = { $n } MB

# {n} KB
te253ff0c = { $n } KB

# The file's text
t7fb1322b = 檔案的文字內容

# What it is, such as kube prod
t2c4b7067 = 它是什麼，例如 kube prod

# It is not text, or longer than {max} KB: replace it from a file instead.
t70f95162 = 它不是文字，或超過 { $max } KB：請改為從檔案取代。

# Where it goes: a path from / or from ~/, such as ~/.kube/config.
t2b706ff4 = 放置位置：以 / 或 ~/ 開頭的路徑，例如 ~/.kube/config。

# Where it goes: a file's path, not a folder's.
t0038f509 = 放置位置：檔案的路徑，而不是資料夾的路徑。

# Permissions: three octal digits, such as 600.
t5dde13fd = 權限：三位八進位數字，例如 600。

# {size}, not text
t5956f56a = { $size }，非文字

# Edit…
t8e7efcd7 = 編輯…

# It goes from the vault, and from your other devices once they sync. Where it was placed, it stays.
t9903435f = 它將從保險庫中刪除，你的其他裝置同步後也會刪除。已放置的地方會保留。

# Choose a file…
t28a576c9 = 選擇檔案…

# {file}: {size}, kept as it is
t9e564235 = { $file }：{ $size }，依原樣保存

# Content
tc1679f62 = 內容

# Text up to {edited} is edited here; any file up to {max} can be taken from this computer.
t992520da = 不超過 { $edited } 的文字可在此編輯；不超過 { $max } 的任何檔案都可從這台電腦匯入。

# Until the tab closes
t5ad5ff54 = 直到分頁關閉

# To stay
t89fb6375 = 保留

# When placed
t82fcea82 = 放置時

# What placing it offers first, for Enter: taken away when the tab closes, or left on the host.
t9867bbe6 = 放置時優先提供的方式（按 Enter 選擇）：分頁關閉時移除，或留在主機上。

# The palette offers to place it in panes of those hosts only.
tdc9acac2 = 命令面板只會在這些主機的窗格中提供放置選項。

# Where it goes on the host
taf38972d = 在主機上的放置位置

# Permissions
t8700fd83 = 權限

# New config file
td0fa9fed = 新增設定檔

# Edit config file
t56c9aeed = 編輯設定檔

# Category
tafb3e591 = 類別

# The vault's passphrase, to show the values
teecb1d4f = 保險庫的密碼片語，用於顯示值

# No passphrase guards the vault, so anyone at this device can show them. Show the values?
tc7928fa4 = 保險庫沒有密碼片語保護，因此任何使用此裝置的人都能顯示它們。要顯示值嗎？

# value
t425ed3ca = 值

# What they are for, such as AWS production
tb620b1e5 = 用途，例如 AWS 正式環境

# {name} is not a variable's name.
tdd2c4c4b = { $name } 不是有效的變數名稱。

# {name} is there twice.
te1458d84 = { $name } 重複了。

# {name} has no value.
t387a8908 = { $name } 沒有值。

# Add a variable: a name and its value.
t6150163b = 新增一個變數：名稱和值。

# The clipboard holds no NAME=value lines.
tbf497c49 = 剪貼簿中沒有 NAME=value 行。

# Not NAME=value: {e}
t65a67e1e = 不是 NAME=value 格式：{ $e }

# needed by {n} snippet | needed by {n} snippets
t79d75da2 =
    { $n ->
       *[other] { $n } 個程式碼片段需要
    }

# Its variables go from the vault, and from your other devices once they sync. Shells it is loaded in keep them until unloaded.
td2d90383 = 其變數將從保險庫中刪除，你的其他裝置同步後也會刪除。已載入它的 shell 會保留這些變數，直到卸載為止。

# The palette offers to load it in panes of those hosts only.
t67715aad = 命令面板只會在這些主機的窗格中提供載入選項。

# Variables
t7996f062 = 變數

# Add a variable
tf53dee25 = 新增變數

# Paste a .env file
tf0c57252 = 貼上 .env 檔案

# A value can take several lines: Enter starts another, {save} saves.
ta46f6540 = 值可以有多行：Enter 換行，{ $save } 儲存。

# New environment
tf3955dbc = 新增環境

# Edit environment
t79646cbc = 編輯環境

# sensitive
ta2bd2f4f = 敏感

# Start from the library
t401f9cb9 = 從程式碼片段庫開始

# {n} ready commands for {tools} and more: check a server, back it up, clean it, test it. Pick the ones you want; they become your own snippets, to edit as you like.
tffb7b170 = { $n } 個現成指令，適用於 { $tools } 等：檢查伺服器、備份、清理、測試。挑選你想要的，它們會成為你自己的程式碼片段，可隨意編輯。

# Open the library
t79d7b3ad = 開啟程式碼片段庫

# from the library
td908f0d1 = 來自程式碼片段庫

# from {client}
t541be172 = 來自 { $client }

# typed, not run
td4e41905 = 僅輸入，不執行

# with {envs}
tba31f3bb = 使用 { $envs }

# None yet.
t786bc275 = 還沒有。

# Library…
t3d769c8c = 程式碼片段庫…

# New snippet…
tec3111a4 = 新增程式碼片段…

# New environment…
t0c42d278 = 新增環境…

# New config file…
t58dfdc93 = 新增設定檔…

# New note…
tdad71f9d = 新增筆記…

# Variables for the shell, such as an API's keys, kept encrypted in the vault and synced with it. Load one into a pane from the palette ({chord}, under Environments) or the pane's menu, and unload it when done; or let a snippet that needs it have it for itself alone.
t7baa8160 = 供 shell 使用的變數，例如某個 API 的金鑰，加密儲存在保險庫中並隨之同步。可從命令面板（{ $chord }，在「環境」下）或窗格選單將其載入到窗格中，用完後卸載；也可以只讓需要它的程式碼片段單獨使用。

# Commands you run often. Run one from the palette ({chord}, then type its name): Enter runs it in the pane, {alt} in every pane of the tab. Kept in the vault, so they sync with your hosts.
tb1ca142d = 常用的指令。從命令面板執行（按 { $chord }，然後輸入名稱）：Enter 在目前窗格中執行，{ $alt } 在該分頁的所有窗格中執行。儲存在保險庫中，因此會隨主機一起同步。

# Free text, kept encrypted in the vault and synced with it: what a server is for, how to restart it, codes to keep. Each opens in a window of its own, from here or the palette ({chord}, under Notes); plain text or Markdown, saved as you type.
t5a3830ee = 自由格式的文字，加密儲存在保險庫中並隨之同步：伺服器的用途、如何重新啟動、需要留存的代碼。每則筆記都在獨立視窗中開啟，可從這裡或命令面板（{ $chord }，在「筆記」下）開啟；純文字或 Markdown，輸入時自動儲存。

# Files to place on hosts, such as ~/.kube/config or ~/.aws/credentials, kept encrypted in the vault and synced with it. Place one from the palette ({chord}, under Config files) or the pane's menu: until the tab closes, or to stay.
ta84c0f04 = 要放置到主機上的檔案，例如 ~/.kube/config 或 ~/.aws/credentials，加密儲存在保險庫中並隨之同步。可從命令面板（{ $chord }，在「設定檔」下）或窗格選單放置：直到分頁關閉，或永久保留。

# More in the library: {n} not added yet › | More in the library: {n} not added yet ›
tf7e18b27 =
    { $n ->
       *[other] 程式碼片段庫中還有 { $n } 個未新增 ›
    }

# While loaded, the server can read them
te60c8275 = 載入期間，伺服器可以讀取它們

# Values are sent with the echo off and kept out of the shell's history, but a shell that has them holds them in its memory: whoever has root on that server, or runs as your user there, can read them until they are unloaded or the shell ends.
t87b5db80 = 值會在關閉回顯的情況下傳送，也不會進入 shell 的歷史記錄，但持有它們的 shell 會將其保存在記憶體中：在該伺服器上擁有 root 權限的人，或以你的使用者身分在那裡執行的程式，在卸載或 shell 結束前都能讀取它們。

# Load them on servers you trust, unload them when done, and prefer keys that expire or can do little, such as short-lived tokens or a role with only what the work needs.
t16991c40 = 請只在你信任的伺服器上載入，用完後卸載，並優先使用會過期或權限很小的金鑰，例如短期權杖，或僅具備工作所需權限的角色。

# A placed file is on the server's disk, with its permissions: whoever has root there can read it until it is removed. Place secrets on servers you trust, until the tab closes.
t1d5d16cc = 放置的檔案位於伺服器的磁碟上，並帶有其權限：在該伺服器上擁有 root 權限的人，在檔案移除前都能讀取它。請只在你信任的伺服器上放置機密，且只放到分頁關閉為止。

# {{host}}, {{user}} and {{address}} are filled in for the pane's host; any other {{name}} is asked for when the snippet runs.
t95cfcc45 = {"{{"}host{"}}"}、{"{{"}user{"}}"} 和 {"{{"}address{"}}"} 會依窗格的主機自動填入；其他 {"{{"}name{"}}"} 會在程式碼片段執行時詢問。

# The App Store has no subscription of yours to link.
t9dee58ba = App Store 沒有你可連結的訂閱。

# {n} password | {n} passwords
tf07ec59c =
    { $n ->
       *[other] { $n } 個密碼
    }

# {n} snippet | {n} snippets
t4a5f7c7a =
    { $n ->
       *[other] { $n } 個程式碼片段
    }

# {n} environment | {n} environments
t97db2cda =
    { $n ->
       *[other] { $n } 個環境
    }

# {n} config file | {n} config files
tc9aa46c2 =
    { $n ->
       *[other] { $n } 個設定檔
    }

# {n} note | {n} notes
t9adc29da =
    { $n ->
       *[other] { $n } 則筆記
    }

# NOT SYNCING
t7c7f0ba3 = 未同步

# Your hosts on every device. Just sign in.
t88dd5f11 = 你的主機，在每台裝置上。只要登入即可。

# Hosts, passwords, keys and snippets stay on this computer for now.
td2cff7db = 主機、密碼、金鑰和程式碼片段目前只存在這台電腦上。

# See shellwing cloud
t88cbb4e0 = 了解 shellwing cloud

# A folder, WebDAV, S3 or Git of your own:
t42ad626a = 使用你自己的資料夾、WebDAV、S3 或 Git：

# Settings › Sync
t6790eaeb = 設定 › 同步

# SYNC
t476c685a = 同步

# Open Settings › Sync
tbef0fba1 = 開啟「設定 › 同步」

# With {place} · {how}
t9b0b52b1 = { $place } · { $how }

# With {place}
t6c9fa51a = 與 { $place } 同步

# Synced · {when}
ta250b3ba = 已同步 · { $when }

# Set up
t43c06abc = 設定

# Syncing…
t8ad2ae06 = 正在同步…

# Not synced
t4d1a6724 = 未同步

# Paused: the vault is locked
tfff0fb2a = 已暫停：保險庫已鎖定

# With {place}, once it is open
tf75bc464 = 與 { $place } 同步，待保險庫開啟後進行

# Sync through {service} needs Plus
t62388dc7 = 透過 { $service } 同步需要 Plus

# Nothing syncs until a key is back. The vault and {place} are left as they are.
t5f79de7f = 在金鑰恢復之前，不會同步任何內容。保險庫和 { $place } 都保持原樣。

# Renew
t9a23808e = 續訂

# Sync now
ta34dd8fe = 立即同步

# Hosts, saved passwords, keys and snippets follow you to every computer.
t025d99af = 主機、已儲存的密碼、金鑰和程式碼片段會跟著你到每台電腦。

# Nothing to set up: no folder, no server, no key to type on a new device.
tde7b1d58 = 無需任何設定：在新裝置上不用資料夾、不用伺服器，也不用輸入金鑰。

# Encrypted on your devices: shellwing never sees your secrets.
t35aecaf3 = 在你的裝置上加密：shellwing 永遠看不到你的機密資訊。

# Create an account
td7f6c093 = 建立帳號

# or continue with
t2f60c9bf = 或使用以下方式繼續

# Your hosts on every device, through a place you choose.
t4c93dc54 = 透過你選擇的位置，讓你的主機出現在每台裝置上。

# Hosts, saved passwords, keys and snippets follow you to every device.
t692b2012 = 主機、已儲存的密碼、金鑰和程式碼片段會跟著你到每台裝置。

# End-to-end encrypted: everything is encrypted on your device, with your vault's key, before it leaves.
t8c0f4059 = 端對端加密：所有內容在離開你的裝置之前，都會用保險庫的金鑰在裝置上加密。

# The place keeps only encrypted files: neither it nor whoever runs it sees a host, a password or a key.
tfb9f74c2 = 那個位置只保存加密後的檔案：無論它還是營運它的人，都看不到任何主機、密碼或金鑰。

# Rather not keep it yourself?
t616f184a = 不想自己保管？

# shellwing cloud keeps it for you: sign in on each device, and that is all. Still end-to-end encrypted.
t81dee99e = shellwing cloud 替你保管：在每台裝置上登入即可。依然是端對端加密。

# shellwing cloud is coming: signing in opens with it.
t8de35792 = shellwing cloud 即將推出：屆時將開放登入。

# {n} host · coming soon | {n} hosts · coming soon
t08904d1a =
    { $n ->
       *[other] { $n } 台主機 · 即將推出
    }

# unlimited · coming soon
t7c4d88dd = 不限數量 · 即將推出

# just now
ta715ef0f = 剛剛

# a minute ago
t85ac693d = 1 分鐘前

# {n} minute ago | {n} minutes ago
t6c7302d6 =
    { $n ->
       *[other] { $n } 分鐘前
    }

# an hour ago
t84377069 = 1 小時前

# {n} hour ago | {n} hours ago
t137b052e =
    { $n ->
       *[other] { $n } 小時前
    }

# {n} day ago | {n} days ago
tb9fa7744 =
    { $n ->
       *[other] { $n } 天前
    }

# Find a tab: host, user, title
t187bd0b5 = 尋找分頁：主機、使用者、標題

# {n} tab | {n} tabs
t09a24eca =
    { $n ->
       *[other] { $n } 個分頁
    }

# {n} pane | {n} panes
tb53e7b62 =
    { $n ->
       *[other] { $n } 個窗格
    }

# this tab
tfd01d10a = 此分頁

# Tab {number}
te154cf6f = 分頁 { $number }

# No tab matches.
t9b01e94e = 沒有符合的分頁。

# ↑↓ choose
t983339a6 = ↑↓ 選擇

# Enter go to it
td90b12ab = Enter 前往

# Cmd+W close it
t6246d272 = Cmd+W 關閉

# Ctrl+W close it
t82a6adaf = Ctrl+W 關閉

# Find
t3e1cd17a = 尋找

# Invalid pattern
t5b9dcaca = 無效的模式

# No results
tdd4785bc = 沒有結果

# {current} of {total}{more}
ta6206114 = { $current }/{ $total }{ $more }

# {total} found{more}
t59fb4764 = 找到 { $total }{ $more } 個

# ↓ Back to bottom (Shift+End)
t5a2b7304 = ↓ 回到底部（Shift+End）

# A full-screen program is running in this pane: leave it, then try again.
t20301272 = 此窗格中正在執行全螢幕程式：請先離開它，然後再試一次。

# Removed {n} file. | Removed {n} files.
t0f179fa4 =
    { $n ->
       *[other] 已移除 { $n } 個檔案。
    }

# Not kept: {e}
tc12e4203 = 未保留：{ $e }

# {path} stays when the tab closes.
t4d349d57 = 分頁關閉後 { $path } 仍會保留。

# {n} file stays when the tab closes. | {n} files stay when the tab closes.
t500558bd =
    { $n ->
       *[other] 分頁關閉後 { $n } 個檔案仍會保留。
    }

# What was there before is {path}.
td07a4718 = 原本的檔案現在是 { $path }。

# {name} is loaded into this shell.
t5bc879d1 = { $name } 已載入此 shell。

# Log saved: {path}
tcc43a8d9 = 記錄已儲存：{ $path }

# Logging to {path}
td2342a94 = 正在記錄到 { $path }

# Cannot log: {e}
tb673f869 = 無法記錄：{ $e }

# Saved as HTML: {path}
t21558f46 = 已儲存為 HTML：{ $path }

# Saved as text: {path}
t17977298 = 已儲存為文字：{ $path }

# Keep
t555cbe68 = 保留

# logging
t897ecb9e = 正在記錄

# listening
t77104bea = 接收輸入

# Installing {key} on {host}…
t9e6d8462 = 正在將 { $key } 安裝到 { $host }…

# the connection ended
t36d02558 = 連線已中斷

# {key} is installed on {host}.
t4ae79143 = { $key } 已安裝到 { $host }。

# {host} has {key} already.
t12a2b3c2 = { $host } 上已有 { $key }。

# {key} was not installed on {host}: {why}
t25610553 = { $key } 未能安裝到 { $host }：{ $why }

# Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this computer: allow it only if you trust them.
t108152c1 = 已連線，但未採用組織集合中這些主機所要求的設定。這些設定由可編輯該集合的人設定，並會在這台電腦上生效：僅在你信任他們時才允許。

# Not now
t2c3d6fce = 暫時不要

# Allow and reconnect
t6f3784ee = 允許並重新連線

# {key} is installed on {host}. Sign in to {host} with it from now on?
ta04e62fb = { $key } 已安裝到 { $host }。今後要使用它登入 { $host } 嗎？

# Use it for {host}
t704df588 = 用於 { $host }

# Match case (Alt+C)
t692d685e = 大小寫須相符（Alt+C）

# Regular expression (Alt+R)
tc1b10302 = 規則運算式（Alt+R）

# Drop to type their paths
t65840017 = 放開以輸入它們的路徑

# Drop to upload to {dir}
ta7f589b0 = 放開以上傳到 { $dir }

# Drop to upload to the home folder
t1514f805 = 放開以上傳到家目錄

# The Files panel browses a server over SFTP; this pane is a shell on this computer.
t0e83f1c9 = 「檔案」面板透過 SFTP 瀏覽伺服器；此窗格是這台電腦上的 shell。

# Saved in the vault.
t0d69c4e6 = 已儲存到保險庫。

# Save the password for {target} in the vault?
tceb19137 = 要將 { $target } 的密碼儲存到保險庫嗎？

# Save the passphrase of {key_path} in the vault?
tc75d3456 = 要將 { $key_path } 的密碼片語儲存到保險庫嗎？

# The host key for {host} has changed.
t1e510d66 = { $host } 的主機金鑰已變更。

# If the server was reinstalled or its key replaced, trust the new key. If you do not know why it changed, do not: someone may be between you and the server, reading what you send.
t26f8b8a1 = 如果伺服器重新安裝過或更換了金鑰，請信任新金鑰。如果你不清楚它為何變更，請不要信任：可能有人位於你和伺服器之間，讀取你傳送的內容。

# Known
t3f42d62c = 已知

# {old}  (known_hosts line {line})
t8797a1b8 = { $old }  （known_hosts 第 { $line } 行）

# Now
t8b3dc597 = 目前

# Trust the new key and connect
t48aebd90 = 信任新金鑰並連線

# Not trusted: {e}
tdfcff622 = 未信任：{ $e }

# Connection lost. Trying again in {seconds} s (attempt {attempt} of {attempts}).
t63f1b6c3 = 連線中斷。{ $seconds } 秒後重試（第 { $attempt } 次，共 { $attempts } 次）。

# Gave up after {n} attempt. Enter tries again. | Gave up after {n} attempts. Enter tries again.
t446dfb2c =
    { $n ->
       *[other] 嘗試 { $n } 次後放棄。按 Enter 重試。
    }

# Connection lost. Enter tries again.
t1ca41f48 = 連線中斷。按 Enter 重試。

# {why}. Enter starts it again.
tcad1f44f = { $why }。按 Enter 重新啟動。

# {why}. Enter reconnects.
t9788f089 = { $why }。按 Enter 重新連線。

# Could not connect. Enter tries again.
tfbba91f8 = 無法連線。按 Enter 重試。

# Stop (Esc)
t47aaed65 = 停止（Esc）

# Start again (Enter)
tbfd489be = 重新啟動（Enter）

# Reconnect (Enter)
t06029ac3 = 重新連線（Enter）

# Font size {size}
t3fc7bcbc = 字型大小 { $size }

# The pasted text could run commands. Paste again within 5 s to send it anyway.
t6e9aeddb = 貼上的文字可能會執行指令。5 秒內再次貼上即可照常傳送。

# Logging stopped: {e}
t435e7ac0 = 記錄已停止：{ $e }

# Command Palette…
t14aa6ff7 = 命令面板…

# Snippets…
t2b3c5b61 = 程式碼片段…

# Load Environment…
td34b2cc0 = 載入環境…

# Place Config File…
t49f82f0c = 放置設定檔…

# Keep a File in the Vault…
t25c07703 = 將檔案存入保險庫…

# Keep {names} on the host
t80142336 = 將 { $names } 保留在主機上

# Remove {names}
t4efeb00b = 移除 { $names }

# Unload {names}
t362b9a48 = 卸載 { $names }

# Find…
t1ecb565a = 尋找…

# Hide Files
t55bc30ae = 隱藏檔案面板

# Browse Files (SFTP)
tf41b1da0 = 瀏覽檔案（SFTP）

# Forward a Port…
te7550adc = 轉送連接埠…

# Save Output as Text…
tffbf1682 = 將輸出儲存為文字…

# Save Output as HTML…
t30c151b0 = 將輸出儲存為 HTML…

# with colors
te0d866bb = 含色彩

# Stop Logging
td281e470 = 停止記錄

# Start Logging
t72c41b76 = 開始記錄

# Stop AI Reading This Pane
t9880e65f = 停止讓 AI 讀取此窗格

# Let AI Read This Pane…
ta9b9606a = 讓 AI 讀取此窗格…

# Split Right
t50db06c1 = 向右分割

# Split Down
t1165de29 = 向下分割

# Close Pane
t21a947cf = 關閉窗格

# {client} may read this pane · {n} min left
ta9958111 = { $client } 可讀取此窗格 · 剩餘 { $n } 分鐘

# {client} wants to reach {host}, whose host key is not in known_hosts: AI activity has it, waiting for you.
tb7c4470c = { $client } 想連線到 { $host }，但其主機金鑰不在 known_hosts 中：已列在「AI 活動」中，正在等你確認。

# {client} wants to run a command on {host}: AI activity has it, waiting for you.
tc4369c9f = { $client } 想在 { $host } 上執行指令：已列在「AI 活動」中，正在等你確認。

# Paused: {client} waits until you let it go on.
t56154080 = 已暫停：{ $client } 會一直等到你讓它繼續。

# {client} is using this tab: {n} command so far. | {client} is using this tab: {n} commands so far.
ta805a0f4 =
    { $n ->
       *[other] { $client } 正在使用此分頁：目前已執行 { $n } 個指令。
    }

# Let it go on
t6f36d148 = 繼續

# Take access back
td619baa7 = 撤銷存取權

# No AI client is let in yet: Settings › AI adds one.
tdabeeb56 = 尚未加入 AI 用戶端：在 設定 › AI 新增。

# Let an AI client read this pane for {n} minutes?
t5bc3e821 = 讓 AI 用戶端讀取此窗格 { $n } 分鐘？

# It reads the pane's text: what programs printed, and what you typed at the prompt. It types nothing. You can stop it at any time.
tbabe0f81 = 它會讀取窗格的文字：程式的輸出，以及你在提示字元輸入的內容。它不會輸入任何東西。你隨時可以停止。

# Config files · {category}
t59edc3e9 = 設定檔 · { $category }

# placed: Enter places it again
taf8f6d41 = 已放置：按 Enter 再次放置

# {name} · {size} · permissions {mode}
ta22bb64e = { $name } · { $size } · 權限 { $mode }

# Where on {host}
t0f76d445 = 在 { $host } 上的位置

# Cannot place {name}: {e}
t1383f29b = 無法放置 { $name }：{ $e }

# Replace the one placed here until the tab closes
t5ca1c37e = 取代此處已放置的檔案，直到分頁關閉

# What was there before still comes back when the tab closes.
t55130ddc = 原本的檔案仍會在分頁關閉時還原。

# Keep the one placed here
t840a8b5a = 保留此處已放置的檔案

# It stays when the tab closes.
tb2bc8f3b = 分頁關閉後它仍會保留。

# {path} holds it already.
t3ec4172b = { $path } 已經是這個檔案。

# Place it to stay
t698a38cf = 放置並保留

# Place it until the tab closes
t19537c52 = 放置到分頁關閉為止

# Then it is taken away.
t1302797a = 之後它會被移除。

# Replace it, keeping the old one
tc95f7291 = 取代，並保留舊檔案

# As {path}
tfb10a76a = 存為 { $path }

# Replace it
t1e17fc0c = 取代

# The one there now is gone.
t7fa127b9 = 目前的檔案將會消失。

# Replace the file there until the tab closes
t7e646019 = 取代那裡的檔案，直到分頁關閉

# The one there now is set aside, and comes back when the tab closes.
t8c121382 = 目前的檔案會先移到一旁，並在分頁關閉時還原。

# {path} is there already…
td716b366 = { $path } 已存在…

# Place at {path}…
tdcc97a76 = 放置到 { $path }…

# Placed {name} at {path} until the tab closes.
t59328aae = 已將 { $name } 放置到 { $path }，直到分頁關閉。

# Placed {name} at {path}.
tfce33e2b = 已將 { $name } 放置到 { $path }。

# Took away {n} config file left here from before. | Took away {n} config files left here from before.
ta674430e =
    { $n ->
       *[other] 已移除之前遺留的 { $n } 個設定檔。
    }

# Left {path} as it is: it changed since it was placed.
tccbb9d92 = { $path } 保持原樣：它在放置後已被變更。

# Kept encrypted as a config file, for this host, up to {max} KB.
tf7742770 = 加密儲存為此主機的設定檔，最多 { $max } KB。

# A file on {host} to keep in the vault
t63904f7b = { $host } 上要存入保險庫的檔案

# Kept {path} in the vault: see Settings › Config files.
t8589664d = 已將 { $path } 存入保險庫：請參閱「設定 › 設定檔」。

# Removing the config files placed…
tbd123099 = 正在移除已放置的設定檔…

# shellwing {plan} is yours on this device.
t747af1aa = 此裝置已啟用 shellwing { $plan }。

# The license key is removed from this device.
t30d0a5c0 = 已從此裝置移除授權金鑰。

# The vault is not open: open it to keep a license key.
tf741233b = 保險庫未開啟：請開啟它以保存授權金鑰。

# Cannot keep the license key: {e}
t38dd3fb5 = 無法保存授權金鑰：{ $e }

# Open a tab first
t6460fddf = 請先開啟一個分頁

# Connect first
t0b55252f = 請先連線

# Notes for {host}
ta77bd589 = { $host } 的筆記

# Notes · {category}
tbb112cdf = 筆記 · { $category }

# The window closed.
t26993482 = 視窗已關閉。

# its collection's settings for {names} wait until you allow them, on a tab to it
t3306232b = 其集合針對 { $names } 的設定需等你在連到它的分頁中允許

# Stop and close
tb789bdac = 停止並關閉

# Close the tab?
tc626ae98 = 要關閉分頁嗎？

# It is still running: closing stops it on the hosts it has not ended on.
t853369a2 = 仍在執行中：關閉會在尚未結束的主機上停止它。

# the system's package manager
t11465c20 = 系統的套件管理員

# the App Store
ta8cbd72e = App Store

# the Microsoft Store
t1df799a1 = Microsoft Store

# shellwing {version} is out: {by} updates it ({command}).
t270e30ba = shellwing { $version } 已發布：透過 { $by } 更新（{ $command }）。

# shellwing {version} is out: {by} updates it.
t34c8e3f2 = shellwing { $version } 已發布：透過 { $by } 更新。

# No folder to download to.
t2bfc1370 = 沒有可下載到的資料夾。

# shellwing {version} is ready: it is installed when you quit, or now with Restart.
t4cc4357e = shellwing { $version } 已就緒：結束時會安裝，或按「重新啟動」立即安裝。

# Restart to update
tbbbbda26 = 重新啟動以更新

# Update available
t676409df = 有可用更新

# Downloading… {got} of {total}
taee668c2 = 正在下載… { $got } / { $total }

# Downloading… {got}
t4873b921 = 正在下載… { $got }

# New host…
t13806b73 = 新增主機…

# Manage access…
t4003f650 = 管理存取權…

# Give its key…
t5f2231e7 = 發放金鑰…

# Secrets to change…
tdba41f83 = 需變更的機密…

# shellwing reads your SSH config and keys from this folder, and adds the hosts you trust to known_hosts.
tca1caced = shellwing 會從這個資料夾讀取你的 SSH 設定與金鑰，並把你信任的主機加入 known_hosts。

# shellwing syncs your vault through this folder.
t43080182 = shellwing 透過這個資料夾同步你的保險庫。

# shellwing keeps session logs in this folder.
t376f3374 = shellwing 把工作階段記錄存在這個資料夾。

# shellwing copies your hosts, settings and vault from this folder, shellwing.app's. shellwing.app keeps them too.
tf6a02287 = shellwing 會從這個資料夾（shellwing.app 的資料夾）複製你的主機、設定與保險庫。shellwing.app 也會保留它們。

# Copied. Quit shellwing and open it again: it opens with the vault from shellwing.app.
t3d64bce0 = 已複製。結束 shellwing 再重新開啟，就會使用 shellwing.app 的保險庫。

# Copied, without its key: quit shellwing and open it again, then open the vault with its passphrase or recovery key.
tc0528c95 = 已複製，但沒有它的金鑰：結束 shellwing 再重新開啟，然後用密碼片語或復原金鑰開啟保險庫。

# Over SSH only
t14e43465 = 僅限 SSH

# Snippets · {category}
t85f58d76 = 程式碼片段 · { $category }

# Enter · Alt+Enter: {n} pane | Enter · Alt+Enter: {n} panes
t3bbceccc =
    { $n ->
       *[other] Enter · Alt+Enter：{ $n } 個窗格
    }

# Snippet library…
tff254ce3 = 程式碼片段庫…

# {n} ready command to add | {n} ready commands to add
t134e12f0 =
    { $n ->
       *[other] { $n } 個可新增的現成指令
    }

# Open a tab first · Alt+Enter: add…
tcd0bb8f7 = 請先開啟一個分頁 · Alt+Enter：新增…

# Enter types it · Alt+Enter: add…
t7556b445 = Enter 輸入 · Alt+Enter：新增…

# Library · {tool}
t8f5c1ee7 = 程式碼片段庫 · { $tool }

# Open a tab first: a snippet runs in the focused pane.
t45260fd2 = 請先開啟一個分頁：程式碼片段會在目前作用中的窗格執行。

# in this pane
t57139bb8 = 在此窗格中

# in {n} pane | in {n} panes
tca97c422 =
    { $n ->
       *[other] 在 { $n } 個窗格中
    }

# {snippet} · {panes} · {name} ({at} of {total})
t6748f755 = { $snippet } · { $panes } · { $name }（{ $at }/{ $total }）

# Will run
teaaf5750 = 將執行

# An environment this needs was deleted: edit the snippet.
tb37e7456 = 此程式碼片段需要的某個環境已被刪除：請編輯該程式碼片段。

# loaded: Enter loads it again
t1a97d76a = 已載入：按 Enter 再次載入

# Split the tab first: there is one pane to type in.
t72699bd1 = 請先分割分頁：目前只有一個窗格可輸入。

# Close the pane?
tf2b43783 = 要關閉窗格嗎？

# The connection to {one} is open; closing ends it.
t7958d376 = 與 { $one } 的連線仍在使用中；關閉將中斷連線。

# {n} connection is open; closing ends it. | {n} connections are open; closing ends them.
tbac763bb =
    { $n ->
       *[other] 有 { $n } 個連線仍在使用中；關閉將中斷這些連線。
    }

# Not allowed: {e}
t839d4e8b = 未能允許：{ $e }

# Cannot open a terminal: {e}
t3ffc1c98 = 無法開啟終端機：{ $e }

# shellwing cannot lock here: this system has no way to ask that it is you.
t222eeef4 = shellwing 無法在此鎖定：此系統無法確認是你本人。

# A connection is open; quitting closes it.
tf3732b18 = 有一個連線仍在使用中；結束將關閉它。

# {n} connection is open; quitting closes it. | {n} connections are open; quitting closes them.
td41065cb =
    { $n ->
       *[other] 有 { $n } 個連線仍在使用中；結束將關閉這些連線。
    }

# Restart
t2f44ed8c = 重新啟動

# Restart to install the update?
tdab4b0cf = 要重新啟動以安裝更新嗎？

# Quit shellwing?
tfa31f588 = 要結束 shellwing 嗎？

# Syncing the notes before quitting…
tb66945de = 正在結束前同步筆記…

# Choose a host on the left to connect.
tf7759ebb = 在左側選擇一台主機以連線。

# Unlock the vault…
tdf659182 = 解鎖保險庫…

# Snippets, environments and config files are in it.
t1646a763 = 程式碼片段、環境和設定檔都在其中。

# Another tab to {title}
ta46c00f0 = 再開一個連線到 { $title } 的分頁

# Split right, to {title}
tef0930dc = 向右分割，連線到 { $title }

# Split down, to {title}
tfe6ae2e4 = 向下分割，連線到 { $title }

# Close the tab
t1c6c1637 = 關閉分頁

# Stop typing in every pane
tfa86f71a = 停止在所有窗格中輸入

# Type in every pane of this tab
t047bdf97 = 在此分頁的所有窗格中輸入

# All {count} tabs, by host…
t4780291e = 全部 { $count } 個分頁，依主機分組…

# Find in {title}…
t9f86553f = 在 { $title } 中尋找…

# Save the output of {title} as text…
t8947128e = 將 { $title } 的輸出儲存為文字…

# Save the output of {title} as HTML, with colors…
t1c2d8b8c = 將 { $title } 的輸出儲存為 HTML（含色彩）…

# Stop logging {title}
t87730020 = 停止記錄 { $title }

# Log {title} to a file
t2f1b2b25 = 將 { $title } 記錄到檔案

# Hide the files
td567c539 = 隱藏檔案面板

# Files on {title}
t13c5bc91 = { $title } 上的檔案

# Forward a port through {title}…
t9f033387 = 透過 { $title } 轉送連接埠…

# Unload environment: {names}
tbe80f7b5 = 卸載環境：{ $names }

# Run on hosts…
t8ceaeff0 = 在多台主機上執行…

# Change theme…
t85a401b4 = 變更主題…

# Hide the host list
td7560c88 = 隱藏主機清單

# Show the host list
t4754a8f9 = 顯示主機清單

# Saved passwords and passphrases…
tdfc17c92 = 已儲存的密碼和密碼片語…

# Lock the vault
tc05449a1 = 鎖定保險庫

# Lock shellwing
ta4580143 = 鎖定 shellwing

# Sync now with {place}
t8aad97ad = 立即與 { $place } 同步

# Secrets to change in {name}…
t6dbdbc5f = { $name } 中需變更的機密…

# Somebody who lost access could read them
t19bcc0de = 已失去存取權的人可以讀取它們

# Manage access to {name}…
t56bf0afe = 管理 { $name } 的存取權…

# Who may connect, edit or manage it
t63fb49f5 = 誰可以連線、編輯或管理它

# Give the key of {name}…
t57ffca8e = 發放 { $name } 的金鑰…

# To the people granted it who wait for it
tee158d1d = 發給已獲授權並在等待的人

# Sync passwords with a folder…
t74de6b57 = 與資料夾同步密碼…

# Sync passwords with a server…
tc73a9bf6 = 與伺服器同步密碼…

# Restart to install shellwing {version}
taadea299 = 重新啟動以安裝 shellwing { $version }

# shellwing {version} is out…
tab699ac8 = shellwing { $version } 已發布…

# Check for updates
t70ad7706 = 檢查更新

# New group…
t2c0113fa = 新增群組…

# Undo import from {app}
t971f8deb = 復原從 { $app } 的匯入

# Edit host {name}…
te6b404e6 = 編輯主機 { $name }…

# Edit hosts.toml
tbfa1762c = 編輯 hosts.toml

# Edit config.toml
tf108a14d = 編輯 config.toml

# No snippet for this host: add one in Settings › Snippets.
tdd2847bb = 此主機沒有程式碼片段：請在「設定 › 程式碼片段」中新增。

# No config file for this host: add one in Settings › Config files.
t4b38a37d = 此主機沒有設定檔：請在「設定 › 設定檔」中新增。

# No environment for this host: add one in Settings › Environments.
t1b95315b = 此主機沒有環境：請在「設定 › 環境」中新增。

# This host uses the theme `{t}` from hosts.toml; change it there.
td55512c8 = 此主機使用 hosts.toml 中的主題 `{ $t }`；請在那裡變更。

# Synced {n} change from other devices. | Synced {n} changes from other devices.
tffe9e6a0 =
    { $n ->
       *[other] 已從其他裝置同步 { $n } 項變更。
    }

# A note was changed on two devices: the other version is kept as {title}.
t9024ea9c = 有一則筆記在兩台裝置上都被修改了：另一個版本已保留為 { $title }。

# {n} note was changed on two devices: the other version is kept beside it. | {n} notes were changed on two devices: the other versions are kept beside them.
tbe970732 =
    { $n ->
       *[other] 有 { $n } 則筆記在兩台裝置上都被修改了：另一個版本已分別保留在旁邊。
    }

# Somebody lost access to {name}: its key is replaced. Change what they could read: Secrets to change in {name}, in the palette.
t6b22b8e8 = 有人已失去 { $name } 的存取權：其金鑰已更換。請變更對方可讀取的內容：在命令面板中使用「{ $name } 中需變更的機密」。

# Somebody lost access to {name}: its key is replaced.
t189f91dc = 有人已失去 { $name } 的存取權：其金鑰已更換。

# Another device started over at {place}: this device stopped syncing there. Connect again in Settings › Sync to join the vault there.
tc6181798 = 另一部裝置已在 { $place } 重新開始:此裝置已停止同步到那裡。請在「設定 › 同步」中重新連線,以加入那裡的保險庫。

# Sync: {e}
t8cb8c8c3 = 同步：{ $e }

# The other device refused to let this one in.
t1d4ed983 = 另一台裝置拒絕讓此裝置加入。

# No device let this one in within 10 minutes. Ask again, or use the recovery key.
t410f845d = 10 分鐘內沒有裝置允許此裝置加入。請重新請求，或使用復原金鑰。

# Pairing: {e}
te7df26f8 = 配對：{ $e }

# Let {device} into this vault?
tfab743ab = 要允許 { $device } 加入此保險庫嗎？

# It gets everything the vault holds: passwords, keys, snippets and hosts. Approve only if {device} shows the code {code}.
tc6029096 = 它將取得保險庫中的所有內容：密碼、金鑰、程式碼片段和主機。只有在 { $device } 顯示代碼 { $code } 時才核准。

# Approve
te6edf55a = 核准

# The vault is locked
t78b7a6ee = 保險庫已鎖定

# Its passphrase opens it, or its recovery key (13 groups of four). Esc leaves it locked: Unlock the vault, in the palette, asks again.
t5eb207c8 = 可用其密碼片語或復原金鑰（13 組，每組 4 個字元）開啟。按 Esc 保持鎖定：在命令面板中選擇「解鎖保險庫」可再次詢問。

# The system keychain lost the vault's key
t444b9525 = 系統鑰匙圈遺失了保險庫的金鑰

# Its recovery key (13 groups of four) opens it, and puts the key back in the keychain.
ta628efeb = 其復原金鑰（13 組，每組 4 個字元）可以開啟它，並將金鑰放回鑰匙圈。

# {name} is asking
ta753cd6b = { $name } 正在請求

# Or type the passphrase here.
tb78be92d = 或在此輸入密碼片語。

# The vault's passphrase, or its recovery key
t81044cdb = 保險庫的密碼片語或復原金鑰

# The recovery key
tbaa8dc18 = 復原金鑰

# The vault is open.
t3773d56a = 保險庫已開啟。

# Not opened that way: {e}
t7693053c = 無法以此方式開啟：{ $e }

# Type it again
ta4c19926 = 再輸入一次

# To be sure of it.
te7d01782 = 以確保無誤。

# There is no system keychain to keep the vault's key
t04970b55 = 沒有可儲存保險庫金鑰的系統鑰匙圈

# A passphrase keeps it instead: you type it when shellwing starts. At least {min} characters. Esc: no saved passwords, keys or sync this time.
t2fd0f1b3 = 改用密碼片語保護：shellwing 啟動時輸入。至少 { $min } 個字元。按 Esc：本次不使用已儲存的密碼、金鑰和同步。

# A passphrase for the vault
t25841dd8 = 保險庫的密碼片語

# It opens the vault where the system keychain cannot. At least {min} characters.
tf7ebf632 = 在系統鑰匙圈無法開啟保險庫時，可用它開啟。至少 { $min } 個字元。

# Easy to guess: strength {strength} of 4
tfef8d16e = 容易猜到：強度 { $strength }/4

# Someone with this computer's files could find it and open the vault. Type it again to keep it, or type a stronger one instead: several unrelated words work well.
t1c53c624 = 取得這台電腦檔案的人可能會猜出它，並開啟保險庫。再次輸入即可保留，或改為輸入更強的密碼片語：使用多個不相關的單字效果很好。

# For this computer only
t74f54351 = 僅限這台電腦

# It keeps the vault's key here, and never leaves it. What syncs is sealed with other keys: the recovery key, and the sync passphrase if one is set.
t2b0ec831 = 它在這裡保護保險庫的金鑰，且永遠不會離開這台電腦。同步的資料由其他金鑰封存：復原金鑰，以及已設定的同步密碼片語。

# A passphrase
tf2500b30 = 密碼片語

# That does not open it: {e}.
tdcd34ef8 = 無法開啟：{ $e }。

# The vault stays locked: {e}
t05ea3b39 = 保險庫仍處於鎖定狀態：{ $e }

# Too short: at least {min} characters.
tff7b3675 = 太短：至少需要 { $min } 個字元。

# The two were not the same.
t60aece29 = 兩次輸入不一致。

# Recovery key
t02904a59 = 復原金鑰

# Enter copies
t4cc7b1ae = Enter 複製

# Write this key down and keep it safe.
t86925e9b = 請記下此金鑰並妥善保管。

# It opens the vault if the passphrase is forgotten; Settings › Vault shows it again.
t1de04861 = 忘記密碼片語時可用它開啟保險庫；可在「設定 › 保險庫」中再次查看。

# The vault is ready; its passphrase keeps it.
t41eb3235 = 保險庫已就緒，由密碼片語保護。

# The passphrase opens the vault too now.
tb612b2c2 = 現在密碼片語也能開啟保險庫。

# No passphrase set: {e}
t41c038bf = 未設定密碼片語：{ $e }

# A passphrase that joins new devices
tde75a705 = 用於加入新裝置的密碼片語

# Typed on a new device that syncs the same folder, instead of the recovery key. Anyone who can read the folder can try to guess it: four or more unrelated words, at least {min} characters.
t703339bb = 在同步同一資料夾的新裝置上輸入，以取代復原金鑰。任何能讀取該資料夾的人都可以嘗試猜測：請使用四個或更多不相關的單字，至少 { $min } 個字元。

# A sync passphrase
ta0a73805 = 同步密碼片語

# {place} lets a passphrase join its vault
t2ac4c55f = { $place } 允許以密碼片語加入其保險庫

# The one set on a device that syncs (Settings › Sync). Secrets saved here are kept and merged.
t14a40721 = 即在某台同步中的裝置上設定的密碼片語（「設定 › 同步」）。此處已儲存的機密資訊會保留並合併。

# The sync passphrase
t9fb2f5f5 = 同步密碼片語

# Too easy to guess (strength {strength} of 4; 3 is needed). Several unrelated words work well.
tb51562c6 = 太容易猜到（強度 { $strength }/4，需要達到 3）。使用多個不相關的單字效果很好。

# Not set: this device does not sync.
t3aadb1e5 = 未設定：此裝置未同步。

# Setting the sync passphrase…
tbf6d3ccf = 正在設定同步密碼片語…

# New devices can join with the sync passphrase now.
t2bd178bc = 新裝置現在可以使用同步密碼片語加入。

# Not set: {e}
t8229a0e7 = 未設定：{ $e }

# Joining…
taa884c51 = 正在加入…

# Cannot join: {e}
t6d9d6813 = 無法加入：{ $e }

# Approve it on a device that syncs
t70c052c8 = 在同步中的裝置上核准

# That device asks whether to let this one in; you check both show the same code.
tb533a5e4 = 該裝置會詢問是否允許此裝置加入；請核對兩邊顯示的代碼是否相同。

# Type the recovery key
te9ca27fa = 輸入復原金鑰

# The 13 groups of four from when syncing started.
t23f96b77 = 開始同步時顯示的 13 組 4 字元代碼。

# Type the sync passphrase
t8cd53b17 = 輸入同步密碼片語

# The one a device that syncs set to let new devices join.
taf23bf2b = 由某台同步中的裝置設定、用於讓新裝置加入的密碼片語。

# Start over here
taae11fcb = 在這裡重新開始

# Delete the vault there, for every device, and sync this one instead.
t2f052f15 = 刪除那裡的保險庫(對所有裝置),改為同步這個保險庫。

# {folder} holds a vault from another device: join it
t3ef84906 = { $folder } 中有另一台裝置的保險庫：加入它

# It is deleted for every device. The devices that sync there stop syncing, and join the vault from here again. What each device holds stays on it.
t4724ef65 = 它會對所有裝置刪除。同步到那裡的裝置會停止同步,並從這裡重新加入保險庫。每部裝置上的內容仍會保留在該裝置上。

# Delete and start over
t09c44b27 = 刪除並重新開始

# Delete the vault at {place}?
tf1213c1e = 要刪除 { $place } 的保險庫嗎?

# Starting over…
t977f653f = 正在重新開始…

# Cannot sync: {e}
td3aecb42 = 無法同步：{ $e }

# Code {code}
t0e7c074b = 代碼 { $code }

# {device} asks whether to let this device in. Approve there if it shows this same code.
t24c15ff5 = { $device } 正在詢問是否允許此裝置加入。如果它顯示相同的代碼，請在那台裝置上核准。

# Waiting for a device that syncs
t6e41520f = 正在等待同步中的裝置

# Open shellwing on a device that syncs this folder: it asks whether to let this one in. Esc cancels.
ted2b04ee = 在同步此資料夾的裝置上開啟 shellwing：它會詢問是否允許此裝置加入。按 Esc 取消。

# Sync with this folder
t8eb0599a = 與此資料夾同步

# Cannot keep the password: {e}
tcf7fa2ce = 無法儲存密碼：{ $e }

# it is still opening
tdc19bf2a = 仍在開啟中

# Cannot sync: the vault: {why}.
tad5847da = 無法同步：保險庫：{ $why }。

# This vault synced with another Microsoft account here
t2a5f6a77 = 此保險庫曾在這裡與另一個 Microsoft 帳戶同步

# Your devices sync through one Microsoft account's OneDrive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t09c91085 = 你的裝置透過同一個 Microsoft 帳戶的 OneDrive 同步。如果你指的是先前使用的帳戶,請改用該帳戶登入;{ $account } 是另一個帳戶,你的其他裝置不在那裡。

# Not connected: another Microsoft account.
teaa1105d = 未連線：另一個 Microsoft 帳戶。

# This vault synced with another Dropbox account here
t6eac4fcd = 此保險庫曾在這裡與另一個 Dropbox 帳戶同步

# Your devices sync through one Dropbox account. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t6eefe9fd = 你的裝置透過同一個 Dropbox 帳戶同步。如果你指的是先前使用的帳戶,請改用該帳戶登入;{ $account } 是另一個帳戶,你的其他裝置不在那裡。

# Not connected: another Dropbox account.
t50118333 = 未連線：另一個 Dropbox 帳戶。

# This vault synced with another Google account here
t034ab2ca = 此保險庫曾在這裡與另一個 Google 帳戶同步

# Your devices sync through one Google account's Drive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t081948c0 = 你的裝置透過同一個 Google 帳戶的雲端硬碟同步。如果你指的是先前使用的帳戶,請改用該帳戶登入;{ $account } 是另一個帳戶,你的其他裝置不在那裡。

# Not connected: another Google account.
t49ca10e8 = 未連線：另一個 Google 帳戶。

# Use {account}
t6031bd93 = 使用 { $account }

# Connecting to {place}…
tea99befd = 正在連線到 { $place }…

# What the vault keeps there is encrypted, but anyone can see how many hosts it holds and when your devices sync. A private repository is safer.
t5376e59a = 保險庫存放在那裡的內容是加密的，但任何人都能看到其中有多少台主機，以及你的裝置何時同步。私人存放庫比較安全。

# Use another repository
tbbd1ade5 = 使用其他存放庫

# Anyone can read this repository
t8df04abb = 任何人都能讀取此存放庫

# Not connected: anyone can read this repository.
t649a5b7d = 未連線：任何人都能讀取此存放庫。

# Connecting…
t4d2cf951 = 正在連線…

# The vault: {why}.
t775cecf8 = 保險庫：{ $why }。

# Joined: this device syncs with {place}.
t8992145b = 已加入：此裝置現在與 { $place } 同步。

# Cannot save where the vault syncs: {e}
t7eec807c = 無法儲存保險庫的同步位置：{ $e }

# {folder} holds a vault from another device.
tccddb8cb = { $folder } 中有另一台裝置的保險庫。

# Type its recovery key to share it. Secrets saved here are kept and merged.
t7915bff9 = 輸入其復原金鑰以共用該保險庫。此處已儲存的機密資訊會保留並合併。

# That recovery key does not open it.
t2418fa69 = 該復原金鑰無法開啟它。

# Check each group of four; letters and case do not need to be exact.
t6a984230 = 請檢查每組 4 個字元；易混淆的字母和大小寫不必完全正確。

# Recovery key: XXXX-XXXX-…
t931d6f73 = 復原金鑰：XXXX-XXXX-…

# Connected
t7bf69370 = 已連線

# Other hosts · connected first
t63758b2c = 其他主機 · 已連線的在前

# Install {key} on…
t80b2a794 = 將 { $key } 安裝到…

# {key} goes on here once connected.
t02f786c3 = 連線後會將 { $key } 安裝到這裡。

# no config directory
t33e2c7cb = 沒有設定目錄

# {host} signs in with {key} from now on.
t054dfae0 = 今後 { $host } 將使用 { $key } 登入。

# Cannot edit hosts.toml: {e}
t917924da = 無法編輯 hosts.toml：{ $e }

# Saved {name}.
t966c9f6d = 已儲存 { $name }。

# Collections need syncing with a shellwing server.
t2c569ab8 = 集合需要與 shellwing 伺服器同步。

# Cannot list who waits: {e}
t27666c65 = 無法列出等待者：{ $e }

# Fingerprint {fingerprint}: compare it with the one on their Profile page, then give.
te5720513 = 指紋 { $fingerprint }：請與對方個人資料頁面上的指紋核對，然後再發放。

# Suspended in the organization: they can have it once they are back.
t52d41370 = 已在組織中停權：恢復後即可取得。

# Has no encryption key yet: they sync the shellwing app with the server once.
t7c7319f3 = 尚無加密金鑰：需要對方將 shellwing 應用程式與伺服器同步一次。

# Everybody with access holds the key.
td9e661ee = 所有具備存取權的人都已持有金鑰。

# Give the key of {name} to whom?
t2cdda213 = 將 { $name } 的金鑰發放給誰？

# Cannot read who has access: {e}
t5566362d = 無法讀取誰有存取權：{ $e }

# {permission}, a group
t7a59c6dc = { $permission }，群組

# Grant somebody…
td007775d = 授予某人存取權…

# A person or a group of the organization
tf1974207 = 組織中的個人或群組

# Who has access to {name}
t7a73df49 = 誰有 { $name } 的存取權

# Owner: has Manage already
t430fba35 = 擁有者：已具備「管理」權限

# Suspended: has it once active again
td816223c = 已停權：恢復後即可取得

# A group: everybody in it
t185fe798 = 群組：其中的所有人

# Everybody of the organization has access already.
t65fbe8e5 = 組織中的所有人都已有存取權。

# Grant {name} to whom?
tc1a460bb = 將 { $name } 的存取權授予誰？

# {detail} · now
t9ca9aebd = { $detail } · 目前

# Take access away
t095b309e = 撤銷存取權

# The collection gets a new key, which they never have
tf16d52b6 = 集合將取得新的金鑰，對方永遠無法取得

# What may {who} do in {name}?
tcfce5912 = { $who } 可以在 { $name } 中做什麼？

# {who} no longer has access to {name}.
tc39eb663 = { $who } 已不再擁有 { $name } 的存取權。

# {who} has {permission} on {name} now.
tf84e42da = { $who } 現在擁有 { $name } 的「{ $permission }」權限。

# {who} has {permission} on {name}. Give them its key once they wait for it: Give the key of {name}, in the palette.
t73393a50 = { $who } 擁有 { $name } 的「{ $permission }」權限。對方等待金鑰時，請發放給對方：在命令面板中使用「發放 { $name } 的金鑰」。

# Access was not changed: {e}
tdf3aeb2c = 存取權未變更：{ $e }

# All changed: take this list away
tc0346301 = 已全部變更：移除此清單

# Change each where it is used, then here in the collection.
t4e94b74c = 先在每個使用之處變更，再於此集合中變更。

# Somebody who lost access to {name} could read these: change them
t4bd96d3f = 已失去 { $name } 存取權的人可以讀取這些：請變更它們

# {name} has the key of {collection} now.
t4dd83f7b = { $name } 現在已持有 { $collection } 的金鑰。

# The key was not given: {e}
t9260982f = 金鑰未發放：{ $e }

# Saved the group {name}.
t58507cbd = 已儲存群組 { $name }。

# Deleted the group {name}.
t2dbe70db = 已刪除群組 { $name }。

# Imported {n} host from {app}. | Imported {n} hosts from {app}.
t57e0e370 =
    { $n ->
       *[other] 已從 { $app } 匯入 { $n } 台主機。
    }

# {n} left out. | {n} left out.
t96ae7881 =
    { $n ->
       *[other] 已略過 { $n } 項。
    }

# The palette can undo it.
t21bfdf84 = 可在命令面板中復原。

# The import from {app} is undone.
t5f37b9b7 = 已復原從 { $app } 的匯入。

# Session logs need Plus.
t02e04eec = 工作階段記錄需要 Plus。

# Port 8080 here reaches localhost:80 as the server sees it.
t51796bc3 = 本機的 8080 連接埠可存取伺服器端的 localhost:80。

# Port 9000 on the server reaches localhost:3000 here.
t79226dc9 = 伺服器上的 9000 連接埠可存取本機的 localhost:3000。

# A SOCKS proxy on port 1080 here; connections go out from the server.
t8be5905e = 本機 1080 連接埠上的 SOCKS Proxy；連線從伺服器發出。

# For this tab, until it is closed
tfe049b9e = 僅用於此分頁，直到分頁關閉

# To forward on every connection, add it to the host's forward list in hosts.toml.
te97c1f00 = 若要每次連線都轉送，請將其加入 hosts.toml 中該主機的轉送清單。

# Syncing. Write this key down and keep it safe.
t967ce868 = 正在同步。請記下此金鑰並妥善保管。

# The key of the synced vault.
te0a56fe7 = 已同步保險庫的金鑰。

# Another device needs it to join; it also opens the vault if this device is lost.
ta32e11fd = 其他裝置加入時需要它；如果此裝置遺失，它也能開啟保險庫。

# the vault is still opening
t0cf7277a = 保險庫仍在開啟中

# No saved passwords: {why}.
tf97d3647 = 沒有已儲存的密碼：{ $why }。

# Password for {target}
t2cd4c302 = { $target } 的密碼

# Enter to forget
t7512451f = Enter 忘記

# Passphrase of {key_path}
t328fcceb = { $key_path } 的密碼片語

# Cannot read the vault: {e}
taee646ba = 無法讀取保險庫：{ $e }

# Nothing saved yet: after a password works, the pane offers to save it.
t586cd916 = 尚未儲存任何內容：密碼驗證成功後，窗格會提議儲存。

# Pairing cancelled.
t9bf01ace = 已取消配對。

# Cannot take the list away: {e}
t65900621 = 無法移除清單：{ $e }

# Forgotten.
te8ff7bb9 = 已忘記。

# Theme: {name}
ted8446cd = 主題：{ $name }

# Cannot read the key: {e}
t744465b3 = 無法讀取金鑰：{ $e }

# the system keychain does not hold the vault's key: without a passphrase, only the recovery key would open it
td554dbfe = 系統鑰匙圈中沒有保險庫的金鑰：若沒有密碼片語，只有復原金鑰能開啟它

# The vault opens with the system keychain alone now.
t5426fdee = 現在僅憑系統鑰匙圈即可開啟保險庫。

# Passphrase kept: {e}.
tcc4fe4d2 = 密碼片語已保留：{ $e }。

# Presence
t834965a4 = 本人驗證

# {name} opens the vault now, as its passphrase does.
t30f109d1 = { $name } 現在可以開啟保險庫，作用與密碼片語相同。

# {name} no longer opens the vault.
t92f8fdac = { $name } 已無法再開啟保險庫。

# The vault is locked.
tc91b8040 = 保險庫已鎖定。

# The vault cannot lock: the system keychain opens it, or it has no passphrase.
t2e6801fd = 保險庫無法鎖定：系統鑰匙圈可開啟它，或它沒有密碼片語。

# The vault's key is out of the system keychain: each start asks for the passphrase.
tc8dd0fb9 = 保險庫的金鑰已從系統鑰匙圈移除：每次啟動都會要求輸入密碼片語。

# The key stays in the keychain: {e}.
tdbb24cfc = 金鑰仍保留在鑰匙圈中：{ $e }。

# New devices join with the recovery key, or by approving them.
t4b5eba19 = 新裝置可透過復原金鑰或經核准後加入。

# Not stopped: {e}
t3ea0b584 = 未停止：{ $e }

# The system keychain keeps the vault's key now.
tbdfd4327 = 系統鑰匙圈現在會儲存保險庫的金鑰。

# Stopped syncing. What is there and the secrets here are kept.
t4ba0ed42 = 已停止同步。同步位置中的內容和此處的機密資訊都會保留。

# Cannot create the file: {e}
te92446ce = 無法建立檔案：{ $e }

# No config directory.
t16df9b1f = 沒有設定目錄。

# The vault locked: {n} minute without use. | The vault locked: {n} minutes without use.
t9abc648a =
    { $n ->
       *[other] 保險庫已鎖定：{ $n } 分鐘未使用。
    }

# Passwords cannot be saved: {p}
t1ce3459e = 無法儲存密碼：{ $p }

# this computer
t7d16e2ca = 這台電腦

# Local terminal
t50537e20 = 本機終端機

# Typing goes to {listening} of {n} pane. Click a pane's badge to leave it out or bring it back. | Typing goes to {listening} of {n} panes. Click a pane's badge to leave it out or bring it back.
t3023d2ae =
    { $n ->
       *[other] 輸入會傳送到 { $n } 個窗格中的 { $listening } 個。按一下窗格的標記，可將其排除或重新加入。
    }

# Stop ({keys})
t6ae11828 = 停止（{ $keys }）

# This computer
tfa0d176a = 這台電腦

# Favorites
t7c2c53ba = 我的最愛

# read only
t0d7ec241 = 唯讀

# waiting for its key
tb827ed42 = 等待金鑰

# Shared · {org}
t280d0e57 = 共用 · { $org }

# Shared
teb0bbef4 = 共用

# find a host, connect, run an action
t4b795631 = 尋找主機、連線、執行動作

# a new tab
t8ed35e75 = 新增分頁

# close the tab
teb891a97 = 關閉分頁

# next tab
ta7702de7 = 下一個分頁

# go to a tab
tf70ede40 = 前往分頁

# show or hide the host list
t9489dcc2 = 顯示或隱藏主機清單

# Choose a host on the left to connect
t8354c717 = 在左側選擇一台主機以連線

# or press {keys} to find one, or to connect to user@host
t4f67c373 = 或按 { $keys } 尋找主機，或連線到 user@host

# Added by {client}, {date}
t54bde893 = 由 { $client } 新增，{ $date }

# Connects to its hosts; cannot change them
t316bd4ec = 連線至其中的主機；不能變更它們

# Changes its hosts
t8d9014d3 = 變更其中的主機

# Manage
td7aff116 = 管理

# Edits, grants access and gives the key
t7c52884e = 編輯、授予存取權並發放金鑰

# Shared in {org}: everybody granted it sees its hosts, end-to-end encrypted.
t2b0a441e = 在 { $org } 中共用：所有取得存取權的人都能看到其主機，端對端加密。

# Shared in an organization: everybody granted it sees its hosts, end-to-end encrypted.
tb7742f20 = 在組織中共用：所有取得存取權的人都能看到其主機，端對端加密。

# Runs a command on this computer to connect: {command}
tb315c6bd = 在這台電腦上執行指令以建立連線：{ $command }

# Goes through {hosts} first, as this computer knows them
t819b0018 = 先經過 { $hosts }（依這台電腦上的設定）

# Forwards ports: {forward}
tde2adb5a = 轉送連接埠：{ $forward }

# Lets the host use your ssh-agent while connected
t848bef88 = 連線期間允許主機使用你的 ssh-agent

# Lets its programs open windows here and read your keyboard (trusted X11)
ted3d4c0e = 允許其程式在此開啟視窗並讀取你的鍵盤輸入（受信任的 X11）

# Lets its programs open windows here (X11)
t7d003faa = 允許其程式在此開啟視窗（X11）

# Takes the host's key the first time without asking you
tbda4f1d9 = 首次連線時不詢問就接受主機的金鑰

# Types a command into its shell once connected: {command}
t0a40f947 = 連線後在其 shell 中輸入指令：{ $command }

# Name: another host has this name.
tcf956656 = 名稱：已有其他主機使用此名稱。

# Alias: another host uses this.
t6d4194b8 = 別名：已有其他主機使用此別名。

# The command is {size} KB; {max} KB at most.
ta78b9fbd = 指令為 { $size } KB；最多 { $max } KB。

# {name}: a name takes {max} characters at most.
t190cce46 = { $name }：名稱最多 { $max } 個字元。

# {name} is {size} KB; a value takes {max} KB at most.
t8a0064ca = { $name } 為 { $size } KB；每個值最多 { $max } KB。

# {count} variables; {max} at most.
t1c9f770c = 共 { $count } 個變數；最多 { $max } 個。

# The variables come to {size} KB; {max} KB at most.
tdbf76954 = 變數合計 { $size } KB；最多 { $max } KB。

# The file is {size} KB; {max} KB at most.
tf2bc7ef2 = 檔案為 { $size } KB；最多 { $max } KB。

# The note is {size} KB; {max} KB at most.
td5e1ea7c = 筆記為 { $size } KB；最多 { $max } KB。

# The image is {size} KB; {max} KB at most.
t7bb41ed9 = 圖片為 { $size } KB；最多 { $max } KB。

# The note's images come to {size} MB; {max} MB at most.
t085c57f3 = 筆記的圖片共 { $size } MB；最多 { $max } MB。

# Not an image that can be kept: a PNG or a JPEG.
tccae79a4 = 不是可儲存的圖片：僅支援 PNG 或 JPEG。

# The shell did not take the variables: it is not at its prompt, or not a POSIX shell (sh, bash, zsh).
ta1a9b215 = shell 未接受這些變數：它不在提示字元處，或不是 POSIX shell（sh、bash、zsh）。

# It has no variables.
t0993a534 = 它沒有變數。

# With the ones loaded, that comes to {size} KB; a shell takes {max} KB at most: unload one first.
t3883bd87 = 加上已載入的，共 { $size } KB；一個 shell 最多 { $max } KB：請先卸載一個。

# Server
t6d7302f2 = 伺服器

# Database
tf09430d8 = 資料庫

# Web
t72645431 = 網頁

# Container
tb23d4718 = 容器

# Firewall
tce907b11 = 防火牆

# Router
t922ed124 = 路由器

# Storage
t34eddf06 = 儲存空間

# Home network
t674f73a8 = 家用網路

# Compute
t5bc0161a = 運算

# Mail
t53707c4e = 郵件

# Desktop
t64215c53 = 桌面電腦

# Bastion
tad4e4b8f = 跳板機

# Test
t2ffcbe05 = 測試

# Sync through a folder, WebDAV, S3, Git or a shellwing server; up to {count} hosts given to AI.
tdb330614 = 透過資料夾、WebDAV、S3、Git 或 shellwing 伺服器同步；最多 { $count } 台主機授權給 AI。

# Sync through Google Drive, OneDrive, iCloud and Dropbox too, and AI and session logs without limits.
t6ac3c7f4 = 也能透過 Google Drive、OneDrive、iCloud 和 Dropbox 同步，AI 與工作階段記錄不限量。

# Plus, with shellwing cloud.
tec960429 = Plus 的全部功能，再加上 shellwing cloud。

# Pro for an organization, by the person.
td589724e = 適用於組織的 Pro，按人計費。

# Trial, until {day}
te47bf0ad = 試用，至 { $day }

# Until {day}
t78539927 = 至 { $day }

# Ended {day}: it keeps working until {until}.
taa03ef53 = 已於 { $day } 到期：在 { $until } 前仍可使用。

# Ended {day}: Free since {since}.
t2339fb55 = 已於 { $day } 到期：自 { $since } 起為 Free。

# This is not a valid shellwing license key.
tb120175c = 這不是有效的 shellwing 授權金鑰。

# this device syncs with no shellwing server: connect one in Settings › Sync
t10561845 = 此裝置未與任何 shellwing 伺服器同步：請在「設定 › 同步」中連線一個

# this device is not signed in to the server: connect again in Settings › Sync
t0ce953a7 = 此裝置未登入伺服器：請在「設定 › 同步」中重新連線

# every host
t444612de = 所有主機

# changes arrive at once
tef9f1437 = 變更即時送達

# connecting; checked every minute meanwhile
t58ac831c = 正在連線；在此期間每分鐘檢查一次

# checked every 30 seconds while open
t2933ae50 = 開啟時每 30 秒檢查一次

# busy; checked again in {n} minute | busy; checked again in {n} minutes
tb198727a =
    { $n ->
       *[other] 忙碌中；{ $n } 分鐘後再次檢查
    }

# checked every minute
tb90fdfdb = 每分鐘檢查一次

# its password is not saved on this device: connect again in Settings › Sync
td2fdfc60 = 此裝置上未儲存其密碼：請在「設定 › 同步」中重新連線

# {title} (from {device})
t63a0d436 = { $title }（來自 { $device }）

# {title} (from another device)
t0e55da75 = { $title }（來自另一台裝置）

# hosts not synced: {e}
te7d5212e = 主機未同步：{ $e }

# settings not synced: {e}
tf8592ea2 = 設定未同步：{ $e }

# settings not written: {e}
t60f438b7 = 設定未寫入：{ $e }

# hosts not written: {e}
t00f3a4eb = 主機未寫入：{ $e }

# Where it goes: a file's path from / or from ~/, such as ~/.kube/config.
t37ca034c = 放置位置：以 / 或 ~/ 開頭的檔案路徑，例如 ~/.kube/config。

# Nothing is at {path}.
ta5cf42ea = { $path } 處沒有任何內容。

# This host is not one of yours to change.
t0f1f752a = 這台主機不是你的，無法變更。

# This host runs a command after connecting: add tmux to it in the host's settings.
t0885207b = 這台主機連線後會執行一個指令：請在主機設定中把 tmux 加入該指令。

# They do not wait for its key any more.
tf982de37 = 對方已不再等待金鑰。

# Address: an address is needed.
t3f9c8dd7 = 位址：必須填寫位址。

# Address: no spaces.
t1a9d2c69 = 位址：不能包含空格。

# Alias: no spaces.
t240468fd = 別名：不能包含空格。

# Port: 1 to 65535.
t48e7bff2 = 連接埠：1 到 65535。

# User: no spaces.
t7b146164 = 使用者：不能包含空格。

# Key: choose a key.
t96503d0f = 金鑰：請選擇金鑰。

# Keepalive: seconds, 0 to 3600 (0: none).
t868fa0cd = 保持連線：秒數，0 到 3600（0：不啟用）。

# Jump: a host cannot jump through itself.
tf5b576a7 = 跳板：主機不能透過自身跳轉。

# Forward {forward}: {e}
t575e8c34 = 轉送 { $forward }：{ $e }

# the password for {target}
t33a923dd = { $target } 的密碼

# the passphrase of {path}
t847f4536 = { $path } 的密碼片語

# A full-screen program is running: leave it, then try again.
t1dca493f = 正在執行全螢幕程式：請先離開它，然後再試一次。

# iCloud did not send a sign-in back: sign in again.
t74f14cc8 = iCloud 沒有傳回登入:請重新登入。

# Another device started over at {place}: this phone stopped syncing there. Connect again to join the vault there.
tcf615a6b = 另一部裝置已在 { $place } 重新開始:此手機已停止同步到那裡。請重新連線,以加入那裡的保險庫。

# iCloud is not available here.
t7f6937e9 = 這裡無法使用 iCloud。

# The vault is locked: open it in Settings, under Vault.
t7c6654d9 = 保險庫已鎖定：請在「設定」的「保險庫」中開啟。

# A native SSH client for iPhone, iPad, Android, Linux, macOS and Windows.
tbe5acf9e = 適用於 iPhone、iPad、Android、Linux、macOS 和 Windows 的原生 SSH 用戶端。

# Copied
t8dc21305 = 已複製

# Unlock shellwing
t25d6e4bc = 解鎖 shellwing

# {biometry} or your passcode unlocks it.
t22b7de26 = 可使用 { $biometry } 或你的裝置密碼解鎖。

# Your passcode unlocks it.
t22c93782 = 可使用你的裝置密碼解鎖。

# {n} session stays connected underneath. | {n} sessions stay connected underneath.
t8f2f0709 =
    { $n ->
       *[other] 仍有 { $n } 個工作階段在背景保持連線。
    }

# iCloud is restricted on this device.
tbb1215bb = 此裝置的 iCloud 受到限制。

# iCloud is not available right now: check that you are signed in, in the Settings app.
t5bc6f50e = 目前無法使用 iCloud：請在「設定」App 中確認你已登入。

# This device is not signed in to iCloud: sign in in the Settings app, then try again.
t5e3a886e = 此裝置尚未登入 iCloud：請在「設定」App 中登入，然後再試一次。

# No config files yet: files kept in the vault (a kubeconfig, an .npmrc), placed on a host from a session.
t773e80be = 還沒有設定檔：設定檔是儲存在保險庫中的檔案（例如 kubeconfig、.npmrc），可從工作階段放置到主機上。

# stays
t6210bca9 = 保留

# Placed to stay
t326d488a = 放置後保留

# Placed, it stays when the session ends.
t596dc3ba = 放置後，工作階段結束時它仍會保留。

# Placed, it is taken away when the session ends.
tcb169849 = 放置後，工作階段結束時它會被移除。

# Binary, {size}: kept as it is.
td3506722 = 二進位檔，{ $size }：依原樣儲存。

# Replace from Files…
t910b03ca = 從「檔案」取代…

# Only a text file can be imported here.
t94955dee = 此處只能匯入文字檔。

# Permissions: three digits from 0 to 7, such as 600.
tad710134 = 權限：三個 0 到 7 的數字，例如 600。

# No config files for this host. Keep them in Library › Files.
t31aa06de = 此主機沒有設定檔。請在「資料庫 › 檔案」中儲存。

# Place a config file
t2bd139bb = 放置設定檔

# Replace the one placed until the session ends
t72427900 = 取代已放置的檔案，直到工作階段結束

# Place it until the session ends
tf442be28 = 放置到工作階段結束為止

# Replace it until the session ends
t96406163 = 取代，直到工作階段結束

# Cannot place {name}: {error}
t816e11b0 = 無法放置 { $name }：{ $error }

# {name} is at {path} until the session ends.
t10182ed5 = { $name } 已放置到 { $path }，直到工作階段結束。

# {name} is at {path}.
t3b2e2230 = { $name } 已放置到 { $path }。

# If the vault syncs, it goes from your other devices too.
t3c800198 = 如果保險庫有同步，它也會從你的其他裝置上刪除。

# The folder and everything in it are deleted on {host}.
t200fdede = 將刪除 { $host } 上的此資料夾及其中的所有內容。

# It is deleted on {host}.
td57ed776 = 將從 { $host } 上刪除它。

# Upload from Files…
t3efaa7bd = 從「檔案」上傳…

# Hidden files
t3f0de492 = 隱藏檔案

# Add
t9dc3aa14 = 新增

# Make
t486bedcf = 建立

# Download the folder
t1c6b8ca2 = 下載此資料夾

# Keep in the vault
t08dcb490 = 存入保險庫

# Copy the path
t095d064e = 複製路徑

# A name without /, please.
t7055c52a = 請輸入不含 / 的名稱。

# Making {name}…
t431597d3 = 正在建立 { $name }…

# Renaming…
t87125000 = 正在重新命名…

# Deleting {name}…
ta17d02e6 = 正在刪除 { $name }…

# {name} deleted.
tf36570a5 = 已刪除 { $name }。

# Downloading {name}…
t49917320 = 正在下載 { $name }…

# Opening {name}…
t24b03450 = 正在開啟 { $name }…

# Uploading {name}…
t763593ef = 正在上傳 { $name }…

# Uploading {n} item… | Uploading {n} items…
t4d21b20c =
    { $n ->
       *[other] 正在上傳 { $n } 個項目…
    }

# {name} uploaded.
t0b81da1e = 已上傳 { $name }。

# {n} item uploaded. | {n} items uploaded.
tbf7cc840 =
    { $n ->
       *[other] 已上傳 { $n } 個項目。
    }

# Keeping {name}…
tbb0f5ffb = 正在儲存 { $name }…

# {name} is in the vault: Library › Files.
t71be4d4c = { $name } 已存入保險庫：見「資料庫 › 檔案」。

# {path} changed on {host} since it was opened.
ta4924204 = { $path } 在開啟後已於 { $host } 上被變更。

# Replace it with this
tf329d9b0 = 以此版本取代

# Not saved: {error}
t2fe29775 = 未儲存：{ $error }

# A host's own theme wins over its group's. Choose the group in a host's editor to put the host in it.
t3ff468c2 = 主機本身的主題優先於其群組的主題。在主機編輯器中選擇該群組，即可將主機加入其中。

# Delete {group}?
t6801beba = 要刪除 { $group } 嗎？

# Delete {group}? Its {n} host stays, in no group. | Delete {group}? Its {n} hosts stay, in no group.
t8d5eff39 =
    { $n ->
       *[other] 要刪除 { $group } 嗎？其中的 { $n } 台主機會保留，但不再屬於任何群組。
    }

# No color
te96206b1 = 無色彩

# as the server says
ta204abe7 = 由伺服器決定

# Alias
t22e1f2f7 = 別名

# Make a key for this host
tfc47113a = 為此主機產生金鑰

# Make a key for {host}
tc4091336 = 為 { $host } 產生金鑰

# {name} is new: the host does not have it yet. Connect once another way (a password), then install it from the session's menu.
t14c6a565 = { $name } 是新金鑰：主機上還沒有它。請先用其他方式（密碼）連線一次，然後從工作階段選單中安裝它。

# Tries the keys in the vault, then asks for a password, like ssh.
t4c5dd8b2 = 先嘗試保險庫中的金鑰，再詢問密碼，與 ssh 相同。

# A key file of another device: this phone signs in with the vault's keys.
t85abc601 = 另一台裝置上的金鑰檔案：此手機使用保險庫中的金鑰登入。

# Uses the keys in an ssh-agent: a desktop's; a phone has none.
t4b96b415 = 使用 ssh-agent 中的金鑰：僅桌面裝置有，手機上沒有。

# Add a jump
t16c79e2d = 新增跳板

# Straight to the host. A jump goes through another host first (a bastion).
t31e98c98 = 直接連線到主機。跳板會先經過另一台主機（堡壘主機）。

# Favorite: listed first
t7bd2a9c8 = 我的最愛：排在最前面

# Keep the shell on the host (tmux)
ta3e2fb16 = 在主機上保留 shell（tmux）

# In tmux, a connection made again finds the same shell, its programs still running: the phone may lose it in the background. tmux has to be on the host; without it, the shell is as usual.
t6b4d9cba = 使用 tmux 時，重新連線會回到同一個 shell，其中的程式仍在執行：手機在背景時可能會中斷連線。主機上必須有 tmux；沒有它，shell 會照常運作。

# Host keys
t2f5a3205 = 主機金鑰

# As in Settings
t46210079 = 依照設定

# Accept new ones
tc99d0b88 = 接受新金鑰

# Known ones only
t2234971d = 僅限已知金鑰

# Keepalive (s)
t13e524f5 = 保持連線（秒）

# as in Settings
tf8e77e19 = 依照設定

# Another session
t4d6f66b8 = 再開一個工作階段

# Edit {name}
t4688b082 = 編輯 { $name }

# Waiting for somebody who manages it to give you its key.
t42b71640 = 正在等待該集合的管理者向你發放金鑰。

# Add a host
t38d39c8f = 新增主機

# A collection has a new key
t0dc9c1a6 = 某個集合有了新的金鑰

# Somebody lost access to {name}: its key is replaced. Change what they could read: they are listed above your hosts.
t4672bd05 = 有人已失去 { $name } 的存取權：其金鑰已更換。請變更對方可讀取的內容：它們列在你的主機上方。

# Add one with +, or sync the hosts of your other devices.
tceb03600 = 用 + 新增，或同步你其他裝置上的主機。

# Give
t1978793c = 發放

# Give the key to {name}?
t51bb693b = 將金鑰發放給 { $name }？

# Permission
t9bc44a22 = 權限

# Access saved. Anybody newly granted waits for the key: give it from the key button.
tffdfd275 = 已儲存存取權。新獲授權的人會等待金鑰：請透過金鑰按鈕發放。

# Access saved.
t59c55f0a = 已儲存存取權。

# The connection was lost: the shell it opened again is a new one, and what ran in the old one has stopped.
tdd6ae665 = 連線已中斷：重新開啟的 shell 是新的，舊 shell 中執行的內容已停止。

# Turn it on for this host
tc65b7761 = 為此主機開啟

# On {host}, with its package manager:
t835c083f = 在 { $host } 上，使用它的套件管理員：

# On the host, as its system installs it:
t8201e0c7 = 在主機上，依其系統的安裝方式：

# Type it into the shell
t6e43a7cd = 輸入到 shell

# Type the first one into the shell
ta492c163 = 將第一個輸入到 shell

# Typed into the shell: press Enter to run it.
td263f566 = 已輸入到 shell：按 Enter 執行。

# Install tmux
tb7e0554e = 安裝 tmux

# Or another program
tffd505cb = 或其他程式

# Put its command in the host's Run after connecting.
t90547ea2 = 將其指令放入主機的「連線後執行」。

# Don't suggest it for this host
t7fbbe969 = 不再為此主機建議

# From the next connection, {host} opens in tmux.
t79539125 = 從下次連線起，{ $host } 會在 tmux 中開啟。

# the Keychain said {status}
tc1738579 = 鑰匙圈回傳了 { $status }

# Envs
tf645a165 = 環境

# Part
te3596034 = 區塊

# Library
ta8532270 = 資料庫

# No snippets yet. Make one with +, or sync those of your other devices.
tf81b77f9 = 還沒有程式碼片段。用 + 新增，或同步你其他裝置上的程式碼片段。

# No snippets for this host.
tbf3767c5 = 此主機沒有程式碼片段。

# Browse the snippet library
t63787b2e = 瀏覽程式碼片段庫

# Filter snippets
tbb9b10c7 = 篩選程式碼片段

# Offered
t2bd643c4 = 適用於

# Everywhere
t327a596f = 所有主機

# Group: {group}
t0d904ce9 = 群組：{ $group }

# Host: {host}
t3fb3f6b3 = 主機：{ $host }

# Press Enter after it
te4ce8331 = 輸入後按 Enter

# Command
tc67c8f52 = 指令

# {{name}} asks for a value when it runs; {{host}}, {{user}} and {{address}} come from the session.
td02256f4 = {"{{"}name{"}}"} 會在執行時詢問值；{"{{"}host{"}}"}、{"{{"}user{"}}"} 和 {"{{"}address{"}}"} 來自工作階段。

# Runs with
te90c2175 = 執行時使用的環境

# Their variables are given to it alone, in a subshell, without showing their values.
t4ef64333 = 其變數只會在子 shell 中單獨提供給它，且不會顯示變數值。

# No environments yet: variables kept in the vault, loaded into a session's shell without showing their values.
tbcdba796 = 還沒有環境：環境是儲存在保險庫中的變數，可載入到工作階段的 shell 中，且不會顯示其值。

# Hide values
tab6d76ed = 隱藏值

# Show values
t68f568ba = 顯示值

# NAME=value, a line. A name with nothing after = keeps the value it has.
tae47acf2 = 每行一個 NAME=value。= 後面為空的名稱會保留原有的值。

# Values shown hide again after a minute, or when you leave the app.
t9608e14a = 顯示的值會在一分鐘後，或你離開 App 時再次隱藏。

# Not shown, of several lines: {names}. The desktop shows them.
tf0ef55de = 因有多行而未顯示：{ $names }。桌面版可以顯示它們。

# Show the values of {name}
t02678451 = 顯示 { $name } 的值

# No notes yet.
t4be168d5 = 還沒有筆記。

# Untitled
t2e35a678 = 未命名

# this host
t4b4cbe3d = 此主機

# Delete this note?
t9d3e3253 = 要刪除這則筆記嗎？

# Filter notes
tde67183a = 篩選筆記

# Markdown
tf651116c = Markdown

# Show a sensitive note
t905684dd = 顯示敏感筆記

# For hosts…
t4d6ecc3d = 適用主機…

# Insert an image…
t2d3653b2 = 插入圖片…

# Note
t1440c15d = 筆記

# That image cannot be read.
tc5fceb9b = 無法讀取該圖片。

# For hosts
t350fa483 = 適用主機

# Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your Mac counts here too.
t19519013 = 透過你的 Apple 帳號付款，並持續續訂，直到你在 App Store 取消。在 Mac 上購買的 Plus 在這裡也有效。

# Bold
t45768d96 = 粗體

# Italic
t8db0c08d = 斜體

# Strikethrough
t2504f1e4 = 刪除線

# Code
t795db914 = 程式碼

# Link
t8e08e589 = 連結

# Heading
tfc3003b5 = 標題

# Table
td70ceb7f = 表格

# Outdent
ta6a77b16 = 減少縮排

# Indent
t5f8d60db = 增加縮排

# Undo
t71fd4acf = 復原

# Redo
t7412e5e9 = 重做

# Hide the keyboard
t5cadc433 = 隱藏鍵盤

# Not done
t0f88a146 = 未完成

# Image
t590ca79a = 圖片

# Tip
t1d97162a = 提示

# Important
tc93c9dc5 = 重要

# Warning
t37c4fc8f = 警告

# Caution
tec06ed06 = 注意

# No sessions open
t483ac645 = 沒有開啟的工作階段

# Open one from Hosts.
t7a72807e = 請從「主機」開啟一個。

# Sessions
tb69a8aec = 工作階段

# Connect again
t05dc6981 = 重新連線

# {n} minute | {n} minutes
tf77c9aaa =
    { $n ->
       *[other] { $n } 分鐘
    }

# Lock
t71b42d62 = 鎖定

# When shellwing starts, and after this long in the background, it hides until {biometry} or your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
taaa2c58c = shellwing 啟動時，以及在背景超過這段時間後，會隱藏畫面，直到 { $biometry } 或你的裝置密碼確認是你本人。這是針對手機未上鎖時的輕量防護：工作階段仍會在背景繼續執行。

# When shellwing starts, and after this long in the background, it hides until your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
t5b7bea20 = shellwing 啟動時，以及在背景超過這段時間後，會隱藏畫面，直到你的裝置密碼確認是你本人。這是針對手機未上鎖時的輕量防護：工作階段仍會在背景繼續執行。

# This phone has no passcode, so nothing could ask that it is you.
td366e372 = 此手機未設定裝置密碼，因此無法確認是你本人。

# As the phone
t8ad2f046 = 依照手機設定

# Text size
t2c041143 = 文字大小

# History
t7d96597f = 歷史記錄

# Sessions opened after a change take it. A pinch on the terminal sizes its text too; the size is this phone's own.
tde3581cd = 變更後新開啟的工作階段才會套用。在終端機上用雙指縮放也能調整文字大小；此大小只對這支手機生效。

# New host keys
t48a98987 = 新的主機金鑰

# Accept them
t2dd33559 = 接受

# Refuse them
t2483aa25 = 拒絕

# Every {n} second | Every {n} seconds
t0877f108 =
    { $n ->
       *[other] 每 { $n } 秒
    }

# Connections
t25db363e = 連線

# A host's own, in its editor, wins. A key that changed is always refused: forget the host in Known hosts to accept its new one.
t25360db5 = 主機在其編輯器中的設定優先。已變更的金鑰一律拒絕：請在「已知主機」中忘記該主機，以接受其新金鑰。

# iOS stops an app soon after it leaves the screen, and its connections with it. Reconnect makes a lost one again by itself, waiting longer each time, and at once when you come back; a host's shell kept in tmux (in its editor) is found as it was.
t8012e2b7 = iOS 會在 App 離開螢幕後不久將其停止，連線也隨之中斷。「重新連線」會自動恢復中斷的連線，每次等待更久，你回來時則立即連線；保留在 tmux 中的主機 shell（在主機編輯器中設定）會維持原樣。

# SSH keys
t7e7cad2b = SSH 金鑰

# Saved passwords
tcdae5fca = 已儲存的密碼

# The vault is opening…
t12986dd4 = 保險庫正在開啟…

# Passwords and keys, encrypted on this phone; its key is in the iOS Keychain, on this phone only.
t8cae68cf = 密碼和金鑰加密儲存在此手機上；其金鑰位於 iOS 鑰匙圈中，僅存在此手機上。

# Configuration
t1a5ee459 = 組態

# hosts.toml, in the app's own folder
tcdaeae19 = hosts.toml，位於 App 自己的資料夾中

# Problem
t448c5c7c = 問題

# No host keys known yet: a host's is kept the first time you connect.
ta5bda1d5 = 還沒有已知的主機金鑰：首次連線時會儲存主機的金鑰。

# A hashed name
t97c138ac = 已雜湊的名稱

# Forget the key of {host}?
t25034152 = 要忘記 { $host } 的金鑰嗎？

# It is shown to check again the next time you connect.
t51c13890 = 下次連線時會再次顯示，供你核對。

# Filter by name
tbcb12ca7 = 依名稱篩選

# {n} snippet added: run it from a session's Snippets key. | {n} snippets added: run them from a session's Snippets key.
tcc9793a7 =
    { $n ->
       *[other] 已新增 { $n } 個程式碼片段：可在工作階段中透過「程式碼片段」鍵執行。
    }

# Asked when it runs: {names}. Once added, it is yours to edit.
t2b67b8d3 = 執行時詢問：{ $names }。新增後就是你的了，可以隨意編輯。

# None yet: add one in Library › Envs.
te4d214e4 = 還沒有：請在「資料庫 › 環境」中新增。

# Picked
t71962a99 = 已選取

# shellwing may not use that folder.
t39f14b58 = shellwing 無權使用該資料夾。

# This phone syncs there now. The recovery key opens the vault on your other devices: write it down.
t237ca793 = 此手機現在會同步到那裡。復原金鑰可在你的其他裝置上開啟保險庫：請把它記下來。

# Place
t9ad2489c = 位置

# Last synced
t2d4f851d = 上次同步

# not yet
t6d9d33dc = 尚未同步

# End-to-end encrypted: the place holds only what the vault's key opens. It syncs every minute while shellwing is open, and when something changes.
tac696b8b = 端對端加密：該位置只存放保險庫金鑰才能開啟的內容。shellwing 開啟時每分鐘同步一次，有變更時也會同步。

# {device} asks to join
tf44b389c = { $device } 請求加入

# Approve only if it shows {code}. It gets everything the vault holds: passwords, keys, snippets and hosts.
t329319cf = 只有在它顯示 { $code } 時才核准。它將取得保險庫中的所有內容：密碼、金鑰、程式碼片段和主機。

# Devices asking
t49658daf = 請求加入的裝置

# Stop syncing on this phone?
t7ca0b094 = 要在此手機上停止同步嗎？

# The vault stays here, and the copy at the place stays for your other devices.
t7b47ff6d = 保險庫仍保留在這裡，該位置的副本也會保留，供你的其他裝置使用。

# Waiting for a device that syncs there…
tb119de8b = 正在等待在那裡同步的裝置…

# Open shellwing on it: it asks whether to let this phone in.
t5b4d0d2f = 在那台裝置上開啟 shellwing：它會詢問是否允許此手機加入。

# {device} answered
t89d183da = { $device } 已回應

# Approve on {device} if it shows the same code.
tbc9bc44d = 如果 { $device } 顯示相同的代碼，請在那台裝置上核准。

# Joined: this phone syncs there now.
tfb82a94e = 已加入：此手機現在會同步到那裡。

# Where
t91dad0f8 = 存放位置

# Password or app password
t9cc53273 = 密碼或應用程式密碼

# Endpoint: https://s3.eu-west-1.amazonaws.com
t9deef30d = 端點：https://s3.eu-west-1.amazonaws.com

# Region (empty: auto)
t6689bdf6 = 區域（留空：自動）

# Folder in the bucket (optional)
t7c04f452 = 儲存貯體中的資料夾（選填）

# Choose another folder…
tcba15eff = 選擇其他資料夾…

# Sync the vault
tff5adbd9 = 同步保險庫

# Another device's vault is there. Join it to get its hosts, keys, passwords and snippets on this phone.
tfd5abd9b = 那裡有另一台裝置的保險庫。加入後，即可在此手機上取得其主機、金鑰、密碼和程式碼片段。

# Pair with a device that syncs there
tb3c83579 = 與在那裡同步的裝置配對

# Join
t30025399 = 加入

# XXXX-XXXX-…, 13 groups of 4
t1d59283c = XXXX-XXXX-…，13 組，每組 4 個字元

# Join with the recovery key
t20a260d4 = 用復原金鑰加入

# The passphrase set on the other device
t71d27652 = 在另一台裝置上設定的密碼片語

# Join with the passphrase
t97bef16c = 用密碼片語加入

# To start over instead
tbeb79b84 = 若要改為重新開始

# shellwing did not start.
td364ab30 = shellwing 未能啟動。

# shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. On Windows, Linux and Android, use Google Drive.
t0b506582 = 你的 iCloud 中專屬 shellwing 的儲存空間：以相同 Apple 帳號登入的 Mac、iPhone 和 iPad 會在此同步。shellwing 看不到你 iCloud 中的其他內容，存放在這裡的內容都經過加密。在 Windows、Linux 和 Android 上，請使用 Google Drive。

# A hidden folder of shellwing's own in your Google account's Drive: every device signs in with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t6ffb5a15 = 位於你 Google 帳戶雲端硬碟中、shellwing 專用的隱藏資料夾:每部裝置都以同一個帳戶登入。shellwing 看不到你雲端硬碟中的其他內容,它在那裡保存的內容都經過加密。

# A folder another device syncs in too, such as shellwing's in iCloud Drive.
t679b365b = 其他裝置也在其中同步的資料夾，例如 iCloud Drive 中 shellwing 的資料夾。

# A private repository on GitHub, GitLab, Gitea or your own server, by its https:// address, with a token that may push there (on GitHub, a fine-grained token with Contents: read and write). Each change is a commit. The token is kept in this phone's vault.
t9526bd07 = GitHub、GitLab、Gitea 或你自己伺服器上的私人存放庫，以其 https:// 網址存取，並搭配一個可推送到那裡的權杖（在 GitHub 上，使用 Contents 具讀寫權限的 fine-grained 權杖）。每次變更都是一次提交。權杖儲存在這支手機的保險庫中。

# The password is kept in this phone's vault, never in the place.
t76c422df = 密碼儲存在這支手機的保險庫中，絕不會存放在同步位置。

# Column {n}
tb3578e13 = 第 { $n } 欄

# Row {n}
tf0d5ffc7 = 第 { $n } 列

# Load an environment
tfd1fc961 = 載入環境

# Keep it there
t3cd7dd37 = 保留在那裡

# Take it away now
te025e6eb = 立即移除

# {name}, placed until the session ends
t7fad2b94 = { $name }，已放置到工作階段結束為止

# Unload {name}
t4f418d0b = 卸載 { $name }

# {path} stays when the session ends.
t3ef97d99 = 工作階段結束後 { $path } 仍會保留。

# {path} taken away.
tb65f4b23 = 已移除 { $path }。

# Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this device: allow it only if you trust them.
t5e57676a = 已連線，但未採用組織集合中這些主機所要求的設定。這些設定由可編輯該集合的人設定，並會在這台裝置上生效：僅在你信任他們時才允許。

# Save {offer} in the vault? It is tried first next time.
t3fd5ca20 = 要將 { $offer } 儲存到保險庫嗎？下次會優先嘗試它。

# Files (SFTP)…
tf423ea3c = 檔案（SFTP）…

# Load an environment…
t8b267127 = 載入環境…

# Notes…
te20662aa = 筆記…

# Place a config file…
tdc9941e5 = 放置設定檔…

# Install a key on this host…
te5f3e2ad = 在此主機上安裝金鑰…

# Left
t92773890 = 左

# Up
t42f35940 = 上

# Down
ta4995035 = 下

# Right
t1e9e9f85 = 右

# Show the keyboard
t6884a1b4 = 顯示鍵盤

# Keys in the vault
t9c92000f = 保險庫中的金鑰

# Make an Ed25519 key and install it
t1913ae2f = 產生 Ed25519 金鑰並安裝

# A new key
t93b96abd = 新金鑰

# Kept in the vault, encrypted; only its public line goes to {host}.
teb44b03c = 加密儲存在保險庫中；只有其公鑰那一行會傳送到 { $host }。

# Install a key
td8f1fd20 = 安裝金鑰

# {name} is on {host}: it signs in from now on.
tcc1f38f4 = { $name } 已安裝到 { $host }：今後將用它登入。

# {name} was on {host} already.
t1b42e91e = { $host } 上已有 { $name }。

# Its passphrase opens it, or its recovery key (13 groups of four).
td54cf94c = 可用其密碼片語或復原金鑰（13 組，每組 4 個字元）開啟。

# No keys yet. Make one, then install it on a host from a session's menu: it signs in from then on, without a password.
td823bccd = 還沒有金鑰。請產生一個，然後從工作階段選單中將它安裝到主機上：此後即可用它登入，無需密碼。

# Share
t4f856dd8 = 分享

# Hosts that sign in with it need another way in.
te6d5f68b = 使用它登入的主機將需要其他登入方式。

# Make a key
ta2572fcb = 產生金鑰

# A new Ed25519 key
t97812638 = 新的 Ed25519 金鑰

# Kept in the vault, encrypted, with your other secrets.
t698b5927 = 與你的其他機密資訊一起加密儲存在保險庫中。

# Nothing saved yet. When a password typed in a session works, shellwing offers to keep it.
t8e21fd8c = 還沒有儲存任何內容。在工作階段中輸入的密碼驗證成功時，shellwing 會提議儲存它。

# A key's passphrase
tdf0a144f = 金鑰的密碼片語

# Forget {name}?
t5b101fa2 = 要忘記 { $name } 嗎？

# It is asked for again next time.
t736fd9ad = 下次會再次詢問。

# Write it down and keep it apart from this phone. It opens the vault where nothing else can.
t91c53986 = 請把它記下來，並與這支手機分開保管。在其他方式都無法開啟保險庫時，它仍能開啟。

# Show the vault's recovery key
t45dffa07 = 顯示保險庫的復原金鑰

# Not confirmed: the key stays hidden.
t899a4de3 = 未確認：金鑰保持隱藏。

# shellwing was not allowed its folder in Google Drive: sign in again and leave its box ticked
t795937df = shellwing 未獲准使用它在 Google 雲端硬碟中的資料夾:請重新登入,並保持該項目為勾選狀態

# Google did not give a token: {e}
t3897e44e = Google 未提供權杖:{ $e }

# Google wants you to sign in again: Settings › Sync
tdc03152b = Google 要求你重新登入:設定 › 同步

# {n} session open | {n} sessions open
t113905d0 =
    { $n ->
       *[other] { $n } 個工作階段已開啟
    }

# Close all
td20a2320 = 全部關閉

# Your fingerprint, face or screen lock unlocks it.
t218f9703 = 可使用指紋、臉孔或螢幕鎖定解鎖。

# Keep sessions connected
t0bc12e52 = 保持工作階段連線

# While a session is open, a notification shows it and Android keeps it connected.
t1bfce276 = 有工作階段開啟時，會顯示一則通知，Android 也會保持其連線。

# Battery use
taa2fc90d = 電池用量

# Unrestricted: Android leaves the sessions alone.
tbc0972ef = 不受限制：Android 不會干擾工作階段。

# Optimized: Android may close the sessions in the background. Tap to allow unrestricted use.
tfabc103e = 已最佳化：Android 可能會在背景關閉工作階段。點一下以允許不受限制的使用。

# Choose the place your other devices sync with. Another place starts a vault of its own there, which they do not see.
te5bb2bfe = 請選擇你其他裝置同步的位置。選擇其他位置會在那裡建立另一個獨立的保險庫，其他裝置看不到。

# A folder another app keeps in step with your other devices, such as Syncthing or Nextcloud: shellwing keeps its files in a shellwing folder in it, encrypted.
tc61cfef5 = 由其他 App（例如 Syncthing 或 Nextcloud）與你其他裝置保持同步的資料夾：shellwing 會把檔案加密後放在其中的 shellwing 資料夾。

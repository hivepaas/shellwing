# shellwing in ja. Each message is found by its English, the
# comment above it; scripts/i18n.py keeps this file in step with the code.

# shellwing saves the files you download from your hosts in this folder.
te769830e = ホストからダウンロードしたファイルを、shellwing はこのフォルダに保存します。

# Allow
t546d19d2 = 許可

# unknown client
t2b53b71c = 不明なクライアント

# over stdio
t33a24392 = stdio 経由

# over HTTP
tca59252d = HTTP 経由

# {n} call refused: no token, or one not known | {n} calls refused: no token, or one not known
t5601443e = { $n } 件の呼び出しを拒否: トークンなし、または不明なトークン

# token not known
tea390748 = 不明なトークン

# waiting for you
t49268f5c = 確認待ち

# running
t147eb74c = 実行中

# exit 0
tf83c441d = 終了コード 0

# exit {code}
te0c7c2fc = 終了コード { $code }

# ended by a signal
t450a0cd5 = シグナルで終了

# did not run
tf05d1c4a = 未実行

# stopped
t6ee2f34e = 停止

# may still run on its host
t7962a4e6 = ホストでまだ実行中の可能性

# refused by you
t2fd484b3 = あなたが拒否

# All
t75afe364 = すべて

# Waiting for you
te8233afc = 確認待ち

# Running
t452925ec = 実行中

# Failed
t5579c3d4 = 失敗

# No AI client has run a command yet.
td29d28d8 = AI クライアントが実行したコマンドはまだありません。

# Nothing here.
ta7006e9a = 何もありません。

# Stop all AI
tddf9c9cc = すべての AI を停止

# {size} of {most} MB kept on this computer
te9de4c17 = このコンピュータに { $most } MB 中 { $size } MB を保存

# Show in folder
t63890d31 = フォルダで表示

# Clear…
t725be072 = 消去…

# Clear activity
t80bab37b = アクティビティを消去

# Cancel
t35afca3b = キャンセル

# Clear AI activity?
t1d96272a = AI アクティビティを消去しますか?

# The commands AI ran and what they printed go, from this computer too. Those running or waiting for you stay.
t812504dc = AI が実行したコマンドとその出力は、このコンピュータからも消えます。実行中のものと、あなたを待っているものは残ります。

# {place} · from {from} to {to}
tc55cf2fb = { $place } · { $from } から { $to } まで

# A client called shellwing with no token, or with one shellwing does not know: most often a client removed in Settings › AI whose config still has its old token, or a session started before its client was added again. Copy the client's config into it again and start it again, or take shellwing out of its config. Refused calls are kept here once a minute at most.
ta15d479a = クライアントがトークンなし、または shellwing が知らないトークンで shellwing を呼び出しました。多くの場合、設定 › AI で削除したクライアントの設定に古いトークンが残っているか、クライアントを追加し直す前に始めたセッションです。クライアントの設定をもう一度コピーして入れ、クライアントを再起動するか、その設定から shellwing を外してください。拒否した呼び出しは、ここに最大で 1 分に 1 回記録されます。

# {client} · {host} · started {when} · {job}
tafbed557 = { $client } · { $host } · { $when } に開始 · { $job }

# The snippet {name}
t6e8860fa = スニペット { $name }

# {client} wants to reach {host}, and {shows} shows a host key not in known_hosts. Trust it only if it is that host's key, as its owner gave it to you: it is kept in known_hosts, and what waits for it goes on.
t8595135e = { $client } が { $host } に接続しようとしていますが、{ $shows } が known_hosts にないホスト鍵を提示しています。管理者から伝えられたそのホストの鍵である場合のみ信頼してください。信頼すると known_hosts に保存され、待っている処理が続行されます。

# {client} wants to read your pane on {host}: the text programs printed, and what you typed at the prompt. Allowed, it may read it for {n} minutes; it types nothing.
taeedb0b4 = { $client } が { $host } のペインを読み取ろうとしています (プログラムの出力とプロンプトで入力した内容)。許可すると { $n } 分間読み取れます。何も入力しません。

# {client} wants to run this on {host} with sudo's password. It waits for you every time: type the password, which {client} never sees.
tb61899bb = { $client } が sudo のパスワードを使って { $host } でこれを実行しようとしています。毎回指示を待ちます。パスワードを入力してください。{ $client } からは見えません。

# {client} suggests this snippet for {host}. It waits for you: where risky ones wait, every snippet suggested does. Added, it is typed without Enter, for you to read before it runs.
tccc5ba87 = { $client } が { $host } 向けにこのスニペットを提案しています。指示を待っています。「危険なものは確認」では、提案はすべて確認が必要です。追加後は Enter なしで入力されるため、実行前に確認できます。

# {client} wants to add this to the notes about {host}. It waits for you: where risky ones wait, every addition to a note does.
tf83dfd33 = { $client } が { $host } についてのノートにこれを追記しようとしています。指示を待っています。「危険なものは確認」では、ノートへの追記はすべて確認が必要です。

# {client} wants to run this snippet on {host}, with the environments {envs}. It waits for you every time: their values go in, though {client} never sees them, and what it prints goes back.
tc50e2e47 = { $client } が環境 { $envs } を使って { $host } でこのスニペットを実行しようとしています。毎回指示を待ちます。値は渡されますが { $client } からは見えません。出力は { $client } に返ります。

# {client} wants to run this snippet on {host}. It waits for you every time: it is typed without Enter, to be read first.
t67420739 = { $client } が { $host } でこのスニペットを実行しようとしています。毎回指示を待ちます。Enter なしで入力されるため、先に確認が必要です。

# {client} wants to copy this between this computer and {host}. It waits for you: where risky ones wait, every copy does.
tadb87f1e = { $client } がこのコンピュータと { $host } の間でこれをコピーしようとしています。指示を待っています。「危険なものは確認」では、コピーはすべて確認が必要です。

# {client} wants to write this on {host}. It waits for you: where risky ones wait, every write does.
t2b63bd77 = { $client } が { $host } にこれを書き込もうとしています。指示を待っています。「危険なものは確認」では、書き込みはすべて確認が必要です。

# {client} wants to run this on {host}. It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t4a3d83a5 = { $client } が { $host } でこれを実行しようとしています。指示を待っています。プログラムが変数、別のコマンド、またはパイプから来るため、shellwing には何が実行されるか判断できません。

# {client} wants to run this on {host}. It waits for you: its grant asks for every command.
t2a306810 = { $client } が { $host } でこれを実行しようとしています。指示を待っています。この許可では、すべてのコマンドに確認が必要です。

# {client} wants to run this on {host}. It waits for you: it has {words}, from the risky list.
t85e6d49e = { $client } が { $host } でこれを実行しようとしています。指示を待っています。危険リストにある { $words } が含まれています。

# Trust and go on
tc457169b = 信頼して続行

# Refuse it
tbea0b112 = 拒否

# Add it
t6cac0f01 = 追記

# Remember it for {n} minute | Remember it for {n} minutes
t4f9d0788 =
    { $n ->
       *[other] { $n } 分間記憶する
    }

# Run it
t72430853 = 実行

# Use the saved password
ta3f63985 = 保存したパスワードを使う

# Allow for 15 minutes
t6bdfbaf4 = 15 分間許可

# Run it, and this command again this session
t2efebee7 = 実行し、このセッション中は同じコマンドも実行

# Stop
t4b7f7705 = 停止

# Copy output
t64749f61 = 出力をコピー

# connected over stdio and HTTP
t97b6d512 = stdio と HTTP で接続中

# connected over HTTP
td155a9e6 = HTTP で接続中

# connected over stdio
tbe5f3c4f = stdio で接続中

# Not connected yet: Claude Code reads its MCP servers when a session starts. Start a new session, or run /mcp in an open one and reconnect shellwing.
tafc1b3da = まだ接続されていません。Claude Code はセッション開始時に MCP サーバーを読み込みます。新しいセッションを始めるか、開いているセッションで /mcp を実行して shellwing を再接続してください。

# Not connected yet: a client reads its MCP servers when it starts. Start it again once this config is in.
t46c09cc3 = まだ接続されていません。クライアントは起動時に MCP サーバーを読み込みます。この設定を入れたら、クライアントを再起動してください。

# Not connected yet: {client} reads its MCP servers when it starts. Start it again once this config is in.
t2551707a = まだ接続されていません。{ $client } は起動時に MCP サーバーを読み込みます。この設定を入れたら、再起動してください。

# Add this to {file}:
t314ece69 = { $file } に次を追加してください：

# Add this to {file}, then press refresh in Customize › MCPs:
tca9c40e7 = これを { $file } に追加し、Customize › MCPs で更新を押してください:

# Run this once in a terminal:
t2a18fdaf = ターミナルでこれを一度実行してください：

# In Claude Desktop, Settings › Developer › Edit Config, add this to claude_desktop_config.json:
td57f67eb = Claude Desktop の Settings › Developer › Edit Config で、claude_desktop_config.json に次を追加してください：

# In Cline, MCP Servers › Configure, add this to cline_mcp_settings.json:
t0ff991db = Cline の MCP Servers › Configure で、cline_mcp_settings.json に次を追加してください：

# A client that starts its MCP server itself, over stdio:
td4ff0be4 = MCP サーバーを自分で起動するクライアント（stdio 経由）：

# A client that takes an MCP server's address, over Streamable HTTP:
t5f0eb008 = MCP サーバーのアドレスを指定するクライアント（Streamable HTTP 経由）：

# Port {port} is used by another shellwing (its config: {config}): AI clients cannot reach this one over HTTP.
tb0328ba4 = ポート { $port } は別の shellwing が使用中です（その設定：{ $config }）。AI クライアントは HTTP でこの shellwing にアクセスできません。

# Port {port} is used by another program: AI clients cannot reach shellwing over HTTP.
t82d31e03 = ポート { $port } は別のプログラムが使用中です。AI クライアントは HTTP で shellwing にアクセスできません。

# AI clients cannot reach shellwing over HTTP, on port {port}: {why}
t559ddcef = AI クライアントはポート { $port } の HTTP で shellwing にアクセスできません：{ $why }

# Run freely
t77cb7aab = 自由に実行

# Commands run at once. Each is kept in AI activity, as it runs.
t1bfe0ae2 = コマンドはすぐに実行されます。それぞれ実行中から AI アクティビティに記録されます。

# Ask for risky ones
td43721d0 = 危険なものは確認

# A command with words from the list below waits for you; the rest run.
t846e6005 = 下のリストの語を含むコマンドは指示を待ち、それ以外は実行されます。

# Ask every time
t26ab736e = 毎回確認

# Each command waits until you allow it, or allow it for the session.
tdcef213b = 各コマンドは、許可するか、このセッション中の実行を許可するまで待ちます。

# Find a host
t5f515591 = ホストを検索

# A command with these words waits
t1678b953 = これらの語を含むコマンドは待機します

# Try a command: sudo rm -f -r /srv/old
teae21d5e = コマンドを試す: sudo rm -f -r /srv/old

# Local folders
t285839dd = ローカルフォルダ

# none: it copies no file to or from this computer
tffc89e05 = なし: このコンピュータとの間でファイルをコピーしません

# Add folder…
t85f0d8d4 = フォルダを追加…

# Let the AI client use this folder
tf5add2cf = AI クライアントにこのフォルダの使用を許可

# AI clients
ta302119f = AI クライアント

# Agents that reach your hosts through shellwing, over MCP. They never see a key, a password or a passphrase: shellwing signs in for them.
t6c56bef3 = shellwing を介して MCP でホストにアクセスするエージェントです。エージェントが鍵、パスワード、パスフレーズを目にすることはありません。サインインは shellwing が代わりに行います。

# Add client
td53111fb = クライアントを追加

# Which client?
t278d359e = どのクライアントですか？

# No client yet: Add client lets one in.
t6815a21c = まだクライアントはありません。「クライアントを追加」で接続を許可できます。

# token …{end}
t4a145d1b = トークン …{ $end }

# its config changed: copy it again
t7717ce5b = 設定が変わりました。もう一度コピーしてください

# paused
t0a1997cb = 一時停止中

# last seen {when}
ta3577b28 = 最終接続 · { $when }

# not connected
tb83f675d = 未接続

# Resume
t454d1d8a = 再開

# Pause
t44f9bf2d = 一時停止

# Config
t6a12e0e7 = 設定

# Remove
t21a5901d = 削除

# Pause stops a client for now, and keeps its token and the hosts given it. Remove takes its token back.
t00a3399a = 一時停止すると、トークンと許可したホストはそのままで、クライアントを当面止めます。削除するとトークンが取り消されます。

# (the token shown when it was added)
t9375386f = （追加したときに表示されたトークン）

# Connection
t09ea4ff9 = 接続

# Started by the client (stdio)
t382762d3 = クライアントが起動（stdio）

# Over HTTP, shellwing has to be open when the client starts: if it is not, the client has no shellwing tools until it reconnects. Started by the client (stdio), it always has them, and is told to open shellwing.
t18e68d3c = HTTP の場合、クライアントの起動時に shellwing が開いている必要があります。開いていないと、再接続するまでクライアントは shellwing のツールを使えません。クライアントが起動（stdio）なら常に使え、shellwing を開くよう案内されます。

# The HTTP endpoint is off: no client reaches it until it is on.
t4fd418c8 = HTTP エンドポイントはオフです。オンにするまで、どのクライアントもアクセスできません。

# Turn it on
t931c2d84 = オンにする

# Copy
t658f3664 = コピー

# The token shows this once: shellwing keeps only its hash. Remove takes it back.
t6ebf1609 = トークンが表示されるのはこの一度だけです。shellwing はそのハッシュのみを保存します。「削除」で取り消せます。

# The token is not kept, only its hash: to see one again, remove the client and add it again.
tf69e6847 = トークンは保存されず、ハッシュのみが残ります。もう一度表示するには、クライアントを削除して追加し直してください。

# Listening at {url}
td11f0ae6 = { $url } で待ち受け中

# Off: AI clients reach shellwing over stdio only.
ta723113b = オフ：AI クライアントは stdio でのみ shellwing にアクセスします。

# Starting…
t73727cef = 起動中…

# HTTP endpoint
t47bbeda2 = HTTP エンドポイント

# For a client that takes a URL, or that runs where shellwing cannot be started (WSL, a container): MCP over HTTP, at this computer's 127.0.0.1. Each client still needs its token.
tedf80962 = URL を指定するクライアントや、shellwing を起動できない場所（WSL、コンテナ）で動くクライアント向けです。このコンピュータの 127.0.0.1 で、HTTP 経由の MCP を使えます。各クライアントには引き続きトークンが必要です。

# Off
t0dc6b4aa = オフ

# On
t60e47df0 = オン

# Try again
t213e90fa = もう一度試す

# Use another port
t2f3ad9d6 = 別のポートを使う

# Port
te2c53cc6 = ポート

# Use it
t1e77da81 = 使う

# A port from 1024 to 65535.
tfd235465 = 1024 から 65535 までのポートです。

# On a computer shared with others, use stdio: any program here can reach a port, while only you can open stdio's socket.
t0658f1b7 = 他の人と共有しているコンピュータでは stdio を使ってください。ここではどのプログラムもポートにアクセスできますが、stdio のソケットを開けるのはあなただけです。

# Port {port} is in use: it was not kept.
ta354086e = ポート { $port } は使用中のため、保存されませんでした。

# {given} of {most} hosts on Free
t6f4267ba = Free：{ $most } 台中 { $given } 台のホストを許可済み

# Hosts given
t1ef9da69 = 許可したホスト

# A client reaches only these. Its commands run in the background, on a connection of their own, and each is kept in AI activity.
t396f69c1 = クライアントがアクセスできるのはこれらのホストだけです。コマンドはバックグラウンドで専用の接続を使って実行され、それぞれ AI アクティビティに記録されます。

# AI activity
t07e2f764 = AI アクティビティ

# Take every one back
tb3911aec = すべて取り消す

# Give hosts…
t30b956e9 = ホストを許可…

# No host is given to an AI client.
t654696aa = AI クライアントに許可したホストはありません。

# {n} host | {n} hosts
t2489674e = ホスト { $n } 件

# {n} paused | {n} paused
t7fb84985 =
    { $n ->
       *[other] { $n } 件一時停止中
    }

# Client paused
te9192f58 = クライアント一時停止中

# Take all back
t4a2d0a34 = すべて取り消す

# in the background
t04874b67 = バックグラウンド

# through a tab
t6bca7a6e = タブ経由

# reads files
te3f10929 = ファイルの読み取り

# writes files
t0a7257de = ファイルの書き込み

# reads notes
tf5190423 = ノートの読み取り

# adds to notes
tc82ac79b = ノートへの追記

# uses snippets
ta3eb0945 = スニペットの使用

# while shellwing stays open
t938960ff = shellwing を開いている間

# until taken back
tba10b16b = 取り消すまで

# ended
t1a30bf3b = 終了

# for {n} min more
t955674cd = 残り { $n } 分

# Paused
tde281feb = 一時停止中

# Take back
t0650c681 = 取り消す

# Clear group
tc2447199 = グループの選択を解除

# Select all
t6af21072 = すべて選択

# given already
t0912be5e = 許可済み

# No host chosen yet.
t99637c8e = ホストがまだ選択されていません。

# {n} host chosen | {n} hosts chosen
tf9b0b9a0 =
    { $n ->
       *[other] { $n } 件のホストを選択中
    }

# Clear
t04a57fc2 = クリア

# Keep the time left: {n} min
t3825b051 = 残り時間をそのまま: { $n } 分

# Until I take it back
taacfb8db = 自分で取り消すまで

# While shellwing stays open
tdb1d179f = shellwing を開いている間

# 1 hour
t0c43fb4a = 1 時間

# 8 hours
t63affd14 = 8 時間

# Save
t4d2d5d68 = 保存

# Give access
te96c4c6e = アクセスを許可

# Give access to {n} host | Give access to {n} hosts
t58ec7fe6 =
    { $n ->
       *[other] { $n } 件のホストへのアクセスを許可
    }

# Hosts
tcf9aefb4 = ホスト

# To
t41f59644 = 許可先

# For
t0f7e1b30 = 期間

# How
t644e442d = 実行方法

# In the background
t206da987 = バックグラウンド

# On a connection of its own, with no tab. Each command and its output are in AI activity.
t4353fb5e = タブを使わず、専用の接続で実行します。各コマンドとその出力は AI アクティビティに記録されます。

# Through a tab
tfe61838e = タブ経由

# Typed into a tab to the host, in its shell, where you see it; a tab opens if none is. A password the host asks for there is yours to type.
ta797f7de = ホストへのタブのシェルに入力され、その様子を見られます。タブがなければ開きます。そこでホストが求めるパスワードは、ご自身で入力してください。

# It may
t5c846351 = 許可する操作

# Run commands
t65b79874 = コマンドの実行

# and see what they print
tef4e221a = 出力も確認できます

# Read files
te1736866 = ファイルの読み取り

# list folders and read files, over SFTP
tf3b3e2e7 = SFTP でフォルダの一覧とファイルを読み取ります

# Write files
tc9796e43 = ファイルの書き込み

# over SFTP; where risky ones wait, every write waits for you
t2d9c8c34 = SFTP 経由。「危険なものは確認」では、書き込みはすべて指示を待ちます

# Read notes
t199095f4 = ノートの読み取り

# the notes about the host, but never a sensitive one
t422cccaf = ホストについてのノート。機密のノートは含みません

# Add to notes
tb80fd9c4 = ノートへの追記

# a new note about the host, or more at the end of one; never changes what is there
tb972781e = ホストについての新しいノート、またはノートの末尾への追記。既存の内容は変更しません

# Use snippets
t7dbb24e6 = スニペットの使用

# list the snippets offered for the host, and run one where it may run commands
t7b7c08af = ホスト向けのスニペットの一覧と、コマンドを実行できる場合はその実行

# Commands
t971550f3 = コマンド

# Given to {client} already: {hosts}. Giving them again replaces what they had; to change one alone, click it under Hosts given.
tbe5d1d91 = { $client } に許可済み: { $hosts }。もう一度許可すると、以前の設定が置き換わります。1 台だけ変更するには、「許可したホスト」でそのホストをクリックしてください。

# It never sees a key, a password or a passphrase: a host that would ask for one is refused, and one whose key is not known yet waits for you to trust it. A host's output can carry words meant to steer an agent: give hosts to one you trust with them.
t37801a34 = クライアントが鍵、パスワード、パスフレーズを目にすることはありません。いずれかを求めるホストは拒否され、鍵がまだ不明なホストはあなたが信頼するまで待ちます。ホストの出力には、エージェントを操ろうとする言葉が含まれることがあります。ホストを許可するのは、それを任せられると信頼できるエージェントだけにしてください。

# {given} of {most} hosts on Free: take one back, or get Plus to give AI as many as you like.
td4cda0c4 = Free では { $most } 台中 { $given } 台のホストを許可済みです。1 台を取り消すか、Plus を購入すると AI に何台でも許可できます。

# Subscribe
t006ab0a3 = 登録する

# Buy Plus
tafc5ca81 = Plus を購入

# When AI runs a command
tc94fc353 = AI がコマンドを実行するとき

# For hosts given from now on; each can be set apart in the table above. Every command is kept in AI activity, whichever this is.
t608375b2 = 今後許可するホストに適用されます。各ホストは上の表で個別に設定できます。どの設定でも、すべてのコマンドが AI アクティビティに記録されます。

# Risky: a command with any of these, a line each, waits for you
te371b0dd = 危険：これらのいずれかを含むコマンドは指示を待ちます（1 行に 1 つ）

# The usual list
tcc58d242 = 標準のリスト

# Lines of the usual list this one does not have: a click puts one in where the cursor is in the list, or at its end.
t99899f7d = 標準のリストにあって、このリストにない行です。クリックすると、リスト内のカーソル位置、またはリストの末尾に追加します。

# Add them
t2ad0d606 = 追加する

# It runs at once where risky ones wait: no line of the list is in it.
t3bec247c = 危険なコマンドを待たせる設定でも、すぐに実行されます。リストのどの行も含まれていません。

# It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t8810b528 = 指示を待ちます。プログラムが変数、別のコマンド、またはパイプから来るため、shellwing には何が実行されるか判断できません。

# It waits for you: it has {words}, from the risky list.
tf2b709df = 指示を待ちます。危険リストにある { $words } が含まれています。

# Kept on this computer, as plain text, in parts of {part} MB: what each command printed, its first 64 KB. When they are more than this, the oldest part goes. AI activity shows the last 1000, and clears them all.
tc60b799b = このコンピュータに平文で、{ $part } MB ずつのファイルに分けて保存されます: 各コマンドの出力の先頭 64 KB。この量を超えると最も古いファイルから消えます。AI アクティビティには直近 1000 件が表示され、すべて消去できます。

# At least {least} MB: {mb} MB is kept until then.
t4a3240e4 = { $least } MB 以上にしてください。それまでは { $mb } MB のままです。

# sudo's password
t056c2757 = sudo のパスワード

# An agent's command that needs sudo's password waits for you to type it, every time; it never sees it. Allowed, it may be kept for that agent on that host this long, at most {most} minutes; 0: never kept.
t1f477160 = sudo のパスワードが必要なエージェントのコマンドは、毎回パスワードの入力を待ちます。エージェントからは見えません。許可すると、そのエージェントとホストについてこの時間だけ記憶できます (最大 { $most } 分、0 は記憶しない)。

# minutes
tadbcc5ee = 分

# unlock its windows
t7c69953e = ウィンドウのロックを解除

# Confirm it is you to unlock shellwing.
t31ace1f1 = shellwing のロックを解除するには、本人であることを確認してください。

# Checking…
t87f62cb7 = 確認中…

# Not confirmed: shellwing stays locked.
t1db04c44 = 確認されませんでした。shellwing はロックされたままです。

# That is not the password.
t06b4bdb7 = パスワードが違います。

# Cannot confirm it is you: {e}
t0a90c137 = 本人であることを確認できません: { $e }

# Windows Hello or your Windows password unlocks it.
tfe68d2e0 = Windows Hello または Windows のパスワードでロックを解除できます。

# Touch ID or your Mac's password unlocks it.
tdd855245 = Touch ID または Mac のパスワードでロックを解除できます。

# Your login password unlocks it.
t8eeb5228 = ログインパスワードでロックを解除できます。

# Unlock
t9c799975 = ロックを解除

# Quit shellwing
t8857c967 = shellwing を終了

# shellwing is locked
t665c7b6c = shellwing はロックされています

# Your login password
t2348e42c = ログインパスワード

# shellwing is locked: unlock it in its main window.
tf4ae07e3 = shellwing はロックされています。メインウィンドウでロックを解除してください。

# {what} is not in the App Store's shellwing.
t26a3e825 = { $what } は App Store 版の shellwing にはありません。

# The local terminal
t3c0a6ff9 = ローカルターミナル

# Daylight
t29cc3b47 = デイライト

# Paper
tfea8bfd9 = ペーパー

# Soft gray
t6d3b9d7c = ソフトグレー

# High contrast
tdc2a9fd1 = ハイコントラスト

# Mist
td071b28c = ミスト

# Sage
t5152348d = セージ

# Lavender
t40f6ad0e = ラベンダー

# Sand
t3e40cd83 = サンド

# Dusk
t44655688 = ダスク

# Neutral
te9330778 = ニュートラル

# Graphite
tcc5f9dad = グラファイト

# Midnight
tfc321421 = ミッドナイト

# Slate
t9637e38e = スレート

# Dim
t35691dd9 = ディム

# Deep sea
t372a2e54 = ディープシー

# Espresso
t77f4d515 = エスプレッソ

# Forest
t953ca480 = フォレスト

# Plum
t1d8d478b = プラム

# An edit of {remote} was not written back to the server; the file is kept as {path}.
t62769e5b = { $remote } の編集内容はサーバーに書き戻されませんでした。ファイルは { $path } に保存されています。

# {n} edited file was not written back to the server; it is kept in Downloads: {files}. | {n} edited files were not written back to the server; they are kept in Downloads: {files}.
td8a345bd = 編集した { $n } 個のファイルはサーバーに書き戻されませんでした。Downloads に保存されています：{ $files }

# no editor command
tbf2a5d3a = エディタのコマンドがありません

# no text editor found
t6256b3da = テキストエディタが見つかりません

# Name
t0fe07306 = 名前

# The connection ended.
tc85117e2 = 接続が終了しました。

# The connection ended while writing back.
t424caf2a = 書き戻し中に接続が終了しました。

# Not connected.
tc9ec8929 = 接続されていません。

# Cannot make a folder to edit in: {err}
t4d82727e = 編集用のフォルダを作成できません：{ $err }

# the text editor
t91cdab0c = テキストエディタ

# Cannot start {who}: {e}
tc39185d1 = { $who } を起動できません：{ $e }

# Not connected: written back once it is.
t8345869d = 接続されていません。接続されると書き戻されます。

# Not written back: {e}
t6b172035 = 書き戻せませんでした：{ $e }

# Cannot move it to Downloads: {e}
t33407575 = Downloads に移動できません：{ $e }

# not written back to the server: discard your changes?
t1adcdad0 = サーバーに書き戻されていません。変更を破棄しますか？

# opening…
t185c4e41 = 開いています…

# in the editor; each save is written back
tcf8122af = エディタで編集中。保存するたびに書き戻されます

# written back at {t}
t4a0a44e2 = { $t } に書き戻しました

# writing back…
ta2088cca = 書き戻し中…

# changed on the server since you opened it
tf8056821 = 開いた後にサーバー上で変更されています

# not on the server; moved to Downloads as {name}
tbc889b90 = サーバー上にありません。{ $name } として Downloads に移動しました

# Open
t538b10e9 = 開く

# Discard
t1e706c21 = 破棄

# Keep in Downloads
t3052af2e = Downloads に保存

# Show
t29742e5c = 表示

# Overwrite
t78ff0e92 = 上書き

# Retry
t8036af59 = 再試行

# Upload
t826f7f7c = アップロード

# Not deleted: {err}
t74196840 = 削除できませんでした：{ $err }

# Edit in text editor
td8d39fb8 = テキストエディタで編集

# Edit in {editor}
te44cd57b = { $editor } で編集

# Open with default app
t5ef80ec5 = 既定のアプリで開く

# Download
t6964bb19 = ダウンロード

# Download As…
t955e4fd1 = 名前を付けてダウンロード…

# New folder…
t4f4860f1 = 新しいフォルダ…

# Upload…
tb19d9b38 = アップロード…

# Refresh
t0815aad4 = 更新

# Copy path
tf165cb2b = パスをコピー

# Rename…
t8628af0d = 名前を変更…

# Delete…
t2fed07aa = 削除…

# link
t0ddb0669 = リンク

# {percent}% · {rate}/s
td8a3a0d4 = { $percent }% · { $rate }/s

# starting…
t1a0ebe8f = 開始中…

# already there
te2f6c72d = 既に存在します

# Merge
t8b725bc7 = 統合

# Replace
te4d54f63 = 置き換え

# Skip
tc197c7e2 = スキップ

# done · {size}
t38ca2d3b = 完了 · { $size }

# Files
te71d1b30 = ファイル

# Home
t52f50eae = ホーム

# New folder
t1926d127 = 新しいフォルダ

# Rename {old}
t2a3708da = { $old } の名前を変更

# Enter to save · Esc to cancel
t9abaa44e = Enter で保存 · Esc でキャンセル

# Delete the folder {name} and everything in it?
t219d4be7 = フォルダ { $name } とその中身をすべて削除しますか？

# Delete {name}?
t4397aaa4 = { $name } を削除しますか？

# Delete
t5797ea6a = 削除

# Opening SFTP…
t6c4d75a4 = SFTP を開いています…

# Loading…
tc4e2f181 = 読み込み中…

# Empty folder.
t56515154 = 空のフォルダです。

# Right-click a file or folder for its actions; drop files here to upload them.
t1377d961 = ファイルやフォルダを右クリックすると操作を選べます。ここにファイルをドロップするとアップロードします。

# Production
t89cb4f3a = Production

# A name is needed.
tad1c356c = 名前が必要です。

# Another group has this name.
tc0f2f206 = この名前は別のグループで使われています。

# There is no config directory to save in.
t24dff34a = 保存先の設定ディレクトリがありません。

# This group cannot be found in hosts.toml.
tbc9872ca = このグループが hosts.toml に見つかりません。

# New group
tb7b3f75a = 新しいグループ

# Group in hosts.toml
tfc009326 = hosts.toml のグループ

# Not saved yet
t8662a2eb = 未保存

# Same as the app
tf3e994b9 = アプリと同じ

# Theme for its hosts
t9d045818 = 所属ホストのテーマ

# None
t304ff7fb = なし

# Certificates from
te7ecc3f7 = 証明書の発行元

# No hosts yet. Choose this group in a host's editor.
t73e08796 = ホストはまだありません。ホストのエディタでこのグループを選んでください。

# Choose the group in a host's editor to put the host in it.
t880fbefc = ホストをこのグループに入れるには、ホストのエディタでグループを選んでください。

# {n} host: {names} | {n} hosts: {names}
t79084a5c = ホスト { $n } 件：{ $names }

# Group
t0574902c = グループ

# Color
te5b43cf8 = 色

# A host's own theme wins over its group's.
tad991bdd = ホスト自体のテーマはグループのテーマより優先されます。

# Its hosts sign in with a certificate from this organization on your shellwing server, good for a few hours. Its admins choose the accounts you may log in as.
t441237fe = このグループのホストには、shellwing サーバー上のこの組織の証明書でサインインします。証明書は数時間有効です。ログインできるアカウントは組織の管理者が決めます。

# Delete {title}?
ta14ea5b3 = { $title } を削除しますか？

# Delete {title}? Its {n} host stay. | Delete {title}? Its {n} hosts stay.
t7eb2e426 = { $title } を削除しますか？所属する { $n } 件のホストは残ります。

# Automatic
t616a6784 = 自動

# Key file
t6ed7c612 = 鍵ファイル

# Password
t2cc30838 = パスワード

# Agent only
t80e1a754 = エージェントのみ

# optional
t49c5d8f9 = 任意

# 10.0.0.5 or host.example.com
t685963cf = 10.0.0.5 または host.example.com

# your login name
t62d0236a = ログイン名

# a host here, an ssh alias, or user@host
tdcf5544b = ここにあるホスト、ssh エイリアス、または user@host

# Staging
tcb81d7c6 = Staging

# Search icons
t024abc2b = アイコンを検索

# Another host has this name.
te27e50cd = この名前は別のホストで使われています。

# No spaces.
t02933ecd = スペースは使えません。

# Another host uses this.
t946bf8e8 = 別のホストがこれを使っています。

# An address is needed.
t140a0aeb = アドレスが必要です。

# 1 to 65535.
t1bbc0d91 = 1〜65535 の範囲です。

# Choose a key.
t6e8ece2a = 鍵を選んでください。

# Seconds, 0 to 3600 (0: none).
tc0567af7 = 秒数、0〜3600（0：なし）。

# A host cannot jump through itself.
t272071b9 = ホストは自分自身を経由できません。

# Jump hosts or a command: one of them, not both.
t1a129586 = 踏み台かコマンドのどちらか一方だけを指定してください。

# new key
t2aaac45a = 新しい鍵

# the vault is not open
t97a4b927 = 保管庫が開いていません

# No key made: {e}
t4e14e42b = 鍵を作成できませんでした：{ $e }

# A full path, such as /root/.ssh/id_ed25519.
ta80b048d = /root/.ssh/id_ed25519 のようなフルパス。

# Its passphrase
t279e8bbb = 鍵のパスフレーズ

# That passphrase does not open it.
t05c6a9c1 = このパスフレーズでは開けません。

# {path} is not an OpenSSH private key.
te16bf944 = { $path } は OpenSSH の秘密鍵ではありません。

# Not copied: {e}
t03370a6b = コピーできませんでした：{ $e }

# Waiting for the password…
tc4be2aeb = パスワードを待っています…

# Add to the vault
t236cfbb2 = 保管庫に追加

# Read as administrator
t44c7c72e = 管理者として読み込む

# Key file, read as administrator
t023daf07 = 管理者として読み込む鍵ファイル

# The system asks for an administrator's password, once. The key then goes into the vault as one of your own: from then on your vault keeps it, not the file's owner, and it syncs to your other devices.
tfd88dc14 = システムが管理者のパスワードを一度だけ求めます。その後、鍵は自分の鍵として保管庫に入ります。以降はファイルの所有者ではなく保管庫が鍵を守り、ほかのデバイスとも同期されます。

# This host cannot be found in hosts.toml.
ta0e18527 = このホストが hosts.toml に見つかりません。

# You may connect to the hosts of {name}, not change them.
t90a5554d = { $name } のホストには接続できますが、変更はできません。

# This host's collection is no longer synced here.
tdd3d6aa3 = このホストのコレクションは、ここでは同期されなくなりました。

# {name} copy
t0d616a81 = { $name } のコピー

# Choose
t73c66160 = 選択

# Chosen here: the host is not asked which system it runs.
tcef39ba0 = ここで選択：ホストに実行中のシステムを問い合わせません。

# Automatic: {system}
td31d5fc9 = 自動：{ $system }

# Seen on the host, which is asked again at most once a day.
tfafb596b = ホストから取得。問い合わせは最大で1日1回です。

# The host would not say which system it runs. It is asked again at most once a day.
t65649443 = ホストは実行中のシステムを返しませんでした。問い合わせは最大で1日1回です。

# Shows the system the host runs, once it has connected.
t1cc0e6ad = 接続後、ホストで動いているシステムを表示します。

# Icon
t68e6cb10 = アイコン

# Change
ta1de2fdd = 変更

# Systems
t39f411dd = システム

# Cloud
tc0821b1e = クラウド

# Themes
tbf419633 = テーマ

# No icon matches.
t23c804ac = 一致するアイコンがありません。

# host name
t8465975e = ホスト名

# Reaches
t9a71395c = 接続先

# Key
tcd1ac90c = 鍵

# Through
t2e38a41a = 経由

# Forwards
t5567756b = フォワード

# It could not be read.
t54886f1b = 読み込めませんでした。

# From ~/.ssh/config
t85f5968b = ~/.ssh/config から

# Host from ~/.ssh/config
t6a7dc843 = ~/.ssh/config のホスト

# shellwing reads this file but never writes to it. Edit it in your editor, or make a copy here to add a group, a theme, forwards or a saved password.
t509e342f = shellwing はこのファイルを読み込みますが、書き込むことはありません。エディタで編集するか、ここにコピーを作成してグループ、テーマ、フォワード、保存済みパスワードを追加してください。

# Open config file
t54ea8995 = 設定ファイルを開く

# Copy to my hosts
t72c32fa6 = マイホストにコピー

# New host
t5c18d08d = 新しいホスト

# Saved in hosts.toml
teae7befe = hosts.toml に保存済み

# Alias for the command line
ted5013c8 = コマンドライン用のエイリアス

# Address
t700560f3 = アドレス

# User
te0a63e12 = ユーザー

# Sign in
t744be623 = 認証

# {name} · in the vault · {kind}
tbf1c044e = { $name } · 保管庫内 · { $kind }

# Choose a key
t32d1fb40 = 鍵を選択

# {name}   in the vault · {kind}
ta6d50f9b = { $name }   保管庫内 · { $kind }

# Another key file…
t6f4497c1 = 別の鍵ファイル…

# Key file as administrator…
t7c2b0195 = 管理者として鍵ファイルを読み込む…

# + Generate a key for this host
ta1a39e38 = + このホスト用の鍵を生成

# + Generate a key for {host}
t2065d130 = + { $host } 用の鍵を生成

# the host
t39dac2c6 = このホスト

# {name} is new: {host} does not have it yet. Saving and installing signs in once another way (a password, say), then adds it.
t7ecf0d6d = { $name } は新しい鍵で、{ $host } にはまだ登録されていません。保存してインストールすると、一度別の方法（パスワードなど）でサインインしてから鍵を追加します。

# Save and install on {host}
t1707b1d3 = 保存して { $host } にインストール

# This key is in your own vault: the others with access to {name} cannot sign in with it. Choose a key file they have, a password, or the organization's certificates.
t123028f6 = このキーはあなた自身の保管庫にあります。{ $name } にアクセスできる他のメンバーはこのキーでサインインできません。メンバーが持っているキーファイル、パスワード、または組織の証明書を選んでください。

# Tries the agent, then your keys in ~/.ssh and the vault, then asks for a password, like ssh.
t786a9bff = ssh と同様に、エージェント、~/.ssh と保管庫の鍵を順に試し、最後にパスワードを尋ねます。

# Kept in the vault: no passphrase to ask for.
t74ee0f69 = 保管庫に保存されているため、パスフレーズは尋ねません。

# Passphrase: asked for when needed, and can be saved in the vault.
tbdfc0bf6 = パスフレーズ：必要なときに尋ねます。保管庫に保存できます。

# Asked for when connecting, and can be saved in the vault.
ta6140863 = 接続時に尋ねます。保管庫に保存できます。

# Uses the keys in your ssh-agent.
t3a4ba988 = ssh-agent の鍵を使います。

# {name} (from the group)
t5d454f47 = { $name }（グループから）

# Same as the group
t046bf19d = グループと同じ

# A certificate from the organization is tried first, before the way above.
t07c38387 = 組織の証明書が上の方法より先に試されます。

# + Add jump
t3f09cb93 = + 踏み台を追加

# Route
td7d630be = 経路

# Jump through, in order
tfc8a9b1f = 経由する踏み台（順番どおり）

# Enter adds what you typed · Esc stops adding
ta13c2c20 = Enter で入力内容を追加 · Esc で追加を終了

# Or through a command
t7ba76a07 = またはコマンドを経由

# Its input and output carry the connection, as ssh's ProxyCommand: %h, %p, %r and %n are the host, port, user and name. It runs on computers, not phones.
t011a46a2 = ssh の ProxyCommand と同じく、コマンドの入出力が接続を運びます。%h、%p、%r、%n はホスト、ポート、ユーザー、名前です。コンピューターで動作し、スマートフォンでは動作しません。

# + Add forward
tcfdf6ef4 = + フォワードを追加

# Port forwarding
tb033f949 = ポートフォワーディング

# Set up every time this host connects.
t0d74aaf9 = このホストに接続するたびに設定されます。

# Sync
t89a71bba = 同期

# Keep on this device only
t20b0191f = このデバイスのみに保存

# Not synced: other devices do not see this host.
t657130a6 = 同期されません。他のデバイスにはこのホストが表示されません。

# Synced with your other devices when sync is on.
tb80f1c8f = 同期がオンのとき、他のデバイスと同期されます。

# {n} (this host only)
tb6562d26 = { $n }（このホストのみ）

# Organize
t6ddb17ec = 整理

# My hosts
tcb6506f0 = マイホスト

# Saved in
tf3fe99c3 = 保存先

# Everybody with access to the collection sees it, end-to-end encrypted.
t4152ce3a = コレクションにアクセスできる全員に表示されます。エンドツーエンドで暗号化されます。

# Only you see it, on your devices.
t6f22a0a3 = あなたのデバイス上で、あなただけに表示されます。

# Saving moves it from {from} to {to}: it is deleted for everybody with access to {from}.
t4c0827d7 = 保存すると { $from } から { $to } に移動します。{ $from } にアクセスできる全員から削除されます。

# Saving moves it from {from} to {to}.
taf4375c8 = 保存すると { $from } から { $to } に移動します。

# In the collection {name}: everybody with access to it sees it.
t98d877a2 = コレクション { $name } 内：アクセスできる全員に表示されます。

# Tags
t76bda0c0 = タグ

# + New group…
t9d11ac85 = + 新しいグループ…

# New group's name
t2e4cb82f = 新しいグループの名前

# Made when you save this host.
taf695c2c = このホストを保存すると作成されます。

# Shown on the tab and the pane border
t090fc8f1 = タブとペインの枠に表示

# Favorite: listed first in the host list
t527b0c5e = お気に入り：ホスト一覧の先頭に表示

# Terminal
t93c562d1 = ターミナル

# Theme
t4eaf7c92 = テーマ

# Run after connecting
t2b3c50ce = 接続後に実行

# Typed into the shell once it is ready, after every connect and reconnect.
t2ac048fc = シェルの準備ができた後、接続と再接続のたびに入力されます。

# App setting
t4e528c40 = アプリの設定

# Ask
t7cfd61b2 = 確認する

# Accept new
ta6e1de9b = 新しい鍵を受け入れる

# Strict
t6d561894 = 厳格

# Always
tad4bbd04 = 常に

# Never
tb2ff2b29 = しない

# none
tada7afdb = なし

# {s} s
te78896af = { $s } 秒

# Advanced
t60f3de7b = 詳細設定

# Unknown host key
t57114866 = 不明なホスト鍵

# The app's setting is {app_key} now. A changed key is always refused.
t6669805b = 現在のアプリの設定は { $app_key } です。変更された鍵は常に拒否されます。

# Session log
t54c8d181 = セッションログ

# Always: each session is logged to a file from its start. Never: not even when the app logs every session. The app logs {logs} now.
t9ccf92c6 = 常に：各セッションを開始時からファイルに記録します。しない：アプリが全セッションを記録する設定でも記録しません。アプリは現在 { $logs } を記録します。

# every session
t4dbfb628 = すべてのセッション

# Keepalive
t3d5b35a9 = キープアライブ

# Seconds between checks; 0: none. Empty: the app's setting ({app_alive}).
t66f5835d = チェックの間隔（秒）。0：なし。空欄：アプリの設定（{ $app_alive }）。

# Forward my agent to this host
t80664148 = このホストにエージェントを転送

# While you are connected, whoever is root on this host can sign in elsewhere with your keys too. Only for hosts you trust.
t741afb89 = 接続中は、このホストで root 権限を持つ人なら誰でも、あなたの鍵を使って他の場所にサインインできます。信頼できるホストにのみ使用してください。

# From this host you could then git push or ssh further with the keys on this computer; they are never copied there.
t01f5f399 = これにより、このホストからこのコンピュータの鍵を使って git push や ssh でさらに先へ接続できます。鍵がコピーされることはありません。

# X11 windows
td33b1f40 = X11 ウィンドウ

# As ~/.ssh/config
tff363503 = ~/.ssh/config に従う

# Untrusted
tb69519d9 = 信頼しない

# Trusted
t102c70dc = 信頼する

# Lets programs on the host open windows here, on an X server. Untrusted ones are kept from your other windows and keyboard; trusted ones are not, so only for hosts you trust.
t07477a92 = ホスト上のプログラムがここの X サーバーにウィンドウを開けるようにします。信頼しないプログラムは他のウィンドウやキーボードから隔離されます。信頼するプログラムは隔離されないため、信頼できるホストにのみ使ってください。

# Some fields need a look.
teaa35f1a = 確認が必要な項目があります。

# Delete {title} for everybody with access to {collection}?
t29fd2554 = { $collection } にアクセスできる全員に対して { $title } を削除しますか？

# Delete {title} from hosts.toml?
t596a83da = { $title } を hosts.toml から削除しますか？

# Duplicate
tfc330336 = 複製

# Save and connect
t83731197 = 保存して接続

# Command palette
td54729b1 = コマンドパレット

# New tab
td3a5555a = 新しいタブ

# Close the pane
tc4b0686e = ペインを閉じる

# Split right
t7c661b21 = 右に分割

# Split down
t8ebf2909 = 下に分割

# Pane to the left
tbf1cdf5c = 左のペイン

# Pane to the right
tddc060a9 = 右のペイン

# Pane above
t842141d6 = 上のペイン

# Pane below
t46005f86 = 下のペイン

# Next tab
tb7610e87 = 次のタブ

# Previous tab
t2908a747 = 前のタブ

# Go to tab 1–9
t412f3292 = タブ 1〜9 に移動

# Every tab, by host
td3226d58 = ホスト別のすべてのタブ

# Host list
t2c78c1d9 = ホスト一覧

# Find in the pane
t9dcfe91c = ペイン内を検索

# Type in every pane
t5938c30b = すべてのペインに入力

# Settings
t4b058728 = 設定

# Next theme
t9f747e2d = 次のテーマ

# Previous theme
t4c4139ed = 前のテーマ

# Quit
tc7b3d356 = 終了

# Paste
tb34a0288 = 貼り付け

# Larger text
t0acf4d25 = 文字を大きく

# Smaller text
t3c9ae792 = 文字を小さく

# Text at its set size
tfd1aa132 = 文字を設定サイズに戻す

# Scroll up a page
t3904cd21 = 1 ページ上へスクロール

# Scroll down a page
t6cd6ecda = 1 ページ下へスクロール

# Back to the bottom
t8f497cc3 = 最下部に戻る

# {key} alone is for typing: hold Cmd, Ctrl or Option with it.
ta81ce4ca = { $key } だけでは文字入力になります。Cmd、Ctrl、Option のいずれかを押しながら押してください。

# {key} alone is for typing: hold Ctrl or Alt with it.
t834f7024 = { $key } だけでは文字入力になります。Ctrl か Alt を押しながら押してください。

# {key} belongs to the system: it never reaches Shellwing.
tcf75feb6 = { $key } はシステムが使用しています。Shellwing には届きません。

# {key} is {what}, which cannot be changed.
t01906ac3 = { $key } は「{ $what }」で、変更できません。

# config.toml, [shortcuts]: no shortcut is named `{name}`.
t331b3467 = config.toml, [shortcuts]：`{ $name }` という名前のショートカットはありません。

# config.toml, [shortcuts] {name}: `{key}`: {error}
tb915b010 = config.toml, [shortcuts] { $name }：`{ $key }`：{ $error }

# config.toml, [shortcuts] {name}: {why}
t71adda1f = config.toml, [shortcuts] { $name }：{ $why }

# config.toml, [shortcuts]: `{key}` is given to both {kept} and {lost}; {kept} keeps it.
te833da37 = config.toml, [shortcuts]：`{ $key }` が { $kept } と { $lost } の両方に割り当てられています。{ $kept } のほうを残します。

# config.toml, [shortcuts] {name}: `{key}` does not fit; only go_to_tab takes `digit` (1 to 9), and it takes nothing else.
ta357f31b = config.toml, [shortcuts] { $name }：`{ $key }` は使えません。`digit`（1〜9）を使えるのは go_to_tab だけで、go_to_tab にはそれ以外を使えません。

# Import
t573e0af4 = インポート

# No hosts in it.
tbb05fee9 = ホストが含まれていません。

# Looking for other SSH apps…
tb71f4415 = ほかの SSH アプリを探しています…

# No other SSH app with hosts was found here.
tecba4271 = ホストを持つほかの SSH アプリは見つかりませんでした。

# Import hosts
t956d1e67 = ホストをインポート

# Found on this computer
td811df9d = このコンピュータで見つかったもの

# Or a file another app exported
t9e7f0266 = またはほかのアプリが書き出したファイル

# Choose a file or folder…
t379a2c2c = ファイルまたはフォルダを選択…

# PuTTY or KiTTY .reg, MobaXterm .mxtsessions, SecureCRT's XML or Sessions folder, Xshell .xts or Sessions folder, Tabby's config.yaml, an ssh config, or CSV with a header.
tf846074b = PuTTY / KiTTY の .reg、MobaXterm の .mxtsessions、SecureCRT の XML または Sessions フォルダ、Xshell の .xts または Sessions フォルダ、Tabby の config.yaml、ssh config、見出し行のある CSV。

# Passwords are not imported: a host asks for its own the first time, and offers to keep it in the vault.
t1b7a0685 = パスワードはインポートされません。各ホストは初回にパスワードを尋ね、保管庫への保存を提案します。

# Import from {app}
tb591e273 = { $app } からインポート

# {n} host checked, of {total}. | {n} hosts checked, of {total}.
t18f6360c = { $total } 件中 { $n } 件のホストを選択中。

# {was} here is another host: named apart.
t3dd0ab4e = ここには { $was } という別のホストがあるため、別の名前にしました。

# Already here as {name}.
t536acaec = { $name } としてすでにあります。

# Added: other hosts go through it.
te8d2ba16 = 追加: ほかのホストがこれを経由します。

# No group
t2721e1c1 = グループなし

# {n} left out | {n} left out
t1e072c4b = { $n } 件を除外

# This is not a file hosts can be imported from.
tad56c9e9 = このファイルからはホストをインポートできません。

# {app} keeps this file encrypted, so it cannot be read here.
t63a77bb5 = { $app } がこのファイルを暗号化しているため、ここでは読み取れません。

# Cannot read it: {e}
t4fd94e68 = 読み取れません: { $e }

# Its key is PuTTY's .ppk: convert it with puttygen (OpenSSH format) to sign in with it.
t484769a7 = 鍵は PuTTY の .ppk です。サインインに使うには puttygen で OpenSSH 形式に変換してください。

# Its key {name} is in {app}'s own store: export it there, then add it under Keys.
t09682d64 = 鍵 { $name } は { $app } 独自の保存場所にあります。そこで書き出してから「鍵」に追加してください。

# Its jump host {name} is not among the hosts: left out.
t00d9e5b4 = 経由ホスト { $name } はホストの中にありません。除外しました。

# {name}: not SSH ({protocol})
te0c47344 = { $name }: SSH ではありません（{ $protocol }）

# {name}: no address
t9f701d25 = { $name }: アドレスがありません

# Reading…
t6aad8485 = 読み取り中…

# Back
tc2954bc2 = 戻る

# Import {n} host | Import {n} hosts
t040b2da6 = { $n } 件のホストをインポート

# Hide the password
te44ecfcb = パスワードを隠す

# Show the password
t6d746fd8 = パスワードを表示

# Not read: the password was not given.
tf6b727a9 = 読み込めませんでした：パスワードが入力されませんでした。

# Not read: the system did not allow it.
t0def7028 = 読み込めませんでした：システムが許可しませんでした。

# This system cannot ask for an administrator's password.
t8f851e9c = このシステムは管理者のパスワードを求めることができません。

# Not read: {why}
t9133669c = 読み込めませんでした：{ $why }

# Ed25519 (recommended)
t7294b934 = Ed25519（推奨）

# A name, to tell your keys apart
t6c2bbece = 鍵を区別するための名前

# Copied the public key.
t66ef7116 = 公開鍵をコピーしました。

# Not renamed: {e}
t836adf69 = 名前を変更できませんでした：{ $e }

# Servers that have its public key will not let it in from here any more, from any of your devices.
tf9cc53bc = 公開鍵を登録しているサーバーにも、今後はどのデバイスからもこの鍵で接続できなくなります。

# {hosts} sign in with it: they will try the other ways (the agent, ~/.ssh, a password) instead. Servers that have its public key keep it until you remove it there.
t20cb489a = { $hosts } はこの鍵でサインインしています。今後は他の方法（エージェント、~/.ssh、パスワード）を試します。サーバーに登録された公開鍵は、そちらで削除するまで残ります。

# Deleted {name}.
t0c7abd07 = { $name } を削除しました。

# Not deleted: {e}
t12e9b880 = 削除できませんでした：{ $e }

# The two passphrases differ.
teb0402b1 = 2 つのパスフレーズが一致しません。

# the key is not in the vault
t7ab0b044 = 鍵が保管庫にありません

# the key does not read
t25447ed3 = 鍵を読み込めません

# Written to {path} and its .pub.
td30d7d74 = { $path } とその .pub に書き出しました。

# Not written: {e}
t3ccd278a = 書き出せませんでした：{ $e }

# Cannot read {path}: {e}
t7b24cd24 = { $path } を読み込めません：{ $e }

# Saved the passphrase of {file_name}: it is not asked for again.
t181d393f = { $file_name } のパスフレーズを保存しました。今後は尋ねられません。

# Not saved: {e}
ta9354472 = 保存できませんでした：{ $e }

# {name} is in the vault now, and syncs to your other devices.
td3d8b162 = { $name } を保管庫に追加しました。他のデバイスにも同期されます。

# {name} is in the ssh-agent now, until it stops.
tf6d081d4 = { $name } を ssh-agent に追加しました。エージェントが停止するまで有効です。

# Not added: {e}
t6ff07db9 = 追加できませんでした：{ $e }

# {name} is out of the ssh-agent.
t5ed55b5e = { $name } を ssh-agent から削除しました。

# Not removed: {e}
t7b4feb23 = 削除できませんでした：{ $e }

# The key is not in the vault.
t16ca2ffe = 鍵が保管庫にありません。

# Forgot the passphrase of {path}: it is asked for again.
t4b242af5 = { $path } のパスフレーズを消去しました。次回から再び尋ねられます。

# Not forgotten: {e}
t0e3fb3a1 = 消去できませんでした：{ $e }

# not used by a host yet
t7a67a5ad = まだどのホストでも使われていません

# used by {one}
tefe52e8f = { $one } で使用中

# used by {a}, {b}
t72e17f0a = { $a }、{ $b } で使用中

# used by {n} host | used by {n} hosts
tb629858a = { $n } 件のホストで使用中

# Copy public key
tccf653ee = 公開鍵をコピー

# Install on…
t0dfc84df = インストール先…

# no passphrase
ta9025922 = パスフレーズなし

# passphrase saved in the vault
t2c083e8e = パスフレーズを保管庫に保存済み

# passphrase
t643fc8a5 = パスフレーズ

# also in the vault
t867e5d66 = 保管庫にもあり

# the same key as {path}
t0e1c7d80 = { $path } と同じ鍵

# the same key as {name} in the vault
tdfa4ba60 = 保管庫の { $name } と同じ鍵

# only in the agent
t3c2bc198 = エージェント内のみ

# the agent's key
t7e7cc13c = エージェントの鍵

# (no comment)
t786863d8 = （コメントなし）

# Export to file…
t7b929ace = ファイルにエクスポート…

# A passphrase, or none
t79f95085 = パスフレーズ（空欄でも可）

# The passphrase again
tc3b3d2cc = パスフレーズ（確認）

# Remove from ssh-agent
td745f8e9 = ssh-agent から削除

# Add to ssh-agent
t44341cdb = ssh-agent に追加

# Copy to vault
t7ac5f049 = 保管庫にコピー

# Save its passphrase…
tf91e6d9a = パスフレーズを保存…

# Forget its saved passphrase
tc70cfa3b = 保存済みのパスフレーズを消去

# Generate a key
t1824e4f6 = 鍵を生成

# Only for you, to tell your keys apart.
te5c40fac = 鍵を区別するための名前です。あなたにだけ表示されます。

# Type
td155d06d = 種類

# Ed25519 is short, fast and taken by OpenSSH 6.5 and later. RSA for very old servers.
t4146388b = Ed25519 は短く高速で、OpenSSH 6.5 以降で使えます。RSA は非常に古いサーバー向けです。

# Comment
t984f9ffe = コメント

# Written at the end of the public key: what a server's authorized_keys shows.
t2a1f71fd = 公開鍵の末尾に書き込まれます。サーバーの authorized_keys に表示される内容です。

# Kept in the vault, encrypted, and synced to your other devices, so it needs no passphrase. To use it with ssh or git too, export it to a file, with a passphrase if you like.
t504dc243 = 保管庫に暗号化して保存され、他のデバイスと同期されるため、パスフレーズは不要です。ssh や git でも使うには、ファイルにエクスポートしてください（パスフレーズは任意）。

# Generating…
t12235a6b = 生成中…

# Generate
tc75562b2 = 生成

# {name} is ready
t17060a6b = { $name } の準備ができました

# A server lets this key in once its public key is in the server's ~/.ssh/authorized_keys. Install it on a host from here, or copy it into a web console (GitHub, GitLab, a cloud provider).
tb989d6aa = 公開鍵がサーバーの ~/.ssh/authorized_keys に登録されると、サーバーはこの鍵での接続を許可します。ここからホストにインストールするか、Web コンソール（GitHub、GitLab、クラウドプロバイダなど）にコピーしてください。

# Public key
t9981f45f = 公開鍵

# Done
t8dd31791 = 完了

# Install on a host…
ta8313af0 = ホストにインストール…

# Import a key file as administrator
t74d1b96b = 管理者として鍵ファイルをインポート

# Rename the key
t2c552c07 = 鍵の名前を変更

# Rename
tc80631f3 = 名前を変更

# Export {name}
t78124df8 = { $name } をエクスポート

# Written as an OpenSSH key file, for ssh, git and other tools, with its .pub beside it. A passphrase locks the file; the key in the vault stays as it is.
teb4d5edb = ssh、git などのツールで使える OpenSSH 鍵ファイルとして、.pub と一緒に書き出します。パスフレーズを設定するとファイルがロックされます。保管庫内の鍵はそのままです。

# Passphrase
t191a2dc5 = パスフレーズ

# Again
t58fb56ef = 確認

# Choose where…
t65990425 = 保存先を選択…

# Unlock {path}
ta8940d72 = { $path } のロックを解除

# This key file has a passphrase. Type it to copy the key into the vault, where it needs none; the file stays as it is.
tc1aba63d = この鍵ファイルにはパスフレーズが設定されています。入力すると鍵を保管庫にコピーし、以降はパスフレーズが不要になります。ファイルはそのままです。

# This key file has a passphrase. Type it to hand the key to the ssh-agent; the file stays as it is.
td51093f3 = この鍵ファイルにはパスフレーズが設定されています。入力すると鍵を ssh-agent に渡します。ファイルはそのままです。

# Save the passphrase of {path}
ta6e38b23 = { $path } のパスフレーズを保存

# Kept in the vault, encrypted, and synced: shellwing then signs in with this key without asking, here and on your other devices.
tf45d84f1 = 保管庫に暗号化して保存され、同期されます。以降 shellwing は、このデバイスでも他のデバイスでも、確認なしでこの鍵でサインインします。

# Asking the agent…
tabb2eee4 = エージェントに問い合わせ中…

# No agent, or it holds no keys.
tcad7e01e = エージェントがないか、鍵を保持していません。

# Keys
t602b32ed = 鍵

# Import key file…
t68acce01 = 鍵ファイルをインポート…

# As administrator…
t51b1ff28 = 管理者として…

# Generate key…
t0d000853 = 鍵を生成…

# Keys for signing in to servers. Keys you generate or import here are kept in the vault, encrypted, and sync to your other devices.
t9da1da72 = サーバーへのサインインに使う鍵です。ここで生成またはインポートした鍵は、保管庫に暗号化して保存され、他のデバイスと同期されます。

# The vault cannot be read: {p}
t650c9448 = 保管庫を読み込めません：{ $p }

# In the vault
ta13ebcfd = 保管庫内

# synced · used only by shellwing
t0714e99d = 同期 · shellwing でのみ使用

# None yet: generate one, or copy one of your key files here.
t95a0c0ba = まだありません。鍵を生成するか、鍵ファイルをここにコピーしてください。

# In ~/.ssh
t6420c141 = ~/.ssh 内

# key files on this computer, shared with ssh and git
t77dbc96f = このコンピュータの鍵ファイル（ssh や git と共有）

# No key files.
t4c7991a8 = 鍵ファイルがありません。

# In ssh-agent
t98288f7c = ssh-agent 内

# offered first when connecting
tc83ab408 = 接続時に最初に提示されます

# Hosts set to Automatic try the agent, then ~/.ssh, then the vault, then ask for a password.
t0d28103e = 「自動」に設定されたホストは、エージェント、~/.ssh、保管庫の順に試し、最後にパスワードを尋ねます。

# Find a host, or type one to find hashed lines
te7877ac6 = ホストを検索（ハッシュ化された行はホスト名を入力して検索）

# Cannot read known_hosts: {e}
t57b65f0a = known_hosts を読み込めません：{ $e }

# Removed line {line}: the next connection to it asks about its key. The file as it was is known_hosts.old.
tcea0bcc6 = { $line } 行目を削除しました。次回の接続時に鍵の確認を求められます。元のファイルは known_hosts.old です。

# No hosts yet: each one you trust is added here.
t72b46d71 = まだホストはありません。信頼したホストがここに追加されます。

# None matches.
tc9b5b29c = 一致するものがありません。

# a hashed name
t87a3980c = ハッシュ化された名前

# {typed} (hashed)
t63339ce3 = { $typed }（ハッシュ化）

# {names} and {hashed} hashed
ta6fa2480 = { $names } とハッシュ化済み { $hashed } 件

# revoked
tb4e706f5 = 失効

# certificate authority
t5299ff65 = 認証局

# {fingerprint} · line {line}
t25339948 = { $fingerprint } · { $line } 行目

# Known hosts
tc951355f = 既知のホスト

# Open known_hosts
t61ed7186 = known_hosts を開く

# The servers you trust, and their keys, from {path}: the same file ssh reads. A server showing another key is refused, and its pane says what changed. Removing one makes the next connection ask about it again.
tfb280692 = 信頼しているサーバーとその鍵です（{ $path } から読み込み。ssh が読むファイルと同じです）。別の鍵を提示したサーバーは拒否され、そのペインに変更内容が表示されます。削除すると、次回の接続時に再び確認を求められます。

# {n} key | {n} keys
tc219ff12 = 鍵 { $n } 個

# Snippet library
t1212f75d = スニペットライブラリ

# Its tool (PostgreSQL)
tff6e50ee = ツール（PostgreSQL）

# Its task (Backup)
t301e1817 = タスク（バックアップ）

# Both (PostgreSQL · Backup)
t116d70a6 = 両方（PostgreSQL · バックアップ）

# Find a command: a tool, a task, a word…
tc13a8368 = コマンドを検索：ツール、タスク、キーワード…

# The vault is locked: unlock it in the main window.
te327c98e = 保管庫はロックされています。メインウィンドウでロックを解除してください。

# {n} snippet added: run it from the palette. | {n} snippets added: run them from the palette.
t10cc86d5 =
    { $n ->
       *[other] { $n } 件のスニペットを追加しました：パレットから実行できます。
    }

# Every task
t27417099 = すべてのタスク

# Not added yet
t18e34a9e = 未追加

# Every tool
t72ff8f76 = すべてのツール

# Added
tb35c3185 = 追加済み

# Nothing here: try other words, or every task.
ta46c06a7 = 見つかりません：別の言葉を試すか、すべてのタスクから探してください。

# Pick the {n} not added yet | Pick all {n} not added yet
tb7c21d1f =
    { $n ->
       *[other] 未追加の { $n } 件をすべて選択
    }

# Pick the {n} shown | Pick all {n} shown
tbaef77d7 =
    { $n ->
       *[other] 表示中の { $n } 件をすべて選択
    }

# Makes changes
te471188d = 変更を伴う

# Added ✓
t27d1ed36 = 追加済み ✓

# Added ×{n}
t9e411fdf = 追加済み ×{ $n }

# Click a command to see it, and adjust it before adding. Tick those to add.
t72e679a1 = コマンドをクリックすると内容を確認でき、追加前に調整できます。追加するものにチェックを入れてください。

# Docs ↗
tffd1857b = ドキュメント ↗

# Options
t353e0d45 = オプション

# Run with sudo
tf1d67ebb = sudo で実行

# it needs root
t992a8383 = root 権限が必要

# Runs
t9a5f395b = 実行場所

# On the host
t1842b6cb = ホスト上

# In a Docker container: asks which
te04a8531 = Docker コンテナ内：どのコンテナか尋ねる

# The files it reads or writes are the container's.
t33082a7c = 読み書きするファイルはコンテナ内のものです。

# None: it asks, or goes without
tfc99399b = なし：ツールが尋ねるか、なしで進める

# It reads {var}: give it an environment that has it.
t1a1c7252 = { $var } を読み取ります：{ $var } を含む環境を指定してください。

# has {var}
t4d81af7a = { $var } あり

# None yet: add one in Settings › Environments.
t769ef9f6 = まだありません: 設定 › 環境 で追加してください。

# Asked when it runs: {names}. Once added, it is yours: edit it in its window.
tfc64bf52 = 実行時に入力：{ $names }。追加すると自分のスニペットになり、そのウィンドウで編集できます。

# It makes changes: added, it is typed and waits for you to press Enter.
t4d1e2e14 = 変更を伴います：追加後は入力されるだけで、Enter を押すまで待ちます。

# In your snippets once. | In your snippets {n} times.
t028f555a =
    { $n ->
       *[other] スニペットに { $n } 回追加済みです。
    }

# {n} picked | {n} picked
tf375b5ad =
    { $n ->
       *[other] { $n } 件選択中
    }

# Tick the commands to add; each becomes a snippet of your own.
t71ce4a51 = 追加するコマンドにチェックを入れてください。それぞれが自分のスニペットになります。

# Add {n} to my snippets | Add {n} to my snippets
t9489b24d =
    { $n ->
       *[other] { $n } 件をスニペットに追加
    }

# Add to my snippets
tacccc61d = スニペットに追加

# File under
t7be2ad59 = 分類

# No config directory to save to.
ta5f37ee4 = 保存先の設定ディレクトリがありません。

# Theme `{want}` not found; using the default.
t1cda442a = テーマ `{ $want }` が見つかりません。既定のテーマを使います。

# {host} sets its own theme in hosts.toml; change it there.
tec1b7d01 = { $host } は hosts.toml で独自のテーマを設定しています。そちらで変更してください。

# Theme `{id}` not found.
tbae3cb18 = テーマ `{ $id }` が見つかりません。

# Blue and slate
t35054fdd = ブルーとスレート

# Purple and pink
t6bae17ce = パープルとピンク

# Green and teal
tfc91f0a1 = グリーンとティール

# Warm
t04a11b58 = ウォーム

# Gradient
t993c73c5 = グラデーション

# Gradient, light
td685ec1b = グラデーション（ライト）

# Light, cool
tf5e42e16 = ライト（クール）

# Light, warm
tdd571ace = ライト（ウォーム）

# Your themes
tb2e83d5c = マイテーマ

# About shellwing
t884dc61f = shellwing について

# Settings…
t64d0d0b4 = 設定…

# Services
t63b30055 = サービス

# Hide shellwing
t0b646e04 = shellwingを非表示

# Hide Others
tb1ea29d0 = ほかを非表示

# Show All
ta23c130f = すべてを表示

# Edit
tc2c76cb1 = 編集

# Cut
t58e25863 = 切り取り

# Select All
tcd7e3b12 = すべてを選択

# Window
te78631fd = ウインドウ

# Minimize
tf0ffec5d = しまう

# Zoom
t62399752 = 拡大/縮小

# Help
tb89df01a = ヘルプ

# shellwing Website
t2900a847 = shellwingのWebサイト

# Image from {host}
t4b45629c = { $host } の画像

# Loading the image…
t457184d7 = 画像を読み込み中…

# Image not synced yet
tf2f8e6ad = 画像はまだ同期されていません

# The image cannot be shown
teac0ac18 = 画像を表示できません

# The pasted image
t10124f90 = 貼り付けた画像

# {name} is too large to be an image here.
t6bd6209b = { $name } はここで画像として扱うには大きすぎます。

# {name} cannot be read: {e}
teff3eb8d = { $name } を読み込めません：{ $e }

# {name} is not an image that can be read.
t53d0e31f = { $name } は読み込める画像ではありません。

# {name} is too large an image ({width} × {height}).
tad4a609d = { $name } は大きすぎる画像です（{ $width } × { $height }）。

# {host} is on a private network: its image was not downloaded.
tf2d8cf64 = { $host } はプライベートネットワーク上にあるため、画像はダウンロードされませんでした。

# {name} could not be downloaded: {e}
t66ad539b = { $name } をダウンロードできませんでした：{ $e }

# New note
t788c7123 = 新しいノート

# Title
t24d471a9 = タイトル

# No category
t44662d06 = カテゴリなし

# Write here; Markdown shows as you type.
t117b6c23 = ここに書きます。Markdown は入力しながら表示されます。

# Copy Image
tf77eb889 = 画像をコピー

# Save Image As…
t4504c6b5 = 名前を付けて画像を保存…

# It is not in the vault any more.
td11af590 = 保管庫にはもうありません。

# Images show in Markdown notes; this note is plain text.
tb31ba949 = 画像は Markdown のノートで表示されます。このノートはプレーンテキストです。

# Images go in while the note is edited.
t6f2c9191 = 画像はノートの編集中に追加できます。

# shellwing downloads them from {hosts}, which learn your address. They are then kept in the vault, encrypted, and the links in the note are replaced.
t4f35c5e2 = shellwing は { $hosts } から画像をダウンロードします。これらのサーバーにはあなたのアドレスが伝わります。画像は暗号化されて保管庫に保存され、ノート内のリンクは置き換えられます。

# Some come over plain http: they could be altered on the way.
tfe0055bd = 一部は暗号化されていない http で届くため、途中で改ざんされる可能性があります。

# Download the note's image from the web? | Download the note's {n} images from the web?
t81c8cf06 =
    { $n ->
       *[other] ノートの画像 { $n } 枚をウェブからダウンロードしますか？
    }

# Export
te86349d3 = 書き出す

# Export the note?
t3fc8daf1 = ノートを書き出しますか？

# The note and its images are written as files, not encrypted: anyone who can read the folder can read them.
t599b6331 = ノートとその画像は暗号化されずにファイルとして書き出されます。フォルダを読める人は誰でも読めます。

# Exported without an image not synced yet. | Exported without {n} images not synced yet.
t9b7fcb65 =
    { $n ->
       *[other] まだ同期されていない画像 { $n } 枚を除いて書き出しました。
    }

# Not exported: {e}
t9d93dffa = 書き出せませんでした：{ $e }

# Insert
t0f317948 = 挿入

# this note
t4545c373 = このノート

# It goes from the vault, and from your other devices once they sync.
t3c6666da = 保管庫から削除され、同期後は他のデバイスからも削除されます。

# The vault's passphrase
tb66334ea = 保管庫のパスフレーズ

# Wrong passphrase.
t2ebec270 = パスフレーズが違います。

# For a host ▾
tfa622581 = ホストを指定 ▾

# No hosts yet.
t71734b03 = まだホストはありません。

# Saving…
tbd79b37d = 保存中…

# Saved
t8a6979e4 = 保存済み

# Plain text
tb7fc0ade = プレーンテキスト

# Preview
tfdda4cf7 = プレビュー

# Sensitive
tf603feef = 機密

# Show to AI
t2c763301 = AI に表示

# Download Image | Download {n} Images
t2594894c =
    { $n ->
       *[other] 画像 { $n } 枚をダウンロード
    }

# Export…
tc8865b2d = 書き出す…

# Sensitive: its text shows once it is you.
tb81fab1b = 機密: 本人確認後にテキストが表示されます。

# Show the text
t0ff690fe = テキストを表示

# Confirm it is you in the system's prompt…
t3ab56316 = システムのダイアログで本人確認してください…

# No passphrase guards the vault, so anyone at this device can show it.
t41e36c52 = 保管庫はパスフレーズで保護されていないため、このデバイスを使う人なら誰でも表示できます。

# Insert into {pane}
t3d5eaffc = { $pane } に挿入

# No shell to insert into
t825e7370 = 挿入先のシェルがありません

# Insert Image…
t012e861b = 画像を挿入…

# Copy as Markdown
t944799cd = Markdown としてコピー

# Turn into
t10726570 = 変換

# Text
t3e142d5e = テキスト

# Heading 1
ta590c41a = 見出し 1

# Heading 2
ta490c287 = 見出し 2

# Heading 3
ta390c0f4 = 見出し 3

# Bulleted list
t1721be78 = 箇条書き

# Numbered list
t910847bb = 番号付きリスト

# To-do
t082e6fd6 = ToDo

# Quote
t5abe5677 = 引用

# Callout
t10591ec3 = コールアウト

# Code block
t3026e515 = コードブロック

# Insert row above
t2f1931cd = 上に行を挿入

# Insert row below
t870e8f41 = 下に行を挿入

# Duplicate row
te898fcce = 行を複製

# Insert column left
tb49d3fc3 = 左に列を挿入

# Insert column right
t60f12dcc = 右に列を挿入

# Align left
tbdd22217 = 左揃え

# Align center
t76127b0f = 中央揃え

# Align right
t1a76ce88 = 右揃え

# Grid style
t531d1674 = グリッド

# Striped style
t10b52f0d = ストライプ

# Header style
te7eb6c45 = ヘッダー

# Minimal style
t70f1e7d5 = ミニマル

# Delete row
t33de1b52 = 行を削除

# Delete column
tea682d34 = 列を削除

# Delete table
t29ccb392 = 表を削除

# Untitled note
t4ce277c4 = 無題のノート

# Recent
t50e888fe = 最近使用

# Snippets
t648fcbf7 = スニペット

# Environments
t273b1ccb = 環境

# Config files
t16261310 = 設定ファイル

# Notes
t0ff01b6a = ノート

# Actions
te65fb504 = アクション

# Find a host, or type user@host
t18f005c7 = ホストを検索、または user@host を入力

# Find a saved password or passphrase
t8452d3bc = 保存済みのパスワードやパスフレーズを検索

# Find a theme
ta5e61028 = テーマを検索

# Connect
tdb89a899 = 接続

# Connect to {typed}
t51c5c888 = { $typed } に接続

# a new address; a Host block in ~/.ssh/config applies
t69b58e6c = 新しいアドレス。~/.ssh/config の Host ブロックが適用されます

# {n} more in the snippet library… | {n} more in the snippet library…
t51d15edf =
    { $n ->
       *[other] スニペットライブラリにあと { $n } 件…
    }

# Enter again to forget
t850e9777 = もう一度 Enter で消去

# Nothing matches.
tf8e003c3 = 一致するものがありません。

# ↑↓ move   Tab next group   Enter go to   {new_tab} new tab   Esc close   type > for actions only
tb494b680 = ↑↓ 移動   Tab 次のグループ   Enter 移動先へ   { $new_tab } 新しいタブ   Esc 閉じる   > を入力でアクションのみ

# ↑↓ preview   Enter keep   Esc go back
t60259b3c = ↑↓ プレビュー   Enter 決定   Esc 戻る

# ↑↓ move   Enter twice forget   Esc close   secrets are never shown
tbc202ae0 = ↑↓ 移動   Enter 2 回で消去   Esc 閉じる   シークレットは表示されません

# Enter copies   Esc close
t39061ccf = Enter コピー   Esc 閉じる

# Enter answers   Esc cancels
tbfdc091c = Enter 回答   Esc キャンセル

# ↑↓ move   Enter choose   Esc cancel
te39c67c2 = ↑↓ 移動   Enter 選択   Esc キャンセル

# Find hosts
t1f19b271 = ホストを検索

# sudo password
t6f1147fd = sudo のパスワード

# Run on hosts
t20ee87e4 = ホストで実行

# Choose at least one host.
t98a361a0 = ホストを 1 つ以上選んでください。

# Type a command or a script first.
tc08b2b46 = 先にコマンドまたはスクリプトを入力してください。

# The script is larger than {kb} KB.
t3c583c57 = スクリプトが { $kb } KB を超えています。

# none chosen
t23b63bc7 = 未選択

# {picked} of {all}
tb6c0f13d = { $picked } / { $all }

# No hosts yet: add one in the host list.
tb1cb1380 = まだホストはありません。ホスト一覧で追加してください。

# chosen
t88efc3c3 = 手動選択

# from #!
te59619bf = #! から

# default
t933b5bde = 既定

# Command or script
t9263b49e = コマンドまたはスクリプト

# Open file…
teb1476db = ファイルを開く…

# From a snippet…
t5b2e9f81 = スニペットから…

# From the first line
t4eea1d86 = 1 行目から

# No snippets yet.
ta1f34f58 = まだスニペットはありません。

# At most
tc4220f87 = 同時に最大

# at once
t73078e59 = 件

# Give up after
t72dfc173 = 打ち切りまで

# seconds
t66b6cdea = 秒

# One host first, the rest when you say
t2dc320ca = まず 1 つのホストで実行し、残りは指示を待つ

# Cmd+Enter runs
tc5c50a00 = Cmd+Enter で実行

# Ctrl+Enter runs
t1e0dc7f1 = Ctrl+Enter で実行

# Run
t8d57e66a = 実行

# Run on {n} host | Run on {n} hosts
t9f3562b2 =
    { $n ->
       *[other] { $n } 件のホストで実行
    }

# Run it on {first} first, then the other {n}?
tdeeed76d = まず { $first } で実行し、その後残りの { $n } 件で実行しますか？

# Run it on {n} host? | Run it on {n} hosts?
t15434ee6 =
    { $n ->
       *[other] { $n } 件のホストで実行しますか？
    }

# {interpreter}, {n} line | {interpreter}, {n} lines
t8077e5da =
    { $n ->
       *[other] { $interpreter }、{ $n } 行
    }

# signing in to {n} of {all}…
t6d7d8e5a = { $all } 件中 { $n } 件にサインイン中…

# {n} of {all} signed in
t11ab0d58 = { $all } 件中 { $n } 件がサインイン済み

# at most {n} at once
td03e9105 = 同時に最大 { $n } 件

# Signing in: asked now, once
t41418846 = サインイン：今、一度だけ尋ねます

# {target}'s password, again: that one was refused
t39e81801 = { $target } のパスワード（再入力：前回のパスワードは拒否されました）

# {target}'s password
t8989af6d = { $target } のパスワード

# The passphrase of {key}
tb9a076ee = { $key } のパスフレーズ

# A host key never seen before: {algorithm} {fingerprint}
t064ebede = 初めて見るホスト鍵：{ $algorithm } { $fingerprint }

# Leave it out
taaff8ec9 = 除外する

# Trust it
tf80adc72 = 信頼する

# OK
t85e4b82f = OK

# {host} is left out: {why}
ta0fb8060 = { $host } は除外されました：{ $why }

# sudo password, for every host
tf9f4ad8f = sudo のパスワード（全ホスト共通）

# The same on every host
t09beea56 = 全ホストで同じ

# The script uses sudo: the password goes to each host with it, for sudo there to read, never on a command line, in a file or in what is shown. It is forgotten once the run starts.
t893beb5f = スクリプトは sudo を使います。パスワードはスクリプトと一緒に各ホストへ送られ、そこで sudo が読み取ります。コマンドライン、ファイル、表示される内容に含まれることはありません。実行が始まると消去されます。

# Run on {host}
t53629f2b = { $host } で実行

# started {when}
t0addf546 = 開始：{ $when }

# ran at {when}
tc1949fbd = 実行：{ $when }

# Again on the {n} that failed | Again on the {n} that failed
t40c7552d =
    { $n ->
       *[other] 失敗した { $n } 件で再実行
    }

# Run again
t7e879b86 = 再実行

# {n} ok
t230daddb = { $n } 件成功

# {n} failed
t747c50a8 = { $n } 件失敗

# {n} to go
t9b6bf176 = 残り { $n } 件

# {n} stopped
td3275eca = { $n } 件停止

# By output
t58a5f0b1 = 出力別

# By host
ta32dd06e = ホスト別

# The first host is done. The other {n} wait for you.
tdc76953e = 最初のホストが完了しました。残りの { $n } 件は指示を待っています。

# Run on the other {n} | Run on the other {n}
t4cc1f343 =
    { $n ->
       *[other] 残りの { $n } 件で実行
    }

# Still going
t1099eee7 = まだ実行中

# Stopped before they ended
t0c0b45b9 = 終了前に停止

# It printed more than {mb} MB: the rest is not kept.
t3b5e54ea = { $mb } MB を超えて出力されたため、残りは保存されません。

# Open a tab
t85019429 = タブを開く

# Given up on after {s} seconds.
tf245d128 = { $s } 秒で打ち切りました。

# sudo did not take the password
tb2c3fb01 = sudo がパスワードを受け付けませんでした

# sudo asked for a password
t31a388e9 = sudo がパスワードを求めました

# did not connect
t7efff279 = 接続失敗

# given up on
t4eec5298 = 打ち切り

# signing in
t727e0a33 = サインイン中

# asks something
tf96d1b57 = 入力待ち

# signed in
t1a42c214 = サインイン済み

# left out
t73aeedd4 = 除外

# waiting
teeda06a8 = 待機中

# sudo refused
tdd8b1f54 = sudo が拒否

# sudo takes no askpass
teac38fc7 = sudo が askpass を受け付けません

# An old sudo-rs: the password cannot reach it. The host's classic sudo takes it.
tb15d7c10 = 古い sudo-rs です。パスワードを渡せません。ホストの従来の sudo なら受け付けます。

# What each host says shows here, grouped by output.
taede9a2c = 各ホストの出力が、同じ出力ごとにまとめてここに表示されます。

# It runs as ssh host 'command' would, with no terminal, read whole before it starts, so nothing in it reads the rest of it. sudo's password is asked once, before it runs; anything else that asks (a y/n) gets no answer.
t82319ee2 = ssh host 'command' と同じように、ターミナルなしで実行されます。開始前に全体が読み込まれるため、その中のコマンドが残りの部分を読み取ることはありません。sudo のパスワードは実行前に一度だけ尋ねます。それ以外の問いかけ（y/n など）には応答されません。

# About
t58e096de = 情報

# © {year} HivePaaS. The shellwing name and logo are trademarks of HivePaaS.
ta956e96f = © { $year } HivePaaS。shellwing の名称とロゴは HivePaaS の商標です。

# A native SSH client for Linux, macOS and Windows.
t182e3bec = Linux、macOS、Windows 向けのネイティブ SSH クライアント。

# Version {version} · {os} {arch}
t6bead5ae = バージョン { $version } · { $os } { $arch }

# Copy version info
t3d37483c = バージョン情報をコピー

# Copied: {info}
t183c7f9f = コピーしました：{ $info }

# Updates
t483075a5 = アップデート

# The App Store keeps shellwing up to date.
tdd0bcfd9 = shellwing は App Store で最新の状態に保たれます。

# Rate shellwing
t6ed327fe = shellwing を評価

# This build has no release keys, so it cannot tell of updates.
t378182cb = このビルドにはリリース鍵がないため、アップデートを知らせることができません。

# shellwing {version} is ready
t3f4cfe3f = shellwing { $version } の準備ができました

# It is installed when you quit, or now with Restart.
t6fecac86 = 終了時にインストールされます。今すぐなら「再起動」を押してください。

# Restart now
t54001a7c = 今すぐ再起動

# shellwing {version}
tfc977e10 = shellwing { $version }

# Looking for a newer version…
tf1905fe9 = 新しいバージョンを確認しています…

# shellwing {version} is out
t5b33836c = shellwing { $version } が公開されました

# Run these in a terminal. They check the download against the signed list of releases, and sudo asks for your password.
t98b9753c = これらのコマンドをターミナルで実行してください。署名付きリリース一覧と照合してダウンロードを確認し、sudo がパスワードを尋ねます。

# Copied.
t53842cb1 = コピーしました。

# Open in a local terminal
t556d080c = ローカルターミナルで開く

# Skip this version
t2c33d756 = このバージョンをスキップ

# How to update
t3603428f = アップデート方法

# Download and install
t1a99173f = ダウンロードしてインストール

# {by} updates it: {command}
tdf2cab9c = { $by } でアップデートします：{ $command }

# {by} updates it.
t84b27295 = { $by } でアップデートします。

# It is downloaded and checked, then installed when you quit.
tb46c0678 = ダウンロードして検証し、終了時にインストールします。

# Download the package for your system, and install it with {tool}.
tb4036d6e = お使いのシステム用のパッケージをダウンロードし、{ $tool } でインストールしてください。

# Download it, and install it in place of this one.
t39312eae = ダウンロードして、このバージョンの代わりにインストールしてください。

# The download failed: {why}
t5e96c075 = ダウンロードに失敗しました: { $why }

# The last look failed: {why}
td122a092 = 前回の確認に失敗しました：{ $why }

# Up to date (looked {when}).
t4665ef60 = 最新です（確認：{ $when }）。

# Not looked yet.
t5a3ba058 = まだ確認していません。

# This is a beta: you are told of newer betas, and of the release that follows them.
t1d6a96bc = これはベータ版です：新しいベータ版と、それに続く安定版をお知らせします。

# This is a release: you are told of newer releases, not of betas.
t9d2d8250 = これは安定版です：新しい安定版をお知らせします。ベータ版はお知らせしません。

# Check now
t4f0e0677 = 今すぐ確認

# Look for updates once a day
tcc27ace1 = 1 日 1 回アップデートを確認

# It reads the list of releases from GitHub, and believes it only when its signatures verify. Nothing is downloaded or installed without you.
t258cdfd9 = リリース一覧を GitHub から読み込み、署名が検証できた場合のみ信頼します。あなたの操作なしに何もダウンロード・インストールされません。

# Visit shellwing.app
t1d2ed540 = shellwing.app を見る

# Report a problem
t7b1728e7 = 問題を報告

# Release notes
tc52ab62f = リリースノート

# Open source
ta04619ce = オープンソース

# shellwing is free and open source, under the GPL-3.0-or-later license. Read the code, build it yourself, report a problem or send a fix.
tcde8081b = shellwing は GPL-3.0-or-later ライセンスの無料オープンソースソフトウェアです。コードを読む、自分でビルドする、問題を報告する、修正を送る、どれも自由です。

# A native HTTP(S) debugging proxy that keeps up with big sessions.
t86e5ad3e = 大きなセッションにもついていくネイティブ HTTP(S) デバッグプロキシ。

# See, pause and change every request your apps make: mobile and desktop apps, servers and AI agents.
tb382bdc2 = アプリが送るすべてのリクエストを見て、止めて、書き換える。モバイルアプリ、デスクトップアプリ、サーバー、AI エージェントにも。

# Visit tracewing.app
t4668641f = tracewing.app を見る

# A file archiver that puts every core to work and opens archives safely.
t5d2a9fa0 = すべてのコアを働かせ、アーカイブを安全に開くファイルアーカイバ。

# ZIP, 7z, RAR, tar and more, on macOS, Windows and Linux.
tc05c7ec9 = ZIP、7z、RAR、tar など。macOS、Windows、Linux に対応。

# Visit packwing.app
t11cbc28f = packwing.app を見る

# From the same author
te0bcddcb = 同じ作者のアプリ

# Open source · Apache-2.0
tf33a768c = オープンソース · Apache-2.0

# A self-hosted platform for your apps, built on Docker Swarm
t92f3d8ce = Docker Swarm 上に構築された、アプリのためのセルフホスト型プラットフォーム

# On your servers
te5da903f = あなたのサーバーで

# Deploy from Git or a Docker image, with domains and automatic TLS, logs, metrics and scaling across a cluster.
t1671a837 = Git や Docker イメージからデプロイ。ドメインと自動 TLS、ログ、メトリクス、クラスター全体でのスケーリングを備えています。

# On your own computer
t75086b1c = あなたのパソコンで

# Install it on your own computer in place of Docker Desktop or Portainer, and still get full app management on top.
te7416212 = Docker Desktop や Portainer の代わりにパソコンへインストールでき、さらに本格的なアプリ管理機能も使えます。

# 300+ one-click apps
t6a770b0a = 300 以上のワンクリックアプリ

# Deploy on push
tb0bfc3e9 = push で自動デプロイ

# Pull request previews
t4e4180fc = プルリクエストのプレビュー

# Automatic TLS
t9e9776ed = 自動 TLS

# Live logs and metrics
tebe3a172 = ライブログとメトリクス

# Functions
t69d796ee = Functions

# Visit hivepaas.com
t0632975a = hivepaas.com を見る

# You might also like HivePaaS, from the same author: an open-source, self-hosted alternative to Heroku, Render and Coolify.
t1f5d9e97 = こちらもおすすめ：同じ作者による HivePaaS。Heroku、Render、Coolify に代わる、オープンソースのセルフホスト型ソリューションです。

# Press a digit from 1 to 9 with the keys to hold, such as {example}: the digit picks the tab.
t78f1fce3 = 押したままにするキーと一緒に 1〜9 の数字を押してください（例：{ $example }）。数字でタブを選びます。

# Reset
t0ac8a560 = リセット

# Every shortcut back to its own keys?
t0990da9d = すべてのショートカットを既定のキーに戻しますか？

# Reset all
t3c3d9373 = すべてリセット

# Keyboard
t27d1a714 = キーボード

# Window shortcuts never reach the remote host. Click a key to change it and press the new one (Esc stops); + gives a shortcut one more key, × takes one away. They are kept in config.toml, under [shortcuts].
t1bbd6fbd = ウィンドウのショートカットはリモートホストには送られません。キーをクリックして新しいキーを押すと変更できます（Esc で中止）。+ でショートカットにキーを追加し、× で取り除きます。設定は config.toml の [shortcuts] に保存されます。

# In a pane, cannot be changed
t8cb028d3 = ペイン内（変更不可）

# Use it anyway
t52386b1a = それでも使う

# Swap
te519d36e = 入れ替え

# {key} is {what}'s. Swap: {what} gets {old}.
t6f1711d7 = { $key } は「{ $what }」に割り当て済みです。入れ替え：「{ $what }」には { $old } が割り当てられます。

# Move it here
t8c848ead = ここに移す

# {key} is {what}'s. Move it here: {what} loses it.
t010b909d = { $key } は「{ $what }」に割り当て済みです。ここに移す：「{ $what }」からは { $key } が外れます。

# Programs in the terminal use {key} (as Ctrl+R searches the shell's history, Alt+B goes back a word): taken here, they never get it.
t13aa6dfa = ターミナル内のプログラムは { $key } を使います（Ctrl+R でシェルの履歴を検索、Alt+B で 1 単語戻るなど）。ここで割り当てると、プログラムには届かなくなります。

# Press keys…
t2b545ab4 = キーを押してください…

# License
t38e70ee4 = ライセンス

# Plus, monthly, from the App Store
tbaef90af = Plus（月額、App Store）

# Plus, yearly, from the App Store
t0c9b32d6 = Plus（年額、App Store）

# Renews {day}
t83e9c94f = { $day } に更新

# Ends {day}
t34a7f3d3 = { $day } に終了

# Current
tb3d0c37a = 有効

# Your subscription
t28aa1e33 = あなたのサブスクリプション

# Manage Subscription
t11820d57 = サブスクリプションを管理

# Your other devices
t347df3d7 = ほかのデバイス

# Link the subscription to an account on the portal, in your browser: its key then works in shellwing on your other devices, and renews with the subscription. Only the App Store's record of the subscription is sent.
tde84d8f9 = ブラウザでサブスクリプションをポータルのアカウントにリンクすると、そのキーがほかのデバイスの shellwing でも使え、サブスクリプションとともに更新されます。送信されるのは App Store によるサブスクリプションの記録だけです。

# Use Plus on your other devices
tecf0e2cd = ほかのデバイスで Plus を使う

# Not linked: {why}
taa104503 = リンクできませんでした: { $why }

# {yearly} a year, or {monthly} a month
t4341aaa0 = 年 { $yearly }、または月 { $monthly }

# Not sold in your country's App Store
t589a9b3c = お住まいの国の App Store では販売していません

# Subscribe for a year
tbd520104 = 1年間登録

# Subscribe for a month
tf3cf4d6d = 1か月登録

# Waiting for approval: Plus is yours once it is given.
t1916aaf7 = 承認待ちです。承認されると Plus が使えるようになります。

# The App Store found no subscription of yours to restore.
ta4460358 = 復元できるサブスクリプションが App Store に見つかりませんでした。

# The App Store said: {why}
t63db2287 = App Store からの応答: { $why }

# Plans
t88c56053 = プラン

# Coming soon
t91ee7fb9 = 近日公開

# Restore Purchases
t8ade61c5 = 購入を復元

# Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your iPhone counts here too.
t92e6e85d = Apple アカウントで支払われ、App Store で解約するまで自動更新されます。iPhone で購入した Plus もここで使えます。

# shellwing {plan}, a trial
tba91ceb2 = shellwing { $plan }（試用版）

# shellwing {plan}
t1473b1a3 = shellwing { $plan }

# Your key
tef1ffe45 = ライセンスキー

# Issued to
t44ef5cad = 発行先

# Valid
td2661011 = 有効期間

# Seats
t8f706321 = ユーザー数

# Manage subscription
ta4d53e37 = サブスクリプションを管理

# Asking for a newer key…
t4f3129ec = 新しいキーを要求しています…

# The last refresh failed: {why}
t983c8222 = 前回の更新に失敗しました: { $why }

# Ask for a newer key once a day
te0f1a844 = 1 日 1 回新しいキーを要求

# It sends the key alone to the portal it came from, so that a renewal, a change of plan or a cancel reaches this device within a day. Off, the key lasts to its end.
tea0c1e7d = 発行元のポータルにキーだけを送ります。これで契約の更新、プランの変更、解約が 1 日以内にこのデバイスに届きます。オフにすると、キーは期限まで有効です。

# $1.99 a month, or $19.99 a year
t2b071dec = 月額 $1.99、または年額 $19.99

# Or try it free for 14 days, once, from the same page.
tc858f7b6 = または同じページから、14 日間の無料トライアルを 1 回だけ利用できます。

# Enter a key
tcff591bd = キーを入力

# The key was emailed to you, and is on your account's page. Paste it whole: line breaks do not matter. It stays on this device: each of yours takes it once.
td0b781e2 = キーはメールで届いており、アカウントのページにもあります。改行は気にせず、全体を貼り付けてください。キーはこのデバイスにだけ保存されます。お使いのデバイスごとに 1 回入力してください。

# Activate
t3b8f0190 = 有効化

# Open the vault to keep a key on this device.
t72582353 = このデバイスにキーを保存するには、保管庫を開いてください。

# Paste your license key first.
t3a7a91f5 = 先にライセンスキーを貼り付けてください。

# General
t5561fd0b = 一般

# Appearance
t31018b9f = 外観

# SSH and security
t699a801a = SSH とセキュリティ

# Vault
td432914f = 保管庫

# AI
t23d5135f = AI

# Off Apple devices, iCloud asks more: you sign in to your Apple ID in the browser, with its password and code, and again whenever Apple ends the sign-in. It syncs slower than on a Mac or iPhone, and a first sync of a big vault takes minutes.
t607f81d5 = Apple デバイス以外では、iCloud の手間が増えます。ブラウザで Apple アカウントにパスワードとコードでサインインし、Apple がサインインを終了するたびにもう一度サインインします。Mac や iPhone より同期が遅く、大きな保管庫の最初の同期には数分かかります。

# Its password (an app password, where it has them)
t22e462e2 = パスワード（アプリパスワードがある場合はそちら）

# none: the top of the bucket
t863402f7 = なし：バケットの最上位

# Its secret
t5709e2db = シークレット

# https://github.com/you/vault.git, or git@github.com:you/vault.git
t367f2cde = https://github.com/you/vault.git、または git@github.com:you/vault.git

# its default
t7a9ad2ec = 既定値

# one that may push there
t4399d721 = push できるトークン

# none: git signs in as it does for you
ta76cffea = なし：git は通常どおりサインインします

# any (Gitea: yours)
t97f35ca8 = 任意（Gitea：自分のユーザー名）

# The address the browser shows
te5cbb3fd = ブラウザに表示されているアドレス

# choose a folder
tcaf5dc69 = フォルダを選択

# Fill in the server's address.
tce72be65 = サーバーのアドレスを入力してください。

# The address starts with https://.
t2ed84724 = アドレスは https:// で始める必要があります。

# Fill in the address, the user and the password.
t164fba4d = アドレス、ユーザー、パスワードを入力してください。

# Fill in the endpoint, the bucket, the access key and its secret.
t03a28947 = エンドポイント、バケット、アクセスキー、シークレットを入力してください。

# The endpoint starts with https://.
t64b883b1 = エンドポイントは https:// で始める必要があります。

# Fill in the repository's address.
t5a34e5a8 = リポジトリのアドレスを入力してください。

# The git built into shellwing reaches a repository over HTTPS: its https:// address.
tc591a707 = shellwing 内蔵の git は HTTPS でリポジトリに接続します。https:// アドレスを入力してください。

# Fill in a token: the git built into shellwing signs in with one.
tbeeaf8d8 = トークンを入力してください。shellwing 内蔵の git はトークンでサインインします。

# {shell} (yours)
tb016dc00 = { $shell }（現在のシェル）

# e.g. code -n, or /path/to/editor --flag
t455dc834 = 例：code -n、または /path/to/editor --flag

# Paste your license key
t3c4da5cf = ライセンスキーを貼り付け

# Keep logs here
t18df5c77 = ログの保存先

# Cannot sign in: {e}
tf98212fb = サインインできません: { $e }

# That is another Apple ID than the one this vault syncs with: sign in with that one.
t313429f3 = この保管庫が同期している Apple アカウントとは別のアカウントです。そちらでサインインしてください。

# No iCloud sign-in in that: paste the whole address the browser shows after signing in.
tbe35dd99 = iCloud のサインイン情報が含まれていません。サインイン後にブラウザに表示されるアドレスをすべて貼り付けてください。

# If the browser did not come back to shellwing after you signed in, copy the address it shows and paste it here.
t7822a154 = サインイン後にブラウザが shellwing に戻らなかった場合は、表示されているアドレスをコピーしてここに貼り付けてください。

# git {version} is installed: Connect again.
t92082827 = git { $version } がインストールされました。もう一度接続してください。

# When Apple's installer is done, Connect again.
t2a710b03 = Apple のインストーラが完了したら、もう一度接続してください。

# git was not installed: {e}
t7a63a93e = git をインストールできませんでした：{ $e }

# Default ({font})
ta4f51a30 = 既定（{ $font }）

# Default (the system's)
te8f5418b = 既定（システム）

# Font
ta77a5eb0 = フォント

# App text
t3b9aa6d3 = アプリの文字

# Tabs, the host list, the palette, panels and this page.
t494aba4f = タブ、ホスト一覧、パレット、パネル、このページ。

# Size
ta6478e7c = サイズ

# Given
t6aa6fc16 = 許可済み

# Not given
t36c438c3 = 未許可

# Forget
t6e3fab8c = 消去

# Forgotten: shellwing asks for it again at its next start.
t1e7b87f0 = 解除しました。shellwing は次回の起動時にもう一度たずねます。

# Give access…
t2944867e = アクセスを許可…

# Folders
t542fed8a = フォルダ

# The App Store's shellwing reaches only the folders you give it, and keeps them from one start to the next.
t7b03139b = App Store 版の shellwing は、許可されたフォルダにだけアクセスし、次回以降の起動でもそれを保ちます。

# Downloads
t539307de = ダウンロード

# The system's
t520575b7 = システム

# Custom…
ta391dade = カスタム…

# The file's path is added at the end. Enter saves.
tdd20b80e = ファイルのパスが末尾に追加されます。Enter で保存します。

# As the system ({language})
t4956cc50 = システムと同じ（{ $language }）

# Language
t9a73db9b = 言語

# shellwing's own words: menus, Settings, questions and notices. What the terminal shows is the server's. This device's own: it does not sync.
t74b71048 = shellwing 自身の表示（メニュー、設定、確認、通知）に使う言語です。ターミナルに表示される内容はサーバー側のものです。このデバイスのみの設定で、同期されません。

# Text editor for remote files
tdc31a941 = リモートファイル用のテキストエディタ

# Edit in text editor, in the Files panel, opens a copy with it and writes the file back each time you save. The system's is the desktop's app for plain text.
t3110b5e8 = ファイルパネルの「テキストエディタで編集」は、このエディタでコピーを開き、保存するたびにファイルを書き戻します。「システム」はデスクトップのプレーンテキスト用アプリです。

# Open the last tabs at start
tf7087aa7 = 起動時に前回のタブを開く

# When shellwing starts without a host, it opens the tabs and splits it had.
t2b27326b = ホストを指定せずに shellwing を起動すると、前回のタブと分割を開きます。

# Hosts from another app
tffafddac = ほかのアプリのホスト

# PuTTY, KiTTY, MobaXterm, SecureCRT, Xshell, Tabby, ~/.ssh/config or a CSV file: their hosts, groups, jump hosts and forwards, shown first to choose from. Passwords are not imported.
tdd2c4842 = PuTTY、KiTTY、MobaXterm、SecureCRT、Xshell、Tabby、~/.ssh/config、CSV ファイル: ホスト、グループ、経由ホスト、転送を、まず一覧で選べるように表示します。パスワードはインポートされません。

# Import…
tecc08160 = インポート…

# These settings, for this device. Edits in the file apply at once.
ta0344de9 = このデバイスの設定です。ファイルを編集するとすぐに反映されます。

# Hosts and groups. Synced. No secrets.
t4f70346f = ホストとグループ。同期されます。シークレットは含みません。

# Your own themes.
t69ba4c4a = 自作のテーマ。

# Passwords and passphrases, encrypted.
te7f92b47 = パスワードとパスフレーズ（暗号化済み）。

# System keychain
t6e83d178 = システムのキーチェーン

# The vault's unlock key.
tdda85be9 = 保管庫のロック解除キー。

# Where settings live
tf63ebef5 = 設定の保存場所

# Open folder
t713a842f = フォルダを開く

# System
t8f3184bc = システム

# Dark
t45570065 = ダーク

# Light
t8ad2f8cf = ライト

# Block
tbd074002 = ブロック

# Bar
tdbbc7dba = バー

# Underline
t9a85011f = 下線

# When scrolling
t3d08a81e = スクロール時

# Terminal text
t77332e04 = ターミナルの文字

# Line height
t64697aa2 = 行の高さ

# Cursor
t558a502f = カーソル

# Scrollbar
ta18bd919 = スクロールバー

# Padding at the sides
tb8eb2bd4 = 左右の余白

# Top and bottom
t56cbbc10 = 上下の余白

# Mode
t534e7732 = モード

# The system is light now.
t50316f27 = 現在、システムはライトモードです。

# The system is dark now.
t03050ee1 = 現在、システムはダークモードです。

# App colors
tfb1bbe48 = アプリの色

# The app's own: the title bar, the host list, panels and menus. The terminal takes its theme's.
t04d02208 = アプリ自身の色：タイトルバー、ホスト一覧、パネル、メニュー。ターミナルはテーマの色を使います。

# Terminal theme, light
t7d52a2a4 = ターミナルのテーマ（ライト）

# Terminal theme, dark
tf112a1cc = ターミナルのテーマ（ダーク）

# The terminal's, while the app is light; the dark mode keeps its own. A host can have its own in its editor.
t0b71dd99 = アプリがライトのときのターミナルのテーマです。ダークモードでは別のテーマを使います。ホストごとのテーマはホストのエディタで設定できます。

# The terminal's, while the app is dark; the light mode keeps its own. A host can have its own in its editor.
te0303bcd = アプリがダークのときのターミナルのテーマです。ライトモードでは別のテーマを使います。ホストごとのテーマはホストのエディタで設定できます。

# Open themes folder
t64678e0b = テーマフォルダを開く

# A .toml file there is a theme of your own.
t39d886ba = そこに置いた .toml ファイルが自作のテーマになります。

# The app's accent from the theme
t44bdb829 = テーマのアクセントカラーをアプリに使用

# The logo, what is chosen and the main buttons take the theme's accent color, in place of the app's blue. One too close to the app's background is not taken.
tb5bd008b = ロゴ、選択中の項目、主要なボタンに、アプリの青の代わりにテーマのアクセントカラーを使います。アプリの背景色に近すぎる色は使われません。

# {k} k
t450902df = { $k } k

# Reconnect
tcf289b06 = 再接続

# Close
tcd86acc3 = 閉じる

# Scrollback
tc94c2be7 = スクロールバック

# Lines kept per pane, now {lines}. More uses more memory; new tabs get it.
tc5513217 = ペインごとに保持する行数です（現在 { $lines }）。多いほどメモリを使います。新しいタブから適用されます。

# When a connection drops
ted68d834 = 接続が切れたとき

# Reconnect tries again by itself, waiting longer each time. After exit, Enter connects again.
t0b750ede = 「再接続」は、待ち時間を延ばしながら自動で再試行します。終了後は Enter で再接続します。

# Local shell
tef7cec6a = ローカルシェル

# The App Store's shellwing has no local terminal: macOS keeps it in a sandbox, where a shell would not see this Mac's files. The shellwing downloaded from shellwing.app has one.
tba8e7b20 = App Store 版の shellwing にはローカルターミナルがありません。macOS はアプリをサンドボックスに置くため、シェルからこの Mac のファイルが見えません。shellwing.app からダウンロードした shellwing にはあります。

# Not in the App Store's shellwing
tabc20fb7 = App Store 版の shellwing にはありません

# What a local terminal runs (This computer, in the host list), with its arguments. Empty: your own shell. Enter saves; new local tabs get it.
t235223ca = ローカルターミナル（ホスト一覧の「このコンピュータ」）で実行するコマンドと引数です。空欄：自分のシェル。Enter で保存します。新しいローカルタブから適用されます。

# Raw
ta689aa91 = 生データ

# Change…
t16f90b63 = 変更…

# Use the default
tb4d20336 = 既定を使用

# Session logs
t6a227ff6 = セッションログ

# Log every session
t31c190d6 = すべてのセッションを記録

# From its start, to a file of its own. A host can say otherwise in its editor, and Start Logging in a pane's menu logs it from then on.
t8375a4d9 = 開始時から、セッションごとに個別のファイルへ記録します。ホストのエディタでホストごとに変更でき、ペインのメニューの「ログ記録を開始」でその時点から記録することもできます。

# Format
tffb0ff72 = 形式

# Text: the lines as they were left, colors gone; what full-screen programs (vim, htop) draw is left out. Raw: every byte as it came, which cat or less -R shows in color.
taebfec38 = テキスト：最終的に残った行を色なしで記録します。全画面プログラム（vim、htop）の描画は含まれません。生データ：受信したすべてのバイトをそのまま記録します。cat や less -R で色付きで表示できます。

# The time on each line
t2324a143 = 各行に時刻を付ける

# Each line of a text log starts with the date and time it was written.
taf5ab76c = テキストログの各行の先頭に、書き込まれた日時を付けます。

# Folder
t06357afd = フォルダ

# Logs go to {folder}. Only you can read them: they hold whatever the sessions showed.
t6395d795 = ログは { $folder } に保存されます。セッションに表示された内容がすべて含まれるため、あなただけが読めるようになっています。

# No folder for logs: choose one.
tc4affc27 = ログ用のフォルダがありません。選択してください。

# Found. Its keys are tried first.
tc1d15743 = 見つかりました。その鍵が最初に試されます。

# Not found (SSH_AUTH_SOCK is not set).
tb9e9f472 = 見つかりません（SSH_AUTH_SOCK が設定されていません）。

# Refuse
t9bcada35 = 拒否

# Unknown host keys
t2534790f = 不明なホスト鍵

# Ask shows the fingerprint and sends nothing until you accept it. Accept new records it and goes on; Refuse turns it away. A changed key is always refused. A host can have its own in its editor.
t2abc37ff = 「確認する」はフィンガープリントを表示し、承認するまで何も送信しません。「新しい鍵を受け入れる」は鍵を記録して続行し、「拒否」は接続を拒否します。変更された鍵は常に拒否されます。ホストごとの設定はホストのエディタで行えます。

# A check every so often, so idle connections are not dropped and dead ones are noticed after 3 misses. Now {now}. A host's own (or its ServerAliveInterval) wins.
t1b853e51 = 一定間隔で確認を行い、アイドル状態の接続が切断されないようにするとともに、3 回応答がなければ切れた接続と判断します。現在 { $now }。ホスト自体の設定（または ServerAliveInterval）が優先されます。

# off
tab3a8a0a = オフ

# known_hosts file
t2e38efc6 = known_hosts ファイル

# Shared with ssh. shellwing adds the keys you trust.
t43d70395 = ssh と共有します。shellwing は信頼した鍵を追加します。

# ssh config file
t70767f0d = ssh 設定ファイル

# Read only. Its hosts show in the host list.
tc5c7d789 = 読み取り専用です。含まれるホストはホスト一覧に表示されます。

# Agent
tf5a4f646 = エージェント

# Keys in ssh-agent (Pageant or the OpenSSH agent on Windows).
t28b5b26a = ssh-agent の鍵（Windows では Pageant または OpenSSH エージェント）。

# Sync settings too
ta578f67d = 設定も同期

# The look (dark or light, themes, fonts), the terminal's and SSH's defaults, and logging. Each device keeps its own sync folder, log folder, local shell, editor and keyboard shortcuts.
t27d3016a = 外観（ダーク/ライト、テーマ、フォント）、ターミナルと SSH の既定値、ログ記録。同期フォルダ、ログフォルダ、ローカルシェル、エディタ、キーボードショートカットは各デバイスで個別に保持されます。

# Let a passphrase join new devices
t6906cf2c = パスフレーズで新しいデバイスを参加可能にする

# A new device that syncs the same place types it instead of the recovery key or being approved here. It is kept there, sealed by the passphrase: anyone who can read the place can try to guess it, so it has to be hard to guess.
t637858c5 = 同じ場所と同期する新しいデバイスでは、復旧キーの入力やここでの承認の代わりに、このパスフレーズを入力します。パスフレーズは封印された状態でその場所に保存されます。その場所を読める人は誰でも推測を試せるため、推測されにくいものにしてください。

# Hosts kept on this device only (in their editor) stay out of it.
t06079f7b = このデバイスのみに保存するホスト（ホストのエディタで設定）は含まれません。

# Where to sync
taa6d7944 = 同期先

# When it syncs
t4849994e = 同期するとき

# Or a place of your own
t7b88a644 = または自分の場所で

# Hosts, saved passwords, keys and snippets travel through a folder another app syncs (iCloud Drive, Syncthing, Dropbox), a WebDAV server, S3-compatible storage or Git. Everything there is encrypted with your recovery key; the server never sees a secret.
t99dee6c8 = ホスト、保存済みパスワード、鍵、スニペットは、他のアプリが同期するフォルダ（iCloud Drive、Syncthing、Dropbox）、WebDAV サーバー、S3 互換ストレージ、または Git を介して共有されます。保存される内容はすべて復旧キーで暗号化され、サーバーがシークレットを見ることはありません。

# With {shown}
tabf6bc68 = 同期先：{ $shown }

# Sign in to iCloud again
t1bb0a9e4 = iCloud にもう一度サインイン

# Show the recovery key
t16f62979 = 復旧キーを表示

# Stop syncing
t59fdbd70 = 同期を停止

# Your place
t63cb5f41 = 同期先

# A folder
te84ceb50 = フォルダ

# S3-compatible
tdfb04144 = S3 互換

# shellwing server
t5fee1d8d = shellwing サーバー

# Sign in to iCloud
tdce120f8 = iCloud にサインイン

# Use iCloud
tffdd46ac = iCloud を使う

# Sign in with Google
t5f146018 = Google でサインイン

# Sign in with Microsoft
t6f1ccc7d = Microsoft でサインイン

# Sign in with Dropbox
t3d35f56b = Dropbox でサインイン

# iCloud Drive, Syncthing, a Dropbox or OneDrive folder, a network share.
tc7eed334 = iCloud Drive、Syncthing、Dropbox や OneDrive のフォルダ、ネットワーク共有。

# Choose a folder…
t6268d49f = フォルダを選択…

# Nextcloud, ownCloud, Synology, Koofr, Fastmail: the address of a folder there.
t5f763441 = Nextcloud、ownCloud、Synology、Koofr、Fastmail：そのサービス上のフォルダのアドレス。

# AWS S3, Cloudflare R2, Backblaze B2, MinIO, Wasabi: a bucket, and a key that can read and write it.
t179167f5 = AWS S3、Cloudflare R2、Backblaze B2、MinIO、Wasabi：バケットと、その読み書きができるキー。

# Endpoint
t27e7d69c = エンドポイント

# Region (if it asks for one)
t23e4c7d3 = リージョン（必要な場合）

# Bucket
te34e3557 = バケット

# Folder in the bucket
t4c3f6707 = バケット内のフォルダ

# Access key
t837b43b8 = アクセスキー

# Secret key
t47252d7a = シークレットキー

# A hidden folder of shellwing's own in your Google account's Drive: you sign in in the browser, on each device with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t1497df80 = Google アカウントのドライブにある shellwing 専用の非表示フォルダです。ブラウザでサインインし、どのデバイスでも同じアカウントを使います。shellwing はドライブのほかの内容を見ることはなく、そこに保管するものは暗号化されています。

# On the phones too: Android and iPhone.
t1edf3b7f = スマートフォンでも使えます(Android と iPhone)。

# A folder of shellwing's own in your OneDrive, Apps › shellwing: you sign in in the browser, on each device with the same Microsoft account. shellwing sees nothing else in your OneDrive, and what it keeps there is encrypted.
t0b6ce2b1 = OneDrive にある shellwing 専用のフォルダ（Apps › shellwing）です。ブラウザでサインインし、どのデバイスでも同じ Microsoft アカウントを使います。shellwing は OneDrive のほかの内容を見ることはなく、そこに保管するものは暗号化されています。

# A personal Microsoft account; work and school accounts are not supported yet.
t494d4ea3 = 個人用 Microsoft アカウントです。職場・学校アカウントにはまだ対応していません。

# A folder of shellwing's own in your Dropbox, Apps › shellwing: you sign in in the browser, on each device with the same Dropbox account. shellwing sees nothing else in your Dropbox, and what it keeps there is encrypted.
tb2cb90fd = Dropbox にある shellwing 専用のフォルダ（Apps › shellwing）です。ブラウザでサインインし、どのデバイスでも同じ Dropbox アカウントを使います。shellwing は Dropbox のほかの内容を見ることはなく、そこに保管するものは暗号化されています。

# shellwing's own storage in your iCloud, reached through Apple's web service: your Macs, iPhones and iPads signed in to the same Apple ID sync there too. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted.
t7bc8c95e = iCloud 内の shellwing 専用の保存領域で、Apple の Web サービス経由で使います。同じ Apple アカウントでサインインした Mac、iPhone、iPad もここで同期します。shellwing が iCloud のほかの内容を見ることはなく、そこに保管するものは暗号化されています。

# shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. Windows and Linux reach it too, signing in in the browser.
t2589344a = iCloud 内の shellwing 専用の保存領域です。同じ Apple アカウントでサインインした Mac、iPhone、iPad がここで同期します。shellwing が iCloud のほかの内容を見ることはなく、そこに保管するものは暗号化されています。Windows と Linux からも、ブラウザでサインインして使えます。

# A shellwing server your company or you run: you sign in in the browser. It keeps your data encrypted and never has your keys.
t16c496e4 = あなたまたは会社が運用する shellwing サーバーです。ブラウザでサインインします。データは暗号化して保管され、サーバーが鍵を持つことはありません。

# This computer's git ({version})
t3d37179d = このコンピュータの git（{ $version }）

# This computer's git
t9fe8b3ac = このコンピュータの git

# Built into shellwing
tf9b92fd6 = shellwing 内蔵

# A private repository on GitHub, GitLab, Gitea or your own server. Each change is a commit.
t71022442 = GitHub、GitLab、Gitea、または自前のサーバー上のプライベートリポジトリ。変更はそれぞれ 1 つのコミットになります。

# Git keeps every version: images in notes stay in the repository's history, encrypted, even after they are removed, so it only grows.
t7d448954 = Git はすべての版を残します。ノートの画像は削除した後も暗号化されたままリポジトリの履歴に残るため、リポジトリは大きくなる一方です。

# Git
tb6b5540b = Git

# shellwing's own git: over HTTPS, signed in with a token. The system's git is not used, even where there is one, nor its sign-ins and SSH keys.
t1f77937d = shellwing 独自の git：HTTPS 経由で、トークンでサインインします。システムの git は、インストールされていても使わず、そのサインイン情報や SSH 鍵も使いません。

# It signs in as it does for you: its credential manager, your SSH keys and agent.
tc7858704 = git は通常どおりの方法（認証情報マネージャー、SSH 鍵とエージェント）でサインインします。

# Repository
te763c8b5 = リポジトリ

# Branch
ta3e27665 = ブランチ

# Token
t3a355bd2 = トークン

# Token (if git cannot sign in by itself)
t7919b94b = トークン（git が自動でサインインできない場合）

# The token's user
tb1ad1226 = トークンのユーザー

# The password, secret key or token stays on this device, in the vault; other devices sign in with their own.
t2527393b = パスワード、シークレットキー、トークンはこのデバイスの保管庫に保存されます。他のデバイスはそれぞれ自身の認証情報でサインインします。

# Installing git…
t77685894 = git をインストール中…

# Sign in in your browser, then come back here.
t53007abd = ブラウザでサインインしてから、ここに戻ってください。

# Session logs need Plus: on Free, no session is logged, whatever is set here. Logs written before stay.
t0f6a434c = セッションログには Plus が必要です。Free では、ここでの設定にかかわらずセッションは記録されません。これまでに書き込まれたログは残ります。

# See the plans
td4a315e7 = プランを見る

# Syncing through {service} needs Plus. Free syncs through a folder, WebDAV, S3, Git or a shellwing server.
tc5d1e980 = { $service } での同期には Plus が必要です。Free では、フォルダ、WebDAV、S3、Git、shellwing サーバーで同期できます。

# macOS installs it with Apple's Command Line Tools, in a dialog of its own.
t4d2669ba = macOS では、Apple の Command Line Tools により専用のダイアログでインストールされます。

# Install git…
te826846c = git をインストール…

# Windows installs it with winget, and asks to allow it.
t1f4d87c1 = Windows では winget でインストールされ、許可を求められます。

# Download git
te5143d09 = git をダウンロード

# Install it in a terminal, then Connect again:
t6e62c13a = ターミナルでインストールしてから、もう一度接続してください：

# Install a newer git (git-scm.com), then Connect again.
t9a84a209 = 新しいバージョンの git（git-scm.com）をインストールしてから、もう一度接続してください。

# None saved yet.
t0c60ecfc = まだ保存されていません。

# {n} saved. | {n} saved.
t2764bcb7 = { $n } 件保存済み。

# The vault is not open.
t3636924b = 保管庫が開いていません。

# Locked: its passphrase or recovery key opens it.
t351c2ed0 = ロック中：パスフレーズまたは復旧キーで開けます。

# Not open.
tcd6d61d0 = 開いていません。

# In the system keychain, and kept by a passphrase too.
tc986f88d = システムのキーチェーンに保存され、パスフレーズでも保護されています。

# Kept by its passphrase: typed when shellwing starts.
t31c62b2e = パスフレーズで保護されています。shellwing の起動時に入力します。

# In the system keychain.
te1cb09c0 = システムのキーチェーンに保存されています。

# Open, but nothing keeps its key: set a passphrase.
teba6e9a1 = 開いていますが、鍵がどこにも保存されていません。パスフレーズを設定してください。

# Unlock…
tc671ed6b = ロック解除…

# Change the passphrase…
t9653b30a = パスフレーズを変更…

# Set a passphrase…
tc40202f8 = パスフレーズを設定…

# Lock now
t1aa78686 = 今すぐロック

# Ask for it at every start
t1535bdfc = 起動するたびに尋ねる

# Remove the passphrase
tc153db4a = パスフレーズを削除

# Keep it in the system keychain
tc01bbcf0 = システムのキーチェーンに保存

# {m} min
t7eebb6a4 = { $m } 分

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until Touch ID or your Mac's password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
ta9231ed4 = shellwing の起動時、およびキー入力やクリックがないままこの時間が経過すると、Touch ID または Mac のパスワードで本人と確認されるまでウィンドウが隠れます。画面のロックし忘れに備える軽い保護です。セッションは裏で動き続けます。

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until Windows Hello or your Windows password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
t34186d03 = shellwing の起動時、およびキー入力やクリックがないままこの時間が経過すると、Windows Hello または Windows のパスワードで本人と確認されるまでウィンドウが隠れます。画面のロックし忘れに備える軽い保護です。セッションは裏で動き続けます。

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until your login password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
teb40e26b = shellwing の起動時、およびキー入力やクリックがないままこの時間が経過すると、ログインパスワードで本人と確認されるまでウィンドウが隠れます。画面のロックし忘れに備える軽い保護です。セッションは裏で動き続けます。

# Lock shellwing when away
t7ad7e7d1 = 離席時に shellwing をロック

# Saved passwords and passphrases
t4b07c4a2 = 保存済みのパスワードとパスフレーズ

# Offered for saving after you type one that works, and tried before asking next time. Kept in vault.db, encrypted.
ta9eeda13 = 正しいものを入力した後に保存を提案し、次回は尋ねる前に試します。vault.db に暗号化して保存されます。

# Manage…
t4f2e18b6 = 管理…

# The vault's key
td09ac71d = 保管庫の鍵

# What opens vault.db. A passphrase keeps it where there is no system keychain (or as well as one); the recovery key always opens it, if the passphrase is forgotten or the keychain loses it.
t6a54a5a7 = vault.db を開くための鍵です。パスフレーズは、システムのキーチェーンがない環境で（またはキーチェーンと併用して）この鍵を保持します。パスフレーズを忘れた場合やキーチェーンから失われた場合でも、復旧キーで必ず開けます。

# From shellwing.app
te789423d = shellwing.app から

# Copies the hosts, settings and vault of the shellwing downloaded from shellwing.app on this Mac: they take the place of what is here when shellwing starts again, and what is here is kept beside them. shellwing.app keeps its own.
t6052b22d = この Mac で shellwing.app からダウンロードした shellwing のホスト、設定、保管庫をコピーします。次に shellwing を起動したときに今のものと置き換わり、今のものはその隣に残ります。shellwing.app 側のものもそのまま残ります。

# Use the vault from shellwing.app…
t070f28a3 = shellwing.app の保管庫を使う…

# When the vault is locked, {name} opens it, as its passphrase does (which still works). The fingers enrolled now: adding one stops it, until it is turned on again. Needs a signed build of shellwing.
t056f7fb9 = 保管庫がロックされているとき、パスフレーズと同様に { $name } で開けます（パスフレーズも引き続き使えます）。対象は現在登録されている指紋で、指紋を追加すると再びオンにするまで無効になります。署名済みビルドの shellwing が必要です。

# When the vault is locked, {name} (a fingerprint, the face or this device's PIN) opens it, as its passphrase does (which still works). The key is kept by this device's security chip.
t0baa8f35 = 保管庫がロックされているとき、パスフレーズと同様に { $name }（指紋、顔、またはこのデバイスの PIN）で開けます（パスフレーズも引き続き使えます）。鍵はこのデバイスのセキュリティチップに保管されます。

# Unlock with {name}
t7c964cc4 = { $name } でロック解除

# Lock when idle
ta18da274 = アイドル時にロック

# After this long without a key pressed or a click, the vault locks until its passphrase is typed. Only while the system keychain does not hold its key: each start asks for the passphrase then.
tf6c5f76d = キー入力やクリックがないままこの時間が経過すると、パスフレーズを入力するまで保管庫がロックされます。システムのキーチェーンに鍵が保存されていない場合のみ有効です（その場合は起動のたびにパスフレーズを尋ねます）。

# Open config.toml
t07a52335 = config.toml を開く

# Filter by name, tag or address
t84bd523e = 名前、タグ、アドレスで絞り込み

# connected
t54eed4d0 = 接続済み

# connecting
t5fb60aa7 = 接続中

# connection lost
te76d62e9 = 切断

# could not connect
t87553579 = 接続失敗

# closed
tebee50c5 = 終了

# One command, many hosts
t05dcb762 = 1 つのコマンドを多数のホストで

# What AI clients run
t81fb801a = AI クライアントが実行するコマンド

# ACTIONS
t62d7de84 = アクション

# Cmd+click to add or take away
t36133970 = Cmd+click で追加・解除

# Ctrl+click to add or take away
t47785603 = Ctrl+click で追加・解除

# Give to AI…
ta74a1e27 = AI に許可…

# Run on the {n} host of {group} | Run on the {n} hosts of {group}
t4ecd858a =
    { $n ->
       *[other] { $group } の { $n } 件のホストで実行
    }

# No hosts yet
ta58f36ff = まだホストはありません

# No host matches.
t2a8f8871 = 一致するホストがありません。

# No hosts yet. Add one, or Host blocks to ~/.ssh/config.
tbbe50baa = まだホストはありません。ホストを追加するか、~/.ssh/config に Host ブロックを追加してください。

# Import hosts from another app…
tb00d665f = ほかのアプリからホストをインポート…

# Give access to ~/.ssh…
te934cb9e = ~/.ssh へのアクセスを許可…

# + Host
t0e963f08 = + ホスト

# + Group
t9585c651 = + グループ

# HOSTS
t0d325d34 = ホスト

# New snippet
tff3f7838 = 新しいスニペット

# What it does, to find it in the palette
td9b8e02f = パレットで探すための説明

# A name and a command are needed.
t7f4c69bb = 名前とコマンドが必要です。

# this snippet
t155d1e08 = このスニペット

# Every host
t77846bfe = すべてのホスト

# A group ▾
tcd864ec5 = グループを指定 ▾

# One host ▾
t1864f915 = ホストを指定 ▾

# Offered for
tbafebe63 = 対象

# No groups yet: make one in the host list.
t31c54e54 = まだグループはありません。ホスト一覧で作成してください。

# The palette lists it in panes of those hosts only.
t66336218 = パレットでは、これらのホストのペインでのみ表示されます。

# (deleted)
tb7bba50b = （削除済み）

# + Add
ta0ef59dd = + 追加

# Environments it needs
tebd9fda9 = 必要な環境

# {n} variable | {n} variables
te4598f62 =
    { $n ->
       *[other] 変数 { $n } 個
    }

# It runs in a subshell that has their variables; they go when it ends.
td5ccd9da = 変数を持つサブシェルで実行され、終了すると変数は消えます。

# Values
t8d4d225b = 値

# from the pane's host
t0607dcd8 = ペインのホストから

# asked when it runs
t8ee70b94 = 実行時に入力

# {{host}}, {{user}} and {{address}} are filled in; any other {{name}} is asked for when it runs.
t482910da = {"{{"}host{"}}"}、{"{{"}user{"}}"}、{"{{"}address{"}}"} は自動で入力されます。それ以外の {"{{"}name{"}}"} は実行時に尋ねられます。

# Run it: press Enter after typing it
t32122ee4 = 実行する：入力後に Enter を押す

# Off: it is typed, and waits for you to read it.
t2ccc04b4 = オフ：入力されるだけで、読んで確認するのを待ちます。

# {n} line | {n} lines
t5c4bb67a =
    { $n ->
       *[other] { $n } 行
    }

# Run in {pane}
t27e0e0f9 = { $pane } で実行

# Connect a tab in the main window to run it there.
tc580324f = メインウィンドウでタブを接続すると、そこで実行できます。

# {n} byte | {n} bytes
te8f231ba =
    { $n ->
       *[other] { $n } バイト
    }

# {n} MB
t3258fa2a = { $n } MB

# {n} KB
te253ff0c = { $n } KB

# The file's text
t7fb1322b = ファイルのテキスト

# What it is, such as kube prod
t2c4b7067 = 何のファイルか（例：kube prod）

# It is not text, or longer than {max} KB: replace it from a file instead.
t70f95162 = テキストではないか { $max } KB を超えています。代わりにファイルから置き換えてください。

# Where it goes: a path from / or from ~/, such as ~/.kube/config.
t2b706ff4 = 配置先：/ または ~/ で始まるパス（例：~/.kube/config）。

# Where it goes: a file's path, not a folder's.
t0038f509 = 配置先：フォルダではなくファイルのパス。

# Permissions: three octal digits, such as 600.
t5dde13fd = パーミッション：8進数3桁（例：600）。

# {size}, not text
t5956f56a = { $size }、テキストではありません

# Edit…
t8e7efcd7 = 編集…

# It goes from the vault, and from your other devices once they sync. Where it was placed, it stays.
t9903435f = 保管庫から削除され、同期後は他のデバイスからも削除されます。配置済みの場所にはそのまま残ります。

# Choose a file…
t28a576c9 = ファイルを選択…

# {file}: {size}, kept as it is
t9e564235 = { $file }：{ $size }、そのまま取り込みました

# Content
tc1679f62 = 内容

# Text up to {edited} is edited here; any file up to {max} can be taken from this computer.
t992520da = { $edited } までのテキストはここで編集できます。{ $max } までの任意のファイルをこのコンピューターから取り込めます。

# Until the tab closes
t5ad5ff54 = タブを閉じるまで

# To stay
t89fb6375 = 残す

# When placed
t82fcea82 = 配置するとき

# What placing it offers first, for Enter: taken away when the tab closes, or left on the host.
t9867bbe6 = 配置時に最初に提示される方法（Enter で選択）：タブを閉じると削除、またはホストに残します。

# The palette offers to place it in panes of those hosts only.
tdc9acac2 = パレットには、これらのホストのペインにのみ配置の候補が表示されます。

# Where it goes on the host
taf38972d = ホスト上の配置先

# Permissions
t8700fd83 = パーミッション

# New config file
td0fa9fed = 新しい設定ファイル

# Edit config file
t56c9aeed = 設定ファイルを編集

# Category
tafb3e591 = カテゴリ

# The vault's passphrase, to show the values
teecb1d4f = 値を表示するための保管庫のパスフレーズ

# No passphrase guards the vault, so anyone at this device can show them. Show the values?
tc7928fa4 = 保管庫はパスフレーズで保護されていないため、このデバイスを使う人なら誰でも表示できます。値を表示しますか？

# value
t425ed3ca = 値

# What they are for, such as AWS production
tb620b1e5 = 用途、たとえば AWS 本番

# {name} is not a variable's name.
tdd2c4c4b = { $name } は変数名として使えません。

# {name} is there twice.
te1458d84 = { $name } が重複しています。

# {name} has no value.
t387a8908 = { $name } には値がありません。

# Add a variable: a name and its value.
t6150163b = 変数を追加してください：名前と値。

# The clipboard holds no NAME=value lines.
tbf497c49 = クリップボードに NAME=value の行がありません。

# Not NAME=value: {e}
t65a67e1e = NAME=value の形式ではありません: { $e }

# needed by {n} snippet | needed by {n} snippets
t79d75da2 =
    { $n ->
       *[other] { $n } 件のスニペットが必要としています
    }

# Its variables go from the vault, and from your other devices once they sync. Shells it is loaded in keep them until unloaded.
td2d90383 = 変数は保管庫から削除され、同期後は他のデバイスからも削除されます。読み込み済みのシェルは、読み込みを解除するまで変数を保持します。

# The palette offers to load it in panes of those hosts only.
t67715aad = パレットでは、これらのホストのペインにのみ読み込みを提案します。

# Variables
t7996f062 = 変数

# Add a variable
tf53dee25 = 変数を追加

# Paste a .env file
tf0c57252 = .env ファイルを貼り付け

# A value can take several lines: Enter starts another, {save} saves.
ta46f6540 = 値は複数行にできます：Enter で改行、{ $save } で保存。

# New environment
tf3955dbc = 新しい環境

# Edit environment
t79646cbc = 環境を編集

# sensitive
ta2bd2f4f = 機密

# Start from the library
t401f9cb9 = ライブラリから始める

# {n} ready commands for {tools} and more: check a server, back it up, clean it, test it. Pick the ones you want; they become your own snippets, to edit as you like.
tffb7b170 = { $tools } などに使える { $n } 件のコマンドを用意しています：サーバーの確認、バックアップ、クリーンアップ、テスト。必要なものを選ぶと自分のスニペットになり、自由に編集できます。

# Open the library
t79d7b3ad = ライブラリを開く

# from the library
td908f0d1 = ライブラリから

# from {client}
t541be172 = { $client } から

# typed, not run
td4e41905 = 入力のみ（実行しない）

# with {envs}
tba31f3bb = { $envs } を使用

# None yet.
t786bc275 = まだありません。

# Library…
t3d769c8c = ライブラリ…

# New snippet…
tec3111a4 = 新しいスニペット…

# New environment…
t0c42d278 = 新しい環境…

# New config file…
t58dfdc93 = 新しい設定ファイル…

# New note…
tdad71f9d = 新しいノート…

# Variables for the shell, such as an API's keys, kept encrypted in the vault and synced with it. Load one into a pane from the palette ({chord}, under Environments) or the pane's menu, and unload it when done; or let a snippet that needs it have it for itself alone.
t7baa8160 = API のキーなど、シェル用の変数です。保管庫に暗号化して保存され、保管庫と一緒に同期されます。パレット（{ $chord }、環境の項目）またはペインのメニューからペインに読み込み、使い終わったら読み込みを解除します。それを必要とするスニペットだけに使わせることもできます。

# Commands you run often. Run one from the palette ({chord}, then type its name): Enter runs it in the pane, {alt} in every pane of the tab. Kept in the vault, so they sync with your hosts.
tb1ca142d = よく実行するコマンドです。パレット（{ $chord } を押して名前を入力）から実行できます。Enter でペインで実行し、{ $alt } でタブ内のすべてのペインで実行します。保管庫に保存されるため、ホストと一緒に同期されます。

# Free text, kept encrypted in the vault and synced with it: what a server is for, how to restart it, codes to keep. Each opens in a window of its own, from here or the palette ({chord}, under Notes); plain text or Markdown, saved as you type.
t5a3830ee = 自由なテキスト。保管庫に暗号化して保存され、同期されます。サーバーの用途、再起動の手順、保管しておくコードなど。ここかパレット ({ $chord }、ノート) から、それぞれ専用のウィンドウで開きます。プレーンテキストまたは Markdown で、入力しながら保存されます。

# Files to place on hosts, such as ~/.kube/config or ~/.aws/credentials, kept encrypted in the vault and synced with it. Place one from the palette ({chord}, under Config files) or the pane's menu: until the tab closes, or to stay.
ta84c0f04 = ~/.kube/config や ~/.aws/credentials など、ホストに配置するファイルです。保管庫に暗号化して保存され、保管庫と一緒に同期されます。パレット（{ $chord }、設定ファイルの項目）またはペインのメニューから配置します。タブを閉じるまでの一時配置も、そのまま残す配置もできます。

# More in the library: {n} not added yet › | More in the library: {n} not added yet ›
tf7e18b27 =
    { $n ->
       *[other] ライブラリには未追加のコマンドがあと { $n } 件あります ›
    }

# While loaded, the server can read them
te60c8275 = 読み込み中は、サーバーから読み取れます

# Values are sent with the echo off and kept out of the shell's history, but a shell that has them holds them in its memory: whoever has root on that server, or runs as your user there, can read them until they are unloaded or the shell ends.
t87b5db80 = 値はエコーをオフにして送信され、シェルの履歴にも残りませんが、変数を持つシェルはメモリ上に保持します。そのサーバーで root を持つ人や、そこであなたのユーザーとして動作する人は、読み込みを解除するかシェルが終了するまで読み取れます。

# Load them on servers you trust, unload them when done, and prefer keys that expire or can do little, such as short-lived tokens or a role with only what the work needs.
t16991c40 = 信頼できるサーバーにのみ読み込み、使い終わったら解除してください。有効期限のあるキーや権限の小さいキー、たとえば短命のトークンや作業に必要な権限だけを持つロールを推奨します。

# A placed file is on the server's disk, with its permissions: whoever has root there can read it until it is removed. Place secrets on servers you trust, until the tab closes.
t1d5d16cc = 配置したファイルはサーバーのディスク上にパーミッション付きで存在し、削除されるまで、そのサーバーの root 権限を持つ人は読み取れます。機密情報は信頼できるサーバーにのみ、タブを閉じるまでの配置で置いてください。

# {{host}}, {{user}} and {{address}} are filled in for the pane's host; any other {{name}} is asked for when the snippet runs.
t95cfcc45 = {"{{"}host{"}}"}、{"{{"}user{"}}"}、{"{{"}address{"}}"} にはペインのホストの値が入ります。それ以外の {"{{"}name{"}}"} はスニペットの実行時に尋ねられます。

# The App Store has no subscription of yours to link.
t9dee58ba = リンクできるサブスクリプションが App Store にありません。

# {n} password | {n} passwords
tf07ec59c = パスワード { $n } 件

# {n} snippet | {n} snippets
t4a5f7c7a = スニペット { $n } 件

# {n} environment | {n} environments
t97db2cda =
    { $n ->
       *[other] 環境 { $n } 件
    }

# {n} config file | {n} config files
tc9aa46c2 =
    { $n ->
       *[other] 設定ファイル { $n } 件
    }

# {n} note | {n} notes
t9adc29da =
    { $n ->
       *[other] ノート { $n } 件
    }

# NOT SYNCING
t7c7f0ba3 = 同期していません

# Your hosts on every device. Just sign in.
t88dd5f11 = すべてのデバイスであなたのホストを。サインインするだけです。

# Hosts, passwords, keys and snippets stay on this computer for now.
td2cff7db = ホスト、パスワード、鍵、スニペットは今のところこのコンピューターにだけあります。

# See shellwing cloud
t88cbb4e0 = shellwing cloud を見る

# A folder, WebDAV, S3 or Git of your own:
t42ad626a = 自前のフォルダ、WebDAV、S3、Git：

# Settings › Sync
t6790eaeb = 設定 › 同期

# SYNC
t476c685a = 同期

# Open Settings › Sync
tbef0fba1 = 設定 › 同期 を開く

# With {place} · {how}
t9b0b52b1 = { $place } · { $how }

# With {place}
t6c9fa51a = 同期先：{ $place }

# Synced · {when}
ta250b3ba = 同期済み · { $when }

# Set up
t43c06abc = 設定する

# Syncing…
t8ad2ae06 = 同期中…

# Not synced
t4d1a6724 = 未同期

# Paused: the vault is locked
tfff0fb2a = 一時停止：保管庫がロックされています

# With {place}, once it is open
tf75bc464 = 同期先：{ $place }（保管庫を開くと再開）

# Sync through {service} needs Plus
t62388dc7 = { $service } での同期には Plus が必要

# Nothing syncs until a key is back. The vault and {place} are left as they are.
t5f79de7f = 有効なキーが戻るまで、何も同期されません。保管庫と { $place } はそのまま残ります。

# Renew
t9a23808e = 更新

# Sync now
ta34dd8fe = 今すぐ同期

# Hosts, saved passwords, keys and snippets follow you to every computer.
t025d99af = ホスト、保存済みパスワード、鍵、スニペットを、どのコンピュータでも使えます。

# Nothing to set up: no folder, no server, no key to type on a new device.
tde7b1d58 = 設定は不要です。新しいデバイスでフォルダ、サーバー、キーを入力する必要はありません。

# Encrypted on your devices: shellwing never sees your secrets.
t35aecaf3 = デバイス上で暗号化されるため、shellwing があなたのシークレットを見ることはありません。

# Create an account
td7f6c093 = アカウントを作成

# or continue with
t2f60c9bf = または次の方法で続行

# Your hosts on every device, through a place you choose.
t4c93dc54 = 選んだ場所を通じて、すべてのデバイスであなたのホストを。

# Hosts, saved passwords, keys and snippets follow you to every device.
t692b2012 = ホスト、保存済みパスワード、鍵、スニペットを、どのデバイスでも使えます。

# End-to-end encrypted: everything is encrypted on your device, with your vault's key, before it leaves.
t8c0f4059 = エンドツーエンドで暗号化：すべてはデバイスを離れる前に、保管庫の鍵でデバイス上で暗号化されます。

# The place keeps only encrypted files: neither it nor whoever runs it sees a host, a password or a key.
tfb9f74c2 = 同期先には暗号化されたファイルしか置かれません。同期先もその運営者も、ホスト、パスワード、鍵を見ることはできません。

# Rather not keep it yourself?
t616f184a = 自分で保管したくない場合は

# shellwing cloud keeps it for you: sign in on each device, and that is all. Still end-to-end encrypted.
t81dee99e = shellwing cloud が代わりに保管します。各デバイスでサインインするだけです。エンドツーエンドの暗号化はそのままです。

# shellwing cloud is coming: signing in opens with it.
t8de35792 = shellwing cloud は近日提供予定です。提供開始後はサインインで使えます。

# {n} host · coming soon | {n} hosts · coming soon
t08904d1a = ホスト { $n } 件 · 近日公開

# unlimited · coming soon
t7c4d88dd = 無制限 · 近日公開

# just now
ta715ef0f = たった今

# a minute ago
t85ac693d = 1 分前

# {n} minute ago | {n} minutes ago
t6c7302d6 = { $n } 分前

# an hour ago
t84377069 = 1 時間前

# {n} hour ago | {n} hours ago
t137b052e = { $n } 時間前

# {n} day ago | {n} days ago
tb9fa7744 = { $n } 日前

# Find a tab: host, user, title
t187bd0b5 = タブを検索：ホスト、ユーザー、タイトル

# {n} tab | {n} tabs
t09a24eca = タブ { $n } 個

# {n} pane | {n} panes
tb53e7b62 = ペイン { $n } 個

# this tab
tfd01d10a = このタブ

# Tab {number}
te154cf6f = タブ { $number }

# No tab matches.
t9b01e94e = 一致するタブがありません。

# ↑↓ choose
t983339a6 = ↑↓ 選択

# Enter go to it
td90b12ab = Enter 移動

# Cmd+W close it
t6246d272 = Cmd+W 閉じる

# Ctrl+W close it
t82a6adaf = Ctrl+W 閉じる

# Find
t3e1cd17a = 検索

# Invalid pattern
t5b9dcaca = 無効なパターン

# No results
tdd4785bc = 結果なし

# {current} of {total}{more}
ta6206114 = { $current } / { $total }{ $more }

# {total} found{more}
t59fb4764 = { $total } 件{ $more }

# ↓ Back to bottom (Shift+End)
t5a2b7304 = ↓ 最下部に戻る（Shift+End）

# A full-screen program is running in this pane: leave it, then try again.
t20301272 = このペインではフルスクリーンのプログラムが動作中です。終了してからもう一度お試しください。

# Removed {n} file. | Removed {n} files.
t0f179fa4 =
    { $n ->
       *[other] { $n } 件のファイルを削除しました。
    }

# Not kept: {e}
tc12e4203 = 保存できませんでした：{ $e }

# {path} stays when the tab closes.
t4d349d57 = { $path } はタブを閉じても残ります。

# {n} file stays when the tab closes. | {n} files stay when the tab closes.
t500558bd =
    { $n ->
       *[other] { $n } 個のファイルはタブを閉じても残ります。
    }

# What was there before is {path}.
td07a4718 = 以前あったファイルは { $path } になりました。

# {name} is loaded into this shell.
t5bc879d1 = { $name } をこのシェルに読み込みました。

# Log saved: {path}
tcc43a8d9 = ログを保存しました：{ $path }

# Logging to {path}
td2342a94 = { $path } に記録中

# Cannot log: {e}
tb673f869 = 記録できません：{ $e }

# Saved as HTML: {path}
t21558f46 = HTML として保存しました：{ $path }

# Saved as text: {path}
t17977298 = テキストとして保存しました：{ $path }

# Keep
t555cbe68 = 残す

# logging
t897ecb9e = 記録中

# listening
t77104bea = 待ち受け中

# Installing {key} on {host}…
t9e6d8462 = { $host } に { $key } をインストール中…

# the connection ended
t36d02558 = 接続が終了しました

# {key} is installed on {host}.
t4ae79143 = { $key } を { $host } にインストールしました。

# {host} has {key} already.
t12a2b3c2 = { $host } には既に { $key } があります。

# {key} was not installed on {host}: {why}
t25610553 = { $key } を { $host } にインストールできませんでした：{ $why }

# Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this computer: allow it only if you trust them.
t108152c1 = 組織のコレクションにあるこれらのホストが求める設定なしで接続しました。設定はコレクションを編集できる人が行い、このコンピューター上で動作します。その人たちを信頼できる場合にのみ許可してください。

# Not now
t2c3d6fce = 後で

# Allow and reconnect
t6f3784ee = 許可して再接続

# {key} is installed on {host}. Sign in to {host} with it from now on?
ta04e62fb = { $key } を { $host } にインストールしました。今後 { $host } へのサインインにこの鍵を使いますか？

# Use it for {host}
t704df588 = { $host } で使用

# Match case (Alt+C)
t692d685e = 大文字と小文字を区別（Alt+C）

# Regular expression (Alt+R)
tc1b10302 = 正規表現（Alt+R）

# Drop to type their paths
t65840017 = ドロップしてパスを入力

# Drop to upload to {dir}
ta7f589b0 = ドロップして { $dir } にアップロード

# Drop to upload to the home folder
t1514f805 = ドロップしてホームフォルダにアップロード

# The Files panel browses a server over SFTP; this pane is a shell on this computer.
t0e83f1c9 = ファイルパネルは SFTP でサーバーを閲覧します。このペインはこのコンピュータ上のシェルです。

# Saved in the vault.
t0d69c4e6 = 保管庫に保存しました。

# Save the password for {target} in the vault?
tceb19137 = { $target } のパスワードを保管庫に保存しますか？

# Save the passphrase of {key_path} in the vault?
tc75d3456 = { $key_path } のパスフレーズを保管庫に保存しますか？

# The host key for {host} has changed.
t1e510d66 = { $host } のホスト鍵が変更されています。

# If the server was reinstalled or its key replaced, trust the new key. If you do not know why it changed, do not: someone may be between you and the server, reading what you send.
t26f8b8a1 = サーバーの再インストールや鍵の交換が行われた場合は、新しい鍵を信頼してください。変更の理由がわからない場合は信頼しないでください。あなたとサーバーの間に誰かが入り込み、送信内容を読んでいる可能性があります。

# Known
t3f42d62c = 既知の鍵

# {old}  (known_hosts line {line})
t8797a1b8 = { $old }  （known_hosts { $line } 行目）

# Now
t8b3dc597 = 現在の鍵

# Trust the new key and connect
t48aebd90 = 新しい鍵を信頼して接続

# Not trusted: {e}
tdfcff622 = 信頼を記録できませんでした：{ $e }

# Connection lost. Trying again in {seconds} s (attempt {attempt} of {attempts}).
t63f1b6c3 = 接続が切断されました。{ $seconds } 秒後に再試行します（{ $attempt } / { $attempts } 回目）。

# Gave up after {n} attempt. Enter tries again. | Gave up after {n} attempts. Enter tries again.
t446dfb2c = { $n } 回試行しましたが接続できませんでした。Enter で再試行します。

# Connection lost. Enter tries again.
t1ca41f48 = 接続が切断されました。Enter で再試行します。

# {why}. Enter starts it again.
tcad1f44f = { $why }。Enter でもう一度開始します。

# {why}. Enter reconnects.
t9788f089 = { $why }。Enter で再接続します。

# Could not connect. Enter tries again.
tfbba91f8 = 接続できませんでした。Enter で再試行します。

# Stop (Esc)
t47aaed65 = 停止（Esc）

# Start again (Enter)
tbfd489be = もう一度開始（Enter）

# Reconnect (Enter)
t06029ac3 = 再接続（Enter）

# Font size {size}
t3fc7bcbc = フォントサイズ { $size }

# The pasted text could run commands. Paste again within 5 s to send it anyway.
t6e9aeddb = 貼り付けたテキストはコマンドを実行する可能性があります。それでも送信するには、5 秒以内にもう一度貼り付けてください。

# Logging stopped: {e}
t435e7ac0 = ログ記録が停止しました：{ $e }

# Command Palette…
t14aa6ff7 = コマンドパレット…

# Snippets…
t2b3c5b61 = スニペット…

# Load Environment…
td34b2cc0 = 環境を読み込む…

# Place Config File…
t49f82f0c = 設定ファイルを配置…

# Keep a File in the Vault…
t25c07703 = ファイルを保管庫に保存…

# Keep {names} on the host
t80142336 = { $names } をホストに残す

# Remove {names}
t4efeb00b = { $names } を削除

# Unload {names}
t362b9a48 = { $names } の読み込みを解除

# Find…
t1ecb565a = 検索…

# Hide Files
t55bc30ae = ファイルを隠す

# Browse Files (SFTP)
tf41b1da0 = ファイルを参照（SFTP）

# Forward a Port…
te7550adc = ポートをフォワード…

# Save Output as Text…
tffbf1682 = 出力をテキストとして保存…

# Save Output as HTML…
t30c151b0 = 出力を HTML として保存…

# with colors
te0d866bb = 色付き

# Stop Logging
td281e470 = ログ記録を停止

# Start Logging
t72c41b76 = ログ記録を開始

# Stop AI Reading This Pane
t9880e65f = AI によるこのペインの読み取りを停止

# Let AI Read This Pane…
ta9b9606a = AI にこのペインの読み取りを許可…

# Split Right
t50db06c1 = 右に分割

# Split Down
t1165de29 = 下に分割

# Close Pane
t21a947cf = ペインを閉じる

# {client} may read this pane · {n} min left
ta9958111 = { $client } がこのペインを読み取り可 · 残り { $n } 分

# {client} wants to reach {host}, whose host key is not in known_hosts: AI activity has it, waiting for you.
tb7c4470c = { $client } が { $host } に接続しようとしていますが、ホスト鍵が known_hosts にありません。AI アクティビティで指示を待っています。

# {client} wants to run a command on {host}: AI activity has it, waiting for you.
tc4369c9f = { $client } が { $host } でコマンドを実行しようとしています。AI アクティビティで指示を待っています。

# Paused: {client} waits until you let it go on.
t56154080 = 一時停止中：再開するまで { $client } は待機します。

# {client} is using this tab: {n} command so far. | {client} is using this tab: {n} commands so far.
ta805a0f4 =
    { $n ->
       *[other] { $client } がこのタブを使用中：これまでに { $n } 件のコマンド。
    }

# Let it go on
t6f36d148 = 再開

# Take access back
td619baa7 = アクセスを取り消す

# No AI client is let in yet: Settings › AI adds one.
tdabeeb56 = AI クライアントがまだありません: 設定 › AI で追加できます。

# Let an AI client read this pane for {n} minutes?
t5bc3e821 = AI クライアントにこのペインを { $n } 分間読み取らせますか？

# It reads the pane's text: what programs printed, and what you typed at the prompt. It types nothing. You can stop it at any time.
tbabe0f81 = ペインのテキスト (プログラムの出力とプロンプトで入力した内容) を読み取ります。何も入力しません。いつでも停止できます。

# Config files · {category}
t59edc3e9 = 設定ファイル · { $category }

# placed: Enter places it again
taf8f6d41 = 配置済み：Enter でもう一度配置します

# {name} · {size} · permissions {mode}
ta22bb64e = { $name } · { $size } · パーミッション { $mode }

# Where on {host}
t0f76d445 = { $host } 上の場所

# Cannot place {name}: {e}
t1383f29b = { $name } を配置できません：{ $e }

# Replace the one placed here until the tab closes
t5ca1c37e = ここに配置済みのファイルをタブを閉じるまで置き換える

# What was there before still comes back when the tab closes.
t55130ddc = 以前あったファイルは、タブを閉じると元に戻ります。

# Keep the one placed here
t840a8b5a = ここに配置済みのファイルを残す

# It stays when the tab closes.
tb2bc8f3b = タブを閉じても残ります。

# {path} holds it already.
t3ec4172b = { $path } にはすでに同じものがあります。

# Place it to stay
t698a38cf = そのまま残るように配置する

# Place it until the tab closes
t19537c52 = タブを閉じるまで配置する

# Then it is taken away.
t1302797a = その後、削除されます。

# Replace it, keeping the old one
tc95f7291 = 置き換えて、古いファイルを残す

# As {path}
tfb10a76a = { $path } として

# Replace it
t1e17fc0c = 置き換える

# The one there now is gone.
t7fa127b9 = 現在のファイルは失われます。

# Replace the file there until the tab closes
t7e646019 = そこにあるファイルをタブを閉じるまで置き換える

# The one there now is set aside, and comes back when the tab closes.
t8c121382 = 現在のファイルは別名で退避され、タブを閉じると元に戻ります。

# {path} is there already…
td716b366 = { $path } はすでに存在します…

# Place at {path}…
tdcc97a76 = { $path } に配置…

# Placed {name} at {path} until the tab closes.
t59328aae = { $name } を { $path } にタブを閉じるまで配置しました。

# Placed {name} at {path}.
tfce33e2b = { $name } を { $path } に配置しました。

# Took away {n} config file left here from before. | Took away {n} config files left here from before.
ta674430e =
    { $n ->
       *[other] 以前のセッションが残した設定ファイル { $n } 件を削除しました。
    }

# Left {path} as it is: it changed since it was placed.
tccbb9d92 = { $path } はそのままにしました：配置後に変更されています。

# Kept encrypted as a config file, for this host, up to {max} KB.
tf7742770 = このホスト用の設定ファイルとして暗号化して保存します（最大 { $max } KB）。

# A file on {host} to keep in the vault
t63904f7b = 保管庫に保存する { $host } 上のファイル

# Kept {path} in the vault: see Settings › Config files.
t8589664d = { $path } を保管庫に保存しました：設定 › 設定ファイル をご覧ください。

# Removing the config files placed…
tbd123099 = 配置した設定ファイルを削除しています…

# shellwing {plan} is yours on this device.
t747af1aa = このデバイスで shellwing { $plan } が使えるようになりました。

# The license key is removed from this device.
t30d0a5c0 = このデバイスからライセンスキーを削除しました。

# The vault is not open: open it to keep a license key.
tf741233b = 保管庫が開いていません。ライセンスキーを保存するには開いてください。

# Cannot keep the license key: {e}
t38dd3fb5 = ライセンスキーを保存できません: { $e }

# Open a tab first
t6460fddf = 先にタブを開いてください

# Connect first
t0b55252f = 先に接続してください

# Notes for {host}
ta77bd589 = { $host } のノート

# Notes · {category}
tbb112cdf = ノート · { $category }

# The window closed.
t26993482 = ウィンドウが閉じられました。

# its collection's settings for {names} wait until you allow them, on a tab to it
t3306232b = コレクションの { $names } の設定が、このホストへのタブで許可されるのを待っています

# Stop and close
tb789bdac = 停止して閉じる

# Close the tab?
tc626ae98 = タブを閉じますか？

# It is still running: closing stops it on the hosts it has not ended on.
t853369a2 = まだ実行中です。閉じると、まだ終了していないホストでは停止されます。

# the system's package manager
t11465c20 = システムのパッケージマネージャー

# the App Store
ta8cbd72e = App Store

# the Microsoft Store
t1df799a1 = Microsoft Store

# shellwing {version} is out: {by} updates it ({command}).
t270e30ba = shellwing { $version } が公開されました：{ $by } でアップデートします（{ $command }）。

# shellwing {version} is out: {by} updates it.
t34c8e3f2 = shellwing { $version } が公開されました：{ $by } でアップデートします。

# No folder to download to.
t2bfc1370 = ダウンロード先のフォルダーがありません。

# shellwing {version} is ready: it is installed when you quit, or now with Restart.
t4cc4357e = shellwing { $version } の準備ができました: 終了時にインストールされます。今すぐなら「再起動」を押してください。

# Restart to update
tbbbbda26 = 再起動して更新

# Update available
t676409df = アップデートがあります

# Downloading… {got} of {total}
taee668c2 = ダウンロード中… { $got } / { $total }

# Downloading… {got}
t4873b921 = ダウンロード中… { $got }

# New host…
t13806b73 = 新しいホスト…

# Manage access…
t4003f650 = アクセス権を管理…

# Give its key…
t5f2231e7 = 鍵を渡す…

# Secrets to change…
tdba41f83 = 変更するシークレット…

# shellwing reads your SSH config and keys from this folder, and adds the hosts you trust to known_hosts.
tca1caced = shellwing はこのフォルダから SSH の設定と鍵を読み込み、信頼したホストを known_hosts に追加します。

# shellwing syncs your vault through this folder.
t43080182 = shellwing はこのフォルダを通して保管庫を同期します。

# shellwing keeps session logs in this folder.
t376f3374 = shellwing はセッションログをこのフォルダに保存します。

# shellwing copies your hosts, settings and vault from this folder, shellwing.app's. shellwing.app keeps them too.
tf6a02287 = shellwing はこのフォルダ（shellwing.app のもの）からホスト、設定、保管庫をコピーします。shellwing.app 側にも残ります。

# Copied. Quit shellwing and open it again: it opens with the vault from shellwing.app.
t3d64bce0 = コピーしました。shellwing を終了してもう一度開くと、shellwing.app の保管庫で起動します。

# Copied, without its key: quit shellwing and open it again, then open the vault with its passphrase or recovery key.
tc0528c95 = 鍵なしでコピーしました。shellwing を終了してもう一度開き、パスフレーズまたは復旧キーで保管庫を開いてください。

# Over SSH only
t14e43465 = SSH のみ

# Snippets · {category}
t85f58d76 = スニペット · { $category }

# Enter · Alt+Enter: {n} pane | Enter · Alt+Enter: {n} panes
t3bbceccc = Enter · Alt+Enter：{ $n } 個のペイン

# Snippet library…
tff254ce3 = スニペットライブラリ…

# {n} ready command to add | {n} ready commands to add
t134e12f0 =
    { $n ->
       *[other] 追加できるコマンド { $n } 件
    }

# Open a tab first · Alt+Enter: add…
tcd0bb8f7 = 先にタブを開いてください · Alt+Enter：追加…

# Enter types it · Alt+Enter: add…
t7556b445 = Enter で入力 · Alt+Enter：追加…

# Library · {tool}
t8f5c1ee7 = ライブラリ · { $tool }

# Open a tab first: a snippet runs in the focused pane.
t45260fd2 = 先にタブを開いてください。スニペットは選択中のペインで実行されます。

# in this pane
t57139bb8 = このペインで

# in {n} pane | in {n} panes
tca97c422 = { $n } 個のペインで

# {snippet} · {panes} · {name} ({at} of {total})
t6748f755 = { $snippet } · { $panes } · { $name }（{ $at } / { $total }）

# Will run
teaaf5750 = 実行内容

# An environment this needs was deleted: edit the snippet.
tb37e7456 = このスニペットが必要とする環境が削除されました。スニペットを編集してください。

# loaded: Enter loads it again
t1a97d76a = 読み込み済み: Enter で再度読み込みます

# Split the tab first: there is one pane to type in.
t72699bd1 = 先にタブを分割してください。入力先のペインが 1 つしかありません。

# Close the pane?
tf2b43783 = ペインを閉じますか？

# The connection to {one} is open; closing ends it.
t7958d376 = { $one } への接続が開いています。閉じると切断されます。

# {n} connection is open; closing ends it. | {n} connections are open; closing ends them.
tbac763bb = { $n } 件の接続が開いています。閉じると切断されます。

# Not allowed: {e}
t839d4e8b = 許可できません: { $e }

# Cannot open a terminal: {e}
t3ffc1c98 = ターミナルを開けません：{ $e }

# shellwing cannot lock here: this system has no way to ask that it is you.
t222eeef4 = ここでは shellwing をロックできません。このシステムには本人確認の手段がありません。

# A connection is open; quitting closes it.
tf3732b18 = 接続が開いています。終了すると切断されます。

# {n} connection is open; quitting closes it. | {n} connections are open; quitting closes them.
td41065cb = { $n } 件の接続が開いています。終了すると切断されます。

# Restart
t2f44ed8c = 再起動

# Restart to install the update?
tdab4b0cf = 再起動してアップデートをインストールしますか？

# Quit shellwing?
tfa31f588 = shellwing を終了しますか？

# Syncing the notes before quitting…
tb66945de = 終了する前にノートを同期しています…

# Choose a host on the left to connect.
tf7759ebb = 左のホストを選んで接続してください。

# Unlock the vault…
tdf659182 = 保管庫のロックを解除…

# Snippets, environments and config files are in it.
t1646a763 = スニペット、環境、設定ファイルはこの中にあります。

# Another tab to {title}
ta46c00f0 = 別のタブで { $title } に接続

# Split right, to {title}
tef0930dc = 右に分割して { $title } に接続

# Split down, to {title}
tfe6ae2e4 = 下に分割して { $title } に接続

# Close the tab
t1c6c1637 = タブを閉じる

# Stop typing in every pane
tfa86f71a = すべてのペインへの入力を停止

# Type in every pane of this tab
t047bdf97 = このタブのすべてのペインに入力

# All {count} tabs, by host…
t4780291e = 全 { $count } 個のタブ（ホスト別）…

# Find in {title}…
t9f86553f = { $title } 内を検索…

# Save the output of {title} as text…
t8947128e = { $title } の出力をテキストとして保存…

# Save the output of {title} as HTML, with colors…
t1c2d8b8c = { $title } の出力を色付きの HTML として保存…

# Stop logging {title}
t87730020 = { $title } のログ記録を停止

# Log {title} to a file
t2f1b2b25 = { $title } をファイルに記録

# Hide the files
td567c539 = ファイルを隠す

# Files on {title}
t13c5bc91 = { $title } のファイル

# Forward a port through {title}…
t9f033387 = { $title } 経由でポートをフォワード…

# Unload environment: {names}
tbe80f7b5 = 環境の読み込みを解除: { $names }

# Run on hosts…
t8ceaeff0 = ホストで実行…

# Change theme…
t85a401b4 = テーマを変更…

# Hide the host list
td7560c88 = ホスト一覧を隠す

# Show the host list
t4754a8f9 = ホスト一覧を表示

# Saved passwords and passphrases…
tdfc17c92 = 保存済みのパスワードとパスフレーズ…

# Lock the vault
tc05449a1 = 保管庫をロック

# Lock shellwing
ta4580143 = shellwing をロック

# Sync now with {place}
t8aad97ad = { $place } と今すぐ同期

# Secrets to change in {name}…
t6dbdbc5f = { $name } で変更するシークレット…

# Somebody who lost access could read them
t19bcc0de = アクセスを失ったユーザーが読めたもの

# Manage access to {name}…
t56bf0afe = { $name } のアクセス権を管理…

# Who may connect, edit or manage it
t63fb49f5 = 接続・編集・管理できるユーザー

# Give the key of {name}…
t57ffca8e = { $name } の鍵を渡す…

# To the people granted it who wait for it
tee158d1d = アクセスを許可され、鍵を待っているユーザーへ

# Sync passwords with a folder…
t74de6b57 = フォルダとパスワードを同期…

# Sync passwords with a server…
tc73a9bf6 = サーバーとパスワードを同期…

# Restart to install shellwing {version}
taadea299 = 再起動して shellwing { $version } をインストール

# shellwing {version} is out…
tab699ac8 = shellwing { $version } が公開されました…

# Check for updates
t70ad7706 = アップデートを確認

# New group…
t2c0113fa = 新しいグループ…

# Undo import from {app}
t971f8deb = { $app } からのインポートを取り消す

# Edit host {name}…
te6b404e6 = ホスト { $name } を編集…

# Edit hosts.toml
tbfa1762c = hosts.toml を編集

# Edit config.toml
tf108a14d = config.toml を編集

# No snippet for this host: add one in Settings › Snippets.
tdd2847bb = このホスト用のスニペットがありません: 設定 › スニペット で追加してください。

# No config file for this host: add one in Settings › Config files.
t4b38a37d = このホスト用の設定ファイルがありません: 設定 › 設定ファイル で追加してください。

# No environment for this host: add one in Settings › Environments.
t1b95315b = このホスト用の環境がありません: 設定 › 環境 で追加してください。

# This host uses the theme `{t}` from hosts.toml; change it there.
td55512c8 = このホストは hosts.toml のテーマ `{ $t }` を使っています。そちらで変更してください。

# Synced {n} change from other devices. | Synced {n} changes from other devices.
tffe9e6a0 = 他のデバイスから { $n } 件の変更を同期しました。

# A note was changed on two devices: the other version is kept as {title}.
t9024ea9c = ノートが 2 台のデバイスで変更されました。もう一方の版は { $title } として残してあります。

# {n} note was changed on two devices: the other version is kept beside it. | {n} notes were changed on two devices: the other versions are kept beside them.
tbe970732 = { $n } 件のノートが 2 台のデバイスで変更されました。もう一方の版はそれぞれ隣に残してあります。

# Somebody lost access to {name}: its key is replaced. Change what they could read: Secrets to change in {name}, in the palette.
t6b22b8e8 = { $name } へのアクセスを失ったユーザーがいます：鍵は置き換えられました。そのユーザーが読めたものを変更してください：パレットの「{ $name } で変更するシークレット」から。

# Somebody lost access to {name}: its key is replaced.
t189f91dc = { $name } へのアクセスを失ったユーザーがいます：鍵は置き換えられました。

# Another device started over at {place}: this device stopped syncing there. Connect again in Settings › Sync to join the vault there.
tc6181798 = 別のデバイスが { $place } で最初からやり直しました。このデバイスはそこへの同期を止めました。設定 › 同期 でもう一度接続すると、そこにある保管庫に参加できます。

# Sync: {e}
t8cb8c8c3 = 同期：{ $e }

# The other device refused to let this one in.
t1d4ed983 = もう一方のデバイスが、このデバイスの参加を拒否しました。

# No device let this one in within 10 minutes. Ask again, or use the recovery key.
t410f845d = 10 分以内にこのデバイスの参加を承認したデバイスはありませんでした。もう一度依頼するか、復旧キーを使ってください。

# Pairing: {e}
te7df26f8 = ペアリング：{ $e }

# Let {device} into this vault?
tfab743ab = { $device } をこの保管庫に参加させますか？

# It gets everything the vault holds: passwords, keys, snippets and hosts. Approve only if {device} shows the code {code}.
tc6029096 = 保管庫の内容（パスワード、鍵、スニペット、ホスト）がすべて共有されます。{ $device } にコード { $code } が表示されている場合のみ承認してください。

# Approve
te6edf55a = 承認

# The vault is locked
t78b7a6ee = 保管庫がロックされています

# Its passphrase opens it, or its recovery key (13 groups of four). Esc leaves it locked: Unlock the vault, in the palette, asks again.
t5eb207c8 = パスフレーズまたは復旧キー（4 文字 × 13 グループ）で開けます。Esc でロックしたままにします。パレットの「保管庫のロックを解除」で再度尋ねます。

# The system keychain lost the vault's key
t444b9525 = システムのキーチェーンから保管庫の鍵が失われました

# Its recovery key (13 groups of four) opens it, and puts the key back in the keychain.
ta628efeb = 復旧キー（4 文字 × 13 グループ）で開くと、鍵がキーチェーンに戻されます。

# {name} is asking
ta753cd6b = { $name } の認証を待っています

# Or type the passphrase here.
tb78be92d = またはここにパスフレーズを入力してください。

# The vault's passphrase, or its recovery key
t81044cdb = 保管庫のパスフレーズ、または復旧キー

# The recovery key
tbaa8dc18 = 復旧キー

# The vault is open.
t3773d56a = 保管庫を開きました。

# Not opened that way: {e}
t7693053c = その方法では開けませんでした：{ $e }

# Type it again
ta4c19926 = もう一度入力

# To be sure of it.
te7d01782 = 確認のためです。

# There is no system keychain to keep the vault's key
t04970b55 = 保管庫の鍵を保存するシステムのキーチェーンがありません

# A passphrase keeps it instead: you type it when shellwing starts. At least {min} characters. Esc: no saved passwords, keys or sync this time.
t2fd0f1b3 = 代わりにパスフレーズで保護します。shellwing の起動時に入力します。{ $min } 文字以上。Esc：今回はパスワードの保存、鍵、同期を使いません。

# A passphrase for the vault
t25841dd8 = 保管庫のパスフレーズ

# It opens the vault where the system keychain cannot. At least {min} characters.
tf7ebf632 = システムのキーチェーンが使えない場合に保管庫を開きます。{ $min } 文字以上。

# Easy to guess: strength {strength} of 4
tfef8d16e = 推測されやすいパスフレーズです：強度 { $strength } / 4

# Someone with this computer's files could find it and open the vault. Type it again to keep it, or type a stronger one instead: several unrelated words work well.
t1c53c624 = このコンピューターのファイルを入手した人が突き止めて、保管庫を開けるおそれがあります。このまま使う場合はもう一度入力し、別のものにする場合はより強いものを入力してください。無関係な単語を複数並べると効果的です。

# For this computer only
t74f54351 = このコンピューター専用

# It keeps the vault's key here, and never leaves it. What syncs is sealed with other keys: the recovery key, and the sync passphrase if one is set.
t2b0ec831 = 保管庫の鍵をこのコンピューターで守るもので、外に出ることはありません。同期されるデータは別の鍵で封印されます：復旧キーと、設定されていれば同期パスフレーズです。

# A passphrase
tf2500b30 = パスフレーズ

# That does not open it: {e}.
tdcd34ef8 = これでは開けません：{ $e }。

# The vault stays locked: {e}
t05ea3b39 = 保管庫はロックされたままです：{ $e }

# Too short: at least {min} characters.
tff7b3675 = 短すぎます。{ $min } 文字以上にしてください。

# The two were not the same.
t60aece29 = 2 つが一致しません。

# Recovery key
t02904a59 = 復旧キー

# Enter copies
t4cc7b1ae = Enter でコピー

# Write this key down and keep it safe.
t86925e9b = このキーを書き留めて、安全な場所に保管してください。

# It opens the vault if the passphrase is forgotten; Settings › Vault shows it again.
t1de04861 = パスフレーズを忘れた場合に保管庫を開けます。設定 › 保管庫 で再表示できます。

# The vault is ready; its passphrase keeps it.
t41eb3235 = 保管庫の準備ができました。パスフレーズで保護されています。

# The passphrase opens the vault too now.
tb612b2c2 = パスフレーズでも保管庫を開けるようになりました。

# No passphrase set: {e}
t41c038bf = パスフレーズを設定できませんでした：{ $e }

# A passphrase that joins new devices
tde75a705 = 新しいデバイスを参加させるパスフレーズ

# Typed on a new device that syncs the same folder, instead of the recovery key. Anyone who can read the folder can try to guess it: four or more unrelated words, at least {min} characters.
t703339bb = 同じフォルダと同期する新しいデバイスで、復旧キーの代わりに入力します。フォルダを読める人は誰でも推測を試せるため、互いに無関係な 4 語以上、{ $min } 文字以上にしてください。

# A sync passphrase
ta0a73805 = 同期パスフレーズ

# {place} lets a passphrase join its vault
t2ac4c55f = { $place } ではパスフレーズで保管庫に参加できます

# The one set on a device that syncs (Settings › Sync). Secrets saved here are kept and merged.
t14a40721 = 同期中のデバイスで設定したもの（設定 › 同期）。ここに保存されたシークレットは保持され、統合されます。

# The sync passphrase
t9fb2f5f5 = 同期パスフレーズ

# Too easy to guess (strength {strength} of 4; 3 is needed). Several unrelated words work well.
tb51562c6 = 推測されやすすぎます（強度 { $strength } / 4。3 以上が必要です）。無関係な単語を複数並べると効果的です。

# Not set: this device does not sync.
t3aadb1e5 = 未設定：このデバイスは同期していません。

# Setting the sync passphrase…
tbf6d3ccf = 同期パスフレーズを設定中…

# New devices can join with the sync passphrase now.
t2bd178bc = 新しいデバイスが同期パスフレーズで参加できるようになりました。

# Not set: {e}
t8229a0e7 = 設定できませんでした：{ $e }

# Joining…
taa884c51 = 参加中…

# Cannot join: {e}
t6d9d6813 = 参加できません：{ $e }

# Approve it on a device that syncs
t70c052c8 = 同期中のデバイスで承認

# That device asks whether to let this one in; you check both show the same code.
tb533a5e4 = そのデバイスで、このデバイスの参加を許可するか確認されます。両方に同じコードが表示されていることを確かめてください。

# Type the recovery key
te9ca27fa = 復旧キーを入力

# The 13 groups of four from when syncing started.
t23f96b77 = 同期を開始したときに表示された 4 文字 × 13 グループ。

# Type the sync passphrase
t8cd53b17 = 同期パスフレーズを入力

# The one a device that syncs set to let new devices join.
taf23bf2b = 同期中のデバイスで、新しいデバイスの参加用に設定したもの。

# Start over here
taae11fcb = ここで最初からやり直す

# Delete the vault there, for every device, and sync this one instead.
t2f052f15 = そこにある保管庫をすべてのデバイスについて削除し、代わりにこの保管庫を同期します。

# {folder} holds a vault from another device: join it
t3ef84906 = { $folder } には別のデバイスの保管庫があります：参加する

# It is deleted for every device. The devices that sync there stop syncing, and join the vault from here again. What each device holds stays on it.
t4724ef65 = すべてのデバイスについて削除されます。そこへ同期しているデバイスは同期を止め、ここから保管庫にもう一度参加します。各デバイスにあるものはそのまま残ります。

# Delete and start over
t09c44b27 = 削除して最初からやり直す

# Delete the vault at {place}?
tf1213c1e = { $place } の保管庫を削除しますか?

# Starting over…
t977f653f = 最初からやり直し中…

# Cannot sync: {e}
td3aecb42 = 同期できません：{ $e }

# Code {code}
t0e7c074b = コード { $code }

# {device} asks whether to let this device in. Approve there if it shows this same code.
t24c15ff5 = { $device } がこのデバイスの参加を許可するか確認しています。同じコードが表示されていれば、そちらで承認してください。

# Waiting for a device that syncs
t6e41520f = 同期中のデバイスを待っています

# Open shellwing on a device that syncs this folder: it asks whether to let this one in. Esc cancels.
ted2b04ee = このフォルダと同期しているデバイスで shellwing を開くと、このデバイスの参加を許可するか確認されます。Esc でキャンセルします。

# Sync with this folder
t8eb0599a = このフォルダと同期

# Cannot keep the password: {e}
tcf7fa2ce = パスワードを保存できません：{ $e }

# it is still opening
tdc19bf2a = まだ開いている途中です

# Cannot sync: the vault: {why}.
tad5847da = 同期できません。保管庫：{ $why }。

# This vault synced with another Microsoft account here
t2a5f6a77 = この保管庫はここで別の Microsoft アカウントと同期していました

# Your devices sync through one Microsoft account's OneDrive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t09c91085 = デバイスは 1 つの Microsoft アカウントの OneDrive を通じて同期します。以前使ったアカウントのつもりなら、そちらでサインインしてください。{ $account } は別のアカウントで、ほかのデバイスはそこにありません。

# Not connected: another Microsoft account.
teaa1105d = 接続されていません。別の Microsoft アカウントです。

# This vault synced with another Dropbox account here
t6eac4fcd = この保管庫はここで別の Dropbox アカウントと同期していました

# Your devices sync through one Dropbox account. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t6eefe9fd = デバイスは 1 つの Dropbox アカウントを通じて同期します。以前使ったアカウントのつもりなら、そちらでサインインしてください。{ $account } は別のアカウントで、ほかのデバイスはそこにありません。

# Not connected: another Dropbox account.
t50118333 = 接続されていません。別の Dropbox アカウントです。

# This vault synced with another Google account here
t034ab2ca = この保管庫はここで別の Google アカウントと同期していました

# Your devices sync through one Google account's Drive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t081948c0 = デバイスは 1 つの Google アカウントのドライブを通じて同期します。以前使ったアカウントのつもりなら、そちらでサインインしてください。{ $account } は別のアカウントで、ほかのデバイスはそこにありません。

# Not connected: another Google account.
t49ca10e8 = 接続されていません。別の Google アカウントです。

# Use {account}
t6031bd93 = { $account } を使う

# Connecting to {place}…
tea99befd = { $place } に接続中…

# What the vault keeps there is encrypted, but anyone can see how many hosts it holds and when your devices sync. A private repository is safer.
t5376e59a = 保管庫がそこに置くデータは暗号化されていますが、ホストの数やデバイスが同期するタイミングは誰でも見ることができます。プライベートリポジトリのほうが安全です。

# Use another repository
tbbd1ade5 = 別のリポジトリを使う

# Anyone can read this repository
t8df04abb = このリポジトリは誰でも読めます

# Not connected: anyone can read this repository.
t649a5b7d = 接続されていません。このリポジトリは誰でも読めます。

# Connecting…
t4d2cf951 = 接続中…

# The vault: {why}.
t775cecf8 = 保管庫：{ $why }。

# Joined: this device syncs with {place}.
t8992145b = 参加しました。このデバイスは { $place } と同期します。

# Cannot save where the vault syncs: {e}
t7eec807c = 保管庫の同期先に保存できません：{ $e }

# {folder} holds a vault from another device.
tccddb8cb = { $folder } には別のデバイスの保管庫があります。

# Type its recovery key to share it. Secrets saved here are kept and merged.
t7915bff9 = 共有するには、その復旧キーを入力してください。ここに保存されたシークレットは保持され、統合されます。

# That recovery key does not open it.
t2418fa69 = この復旧キーでは開けません。

# Check each group of four; letters and case do not need to be exact.
t6a984230 = 各グループの 4 文字を確認してください。紛らわしい文字や大文字・小文字は厳密でなくてもかまいません。

# Recovery key: XXXX-XXXX-…
t931d6f73 = 復旧キー：XXXX-XXXX-…

# Connected
t7bf69370 = 接続済み

# Other hosts · connected first
t63758b2c = その他のホスト · 接続済みを先頭に表示

# Install {key} on…
t80b2a794 = { $key } のインストール先…

# {key} goes on here once connected.
t02f786c3 = 接続すると、ここに { $key } がインストールされます。

# no config directory
t33e2c7cb = 設定ディレクトリがありません

# {host} signs in with {key} from now on.
t054dfae0 = 今後 { $host } は { $key } でサインインします。

# Cannot edit hosts.toml: {e}
t917924da = hosts.toml を編集できません：{ $e }

# Saved {name}.
t966c9f6d = { $name } を保存しました。

# Collections need syncing with a shellwing server.
t2c569ab8 = コレクションには shellwing サーバーとの同期が必要です。

# Cannot list who waits: {e}
t27666c65 = 鍵を待っているユーザーを一覧表示できません：{ $e }

# Fingerprint {fingerprint}: compare it with the one on their Profile page, then give.
te5720513 = フィンガープリント { $fingerprint }：相手のプロフィールページにあるものと照合してから渡してください。

# Suspended in the organization: they can have it once they are back.
t52d41370 = 組織で利用停止中：復帰すれば受け取れます。

# Has no encryption key yet: they sync the shellwing app with the server once.
t7c7319f3 = 暗号化の鍵がまだありません：相手が shellwing アプリをサーバーと一度同期する必要があります。

# Everybody with access holds the key.
td9e661ee = アクセス権のある全員が鍵を持っています。

# Give the key of {name} to whom?
t2cdda213 = { $name } の鍵を誰に渡しますか？

# Cannot read who has access: {e}
t5566362d = アクセスできるユーザーを読み込めません：{ $e }

# {permission}, a group
t7a59c6dc = { $permission }（グループ）

# Grant somebody…
td007775d = アクセス権を付与…

# A person or a group of the organization
tf1974207 = 組織のユーザーまたはグループ

# Who has access to {name}
t7a73df49 = { $name } にアクセスできるユーザー

# Owner: has Manage already
t430fba35 = 所有者：すでに「管理」があります

# Suspended: has it once active again
td816223c = 利用停止中：再び有効になると付与されます

# A group: everybody in it
t185fe798 = グループ：所属する全員

# Everybody of the organization has access already.
t65fbe8e5 = 組織の全員がすでにアクセスできます。

# Grant {name} to whom?
tc1a460bb = { $name } へのアクセス権を誰に付与しますか？

# {detail} · now
t9ca9aebd = { $detail } · 現在

# Take access away
t095b309e = アクセス権を取り消す

# The collection gets a new key, which they never have
tf16d52b6 = コレクションには新しい鍵が設定され、相手がそれを持つことはありません

# What may {who} do in {name}?
tcfce5912 = { $who } は { $name } で何ができますか？

# {who} no longer has access to {name}.
tc39eb663 = { $who } は { $name } にアクセスできなくなりました。

# {who} has {permission} on {name} now.
tf84e42da = { $who } に { $name } の「{ $permission }」が付与されました。

# {who} has {permission} on {name}. Give them its key once they wait for it: Give the key of {name}, in the palette.
t73393a50 = { $who } に { $name } の「{ $permission }」があります。相手が鍵を待つようになったら渡してください：パレットの「{ $name } の鍵を渡す」から。

# Access was not changed: {e}
tdf3aeb2c = アクセス権は変更されませんでした：{ $e }

# All changed: take this list away
tc0346301 = すべて変更済み：このリストを削除

# Change each where it is used, then here in the collection.
t4e94b74c = それぞれ使用している場所で変更してから、ここのコレクションで変更してください。

# Somebody who lost access to {name} could read these: change them
t4bd96d3f = { $name } へのアクセスを失ったユーザーがこれらを読めました：変更してください

# {name} has the key of {collection} now.
t4dd83f7b = { $name } が { $collection } の鍵を持つようになりました。

# The key was not given: {e}
t9260982f = 鍵を渡せませんでした：{ $e }

# Saved the group {name}.
t58507cbd = グループ { $name } を保存しました。

# Deleted the group {name}.
t2dbe70db = グループ { $name } を削除しました。

# Imported {n} host from {app}. | Imported {n} hosts from {app}.
t57e0e370 = { $app } から { $n } 件のホストをインポートしました。

# {n} left out. | {n} left out.
t96ae7881 = { $n } 件を除外しました。

# The palette can undo it.
t21bfdf84 = パレットから取り消せます。

# The import from {app} is undone.
t5f37b9b7 = { $app } からのインポートを取り消しました。

# Session logs need Plus.
t02e04eec = セッションログには Plus が必要です。

# Port 8080 here reaches localhost:80 as the server sees it.
t51796bc3 = ここのポート 8080 が、サーバーから見た localhost:80 につながります。

# Port 9000 on the server reaches localhost:3000 here.
t79226dc9 = サーバーのポート 9000 が、ここの localhost:3000 につながります。

# A SOCKS proxy on port 1080 here; connections go out from the server.
t8be5905e = ここのポート 1080 で SOCKS プロキシを提供します。接続はサーバーから発信されます。

# For this tab, until it is closed
tfe049b9e = このタブのみ（閉じるまで）

# To forward on every connection, add it to the host's forward list in hosts.toml.
te97c1f00 = 接続のたびにフォワードするには、hosts.toml でホストのフォワード一覧に追加してください。

# Syncing. Write this key down and keep it safe.
t967ce868 = 同期中です。このキーを書き留めて、安全な場所に保管してください。

# The key of the synced vault.
te0a56fe7 = 同期された保管庫の鍵です。

# Another device needs it to join; it also opens the vault if this device is lost.
ta32e11fd = 別のデバイスを参加させるときに必要です。このデバイスを紛失した場合にも保管庫を開けます。

# the vault is still opening
t0cf7277a = 保管庫がまだ開いている途中です

# No saved passwords: {why}.
tf97d3647 = 保存済みのパスワードを使えません：{ $why }。

# Password for {target}
t2cd4c302 = { $target } のパスワード

# Enter to forget
t7512451f = Enter で消去

# Passphrase of {key_path}
t328fcceb = { $key_path } のパスフレーズ

# Cannot read the vault: {e}
taee646ba = 保管庫を読み込めません：{ $e }

# Nothing saved yet: after a password works, the pane offers to save it.
t586cd916 = まだ保存されていません。パスワードで接続できると、ペインで保存を提案します。

# Pairing cancelled.
t9bf01ace = ペアリングをキャンセルしました。

# Cannot take the list away: {e}
t65900621 = リストを削除できません：{ $e }

# Forgotten.
te8ff7bb9 = 消去しました。

# Theme: {name}
ted8446cd = テーマ：{ $name }

# Cannot read the key: {e}
t744465b3 = 鍵を読み込めません：{ $e }

# the system keychain does not hold the vault's key: without a passphrase, only the recovery key would open it
td554dbfe = システムのキーチェーンに保管庫の鍵がありません。パスフレーズがないと、復旧キーでしか開けなくなります

# The vault opens with the system keychain alone now.
t5426fdee = 保管庫はシステムのキーチェーンだけで開くようになりました。

# Passphrase kept: {e}.
tcc4fe4d2 = パスフレーズは保持されています：{ $e }。

# Presence
t834965a4 = 本人確認

# {name} opens the vault now, as its passphrase does.
t30f109d1 = パスフレーズと同様に、{ $name } で保管庫を開けるようになりました。

# {name} no longer opens the vault.
t92f8fdac = { $name } では保管庫を開けなくなりました。

# The vault is locked.
tc91b8040 = 保管庫をロックしました。

# The vault cannot lock: the system keychain opens it, or it has no passphrase.
t2e6801fd = 保管庫をロックできません。システムのキーチェーンで開く設定か、パスフレーズが設定されていません。

# The vault's key is out of the system keychain: each start asks for the passphrase.
tc8dd0fb9 = 保管庫の鍵をシステムのキーチェーンから削除しました。起動のたびにパスフレーズを尋ねます。

# The key stays in the keychain: {e}.
tdbb24cfc = 鍵はキーチェーンに残っています：{ $e }。

# New devices join with the recovery key, or by approving them.
t4b5eba19 = 新しいデバイスは、復旧キーまたは承認によって参加します。

# Not stopped: {e}
t3ea0b584 = 停止できませんでした：{ $e }

# The system keychain keeps the vault's key now.
tbdfd4327 = 保管庫の鍵をシステムのキーチェーンに保存しました。

# Stopped syncing. What is there and the secrets here are kept.
t4ba0ed42 = 同期を停止しました。同期先のデータとこのデバイスのシークレットは保持されます。

# Cannot create the file: {e}
te92446ce = ファイルを作成できません：{ $e }

# No config directory.
t16df9b1f = 設定ディレクトリがありません。

# The vault locked: {n} minute without use. | The vault locked: {n} minutes without use.
t9abc648a = { $n } 分間使用されなかったため、保管庫をロックしました。

# Passwords cannot be saved: {p}
t1ce3459e = パスワードを保存できません：{ $p }

# this computer
t7d16e2ca = このコンピュータ

# Local terminal
t50537e20 = ローカルターミナル

# Typing goes to {listening} of {n} pane. Click a pane's badge to leave it out or bring it back. | Typing goes to {listening} of {n} panes. Click a pane's badge to leave it out or bring it back.
t3023d2ae = 入力は { $n } 個中 { $listening } 個のペインに送られます。ペインのバッジをクリックすると、除外または再追加できます。

# Stop ({keys})
t6ae11828 = 停止（{ $keys }）

# This computer
tfa0d176a = このコンピュータ

# Favorites
t7c2c53ba = お気に入り

# read only
t0d7ec241 = 読み取り専用

# waiting for its key
tb827ed42 = 鍵待ち

# Shared · {org}
t280d0e57 = 共有 · { $org }

# Shared
teb0bbef4 = 共有

# find a host, connect, run an action
t4b795631 = ホストの検索、接続、アクションの実行

# a new tab
t8ed35e75 = 新しいタブ

# close the tab
teb891a97 = タブを閉じる

# next tab
ta7702de7 = 次のタブ

# go to a tab
tf70ede40 = タブに移動

# show or hide the host list
t9489dcc2 = ホスト一覧の表示/非表示

# Choose a host on the left to connect
t8354c717 = 左のホストを選んで接続

# or press {keys} to find one, or to connect to user@host
t4f67c373 = または { $keys } を押してホストを検索するか、user@host に接続

# Added by {client}, {date}
t54bde893 = { $client } が追記、{ $date }

# Connects to its hosts; cannot change them
t316bd4ec = ホストに接続できます（変更はできません）

# Changes its hosts
t8d9014d3 = ホストを変更できます

# Manage
td7aff116 = 管理

# Edits, grants access and gives the key
t7c52884e = 編集、アクセス権の付与、鍵の受け渡しができます

# Shared in {org}: everybody granted it sees its hosts, end-to-end encrypted.
t2b0a441e = { $org } で共有：アクセス権を持つ全員にホストが表示されます。エンドツーエンドで暗号化されます。

# Shared in an organization: everybody granted it sees its hosts, end-to-end encrypted.
tb7742f20 = 組織で共有：アクセス権を持つ全員にホストが表示されます。エンドツーエンドで暗号化されます。

# Runs a command on this computer to connect: {command}
tb315c6bd = 接続のためにこのコンピューターでコマンドを実行します: { $command }

# Goes through {hosts} first, as this computer knows them
t819b0018 = 先に { $hosts } を経由します（このコンピューターでの設定どおり）

# Forwards ports: {forward}
tde2adb5a = ポートを転送します: { $forward }

# Lets the host use your ssh-agent while connected
t848bef88 = 接続中、ホストにあなたの ssh-agent を使わせます

# Lets its programs open windows here and read your keyboard (trusted X11)
ted3d4c0e = そのプログラムにここでウィンドウを開かせ、キーボード入力を読ませます（信頼された X11）

# Lets its programs open windows here (X11)
t7d003faa = そのプログラムにここでウィンドウを開かせます（X11）

# Takes the host's key the first time without asking you
tbda4f1d9 = 初回はホストの鍵を確認なしで受け入れます

# Types a command into its shell once connected: {command}
t0a40f947 = 接続後にシェルへコマンドを入力します: { $command }

# Name: another host has this name.
tcf956656 = 名前：同じ名前のホストがすでにあります。

# Alias: another host uses this.
t6d4194b8 = エイリアス：別のホストが使用しています。

# The command is {size} KB; {max} KB at most.
ta78b9fbd = コマンドは { $size } KB です。最大 { $max } KB です。

# {name}: a name takes {max} characters at most.
t190cce46 = { $name }: 名前は最大 { $max } 文字です。

# {name} is {size} KB; a value takes {max} KB at most.
t8a0064ca = { $name } は { $size } KB です。値は最大 { $max } KB です。

# {count} variables; {max} at most.
t1c9f770c = 変数が { $count } 個あります。最大 { $max } 個です。

# The variables come to {size} KB; {max} KB at most.
tdbf76954 = 変数の合計は { $size } KB です。最大 { $max } KB です。

# The file is {size} KB; {max} KB at most.
tf2bc7ef2 = ファイルは { $size } KB です。最大 { $max } KB です。

# The note is {size} KB; {max} KB at most.
td5e1ea7c = ノートは { $size } KB です。最大 { $max } KB です。

# The image is {size} KB; {max} KB at most.
t7bb41ed9 = 画像は { $size } KB です。最大 { $max } KB です。

# The note's images come to {size} MB; {max} MB at most.
t085c57f3 = ノートの画像は合計 { $size } MB です。最大 { $max } MB です。

# Not an image that can be kept: a PNG or a JPEG.
tccae79a4 = 保存できる画像ではありません（PNG または JPEG）。

# The shell did not take the variables: it is not at its prompt, or not a POSIX shell (sh, bash, zsh).
ta1a9b215 = シェルが変数を受け取りませんでした。プロンプトの状態でないか、POSIX シェル（sh、bash、zsh）ではありません。

# It has no variables.
t0993a534 = 変数がありません。

# With the ones loaded, that comes to {size} KB; a shell takes {max} KB at most: unload one first.
t3883bd87 = 読み込み済みのものと合わせて { $size } KB になります。シェルは最大 { $max } KB です。先にどれかの読み込みを解除してください。

# Server
t6d7302f2 = サーバー

# Database
tf09430d8 = データベース

# Web
t72645431 = Web

# Container
tb23d4718 = コンテナ

# Firewall
tce907b11 = ファイアウォール

# Router
t922ed124 = ルーター

# Storage
t34eddf06 = ストレージ

# Home network
t674f73a8 = ホームネットワーク

# Compute
t5bc0161a = コンピュート

# Mail
t53707c4e = メール

# Desktop
t64215c53 = デスクトップ

# Bastion
tad4e4b8f = 踏み台

# Test
t2ffcbe05 = テスト

# Sync through a folder, WebDAV, S3, Git or a shellwing server; up to {count} hosts given to AI.
tdb330614 = フォルダ、WebDAV、S3、Git、shellwing サーバーで同期。AI に許可できるホストは { $count } 台まで。

# Sync through Google Drive, OneDrive, iCloud and Dropbox too, and AI and session logs without limits.
t6ac3c7f4 = Google Drive、OneDrive、iCloud、Dropbox でも同期でき、AI とセッションログは無制限。

# Plus, with shellwing cloud.
tec960429 = Plus のすべてに shellwing cloud が加わります。

# Pro for an organization, by the person.
td589724e = 組織向けの Pro。1 人単位で契約します。

# Trial, until {day}
te47bf0ad = 試用期間、{ $day } まで

# Until {day}
t78539927 = { $day } まで

# Ended {day}: it keeps working until {until}.
taa03ef53 = { $day } に終了。{ $until } までは引き続き使えます。

# Ended {day}: Free since {since}.
t2339fb55 = { $day } に終了。{ $since } から Free です。

# This is not a valid shellwing license key.
tb120175c = 有効な shellwing のライセンスキーではありません。

# this device syncs with no shellwing server: connect one in Settings › Sync
t10561845 = このデバイスは shellwing サーバーと同期していません。設定 › 同期 で接続してください

# this device is not signed in to the server: connect again in Settings › Sync
t0ce953a7 = このデバイスはサーバーにサインインしていません。設定 › 同期 で再接続してください

# every host
t444612de = すべてのホスト

# changes arrive at once
tef9f1437 = 変更はすぐに届きます

# connecting; checked every minute meanwhile
t58ac831c = 接続中。それまでは毎分確認します

# checked every 30 seconds while open
t2933ae50 = 開いている間は30秒ごとに確認します

# busy; checked again in {n} minute | busy; checked again in {n} minutes
tb198727a =
    { $n ->
       *[other] 混雑中。{ $n } 分後に再確認します
    }

# checked every minute
tb90fdfdb = 毎分確認します

# its password is not saved on this device: connect again in Settings › Sync
td2fdfc60 = このデバイスにはパスワードが保存されていません。設定 › 同期 で再接続してください

# {title} (from {device})
t63a0d436 = { $title }（{ $device } から）

# {title} (from another device)
t0e55da75 = { $title }（別のデバイスから）

# hosts not synced: {e}
te7d5212e = ホストを同期できませんでした：{ $e }

# settings not synced: {e}
tf8592ea2 = 設定を同期できませんでした：{ $e }

# settings not written: {e}
t60f438b7 = 設定を書き込めませんでした：{ $e }

# hosts not written: {e}
t00f3a4eb = ホストを書き込めませんでした：{ $e }

# Where it goes: a file's path from / or from ~/, such as ~/.kube/config.
t37ca034c = 配置先：/ または ~/ から始まるファイルのパス（例：~/.kube/config）。

# Nothing is at {path}.
ta5cf42ea = { $path } には何もありません。

# This host is not one of yours to change.
t0f1f752a = このホストはあなたのものではないため、変更できません。

# This host runs a command after connecting: add tmux to it in the host's settings.
t0885207b = このホストは接続後にコマンドを実行します。ホストの設定で、そのコマンドに tmux を加えてください。

# They do not wait for its key any more.
tf982de37 = このユーザーはもう鍵を待っていません。

# Address: an address is needed.
t3f9c8dd7 = アドレス：アドレスが必要です。

# Address: no spaces.
t1a9d2c69 = アドレス：スペースは使えません。

# Alias: no spaces.
t240468fd = エイリアス：スペースは使えません。

# Port: 1 to 65535.
t48e7bff2 = ポート：1〜65535。

# User: no spaces.
t7b146164 = ユーザー：スペースは使えません。

# Key: choose a key.
t96503d0f = 鍵：鍵を選んでください。

# Keepalive: seconds, 0 to 3600 (0: none).
t868fa0cd = キープアライブ：秒数、0〜3600（0：なし）。

# Jump: a host cannot jump through itself.
tf5b576a7 = 踏み台：ホストは自分自身を経由できません。

# Forward {forward}: {e}
t575e8c34 = フォワード { $forward }：{ $e }

# the password for {target}
t33a923dd = { $target } のパスワード

# the passphrase of {path}
t847f4536 = { $path } のパスフレーズ

# A full-screen program is running: leave it, then try again.
t1dca493f = フルスクリーンのプログラムが動作中です。終了してからもう一度お試しください。

# iCloud did not send a sign-in back: sign in again.
t74f14cc8 = iCloud からサインインが返ってきませんでした。もう一度サインインしてください。

# Another device started over at {place}: this phone stopped syncing there. Connect again to join the vault there.
tcf615a6b = 別のデバイスが { $place } で最初からやり直しました。このスマートフォンはそこへの同期を止めました。もう一度接続すると、そこにある保管庫に参加できます。

# iCloud is not available here.
t7f6937e9 = ここでは iCloud を利用できません。

# The vault is locked: open it in Settings, under Vault.
t7c6654d9 = 保管庫はロックされています。設定の「保管庫」で開いてください。

# A native SSH client for iPhone, iPad, Android, Linux, macOS and Windows.
tbe5acf9e = iPhone、iPad、Android、Linux、macOS、Windows 向けのネイティブ SSH クライアント。

# Copied
t8dc21305 = コピーしました

# Unlock shellwing
t25d6e4bc = shellwing のロックを解除

# {biometry} or your passcode unlocks it.
t22b7de26 = { $biometry } またはパスコードでロックを解除できます。

# Your passcode unlocks it.
t22c93782 = パスコードでロックを解除できます。

# {n} session stays connected underneath. | {n} sessions stay connected underneath.
t8f2f0709 =
    { $n ->
       *[other] { $n } 件のセッションは裏で接続されたままです。
    }

# iCloud is restricted on this device.
tbb1215bb = このデバイスでは iCloud が制限されています。

# iCloud is not available right now: check that you are signed in, in the Settings app.
t5bc6f50e = 現在 iCloud を利用できません。設定アプリでサインインしているか確認してください。

# This device is not signed in to iCloud: sign in in the Settings app, then try again.
t5e3a886e = このデバイスは iCloud にサインインしていません。設定アプリでサインインしてから、もう一度お試しください。

# No config files yet: files kept in the vault (a kubeconfig, an .npmrc), placed on a host from a session.
t773e80be = 設定ファイルはまだありません。保管庫に保存するファイル（kubeconfig、.npmrc など）で、セッションからホストに配置します。

# stays
t6210bca9 = 残す

# Placed to stay
t326d488a = 配置後も残す

# Placed, it stays when the session ends.
t596dc3ba = 配置したファイルはセッション終了後も残ります。

# Placed, it is taken away when the session ends.
tcb169849 = 配置したファイルはセッション終了時に削除されます。

# Binary, {size}: kept as it is.
td3506722 = バイナリ（{ $size }）：そのまま保存されます。

# Replace from Files…
t910b03ca = 「ファイル」から置き換え…

# Only a text file can be imported here.
t94955dee = ここではテキストファイルのみインポートできます。

# Permissions: three digits from 0 to 7, such as 600.
tad710134 = パーミッション：0〜7 の数字 3 桁（例：600）。

# No config files for this host. Keep them in Library › Files.
t31aa06de = このホスト用の設定ファイルがありません。ライブラリ › ファイル で保存してください。

# Place a config file
t2bd139bb = 設定ファイルを配置

# Replace the one placed until the session ends
t72427900 = 配置済みのファイルをセッション終了まで置き換える

# Place it until the session ends
tf442be28 = セッション終了まで配置する

# Replace it until the session ends
t96406163 = セッション終了まで置き換える

# Cannot place {name}: {error}
t816e11b0 = { $name } を配置できません：{ $error }

# {name} is at {path} until the session ends.
t10182ed5 = { $name } をセッション終了まで { $path } に配置しました。

# {name} is at {path}.
t3b2e2230 = { $name } を { $path } に配置しました。

# If the vault syncs, it goes from your other devices too.
t3c800198 = 保管庫を同期している場合、ほかのデバイスからも削除されます。

# The folder and everything in it are deleted on {host}.
t200fdede = { $host } 上のフォルダとその中身がすべて削除されます。

# It is deleted on {host}.
td57ed776 = { $host } 上から削除されます。

# Upload from Files…
t3efaa7bd = 「ファイル」からアップロード…

# Hidden files
t3f0de492 = 隠しファイル

# Add
t9dc3aa14 = 追加

# Make
t486bedcf = 作成

# Download the folder
t1c6b8ca2 = フォルダをダウンロード

# Keep in the vault
t08dcb490 = 保管庫に保存

# Copy the path
t095d064e = パスをコピー

# A name without /, please.
t7055c52a = / を含まない名前にしてください。

# Making {name}…
t431597d3 = { $name } を作成中…

# Renaming…
t87125000 = 名前を変更中…

# Deleting {name}…
ta17d02e6 = { $name } を削除中…

# {name} deleted.
tf36570a5 = { $name } を削除しました。

# Downloading {name}…
t49917320 = { $name } をダウンロード中…

# Opening {name}…
t24b03450 = { $name } を開いています…

# Uploading {name}…
t763593ef = { $name } をアップロード中…

# Uploading {n} item… | Uploading {n} items…
t4d21b20c =
    { $n ->
       *[other] { $n } 件をアップロード中…
    }

# {name} uploaded.
t0b81da1e = { $name } をアップロードしました。

# {n} item uploaded. | {n} items uploaded.
tbf7cc840 =
    { $n ->
       *[other] { $n } 件をアップロードしました。
    }

# Keeping {name}…
tbb0f5ffb = { $name } を保管庫に保存中…

# {name} is in the vault: Library › Files.
t71be4d4c = { $name } を保管庫に保存しました：ライブラリ › ファイル

# {path} changed on {host} since it was opened.
ta4924204 = { $path } は開いた後に { $host } 上で変更されました。

# Replace it with this
tf329d9b0 = これで置き換える

# Not saved: {error}
t2fe29775 = 保存できませんでした：{ $error }

# A host's own theme wins over its group's. Choose the group in a host's editor to put the host in it.
t3ff468c2 = ホスト自身のテーマがグループのテーマより優先されます。ホストをグループに入れるには、ホストのエディタでグループを選んでください。

# Delete {group}?
t6801beba = { $group } を削除しますか？

# Delete {group}? Its {n} host stays, in no group. | Delete {group}? Its {n} hosts stay, in no group.
t8d5eff39 =
    { $n ->
       *[other] { $group } を削除しますか？所属する { $n } 件のホストはグループなしで残ります。
    }

# No color
te96206b1 = 色なし

# as the server says
ta204abe7 = サーバーの既定

# Alias
t22e1f2f7 = エイリアス

# Make a key for this host
tfc47113a = このホスト用の鍵を生成

# Make a key for {host}
tc4091336 = { $host } 用の鍵を生成

# {name} is new: the host does not have it yet. Connect once another way (a password), then install it from the session's menu.
t14c6a565 = { $name } は新しい鍵で、ホストにはまだ登録されていません。一度別の方法（パスワード）で接続してから、セッションのメニューでインストールしてください。

# Tries the keys in the vault, then asks for a password, like ssh.
t4c5dd8b2 = ssh と同様に、保管庫の鍵を試し、最後にパスワードを尋ねます。

# A key file of another device: this phone signs in with the vault's keys.
t85abc601 = 別のデバイスの鍵ファイルです。この iPhone は保管庫の鍵でサインインします。

# Uses the keys in an ssh-agent: a desktop's; a phone has none.
t4b96b415 = ssh-agent の鍵を使います（デスクトップのもの。iPhone にはありません）。

# Add a jump
t16c79e2d = 踏み台を追加

# Straight to the host. A jump goes through another host first (a bastion).
t31e98c98 = ホストに直接接続します。踏み台を追加すると、先に別のホスト（bastion）を経由します。

# Favorite: listed first
t7bd2a9c8 = お気に入り：先頭に表示

# Keep the shell on the host (tmux)
ta3e2fb16 = シェルをホストに残す（tmux）

# In tmux, a connection made again finds the same shell, its programs still running: the phone may lose it in the background. tmux has to be on the host; without it, the shell is as usual.
t6b4d9cba = tmux では、つなぎ直しても同じシェルに戻り、プログラムも動いたままです。電話はバックグラウンドで接続を失うことがあります。ホストに tmux が必要です。なければ、シェルは通常どおりです。

# Host keys
t2f5a3205 = ホスト鍵

# As in Settings
t46210079 = 設定どおり

# Accept new ones
tc99d0b88 = 新しい鍵を受け入れる

# Known ones only
t2234971d = 既知の鍵のみ

# Keepalive (s)
t13e524f5 = キープアライブ（秒）

# as in Settings
tf8e77e19 = 設定どおり

# Another session
t4d6f66b8 = 別のセッション

# Edit {name}
t4688b082 = { $name } を編集

# Waiting for somebody who manages it to give you its key.
t42b71640 = 管理権限を持つユーザーが鍵を渡すのを待っています。

# Add a host
t38d39c8f = ホストを追加

# A collection has a new key
t0dc9c1a6 = コレクションの鍵が新しくなりました

# Somebody lost access to {name}: its key is replaced. Change what they could read: they are listed above your hosts.
t4672bd05 = { $name } へのアクセスを失ったユーザーがいます：鍵は置き換えられました。そのユーザーが読めたものを変更してください：ホストの上に一覧表示されています。

# Add one with +, or sync the hosts of your other devices.
tceb03600 = + で追加するか、他のデバイスのホストを同期してください。

# Give
t1978793c = 渡す

# Give the key to {name}?
t51bb693b = { $name } に鍵を渡しますか？

# Permission
t9bc44a22 = 権限

# Access saved. Anybody newly granted waits for the key: give it from the key button.
tffdfd275 = アクセス権を保存しました。新たに付与されたユーザーは鍵を待っています：鍵のボタンから渡してください。

# Access saved.
t59c55f0a = アクセス権を保存しました。

# The connection was lost: the shell it opened again is a new one, and what ran in the old one has stopped.
tdd6ae665 = 接続が切れました。開き直したシェルは新しいもので、前のシェルで動いていたものは止まっています。

# Turn it on for this host
tc65b7761 = このホストでオンにする

# On {host}, with its package manager:
t835c083f = { $host } で、パッケージマネージャーを使って：

# On the host, as its system installs it:
t8201e0c7 = ホストで、そのシステムでのインストール方法に従って：

# Type it into the shell
t6e43a7cd = シェルに入力

# Type the first one into the shell
ta492c163 = 最初のものをシェルに入力

# Typed into the shell: press Enter to run it.
td263f566 = シェルに入力しました。Enter を押すと実行されます。

# Install tmux
tb7e0554e = tmux をインストール

# Or another program
tffd505cb = または別のプログラム

# Put its command in the host's Run after connecting.
t90547ea2 = そのコマンドをホストの「接続後に実行」に入れます。

# Don't suggest it for this host
t7fbbe969 = このホストでは提案しない

# From the next connection, {host} opens in tmux.
t79539125 = 次の接続から、{ $host } は tmux で開きます。

# the Keychain said {status}
tc1738579 = キーチェーンの応答：{ $status }

# Envs
tf645a165 = 環境

# Part
te3596034 = 項目

# Library
ta8532270 = ライブラリ

# No snippets yet. Make one with +, or sync those of your other devices.
tf81b77f9 = スニペットはまだありません。+ で作成するか、他のデバイスのスニペットを同期してください。

# No snippets for this host.
tbf3767c5 = このホスト用のスニペットはありません。

# Browse the snippet library
t63787b2e = スニペットライブラリを見る

# Filter snippets
tbb9b10c7 = スニペットを絞り込み

# Offered
t2bd643c4 = 対象

# Everywhere
t327a596f = すべてのホスト

# Group: {group}
t0d904ce9 = グループ：{ $group }

# Host: {host}
t3fb3f6b3 = ホスト：{ $host }

# Press Enter after it
te4ce8331 = 入力後に Enter を押す

# Command
tc67c8f52 = コマンド

# {{name}} asks for a value when it runs; {{host}}, {{user}} and {{address}} come from the session.
td02256f4 = {"{{"}name{"}}"} は実行時に値を尋ねます。{"{{"}host{"}}"}、{"{{"}user{"}}"}、{"{{"}address{"}}"} はセッションから入ります。

# Runs with
te90c2175 = 実行時の環境

# Their variables are given to it alone, in a subshell, without showing their values.
t4ef64333 = 変数はこのスニペットだけに、値を表示せずにサブシェルで渡されます。

# No environments yet: variables kept in the vault, loaded into a session's shell without showing their values.
tbcdba796 = 環境はまだありません。保管庫に保存する変数で、値を表示せずにセッションのシェルに読み込みます。

# Hide values
tab6d76ed = 値を隠す

# Show values
t68f568ba = 値を表示

# NAME=value, a line. A name with nothing after = keeps the value it has.
tae47acf2 = 1 行に NAME=value を 1 つ。= の後が空の名前は現在の値を保持します。

# Values shown hide again after a minute, or when you leave the app.
t9608e14a = 表示した値は 1 分後、またはアプリを離れたときに再び隠れます。

# Not shown, of several lines: {names}. The desktop shows them.
tf0ef55de = 複数行のため表示されません：{ $names }。デスクトップ版では表示できます。

# Show the values of {name}
t02678451 = { $name } の値を表示

# No notes yet.
t4be168d5 = ノートはまだありません。

# Untitled
t2e35a678 = 無題

# this host
t4b4cbe3d = このホスト

# Delete this note?
t9d3e3253 = このノートを削除しますか？

# Filter notes
tde67183a = ノートを絞り込み

# Markdown
tf651116c = Markdown

# Show a sensitive note
t905684dd = 機密ノートを表示

# For hosts…
t4d6ecc3d = 対象ホスト…

# Insert an image…
t2d3653b2 = 画像を挿入…

# Note
t1440c15d = ノート

# That image cannot be read.
tc5fceb9b = その画像は読み込めません。

# For hosts
t350fa483 = 対象ホスト

# Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your Mac counts here too.
t19519013 = Apple アカウントで支払われ、App Store で解約するまで自動更新されます。Mac で購入した Plus もここで使えます。

# Bold
t45768d96 = 太字

# Italic
t8db0c08d = 斜体

# Strikethrough
t2504f1e4 = 取り消し線

# Code
t795db914 = コード

# Link
t8e08e589 = リンク

# Heading
tfc3003b5 = 見出し

# Table
td70ceb7f = 表

# Outdent
ta6a77b16 = インデントを減らす

# Indent
t5f8d60db = インデントを増やす

# Undo
t71fd4acf = 取り消す

# Redo
t7412e5e9 = やり直す

# Hide the keyboard
t5cadc433 = キーボードを隠す

# Not done
t0f88a146 = 未完了

# Image
t590ca79a = 画像

# Tip
t1d97162a = ヒント

# Important
tc93c9dc5 = 重要

# Warning
t37c4fc8f = 警告

# Caution
tec06ed06 = 注意

# No sessions open
t483ac645 = 開いているセッションはありません

# Open one from Hosts.
t7a72807e = 「ホスト」から開いてください。

# Sessions
tb69a8aec = セッション

# Connect again
t05dc6981 = もう一度接続

# {n} minute | {n} minutes
tf77c9aaa =
    { $n ->
       *[other] { $n } 分
    }

# Lock
t71b42d62 = ロック

# When shellwing starts, and after this long in the background, it hides until {biometry} or your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
taaa2c58c = shellwing の起動時、およびバックグラウンドでこの時間が経過すると、{ $biometry } またはパスコードで本人と確認されるまで画面が隠れます。ロックし忘れた iPhone に備える軽い保護です。セッションは裏で動き続けます。

# When shellwing starts, and after this long in the background, it hides until your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
t5b7bea20 = shellwing の起動時、およびバックグラウンドでこの時間が経過すると、パスコードで本人と確認されるまで画面が隠れます。ロックし忘れた iPhone に備える軽い保護です。セッションは裏で動き続けます。

# This phone has no passcode, so nothing could ask that it is you.
td366e372 = この iPhone にはパスコードが設定されていないため、本人確認ができません。

# As the phone
t8ad2f046 = iPhone の設定に従う

# Text size
t2c041143 = 文字サイズ

# History
t7d96597f = 履歴

# Sessions opened after a change take it. A pinch on the terminal sizes its text too; the size is this phone's own.
tde3581cd = 変更後に開いたセッションに適用されます。ターミナルをピンチしても文字サイズを変えられます。サイズはこの iPhone だけの設定です。

# New host keys
t48a98987 = 新しいホスト鍵

# Accept them
t2dd33559 = 受け入れる

# Refuse them
t2483aa25 = 拒否する

# Every {n} second | Every {n} seconds
t0877f108 =
    { $n ->
       *[other] { $n } 秒ごと
    }

# Connections
t25db363e = 接続

# A host's own, in its editor, wins. A key that changed is always refused: forget the host in Known hosts to accept its new one.
t25360db5 = ホストのエディタでの個別設定が優先されます。変更された鍵は常に拒否されます。新しい鍵を受け入れるには、既知のホストでそのホストを消去してください。

# iOS stops an app soon after it leaves the screen, and its connections with it. Reconnect makes a lost one again by itself, waiting longer each time, and at once when you come back; a host's shell kept in tmux (in its editor) is found as it was.
t8012e2b7 = iOS はアプリが画面から離れるとすぐに止め、その接続も切れます。「再接続」は切れた接続を自動でつなぎ直し、そのたびに待ち時間を延ばし、戻ったときはすぐにつなぎます。tmux に残したホストのシェル（ホストのエディタで設定）は、そのままの状態で見つかります。

# SSH keys
t7e7cad2b = SSH 鍵

# Saved passwords
tcdae5fca = 保存済みのパスワード

# The vault is opening…
t12986dd4 = 保管庫を開いています…

# Passwords and keys, encrypted on this phone; its key is in the iOS Keychain, on this phone only.
t8cae68cf = パスワードと鍵は、この iPhone 上で暗号化されています。その鍵は iOS のキーチェーンにあり、この iPhone にのみ保存されます。

# Configuration
t1a5ee459 = 構成

# hosts.toml, in the app's own folder
tcdaeae19 = hosts.toml（アプリ専用のフォルダ内）

# Problem
t448c5c7c = 問題

# No host keys known yet: a host's is kept the first time you connect.
ta5bda1d5 = 既知のホスト鍵はまだありません。初めて接続したときにホストの鍵が保存されます。

# A hashed name
t97c138ac = ハッシュ化された名前

# Forget the key of {host}?
t25034152 = { $host } の鍵を消去しますか？

# It is shown to check again the next time you connect.
t51c13890 = 次に接続するとき、確認のために再び表示されます。

# Filter by name
tbcb12ca7 = 名前で絞り込み

# {n} snippet added: run it from a session's Snippets key. | {n} snippets added: run them from a session's Snippets key.
tcc9793a7 =
    { $n ->
       *[other] { $n } 件のスニペットを追加しました。セッションのスニペットキーから実行できます。
    }

# Asked when it runs: {names}. Once added, it is yours to edit.
t2b67b8d3 = 実行時に入力：{ $names }。追加すると自分のスニペットになり、編集できます。

# None yet: add one in Library › Envs.
te4d214e4 = まだありません: ライブラリ › 環境 で追加してください。

# Picked
t71962a99 = 選択済み

# shellwing may not use that folder.
t39f14b58 = shellwing はそのフォルダを使用できません。

# This phone syncs there now. The recovery key opens the vault on your other devices: write it down.
t237ca793 = この iPhone はそこと同期するようになりました。復旧キーで他のデバイスでも保管庫を開けます。書き留めておいてください。

# Place
t9ad2489c = 同期先

# Last synced
t2d4f851d = 最終同期

# not yet
t6d9d33dc = まだ

# End-to-end encrypted: the place holds only what the vault's key opens. It syncs every minute while shellwing is open, and when something changes.
tac696b8b = エンドツーエンドで暗号化されています。同期先には保管庫の鍵でしか開けないデータだけが置かれます。shellwing を開いている間は 1 分ごとに、また変更があったときに同期します。

# {device} asks to join
tf44b389c = { $device } が参加を求めています

# Approve only if it shows {code}. It gets everything the vault holds: passwords, keys, snippets and hosts.
t329319cf = { $code } が表示されている場合のみ承認してください。保管庫の内容（パスワード、鍵、スニペット、ホスト）がすべて共有されます。

# Devices asking
t49658daf = 参加を求めているデバイス

# Stop syncing on this phone?
t7ca0b094 = この iPhone での同期を停止しますか？

# The vault stays here, and the copy at the place stays for your other devices.
t7b47ff6d = 保管庫はこの iPhone に残り、同期先のコピーも他のデバイスのために残ります。

# Waiting for a device that syncs there…
tb119de8b = そこと同期しているデバイスを待っています…

# Open shellwing on it: it asks whether to let this phone in.
t5b4d0d2f = そのデバイスで shellwing を開いてください。この iPhone の参加を許可するか確認されます。

# {device} answered
t89d183da = { $device } が応答しました

# Approve on {device} if it shows the same code.
tbc9bc44d = 同じコードが表示されていれば、{ $device } で承認してください。

# Joined: this phone syncs there now.
tfb82a94e = 参加しました。この iPhone はそこと同期します。

# Where
t91dad0f8 = 場所

# Password or app password
t9cc53273 = パスワードまたはアプリパスワード

# Endpoint: https://s3.eu-west-1.amazonaws.com
t9deef30d = エンドポイント：https://s3.eu-west-1.amazonaws.com

# Region (empty: auto)
t6689bdf6 = リージョン（空欄：自動）

# Folder in the bucket (optional)
t7c04f452 = バケット内のフォルダ（任意）

# Choose another folder…
tcba15eff = 別のフォルダを選択…

# Sync the vault
tff5adbd9 = 保管庫を同期

# Another device's vault is there. Join it to get its hosts, keys, passwords and snippets on this phone.
tfd5abd9b = そこには別のデバイスの保管庫があります。参加すると、そのホスト、鍵、パスワード、スニペットをこの iPhone で使えます。

# Pair with a device that syncs there
tb3c83579 = そこと同期しているデバイスとペアリング

# Join
t30025399 = 参加

# XXXX-XXXX-…, 13 groups of 4
t1d59283c = XXXX-XXXX-…（4 文字 × 13 グループ）

# Join with the recovery key
t20a260d4 = 復旧キーで参加

# The passphrase set on the other device
t71d27652 = もう一方のデバイスで設定したパスフレーズ

# Join with the passphrase
t97bef16c = パスフレーズで参加

# To start over instead
tbeb79b84 = 代わりに最初からやり直すには

# shellwing did not start.
td364ab30 = shellwing を起動できませんでした。

# shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. On Windows, Linux and Android, use Google Drive.
t0b506582 = iCloud 内の shellwing 専用の保存領域です。同じ Apple アカウントでサインインした Mac、iPhone、iPad がここで同期します。shellwing が iCloud のほかの内容を見ることはなく、そこに保管するものは暗号化されています。Windows、Linux、Android では Google Drive を使ってください。

# A hidden folder of shellwing's own in your Google account's Drive: every device signs in with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t6ffb5a15 = Google アカウントのドライブにある shellwing 専用の非表示フォルダです。どのデバイスも同じアカウントでサインインします。shellwing はドライブのほかの内容を見ることはなく、そこに保管するものは暗号化されています。

# A folder another device syncs in too, such as shellwing's in iCloud Drive.
t679b365b = 別のデバイスも同期しているフォルダ（iCloud Drive の shellwing フォルダなど）。

# A private repository on GitHub, GitLab, Gitea or your own server, by its https:// address, with a token that may push there (on GitHub, a fine-grained token with Contents: read and write). Each change is a commit. The token is kept in this phone's vault.
t9526bd07 = GitHub、GitLab、Gitea、または自前のサーバー上のプライベートリポジトリを、その https:// アドレスと、push できるトークンで使います（GitHub ではきめ細かいトークンに Contents の読み取りと書き込みを許可）。変更はそれぞれ 1 つのコミットになります。トークンはこの iPhone の保管庫に保存されます。

# The password is kept in this phone's vault, never in the place.
t76c422df = パスワードはこの iPhone の保管庫に保存され、同期先には置かれません。

# Column {n}
tb3578e13 = { $n } 列目

# Row {n}
tf0d5ffc7 = { $n } 行目

# Load an environment
tfd1fc961 = 環境を読み込む

# Keep it there
t3cd7dd37 = そのまま残す

# Take it away now
te025e6eb = 今すぐ削除

# {name}, placed until the session ends
t7fad2b94 = { $name }（セッション終了まで配置）

# Unload {name}
t4f418d0b = { $name } の読み込みを解除

# {path} stays when the session ends.
t3ef97d99 = { $path } はセッション終了後も残ります。

# {path} taken away.
tb65f4b23 = { $path } を削除しました。

# Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this device: allow it only if you trust them.
t5e57676a = 組織のコレクションにあるこれらのホストが求める設定なしで接続しました。設定はコレクションを編集できる人が行い、このデバイス上で動作します。その人たちを信頼できる場合にのみ許可してください。

# Save {offer} in the vault? It is tried first next time.
t3fd5ca20 = { $offer } を保管庫に保存しますか？次回は最初に試します。

# Files (SFTP)…
tf423ea3c = ファイル (SFTP)…

# Load an environment…
t8b267127 = 環境を読み込む…

# Notes…
te20662aa = ノート…

# Place a config file…
tdc9941e5 = 設定ファイルを配置…

# Install a key on this host…
te5f3e2ad = このホストに鍵をインストール…

# Left
t92773890 = 左

# Up
t42f35940 = 上

# Down
ta4995035 = 下

# Right
t1e9e9f85 = 右

# Show the keyboard
t6884a1b4 = キーボードを表示

# Keys in the vault
t9c92000f = 保管庫の鍵

# Make an Ed25519 key and install it
t1913ae2f = Ed25519 鍵を生成してインストール

# A new key
t93b96abd = 新しい鍵

# Kept in the vault, encrypted; only its public line goes to {host}.
teb44b03c = 保管庫に暗号化して保存され、{ $host } には公開鍵の行だけが送られます。

# Install a key
td8f1fd20 = 鍵をインストール

# {name} is on {host}: it signs in from now on.
tcc1f38f4 = { $name } を { $host } に登録しました。今後はこの鍵でサインインします。

# {name} was on {host} already.
t1b42e91e = { $name } はすでに { $host } に登録されています。

# Its passphrase opens it, or its recovery key (13 groups of four).
td54cf94c = パスフレーズまたは復旧キー（4 文字 × 13 グループ）で開けます。

# No keys yet. Make one, then install it on a host from a session's menu: it signs in from then on, without a password.
td823bccd = 鍵はまだありません。鍵を生成し、セッションのメニューからホストにインストールすると、以降はパスワードなしでサインインできます。

# Share
t4f856dd8 = 共有

# Hosts that sign in with it need another way in.
te6d5f68b = この鍵でサインインしているホストには、別のサインイン方法が必要になります。

# Make a key
ta2572fcb = 鍵を生成

# A new Ed25519 key
t97812638 = 新しい Ed25519 鍵

# Kept in the vault, encrypted, with your other secrets.
t698b5927 = 他のシークレットと一緒に、保管庫に暗号化して保存されます。

# Nothing saved yet. When a password typed in a session works, shellwing offers to keep it.
t8e21fd8c = まだ何も保存されていません。セッションで入力したパスワードが正しければ、shellwing が保存を提案します。

# A key's passphrase
tdf0a144f = 鍵のパスフレーズ

# Forget {name}?
t5b101fa2 = { $name } を消去しますか？

# It is asked for again next time.
t736fd9ad = 次回また入力を求められます。

# Write it down and keep it apart from this phone. It opens the vault where nothing else can.
t91c53986 = 書き留めて、この iPhone とは別の場所に保管してください。ほかに開く手段がないときも、これで保管庫を開けます。

# Show the vault's recovery key
t45dffa07 = 保管庫の復旧キーを表示

# Not confirmed: the key stays hidden.
t899a4de3 = 確認されませんでした。復旧キーは非表示のままです。

# shellwing was not allowed its folder in Google Drive: sign in again and leave its box ticked
t795937df = shellwing は Google ドライブの専用フォルダの使用を許可されませんでした。もう一度サインインし、そのチェックボックスをオンのままにしてください

# Google did not give a token: {e}
t3897e44e = Google からトークンを受け取れませんでした: { $e }

# Google wants you to sign in again: Settings › Sync
tdc03152b = Google から再度のサインインを求められています: 設定 › 同期

# {n} session open | {n} sessions open
t113905d0 =
    { $n ->
       *[other] { $n } 件のセッションが開いています
    }

# Close all
td20a2320 = すべて閉じる

# Your fingerprint, face or screen lock unlocks it.
t218f9703 = 指紋、顔、または画面ロックでロックを解除します。

# Keep sessions connected
t0bc12e52 = セッションの接続を保つ

# While a session is open, a notification shows it and Android keeps it connected.
t1bfce276 = セッションが開いている間、通知に表示され、Android が接続を保ちます。

# Battery use
taa2fc90d = バッテリー使用量

# Unrestricted: Android leaves the sessions alone.
tbc0972ef = 制限なし：Android はセッションを閉じません。

# Optimized: Android may close the sessions in the background. Tap to allow unrestricted use.
tfabc103e = 最適化：Android がバックグラウンドでセッションを閉じることがあります。タップして制限なしを許可します。

# Choose the place your other devices sync with. Another place starts a vault of its own there, which they do not see.
te5bb2bfe = ほかのデバイスと同じ同期先を選んでください。別の同期先を選ぶと、そこに別の保管庫が作られ、ほかのデバイスからは見えません。

# A folder another app keeps in step with your other devices, such as Syncthing or Nextcloud: shellwing keeps its files in a shellwing folder in it, encrypted.
tc61cfef5 = 別のアプリ（Syncthing や Nextcloud など）がほかのデバイスと同期しているフォルダ。shellwing はその中の shellwing フォルダにファイルを暗号化して置きます。

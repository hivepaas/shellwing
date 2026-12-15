# shellwing in Vietnamese. Each message is found by its English, the
# comment above it; scripts/i18n.py keeps this file in step with the code.

# shellwing saves the files you download from your hosts in this folder.
te769830e = shellwing lưu các file bạn tải từ host vào thư mục này.

# Allow
t546d19d2 = Cho phép

# unknown client
t2b53b71c = client không rõ

# over stdio
t33a24392 = qua stdio

# over HTTP
tca59252d = qua HTTP

# {n} call refused: no token, or one not known | {n} calls refused: no token, or one not known
t5601443e = { $n } lần gọi bị từ chối: không có token, hoặc token không rõ

# token not known
tea390748 = token không rõ

# waiting for you
t49268f5c = đang chờ bạn

# running
t147eb74c = đang chạy

# exit 0
tf83c441d = mã thoát 0

# exit {code}
te0c7c2fc = mã thoát { $code }

# ended by a signal
t450a0cd5 = bị dừng bởi tín hiệu

# did not run
tf05d1c4a = không chạy được

# stopped
t6ee2f34e = đã dừng

# may still run on its host
t7962a4e6 = có thể vẫn chạy trên máy

# refused by you
t2fd484b3 = bạn đã từ chối

# All
t75afe364 = Tất cả

# Waiting for you
te8233afc = Đang chờ bạn

# Running
t452925ec = Đang chạy

# Failed
t5579c3d4 = Thất bại

# No AI client has run a command yet.
td29d28d8 = Chưa có client AI nào chạy lệnh.

# Nothing here.
ta7006e9a = Không có gì ở đây.

# Stop all AI
tddf9c9cc = Dừng tất cả AI

# {size} of {most} MB kept on this computer
te9de4c17 = Đang giữ { $size } / { $most } MB trên máy này

# Show in folder
t63890d31 = Mở thư mục

# Clear…
t725be072 = Xoá…

# Clear activity
t80bab37b = Xoá hoạt động

# Cancel
t35afca3b = Huỷ

# Clear AI activity?
t1d96272a = Xoá Hoạt động AI?

# The commands AI ran and what they printed go, from this computer too. Those running or waiting for you stay.
t812504dc = Các lệnh AI đã chạy và output của chúng sẽ bị xoá, cả trên máy này. Lệnh đang chạy hoặc đang chờ bạn vẫn được giữ.

# {place} · from {from} to {to}
tc55cf2fb = { $place } · từ { $from } đến { $to }

# A client called shellwing with no token, or with one shellwing does not know: most often a client removed in Settings › AI whose config still has its old token, or a session started before its client was added again. Copy the client's config into it again and start it again, or take shellwing out of its config. Refused calls are kept here once a minute at most.
ta15d479a = Một client đã gọi shellwing mà không có token, hoặc với token shellwing không biết: thường là client đã bị xoá trong Cài đặt › AI nhưng config của nó vẫn còn token cũ, hoặc một phiên mở từ trước khi client được thêm lại. Hãy chép lại config của client vào nó rồi khởi động lại, hoặc bỏ shellwing khỏi config của nó. Các lần gọi bị từ chối được ghi ở đây nhiều nhất mỗi phút một lần.

# {client} · {host} · started {when} · {job}
tafbed557 = { $client } · { $host } · bắt đầu lúc { $when } · { $job }

# The snippet {name}
t6e8860fa = Đoạn lệnh { $name }

# {client} wants to reach {host}, and {shows} shows a host key not in known_hosts. Trust it only if it is that host's key, as its owner gave it to you: it is kept in known_hosts, and what waits for it goes on.
t8595135e = { $client } muốn kết nối tới { $host }, và { $shows } đưa ra một khoá máy chủ không có trong known_hosts. Chỉ tin cậy nếu đó đúng là khoá của máy chủ ấy, như người quản lý đã đưa cho bạn: khoá được lưu vào known_hosts, và việc đang chờ sẽ tiếp tục.

# {client} wants to read your pane on {host}: the text programs printed, and what you typed at the prompt. Allowed, it may read it for {n} minutes; it types nothing.
taeedb0b4 = { $client } muốn đọc khung của bạn trên { $host }: text các chương trình in ra và những gì bạn gõ ở dấu nhắc. Nếu cho phép, nó được đọc trong { $n } phút; nó không gõ gì.

# {client} wants to run this on {host} with sudo's password. It waits for you every time: type the password, which {client} never sees.
tb61899bb = { $client } muốn chạy lệnh này trên { $host } với mật khẩu sudo. Lần nào cũng chờ bạn: hãy gõ mật khẩu, { $client } không bao giờ thấy nó.

# {client} suggests this snippet for {host}. It waits for you: where risky ones wait, every snippet suggested does. Added, it is typed without Enter, for you to read before it runs.
tccc5ba87 = { $client } đề xuất đoạn lệnh này cho { $host }. Thao tác đang chờ bạn: khi lệnh rủi ro phải chờ, mọi đoạn lệnh được đề xuất đều chờ. Khi đã thêm, đoạn lệnh được gõ không kèm Enter, để bạn đọc trước khi chạy.

# {client} wants to add this to the notes about {host}. It waits for you: where risky ones wait, every addition to a note does.
tf83dfd33 = { $client } muốn thêm nội dung này vào ghi chú về { $host }. Thao tác đang chờ bạn: khi lệnh rủi ro phải chờ, mọi lần thêm vào ghi chú đều chờ.

# {client} wants to run this snippet on {host}, with the environments {envs}. It waits for you every time: their values go in, though {client} never sees them, and what it prints goes back.
tc50e2e47 = { $client } muốn chạy đoạn lệnh này trên { $host }, với các biến môi trường { $envs }. Lần nào cũng chờ bạn: giá trị của chúng được đưa vào, dù { $client } không bao giờ thấy, còn những gì lệnh in ra sẽ gửi lại cho nó.

# {client} wants to run this snippet on {host}. It waits for you every time: it is typed without Enter, to be read first.
t67420739 = { $client } muốn chạy đoạn lệnh này trên { $host }. Lần nào cũng chờ bạn: đoạn lệnh này được gõ không kèm Enter, để đọc trước.

# {client} wants to copy this between this computer and {host}. It waits for you: where risky ones wait, every copy does.
tadb87f1e = { $client } muốn chép nội dung này giữa máy này và { $host }. Thao tác đang chờ bạn: khi lệnh rủi ro phải chờ, mọi lần chép đều chờ.

# {client} wants to write this on {host}. It waits for you: where risky ones wait, every write does.
t2b63bd77 = { $client } muốn ghi tệp này trên { $host }. Thao tác ghi đang chờ bạn: khi lệnh rủi ro phải chờ, mọi lần ghi đều chờ.

# {client} wants to run this on {host}. It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t4a3d83a5 = { $client } muốn chạy lệnh này trên { $host }. Lệnh đang chờ bạn: shellwing không biết được nó chạy gì, vì chương trình của nó đến từ một biến, một lệnh khác hoặc một pipe.

# {client} wants to run this on {host}. It waits for you: its grant asks for every command.
t2a306810 = { $client } muốn chạy lệnh này trên { $host }. Lệnh đang chờ bạn: quyền đã cấp yêu cầu hỏi trước mọi lệnh.

# {client} wants to run this on {host}. It waits for you: it has {words}, from the risky list.
t85e6d49e = { $client } muốn chạy lệnh này trên { $host }. Lệnh đang chờ bạn: nó có { $words }, thuộc danh sách rủi ro.

# Trust and go on
tc457169b = Tin cậy và tiếp tục

# Refuse it
tbea0b112 = Từ chối

# Add it
t6cac0f01 = Thêm vào

# Remember it for {n} minute | Remember it for {n} minutes
t4f9d0788 =
    { $n ->
       *[other] Nhớ trong { $n } phút
    }

# Run it
t72430853 = Chạy lệnh

# Use the saved password
ta3f63985 = Dùng mật khẩu đã lưu

# Allow for 15 minutes
t6bdfbaf4 = Cho phép 15 phút

# Run it, and this command again this session
t2efebee7 = Chạy lệnh, và cho phép lệnh này trong suốt phiên này

# Stop
t4b7f7705 = Dừng

# Copy output
t64749f61 = Sao chép đầu ra

# connected over stdio and HTTP
t97b6d512 = đang kết nối qua stdio và HTTP

# connected over HTTP
td155a9e6 = đang kết nối qua HTTP

# connected over stdio
tbe5f3c4f = đang kết nối qua stdio

# Not connected yet: Claude Code reads its MCP servers when a session starts. Start a new session, or run /mcp in an open one and reconnect shellwing.
tafc1b3da = Chưa kết nối: Claude Code đọc các MCP server khi một phiên bắt đầu. Hãy mở phiên mới, hoặc chạy /mcp trong phiên đang mở và kết nối lại shellwing.

# Not connected yet: a client reads its MCP servers when it starts. Start it again once this config is in.
t46c09cc3 = Chưa kết nối: client đọc các MCP server khi khởi động. Hãy khởi động lại client sau khi đã đặt config này vào.

# Not connected yet: {client} reads its MCP servers when it starts. Start it again once this config is in.
t2551707a = Chưa kết nối: { $client } đọc các MCP server khi khởi động. Hãy khởi động lại sau khi đã đặt config này vào.

# Add this to {file}:
t314ece69 = Thêm đoạn này vào { $file }:

# Add this to {file}, then press refresh in Customize › MCPs:
tca9c40e7 = Thêm đoạn này vào { $file }, rồi bấm làm mới trong Customize › MCPs:

# Run this once in a terminal:
t2a18fdaf = Chạy lệnh này một lần trong terminal:

# In Claude Desktop, Settings › Developer › Edit Config, add this to claude_desktop_config.json:
td57f67eb = Trong Claude Desktop, Settings › Developer › Edit Config, thêm đoạn này vào claude_desktop_config.json:

# In Cline, MCP Servers › Configure, add this to cline_mcp_settings.json:
t0ff991db = Trong Cline, MCP Servers › Configure, thêm đoạn này vào cline_mcp_settings.json:

# A client that starts its MCP server itself, over stdio:
td4ff0be4 = Client tự khởi chạy MCP server của nó, qua stdio:

# A client that takes an MCP server's address, over Streamable HTTP:
t5f0eb008 = Client nhận địa chỉ của MCP server, qua Streamable HTTP:

# Port {port} is used by another shellwing (its config: {config}): AI clients cannot reach this one over HTTP.
tb0328ba4 = Cổng { $port } đang được một shellwing khác dùng (cấu hình của nó: { $config }): client AI không truy cập được shellwing này qua HTTP.

# Port {port} is used by another program: AI clients cannot reach shellwing over HTTP.
t82d31e03 = Cổng { $port } đang được một chương trình khác dùng: client AI không truy cập được shellwing qua HTTP.

# AI clients cannot reach shellwing over HTTP, on port {port}: {why}
t559ddcef = Client AI không truy cập được shellwing qua HTTP, trên cổng { $port }: { $why }

# Run freely
t77cb7aab = Chạy tự do

# Commands run at once. Each is kept in AI activity, as it runs.
t1bfe0ae2 = Lệnh chạy ngay. Mỗi lệnh được giữ trong Hoạt động AI, ngay trong lúc chạy.

# Ask for risky ones
td43721d0 = Hỏi với lệnh rủi ro

# A command with words from the list below waits for you; the rest run.
t846e6005 = Lệnh có từ trong danh sách bên dưới sẽ chờ bạn; các lệnh khác thì chạy.

# Ask every time
t26ab736e = Hỏi mỗi lần

# Each command waits until you allow it, or allow it for the session.
tdcef213b = Mỗi lệnh chờ đến khi bạn cho phép, hoặc cho phép trong cả phiên.

# Find a host
t5f515591 = Tìm máy chủ

# A command with these words waits
t1678b953 = Lệnh có những từ này sẽ chờ

# Try a command: sudo rm -f -r /srv/old
teae21d5e = Thử một lệnh: sudo rm -f -r /srv/old

# Local folders
t285839dd = Thư mục trên máy

# none: it copies no file to or from this computer
tffc89e05 = không có: không chép tệp nào lên hay xuống máy này

# Add folder…
t85f0d8d4 = Thêm thư mục…

# Let the AI client use this folder
tf5add2cf = Cho AI client dùng thư mục này

# AI clients
ta302119f = Client AI

# Agents that reach your hosts through shellwing, over MCP. They never see a key, a password or a passphrase: shellwing signs in for them.
t6c56bef3 = Các agent truy cập máy chủ của bạn qua shellwing, bằng MCP. Chúng không bao giờ thấy khoá, mật khẩu hay cụm mật khẩu: shellwing đăng nhập thay cho chúng.

# Add client
td53111fb = Thêm client

# Which client?
t278d359e = Client nào?

# No client yet: Add client lets one in.
t6815a21c = Chưa có client nào: Thêm client sẽ cho một client vào.

# token …{end}
t4a145d1b = token …{ $end }

# its config changed: copy it again
t7717ce5b = cấu hình của nó đã đổi: hãy sao chép lại

# paused
t0a1997cb = đang tạm dừng

# last seen {when}
ta3577b28 = lần cuối thấy · { $when }

# not connected
tb83f675d = chưa kết nối

# Resume
t454d1d8a = Tiếp tục

# Pause
t44f9bf2d = Tạm dừng

# Config
t6a12e0e7 = Cấu hình

# Remove
t21a5901d = Gỡ

# Pause stops a client for now, and keeps its token and the hosts given it. Remove takes its token back.
t00a3399a = Tạm dừng sẽ ngừng client trong lúc này, vẫn giữ token và các máy chủ đã cấp cho nó. Gỡ sẽ thu hồi token.

# (the token shown when it was added)
t9375386f = (token đã hiện khi thêm)

# Connection
t09ea4ff9 = Kết nối

# Started by the client (stdio)
t382762d3 = Do client khởi chạy (stdio)

# Over HTTP, shellwing has to be open when the client starts: if it is not, the client has no shellwing tools until it reconnects. Started by the client (stdio), it always has them, and is told to open shellwing.
t18e68d3c = Qua HTTP, shellwing phải đang mở khi client khởi động: nếu không, client không có công cụ shellwing cho tới khi kết nối lại. Do client khởi chạy (stdio) thì luôn có, và client được nhắc mở shellwing.

# The HTTP endpoint is off: no client reaches it until it is on.
t4fd418c8 = Endpoint HTTP đang tắt: không client nào truy cập được cho tới khi bật lên.

# Turn it on
t931c2d84 = Bật lên

# Copy
t658f3664 = Sao chép

# The token shows this once: shellwing keeps only its hash. Remove takes it back.
t6ebf1609 = Token chỉ hiện lần này: shellwing chỉ giữ mã băm của nó. Gỡ sẽ thu hồi token.

# The token is not kept, only its hash: to see one again, remove the client and add it again.
tf69e6847 = Token không được giữ, chỉ giữ mã băm: muốn thấy lại token, hãy gỡ client rồi thêm lại.

# Listening at {url}
td11f0ae6 = Đang lắng nghe tại { $url }

# Off: AI clients reach shellwing over stdio only.
ta723113b = Tắt: client AI chỉ truy cập shellwing qua stdio.

# Starting…
t73727cef = Đang khởi động…

# HTTP endpoint
t47bbeda2 = Endpoint HTTP

# For a client that takes a URL, or that runs where shellwing cannot be started (WSL, a container): MCP over HTTP, at this computer's 127.0.0.1. Each client still needs its token.
tedf80962 = Cho client nhận một URL, hoặc chạy ở nơi shellwing không khởi chạy được (WSL, một container): MCP qua HTTP, tại 127.0.0.1 của máy tính này. Mỗi client vẫn cần token của nó.

# Off
t0dc6b4aa = Tắt

# On
t60e47df0 = Bật

# Try again
t213e90fa = Thử lại

# Use another port
t2f3ad9d6 = Dùng cổng khác

# Port
te2c53cc6 = Cổng

# Use it
t1e77da81 = Dùng

# A port from 1024 to 65535.
tfd235465 = Một cổng từ 1024 đến 65535.

# On a computer shared with others, use stdio: any program here can reach a port, while only you can open stdio's socket.
t0658f1b7 = Trên máy tính dùng chung với người khác, hãy dùng stdio: mọi chương trình ở đây đều truy cập được một cổng, còn socket của stdio thì chỉ bạn mở được.

# Port {port} is in use: it was not kept.
ta354086e = Cổng { $port } đang được dùng: cổng này không được giữ.

# {given} of {most} hosts on Free
t6f4267ba = { $given } trên { $most } máy chủ với gói Free

# Hosts given
t1ef9da69 = Máy chủ đã cấp

# A client reaches only these. Its commands run in the background, on a connection of their own, and each is kept in AI activity.
t396f69c1 = Client chỉ truy cập được các máy chủ này. Lệnh của nó chạy nền, trên kết nối riêng, và mỗi lệnh được giữ trong Hoạt động AI.

# AI activity
t07e2f764 = Hoạt động AI

# Take every one back
tb3911aec = Thu hồi tất cả

# Give hosts…
t30b956e9 = Cấp máy chủ…

# No host is given to an AI client.
t654696aa = Không có máy chủ nào được cấp cho client AI.

# {n} host | {n} hosts
t2489674e = { $n } máy chủ

# {n} paused | {n} paused
t7fb84985 =
    { $n ->
       *[other] { $n } đang tạm dừng
    }

# Client paused
te9192f58 = Client đang tạm dừng

# Take all back
t4a2d0a34 = Thu hồi tất cả

# in the background
t04874b67 = chạy nền

# through a tab
t6bca7a6e = qua tab

# reads files
te3f10929 = đọc tệp

# writes files
t0a7257de = ghi tệp

# reads notes
tf5190423 = đọc ghi chú

# adds to notes
tc82ac79b = thêm vào ghi chú

# uses snippets
ta3eb0945 = dùng đoạn lệnh

# while shellwing stays open
t938960ff = khi shellwing còn mở

# until taken back
tba10b16b = tới khi thu hồi

# ended
t1a30bf3b = đã hết hạn

# for {n} min more
t955674cd = còn { $n } phút

# Paused
tde281feb = Đang tạm dừng

# Take back
t0650c681 = Thu hồi

# Clear group
tc2447199 = Bỏ chọn nhóm

# Select all
t6af21072 = Chọn tất cả

# given already
t0912be5e = đã cấp

# No host chosen yet.
t99637c8e = Chưa chọn máy chủ nào.

# {n} host chosen | {n} hosts chosen
tf9b0b9a0 =
    { $n ->
       *[other] Đã chọn { $n } máy chủ
    }

# Clear
t04a57fc2 = Bỏ chọn

# Keep the time left: {n} min
t3825b051 = Giữ thời gian còn lại: { $n } phút

# Until I take it back
taacfb8db = Tới khi tôi thu hồi

# While shellwing stays open
tdb1d179f = Khi shellwing còn mở

# 1 hour
t0c43fb4a = 1 giờ

# 8 hours
t63affd14 = 8 giờ

# Save
t4d2d5d68 = Lưu

# Give access
te96c4c6e = Cấp quyền

# Give access to {n} host | Give access to {n} hosts
t58ec7fe6 =
    { $n ->
       *[other] Cấp quyền cho { $n } máy chủ
    }

# Hosts
tcf9aefb4 = Máy chủ

# To
t41f59644 = Cấp cho

# For
t0f7e1b30 = Thời hạn

# How
t644e442d = Cách chạy

# In the background
t206da987 = Chạy nền

# On a connection of its own, with no tab. Each command and its output are in AI activity.
t4353fb5e = Trên kết nối riêng, không có tab. Mỗi lệnh và đầu ra của nó nằm trong Hoạt động AI.

# Through a tab
tfe61838e = Qua một tab

# Typed into a tab to the host, in its shell, where you see it; a tab opens if none is. A password the host asks for there is yours to type.
ta797f7de = Được gõ vào một tab tới máy chủ, trong shell của nó, nơi bạn nhìn thấy; nếu chưa có tab thì một tab sẽ mở ra. Mật khẩu mà máy chủ hỏi ở đó do bạn tự gõ.

# It may
t5c846351 = Được phép

# Run commands
t65b79874 = Chạy lệnh

# and see what they print
tef4e221a = và xem lệnh in ra gì

# Read files
te1736866 = Đọc tệp

# list folders and read files, over SFTP
tf3b3e2e7 = liệt kê thư mục và đọc tệp, qua SFTP

# Write files
tc9796e43 = Ghi tệp

# over SFTP; where risky ones wait, every write waits for you
t2d9c8c34 = qua SFTP; khi lệnh rủi ro phải chờ, mọi lần ghi đều chờ bạn

# Read notes
t199095f4 = Đọc ghi chú

# the notes about the host, but never a sensitive one
t422cccaf = các ghi chú về host, nhưng không bao giờ là ghi chú nhạy cảm

# Add to notes
tb80fd9c4 = Thêm vào ghi chú

# a new note about the host, or more at the end of one; never changes what is there
tb972781e = một ghi chú mới về host, hoặc thêm vào cuối một ghi chú; không bao giờ sửa những gì đã có

# Use snippets
t7dbb24e6 = Dùng đoạn lệnh

# list the snippets offered for the host, and run one where it may run commands
t7b7c08af = liệt kê các đoạn lệnh dành cho host, và chạy một đoạn khi được chạy lệnh

# Commands
t971550f3 = Lệnh

# Given to {client} already: {hosts}. Giving them again replaces what they had; to change one alone, click it under Hosts given.
tbe5d1d91 = Đã cấp cho { $client }: { $hosts }. Cấp lại sẽ thay thế quyền cũ của chúng; muốn sửa riêng một máy, hãy bấm vào nó trong Máy chủ đã cấp.

# It never sees a key, a password or a passphrase: a host that would ask for one is refused, and one whose key is not known yet waits for you to trust it. A host's output can carry words meant to steer an agent: give hosts to one you trust with them.
t37801a34 = Nó không bao giờ thấy khoá, mật khẩu hay cụm mật khẩu: máy chủ đòi một trong số đó sẽ bị từ chối, còn máy chủ có khoá chưa biết sẽ chờ bạn tin cậy. Đầu ra của máy chủ có thể chứa những lời nhằm điều khiển agent: chỉ cấp máy chủ cho client mà bạn tin tưởng giao chúng.

# {given} of {most} hosts on Free: take one back, or get Plus to give AI as many as you like.
td4cda0c4 = { $given } trên { $most } máy chủ với gói Free: hãy thu hồi một máy chủ, hoặc mua Plus để cấp cho AI bao nhiêu tuỳ thích.

# Subscribe
t006ab0a3 = Đăng ký

# Buy Plus
tafc5ca81 = Mua Plus

# When AI runs a command
tc94fc353 = Khi AI chạy lệnh

# For hosts given from now on; each can be set apart in the table above. Every command is kept in AI activity, whichever this is.
t608375b2 = Cho các máy chủ được cấp từ giờ trở đi; mỗi máy chủ có thể đặt riêng trong bảng phía trên. Mọi lệnh đều được giữ trong Hoạt động AI, dù chọn chế độ nào.

# Risky: a command with any of these, a line each, waits for you
te371b0dd = Rủi ro: lệnh có bất kỳ từ nào sau đây, mỗi từ một dòng, sẽ chờ bạn

# The usual list
tcc58d242 = Danh sách mặc định

# Lines of the usual list this one does not have: a click puts one in where the cursor is in the list, or at its end.
t99899f7d = Những dòng của danh sách mặc định mà danh sách này chưa có: bấm một dòng để chèn nó vào chỗ con trỏ trong danh sách, hoặc vào cuối.

# Add them
t2ad0d606 = Thêm vào

# It runs at once where risky ones wait: no line of the list is in it.
t3bec247c = Ở nơi lệnh rủi ro phải chờ, lệnh này chạy ngay: nó không có dòng nào của danh sách.

# It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t8810b528 = Lệnh đang chờ bạn: shellwing không biết được nó chạy gì, vì chương trình của nó đến từ một biến, một lệnh khác hoặc một pipe.

# It waits for you: it has {words}, from the risky list.
tf2b709df = Lệnh đang chờ bạn: nó có { $words }, thuộc danh sách rủi ro.

# Kept on this computer, as plain text, in parts of {part} MB: what each command printed, its first 64 KB. When they are more than this, the oldest part goes. AI activity shows the last 1000, and clears them all.
tc60b799b = Được lưu trên máy này dưới dạng văn bản thường, chia thành các phần { $part } MB: output của mỗi lệnh, 64 KB đầu. Khi vượt mức này, phần cũ nhất bị xoá. Hoạt động AI hiện 1000 lệnh gần nhất, và có thể xoá tất cả.

# At least {least} MB: {mb} MB is kept until then.
t4a3240e4 = Tối thiểu { $least } MB: trong lúc này vẫn giữ { $mb } MB.

# sudo's password
t056c2757 = Mật khẩu sudo

# An agent's command that needs sudo's password waits for you to type it, every time; it never sees it. Allowed, it may be kept for that agent on that host this long, at most {most} minutes; 0: never kept.
t1f477160 = Lệnh của agent cần mật khẩu sudo luôn chờ bạn gõ mật khẩu; agent không bao giờ thấy nó. Khi đã cho phép, mật khẩu có thể được nhớ cho agent đó trên host đó trong khoảng thời gian này, tối đa { $most } phút; 0: không bao giờ nhớ.

# minutes
tadbcc5ee = phút

# unlock its windows
t7c69953e = mở khoá các cửa sổ của nó

# Confirm it is you to unlock shellwing.
t31ace1f1 = Xác nhận đó là bạn để mở khoá shellwing.

# Checking…
t87f62cb7 = Đang kiểm tra…

# Not confirmed: shellwing stays locked.
t1db04c44 = Chưa xác nhận: shellwing vẫn khoá.

# That is not the password.
t06b4bdb7 = Mật khẩu không đúng.

# Cannot confirm it is you: {e}
t0a90c137 = Không thể xác nhận đó là bạn: { $e }

# Windows Hello or your Windows password unlocks it.
tfe68d2e0 = Windows Hello hoặc mật khẩu Windows của bạn sẽ mở khoá.

# Touch ID or your Mac's password unlocks it.
tdd855245 = Touch ID hoặc mật khẩu máy Mac của bạn sẽ mở khoá.

# Your login password unlocks it.
t8eeb5228 = Mật khẩu đăng nhập của bạn sẽ mở khoá.

# Unlock
t9c799975 = Mở khoá

# Quit shellwing
t8857c967 = Thoát shellwing

# shellwing is locked
t665c7b6c = shellwing đang khoá

# Your login password
t2348e42c = Mật khẩu đăng nhập của bạn

# shellwing is locked: unlock it in its main window.
tf4ae07e3 = shellwing đang khoá: hãy mở khoá ở cửa sổ chính của nó.

# {what} is not in the App Store's shellwing.
t26a3e825 = { $what } không có trong shellwing bản App Store.

# The local terminal
t3c0a6ff9 = Terminal cục bộ

# Daylight
t29cc3b47 = Ánh ngày

# Paper
tfea8bfd9 = Giấy

# Soft gray
t6d3b9d7c = Xám dịu

# High contrast
tdc2a9fd1 = Tương phản cao

# Mist
td071b28c = Sương

# Sage
t5152348d = Xô thơm

# Lavender
t40f6ad0e = Oải hương

# Sand
t3e40cd83 = Cát

# Dusk
t44655688 = Hoàng hôn

# Neutral
te9330778 = Trung tính

# Graphite
tcc5f9dad = Than chì

# Midnight
tfc321421 = Nửa đêm

# Slate
t9637e38e = Đá phiến

# Dim
t35691dd9 = Dịu

# Deep sea
t372a2e54 = Biển sâu

# Espresso
t77f4d515 = Espresso

# Forest
t953ca480 = Rừng

# Plum
t1d8d478b = Mận

# An edit of {remote} was not written back to the server; the file is kept as {path}.
t62769e5b = Bản sửa của { $remote } chưa được ghi lại lên máy chủ; tệp được giữ ở { $path }.

# {n} edited file was not written back to the server; it is kept in Downloads: {files}. | {n} edited files were not written back to the server; they are kept in Downloads: {files}.
td8a345bd = { $n } tệp đã sửa chưa được ghi lại lên máy chủ; chúng được giữ trong Downloads: { $files }.

# no editor command
tbf2a5d3a = chưa có lệnh mở trình soạn thảo

# no text editor found
t6256b3da = không tìm thấy trình soạn thảo văn bản

# Name
t0fe07306 = Tên

# The connection ended.
tc85117e2 = Kết nối đã đóng.

# The connection ended while writing back.
t424caf2a = Kết nối đã đóng trong lúc ghi lại.

# Not connected.
tc9ec8929 = Chưa kết nối.

# Cannot make a folder to edit in: {err}
t4d82727e = Không tạo được thư mục để sửa: { $err }

# the text editor
t91cdab0c = trình soạn thảo văn bản

# Cannot start {who}: {e}
tc39185d1 = Không mở được { $who }: { $e }

# Not connected: written back once it is.
t8345869d = Chưa kết nối: sẽ ghi lại khi kết nối.

# Not written back: {e}
t6b172035 = Chưa ghi lại: { $e }

# Cannot move it to Downloads: {e}
t33407575 = Không chuyển được vào Downloads: { $e }

# not written back to the server: discard your changes?
t1adcdad0 = chưa ghi lại lên máy chủ: bỏ các thay đổi?

# opening…
t185c4e41 = đang mở…

# in the editor; each save is written back
tcf8122af = đang mở trong trình soạn thảo; mỗi lần lưu đều được ghi lại

# written back at {t}
t4a0a44e2 = đã ghi lại lúc { $t }

# writing back…
ta2088cca = đang ghi lại…

# changed on the server since you opened it
tf8056821 = đã thay đổi trên máy chủ từ lúc bạn mở

# not on the server; moved to Downloads as {name}
tbc889b90 = không còn trên máy chủ; đã chuyển vào Downloads thành { $name }

# Open
t538b10e9 = Mở

# Discard
t1e706c21 = Bỏ

# Keep in Downloads
t3052af2e = Giữ trong Downloads

# Show
t29742e5c = Hiện

# Overwrite
t78ff0e92 = Ghi đè

# Retry
t8036af59 = Thử lại

# Upload
t826f7f7c = Tải lên

# Not deleted: {err}
t74196840 = Chưa xoá: { $err }

# Edit in text editor
td8d39fb8 = Sửa bằng trình soạn thảo

# Edit in {editor}
te44cd57b = Sửa bằng { $editor }

# Open with default app
t5ef80ec5 = Mở bằng ứng dụng mặc định

# Download
t6964bb19 = Tải xuống

# Download As…
t955e4fd1 = Tải xuống thành…

# New folder…
t4f4860f1 = Thư mục mới…

# Upload…
tb19d9b38 = Tải lên…

# Refresh
t0815aad4 = Làm mới

# Copy path
tf165cb2b = Sao chép đường dẫn

# Rename…
t8628af0d = Đổi tên…

# Delete…
t2fed07aa = Xoá…

# link
t0ddb0669 = liên kết

# {percent}% · {rate}/s
td8a3a0d4 = { $percent }% · { $rate }/s

# starting…
t1a0ebe8f = đang bắt đầu…

# already there
te2f6c72d = đã có sẵn

# Merge
t8b725bc7 = Gộp

# Replace
te4d54f63 = Thay thế

# Skip
tc197c7e2 = Bỏ qua

# done · {size}
t38ca2d3b = xong · { $size }

# Files
te71d1b30 = Tệp

# Home
t52f50eae = Thư mục nhà

# New folder
t1926d127 = Thư mục mới

# Rename {old}
t2a3708da = Đổi tên { $old }

# Enter to save · Esc to cancel
t9abaa44e = Enter để lưu · Esc để huỷ

# Delete the folder {name} and everything in it?
t219d4be7 = Xoá thư mục { $name } và mọi thứ bên trong?

# Delete {name}?
t4397aaa4 = Xoá { $name }?

# Delete
t5797ea6a = Xoá

# Opening SFTP…
t6c4d75a4 = Đang mở SFTP…

# Loading…
tc4e2f181 = Đang tải…

# Empty folder.
t56515154 = Thư mục trống.

# Right-click a file or folder for its actions; drop files here to upload them.
t1377d961 = Nhấp chuột phải vào tệp hoặc thư mục để xem thao tác; thả tệp vào đây để tải lên.

# Production
t89cb4f3a = Production

# A name is needed.
tad1c356c = Cần có tên.

# Another group has this name.
tc0f2f206 = Đã có nhóm khác tên này.

# There is no config directory to save in.
t24dff34a = Không có thư mục cấu hình để lưu.

# This group cannot be found in hosts.toml.
tbc9872ca = Không tìm thấy nhóm này trong hosts.toml.

# New group
tb7b3f75a = Nhóm mới

# Group in hosts.toml
tfc009326 = Nhóm trong hosts.toml

# Not saved yet
t8662a2eb = Chưa lưu

# Same as the app
tf3e994b9 = Như của ứng dụng

# Theme for its hosts
t9d045818 = Chủ đề cho các máy chủ của nhóm

# None
t304ff7fb = Không

# Certificates from
te7ecc3f7 = Chứng chỉ từ

# No hosts yet. Choose this group in a host's editor.
t73e08796 = Chưa có máy chủ nào. Chọn nhóm này trong trình sửa của một máy chủ.

# Choose the group in a host's editor to put the host in it.
t880fbefc = Chọn nhóm trong trình sửa của máy chủ để đưa máy chủ vào nhóm.

# {n} host: {names} | {n} hosts: {names}
t79084a5c = { $n } máy chủ: { $names }

# Group
t0574902c = Nhóm

# Color
te5b43cf8 = Màu

# A host's own theme wins over its group's.
tad991bdd = Chủ đề riêng của máy chủ được ưu tiên hơn của nhóm.

# Its hosts sign in with a certificate from this organization on your shellwing server, good for a few hours. Its admins choose the accounts you may log in as.
t441237fe = Các máy chủ trong nhóm đăng nhập bằng chứng chỉ của tổ chức này trên máy chủ shellwing của bạn, có hiệu lực vài giờ. Quản trị viên của tổ chức chọn những tài khoản bạn được đăng nhập.

# Delete {title}?
ta14ea5b3 = Xoá { $title }?

# Delete {title}? Its {n} host stay. | Delete {title}? Its {n} hosts stay.
t7eb2e426 = Xoá { $title }? { $n } máy chủ của nhóm vẫn được giữ.

# Automatic
t616a6784 = Tự động

# Key file
t6ed7c612 = Tệp khoá

# Password
t2cc30838 = Mật khẩu

# Agent only
t80e1a754 = Chỉ agent

# optional
t49c5d8f9 = không bắt buộc

# 10.0.0.5 or host.example.com
t685963cf = 10.0.0.5 hoặc host.example.com

# your login name
t62d0236a = tên đăng nhập của bạn

# a host here, an ssh alias, or user@host
tdcf5544b = một máy chủ ở đây, một alias của ssh, hoặc user@host

# Staging
tcb81d7c6 = Staging

# Search icons
t024abc2b = Tìm icon

# Another host has this name.
te27e50cd = Đã có máy chủ khác tên này.

# No spaces.
t02933ecd = Không có khoảng trắng.

# Another host uses this.
t946bf8e8 = Máy chủ khác đã dùng.

# An address is needed.
t140a0aeb = Cần có địa chỉ.

# 1 to 65535.
t1bbc0d91 = Từ 1 đến 65535.

# Choose a key.
t6e8ece2a = Chọn một khoá.

# Seconds, 0 to 3600 (0: none).
tc0567af7 = Số giây, từ 0 đến 3600 (0: không dùng).

# A host cannot jump through itself.
t272071b9 = Máy chủ không thể nhảy qua chính nó.

# Jump hosts or a command: one of them, not both.
t1a129586 = Máy chủ trung gian hoặc một lệnh: chọn một, không dùng cả hai.

# new key
t2aaac45a = khoá mới

# the vault is not open
t97a4b927 = kho chưa mở

# No key made: {e}
t4e14e42b = Chưa tạo được khoá: { $e }

# A full path, such as /root/.ssh/id_ed25519.
ta80b048d = Một đường dẫn đầy đủ, như /root/.ssh/id_ed25519.

# Its passphrase
t279e8bbb = Cụm mật khẩu của nó

# That passphrase does not open it.
t05c6a9c1 = Cụm mật khẩu đó không mở được.

# {path} is not an OpenSSH private key.
te16bf944 = { $path } không phải khoá riêng OpenSSH.

# Not copied: {e}
t03370a6b = Chưa sao chép: { $e }

# Waiting for the password…
tc4be2aeb = Đang chờ mật khẩu…

# Add to the vault
t236cfbb2 = Thêm vào kho

# Read as administrator
t44c7c72e = Đọc bằng quyền quản trị

# Key file, read as administrator
t023daf07 = Tệp khoá, đọc bằng quyền quản trị

# The system asks for an administrator's password, once. The key then goes into the vault as one of your own: from then on your vault keeps it, not the file's owner, and it syncs to your other devices.
tfd88dc14 = Hệ thống hỏi mật khẩu quản trị một lần. Sau đó khoá vào kho như một khoá của bạn: từ đó kho của bạn giữ nó, không còn chủ của tệp, và nó đồng bộ sang các thiết bị khác của bạn.

# This host cannot be found in hosts.toml.
ta0e18527 = Không tìm thấy máy chủ này trong hosts.toml.

# You may connect to the hosts of {name}, not change them.
t90a5554d = Bạn được kết nối tới các máy chủ của { $name }, nhưng không được sửa chúng.

# This host's collection is no longer synced here.
tdd3d6aa3 = Bộ sưu tập của máy chủ này không còn được đồng bộ ở đây.

# {name} copy
t0d616a81 = { $name } bản sao

# Choose
t73c66160 = Chọn

# Chosen here: the host is not asked which system it runs.
tcef39ba0 = Chọn ở đây: không hỏi máy chủ đang chạy hệ điều hành nào.

# Automatic: {system}
td31d5fc9 = Tự động: { $system }

# Seen on the host, which is asked again at most once a day.
tfafb596b = Lấy từ máy chủ, hỏi lại tối đa một lần mỗi ngày.

# The host would not say which system it runs. It is asked again at most once a day.
t65649443 = Máy chủ không cho biết đang chạy hệ điều hành nào. Hỏi lại tối đa một lần mỗi ngày.

# Shows the system the host runs, once it has connected.
t1cc0e6ad = Hiện hệ điều hành máy chủ đang chạy, sau khi đã kết nối.

# Icon
t68e6cb10 = Icon

# Change
ta1de2fdd = Đổi

# Systems
t39f411dd = Hệ điều hành

# Cloud
tc0821b1e = Đám mây

# Themes
tbf419633 = Chủ đề

# No icon matches.
t23c804ac = Không có icon nào khớp.

# host name
t8465975e = tên máy chủ

# Reaches
t9a71395c = Đến

# Key
tcd1ac90c = Khoá

# Through
t2e38a41a = Qua

# Forwards
t5567756b = Chuyển tiếp

# It could not be read.
t54886f1b = Không đọc được.

# From ~/.ssh/config
t85f5968b = Từ ~/.ssh/config

# Host from ~/.ssh/config
t6a7dc843 = Máy chủ từ ~/.ssh/config

# shellwing reads this file but never writes to it. Edit it in your editor, or make a copy here to add a group, a theme, forwards or a saved password.
t509e342f = shellwing đọc tệp này nhưng không bao giờ ghi vào. Hãy sửa nó bằng trình soạn thảo của bạn, hoặc tạo một bản sao ở đây để thêm nhóm, chủ đề, chuyển tiếp cổng hay mật khẩu đã lưu.

# Open config file
t54ea8995 = Mở tệp cấu hình

# Copy to my hosts
t72c32fa6 = Sao chép vào máy chủ của tôi

# New host
t5c18d08d = Máy chủ mới

# Saved in hosts.toml
teae7befe = Lưu trong hosts.toml

# Alias for the command line
ted5013c8 = Tên gọi trên dòng lệnh

# Address
t700560f3 = Địa chỉ

# User
te0a63e12 = Người dùng

# Sign in
t744be623 = Đăng nhập

# {name} · in the vault · {kind}
tbf1c044e = { $name } · trong kho · { $kind }

# Choose a key
t32d1fb40 = Chọn một khoá

# {name}   in the vault · {kind}
ta6d50f9b = { $name }   trong kho · { $kind }

# Another key file…
t6f4497c1 = Tệp khoá khác…

# Key file as administrator…
t7c2b0195 = Tệp khoá bằng quyền quản trị…

# + Generate a key for this host
ta1a39e38 = + Tạo khoá cho máy chủ này

# + Generate a key for {host}
t2065d130 = + Tạo khoá cho { $host }

# the host
t39dac2c6 = máy chủ

# {name} is new: {host} does not have it yet. Saving and installing signs in once another way (a password, say), then adds it.
t7ecf0d6d = { $name } là khoá mới: { $host } chưa có nó. Lưu và cài đặt sẽ đăng nhập một lần bằng cách khác (ví dụ mật khẩu), rồi thêm khoá vào.

# Save and install on {host}
t1707b1d3 = Lưu và cài đặt lên { $host }

# This key is in your own vault: the others with access to {name} cannot sign in with it. Choose a key file they have, a password, or the organization's certificates.
t123028f6 = Khoá này nằm trong kho riêng của bạn: những người khác có quyền truy cập { $name } không đăng nhập được bằng nó. Hãy chọn một tệp khoá họ có, một mật khẩu, hoặc chứng chỉ của tổ chức.

# Tries the agent, then your keys in ~/.ssh and the vault, then asks for a password, like ssh.
t786a9bff = Thử agent, rồi các khoá trong ~/.ssh và trong kho, rồi hỏi mật khẩu, như ssh.

# Kept in the vault: no passphrase to ask for.
t74ee0f69 = Giữ trong kho: không cần hỏi cụm mật khẩu.

# Passphrase: asked for when needed, and can be saved in the vault.
tbdfc0bf6 = Cụm mật khẩu: hỏi khi cần, và có thể lưu vào kho.

# Asked for when connecting, and can be saved in the vault.
ta6140863 = Hỏi khi kết nối, và có thể lưu vào kho.

# Uses the keys in your ssh-agent.
t3a4ba988 = Dùng các khoá trong ssh-agent của bạn.

# {name} (from the group)
t5d454f47 = { $name } (theo nhóm)

# Same as the group
t046bf19d = Như của nhóm

# A certificate from the organization is tried first, before the way above.
t07c38387 = Chứng chỉ của tổ chức được thử trước, trước cách ở trên.

# + Add jump
t3f09cb93 = + Thêm máy nhảy

# Route
td7d630be = Đường đi

# Jump through, in order
tfc8a9b1f = Nhảy qua, theo thứ tự

# Enter adds what you typed · Esc stops adding
ta13c2c20 = Enter để thêm điều đã gõ · Esc để thôi thêm

# Or through a command
t7ba76a07 = Hoặc đi qua một lệnh

# Its input and output carry the connection, as ssh's ProxyCommand: %h, %p, %r and %n are the host, port, user and name. It runs on computers, not phones.
t011a46a2 = Đầu vào và đầu ra của lệnh mang kết nối, như ProxyCommand của ssh: %h, %p, %r và %n là máy chủ, cổng, người dùng và tên. Lệnh chạy trên máy tính, không chạy trên điện thoại.

# + Add forward
tcfdf6ef4 = + Thêm chuyển tiếp

# Port forwarding
tb033f949 = Chuyển tiếp cổng

# Set up every time this host connects.
t0d74aaf9 = Thiết lập mỗi lần máy chủ này kết nối.

# Sync
t89a71bba = Đồng bộ

# Keep on this device only
t20b0191f = Chỉ giữ trên thiết bị này

# Not synced: other devices do not see this host.
t657130a6 = Không đồng bộ: các thiết bị khác không thấy máy chủ này.

# Synced with your other devices when sync is on.
tb80f1c8f = Đồng bộ với các thiết bị khác của bạn khi bật đồng bộ.

# {n} (this host only)
tb6562d26 = { $n } (chỉ máy chủ này)

# Organize
t6ddb17ec = Sắp xếp

# My hosts
tcb6506f0 = Máy chủ của tôi

# Saved in
tf3fe99c3 = Lưu trong

# Everybody with access to the collection sees it, end-to-end encrypted.
t4152ce3a = Mọi người có quyền truy cập bộ sưu tập đều thấy, được mã hoá đầu-cuối.

# Only you see it, on your devices.
t6f22a0a3 = Chỉ bạn thấy, trên thiết bị của bạn.

# Saving moves it from {from} to {to}: it is deleted for everybody with access to {from}.
t4c0827d7 = Lưu sẽ chuyển nó từ { $from } sang { $to }: nó bị xoá với mọi người có quyền truy cập { $from }.

# Saving moves it from {from} to {to}.
taf4375c8 = Lưu sẽ chuyển nó từ { $from } sang { $to }.

# In the collection {name}: everybody with access to it sees it.
t98d877a2 = Trong bộ sưu tập { $name }: mọi người có quyền truy cập đều thấy.

# Tags
t76bda0c0 = Thẻ

# + New group…
t9d11ac85 = + Nhóm mới…

# New group's name
t2e4cb82f = Tên nhóm mới

# Made when you save this host.
taf695c2c = Được tạo khi bạn lưu máy chủ này.

# Shown on the tab and the pane border
t090fc8f1 = Hiện trên tab và viền khung

# Favorite: listed first in the host list
t527b0c5e = Yêu thích: xếp đầu danh sách máy chủ

# Terminal
t93c562d1 = Terminal

# Theme
t4eaf7c92 = Chủ đề

# Run after connecting
t2b3c50ce = Chạy sau khi kết nối

# Typed into the shell once it is ready, after every connect and reconnect.
t2ac048fc = Gõ vào shell khi nó sẵn sàng, sau mỗi lần kết nối và kết nối lại.

# App setting
t4e528c40 = Cài đặt của ứng dụng

# Ask
t7cfd61b2 = Hỏi

# Accept new
ta6e1de9b = Chấp nhận khoá mới

# Strict
t6d561894 = Nghiêm ngặt

# Always
tad4bbd04 = Luôn luôn

# Never
tb2ff2b29 = Không bao giờ

# none
tada7afdb = không

# {s} s
te78896af = { $s } giây

# Advanced
t60f3de7b = Nâng cao

# Unknown host key
t57114866 = Khoá máy chủ chưa biết

# The app's setting is {app_key} now. A changed key is always refused.
t6669805b = Cài đặt của ứng dụng hiện là { $app_key }. Khoá đã thay đổi luôn bị từ chối.

# Session log
t54c8d181 = Nhật ký phiên

# Always: each session is logged to a file from its start. Never: not even when the app logs every session. The app logs {logs} now.
t9ccf92c6 = Luôn luôn: mỗi phiên được ghi vào tệp từ lúc bắt đầu. Không bao giờ: kể cả khi ứng dụng ghi mọi phiên. Ứng dụng hiện ghi { $logs }.

# every session
t4dbfb628 = mọi phiên

# Keepalive
t3d5b35a9 = Giữ kết nối

# Seconds between checks; 0: none. Empty: the app's setting ({app_alive}).
t66f5835d = Số giây giữa các lần kiểm tra; 0: không dùng. Để trống: theo cài đặt của ứng dụng ({ $app_alive }).

# Forward my agent to this host
t80664148 = Chuyển tiếp agent của tôi tới máy chủ này

# While you are connected, whoever is root on this host can sign in elsewhere with your keys too. Only for hosts you trust.
t741afb89 = Trong lúc bạn kết nối, ai có quyền root trên máy chủ này cũng có thể dùng khoá của bạn để đăng nhập nơi khác. Chỉ dùng cho máy chủ bạn tin tưởng.

# From this host you could then git push or ssh further with the keys on this computer; they are never copied there.
t01f5f399 = Từ máy chủ này bạn có thể git push hoặc ssh tiếp bằng các khoá trên máy tính này; chúng không bao giờ bị sao chép lên đó.

# X11 windows
td33b1f40 = Cửa sổ X11

# As ~/.ssh/config
tff363503 = Theo ~/.ssh/config

# Untrusted
tb69519d9 = Không tin cậy

# Trusted
t102c70dc = Tin cậy

# Lets programs on the host open windows here, on an X server. Untrusted ones are kept from your other windows and keyboard; trusted ones are not, so only for hosts you trust.
t07477a92 = Cho phép chương trình trên máy chủ mở cửa sổ tại đây, trên một X server. Chương trình không tin cậy bị tách khỏi các cửa sổ khác và bàn phím của bạn; chương trình tin cậy thì không, nên chỉ dùng với máy chủ bạn tin tưởng.

# Some fields need a look.
teaa35f1a = Có vài trường cần xem lại.

# Delete {title} for everybody with access to {collection}?
t29fd2554 = Xoá { $title } cho mọi người có quyền truy cập { $collection }?

# Delete {title} from hosts.toml?
t596a83da = Xoá { $title } khỏi hosts.toml?

# Duplicate
tfc330336 = Nhân bản

# Save and connect
t83731197 = Lưu và kết nối

# Command palette
td54729b1 = Bảng lệnh

# New tab
td3a5555a = Tab mới

# Close the pane
tc4b0686e = Đóng khung

# Split right
t7c661b21 = Chia sang phải

# Split down
t8ebf2909 = Chia xuống dưới

# Pane to the left
tbf1cdf5c = Khung bên trái

# Pane to the right
tddc060a9 = Khung bên phải

# Pane above
t842141d6 = Khung phía trên

# Pane below
t46005f86 = Khung phía dưới

# Next tab
tb7610e87 = Tab sau

# Previous tab
t2908a747 = Tab trước

# Go to tab 1–9
t412f3292 = Tới tab 1–9

# Every tab, by host
td3226d58 = Mọi tab, theo máy chủ

# Host list
t2c78c1d9 = Danh sách máy chủ

# Find in the pane
t9dcfe91c = Tìm trong khung

# Type in every pane
t5938c30b = Gõ vào mọi khung

# Settings
t4b058728 = Cài đặt

# Next theme
t9f747e2d = Giao diện sau

# Previous theme
t4c4139ed = Giao diện trước

# Quit
tc7b3d356 = Thoát

# Paste
tb34a0288 = Dán

# Larger text
t0acf4d25 = Chữ to hơn

# Smaller text
t3c9ae792 = Chữ nhỏ hơn

# Text at its set size
tfd1aa132 = Chữ về cỡ đã đặt

# Scroll up a page
t3904cd21 = Cuộn lên một trang

# Scroll down a page
t6cd6ecda = Cuộn xuống một trang

# Back to the bottom
t8f497cc3 = Về cuối

# {key} alone is for typing: hold Cmd, Ctrl or Option with it.
ta81ce4ca = { $key } riêng lẻ là để gõ chữ: hãy giữ kèm Cmd, Ctrl hoặc Option.

# {key} alone is for typing: hold Ctrl or Alt with it.
t834f7024 = { $key } riêng lẻ là để gõ chữ: hãy giữ kèm Ctrl hoặc Alt.

# {key} belongs to the system: it never reaches Shellwing.
tcf75feb6 = { $key } thuộc về hệ thống: nó không bao giờ tới được Shellwing.

# {key} is {what}, which cannot be changed.
t01906ac3 = { $key } là { $what }, phím này không đổi được.

# config.toml, [shortcuts]: no shortcut is named `{name}`.
t331b3467 = config.toml, [shortcuts]: không có phím tắt nào tên `{ $name }`.

# config.toml, [shortcuts] {name}: `{key}`: {error}
tb915b010 = config.toml, [shortcuts] { $name }: `{ $key }`: { $error }

# config.toml, [shortcuts] {name}: {why}
t71adda1f = config.toml, [shortcuts] { $name }: { $why }

# config.toml, [shortcuts]: `{key}` is given to both {kept} and {lost}; {kept} keeps it.
te833da37 = config.toml, [shortcuts]: `{ $key }` được gán cho cả { $kept } và { $lost }; { $kept } giữ nó.

# config.toml, [shortcuts] {name}: `{key}` does not fit; only go_to_tab takes `digit` (1 to 9), and it takes nothing else.
ta357f31b = config.toml, [shortcuts] { $name }: `{ $key }` không hợp; chỉ go_to_tab nhận `digit` (1 đến 9), và nó không nhận gì khác.

# Import
t573e0af4 = Nhập

# No hosts in it.
tbb05fee9 = Không có máy chủ nào trong đó.

# Looking for other SSH apps…
tb71f4415 = Đang tìm các app SSH khác…

# No other SSH app with hosts was found here.
tecba4271 = Không tìm thấy app SSH nào khác có máy chủ trên máy này.

# Import hosts
t956d1e67 = Nhập máy chủ

# Found on this computer
td811df9d = Tìm thấy trên máy này

# Or a file another app exported
t9e7f0266 = Hoặc một file do app khác xuất ra

# Choose a file or folder…
t379a2c2c = Chọn file hoặc thư mục…

# PuTTY or KiTTY .reg, MobaXterm .mxtsessions, SecureCRT's XML or Sessions folder, Xshell .xts or Sessions folder, Tabby's config.yaml, an ssh config, or CSV with a header.
tf846074b = File .reg của PuTTY hoặc KiTTY, .mxtsessions của MobaXterm, file XML hoặc thư mục Sessions của SecureCRT, .xts hoặc thư mục Sessions của Xshell, config.yaml của Tabby, file ssh config, hoặc CSV có dòng tiêu đề.

# Passwords are not imported: a host asks for its own the first time, and offers to keep it in the vault.
t1b7a0685 = Mật khẩu không được nhập: lần đầu kết nối, máy chủ sẽ hỏi mật khẩu và đề nghị lưu vào kho.

# Import from {app}
tb591e273 = Nhập từ { $app }

# {n} host checked, of {total}. | {n} hosts checked, of {total}.
t18f6360c = Đã chọn { $n } trên { $total } máy chủ.

# {was} here is another host: named apart.
t3dd0ab4e = Ở đây đã có một máy chủ khác tên { $was }: máy chủ này được đặt tên khác.

# Already here as {name}.
t536acaec = Đã có ở đây với tên { $name }.

# Added: other hosts go through it.
te8d2ba16 = Được thêm vào: các máy chủ khác đi qua máy chủ này.

# No group
t2721e1c1 = Không có nhóm

# {n} left out | {n} left out
t1e072c4b = { $n } mục bị bỏ qua

# This is not a file hosts can be imported from.
tad56c9e9 = Không nhập được máy chủ từ file này.

# {app} keeps this file encrypted, so it cannot be read here.
t63a77bb5 = { $app } mã hoá file này nên không đọc được ở đây.

# Cannot read it: {e}
t4fd94e68 = Không đọc được: { $e }

# Its key is PuTTY's .ppk: convert it with puttygen (OpenSSH format) to sign in with it.
t484769a7 = Khoá của máy chủ này là .ppk của PuTTY: hãy chuyển sang định dạng OpenSSH bằng puttygen để đăng nhập bằng nó.

# Its key {name} is in {app}'s own store: export it there, then add it under Keys.
t09682d64 = Khoá { $name } nằm trong kho riêng của { $app }: hãy xuất nó từ đó, rồi thêm vào mục Khoá.

# Its jump host {name} is not among the hosts: left out.
t00d9e5b4 = Máy chủ trung gian { $name } không có trong danh sách: đã bỏ qua.

# {name}: not SSH ({protocol})
te0c47344 = { $name }: không phải SSH ({ $protocol })

# {name}: no address
t9f701d25 = { $name }: không có địa chỉ

# Reading…
t6aad8485 = Đang đọc…

# Back
tc2954bc2 = Quay lại

# Import {n} host | Import {n} hosts
t040b2da6 = Nhập { $n } máy chủ

# Hide the password
te44ecfcb = Ẩn mật khẩu

# Show the password
t6d746fd8 = Hiện mật khẩu

# Not read: the password was not given.
tf6b727a9 = Chưa đọc: mật khẩu chưa được nhập.

# Not read: the system did not allow it.
t0def7028 = Chưa đọc: hệ thống không cho phép.

# This system cannot ask for an administrator's password.
t8f851e9c = Hệ thống này không hỏi được mật khẩu quản trị.

# Not read: {why}
t9133669c = Chưa đọc: { $why }

# Ed25519 (recommended)
t7294b934 = Ed25519 (khuyên dùng)

# A name, to tell your keys apart
t6c2bbece = Một cái tên, để phân biệt các khoá

# Copied the public key.
t66ef7116 = Đã sao chép khoá công khai.

# Not renamed: {e}
t836adf69 = Chưa đổi tên: { $e }

# Servers that have its public key will not let it in from here any more, from any of your devices.
tf9cc53bc = Các máy chủ có khoá công khai của nó sẽ không còn cho nó đăng nhập từ đây nữa, từ bất kỳ thiết bị nào của bạn.

# {hosts} sign in with it: they will try the other ways (the agent, ~/.ssh, a password) instead. Servers that have its public key keep it until you remove it there.
t20cb489a = { $hosts } đăng nhập bằng khoá này: chúng sẽ thử các cách khác (agent, ~/.ssh, mật khẩu). Các máy chủ có khoá công khai của nó vẫn giữ cho đến khi bạn gỡ ở đó.

# Deleted {name}.
t0c7abd07 = Đã xoá { $name }.

# Not deleted: {e}
t12e9b880 = Chưa xoá: { $e }

# The two passphrases differ.
teb0402b1 = Hai cụm mật khẩu không khớp.

# the key is not in the vault
t7ab0b044 = khoá không có trong kho

# the key does not read
t25447ed3 = không đọc được khoá

# Written to {path} and its .pub.
td30d7d74 = Đã ghi vào { $path } và tệp .pub của nó.

# Not written: {e}
t3ccd278a = Chưa ghi: { $e }

# Cannot read {path}: {e}
t7b24cd24 = Không đọc được { $path }: { $e }

# Saved the passphrase of {file_name}: it is not asked for again.
t181d393f = Đã lưu cụm mật khẩu của { $file_name }: sẽ không bị hỏi lại.

# Not saved: {e}
ta9354472 = Chưa lưu: { $e }

# {name} is in the vault now, and syncs to your other devices.
td3d8b162 = { $name } đã ở trong kho, và được đồng bộ sang các thiết bị khác của bạn.

# {name} is in the ssh-agent now, until it stops.
tf6d081d4 = { $name } đã ở trong ssh-agent, cho đến khi agent dừng.

# Not added: {e}
t6ff07db9 = Chưa thêm: { $e }

# {name} is out of the ssh-agent.
t5ed55b5e = { $name } đã được gỡ khỏi ssh-agent.

# Not removed: {e}
t7b4feb23 = Chưa gỡ: { $e }

# The key is not in the vault.
t16ca2ffe = Khoá không có trong kho.

# Forgot the passphrase of {path}: it is asked for again.
t4b242af5 = Đã quên cụm mật khẩu của { $path }: sẽ được hỏi lại.

# Not forgotten: {e}
t0e3fb3a1 = Chưa quên: { $e }

# not used by a host yet
t7a67a5ad = chưa máy chủ nào dùng

# used by {one}
tefe52e8f = được { $one } dùng

# used by {a}, {b}
t72e17f0a = được { $a }, { $b } dùng

# used by {n} host | used by {n} hosts
tb629858a = được { $n } máy chủ dùng

# Copy public key
tccf653ee = Sao chép khoá công khai

# Install on…
t0dfc84df = Cài đặt lên…

# no passphrase
ta9025922 = không có cụm mật khẩu

# passphrase saved in the vault
t2c083e8e = cụm mật khẩu đã lưu trong kho

# passphrase
t643fc8a5 = cụm mật khẩu

# also in the vault
t867e5d66 = cũng có trong kho

# the same key as {path}
t0e1c7d80 = cùng khoá với { $path }

# the same key as {name} in the vault
tdfa4ba60 = cùng khoá với { $name } trong kho

# only in the agent
t3c2bc198 = chỉ có trong agent

# the agent's key
t7e7cc13c = khoá của agent

# (no comment)
t786863d8 = (không có ghi chú)

# Export to file…
t7b929ace = Xuất ra tệp…

# A passphrase, or none
t79f95085 = Một cụm mật khẩu, hoặc để trống

# The passphrase again
tc3b3d2cc = Nhập lại cụm mật khẩu

# Remove from ssh-agent
td745f8e9 = Gỡ khỏi ssh-agent

# Add to ssh-agent
t44341cdb = Thêm vào ssh-agent

# Copy to vault
t7ac5f049 = Sao chép vào kho

# Save its passphrase…
tf91e6d9a = Lưu cụm mật khẩu của nó…

# Forget its saved passphrase
tc70cfa3b = Quên cụm mật khẩu đã lưu

# Generate a key
t1824e4f6 = Tạo khoá

# Only for you, to tell your keys apart.
te5c40fac = Chỉ cho bạn, để phân biệt các khoá.

# Type
td155d06d = Loại

# Ed25519 is short, fast and taken by OpenSSH 6.5 and later. RSA for very old servers.
t4146388b = Ed25519 ngắn, nhanh và được OpenSSH 6.5 trở lên chấp nhận. RSA dành cho máy chủ rất cũ.

# Comment
t984f9ffe = Ghi chú

# Written at the end of the public key: what a server's authorized_keys shows.
t2a1f71fd = Ghi ở cuối khoá công khai: điều authorized_keys của máy chủ hiển thị.

# Kept in the vault, encrypted, and synced to your other devices, so it needs no passphrase. To use it with ssh or git too, export it to a file, with a passphrase if you like.
t504dc243 = Giữ trong kho, đã mã hoá, và đồng bộ sang các thiết bị khác của bạn, nên không cần cụm mật khẩu. Muốn dùng nó với ssh hay git, hãy xuất ra tệp, kèm cụm mật khẩu nếu muốn.

# Generating…
t12235a6b = Đang tạo…

# Generate
tc75562b2 = Tạo

# {name} is ready
t17060a6b = { $name } đã sẵn sàng

# A server lets this key in once its public key is in the server's ~/.ssh/authorized_keys. Install it on a host from here, or copy it into a web console (GitHub, GitLab, a cloud provider).
tb989d6aa = Máy chủ chấp nhận khoá này khi khoá công khai của nó có trong ~/.ssh/authorized_keys của máy chủ. Hãy cài nó lên một máy chủ từ đây, hoặc dán vào trang quản trị web (GitHub, GitLab, nhà cung cấp cloud).

# Public key
t9981f45f = Khoá công khai

# Done
t8dd31791 = Xong

# Install on a host…
ta8313af0 = Cài đặt lên một máy chủ…

# Import a key file as administrator
t74d1b96b = Nhập tệp khoá bằng quyền quản trị

# Rename the key
t2c552c07 = Đổi tên khoá

# Rename
tc80631f3 = Đổi tên

# Export {name}
t78124df8 = Xuất { $name }

# Written as an OpenSSH key file, for ssh, git and other tools, with its .pub beside it. A passphrase locks the file; the key in the vault stays as it is.
teb4d5edb = Ghi thành tệp khoá OpenSSH, cho ssh, git và các công cụ khác, kèm tệp .pub bên cạnh. Cụm mật khẩu sẽ khoá tệp; khoá trong kho vẫn giữ nguyên.

# Passphrase
t191a2dc5 = Cụm mật khẩu

# Again
t58fb56ef = Nhập lại

# Choose where…
t65990425 = Chọn nơi lưu…

# Unlock {path}
ta8940d72 = Mở khoá { $path }

# This key file has a passphrase. Type it to copy the key into the vault, where it needs none; the file stays as it is.
tc1aba63d = Tệp khoá này có cụm mật khẩu. Nhập nó để sao chép khoá vào kho, nơi không cần cụm mật khẩu; tệp vẫn giữ nguyên.

# This key file has a passphrase. Type it to hand the key to the ssh-agent; the file stays as it is.
td51093f3 = Tệp khoá này có cụm mật khẩu. Nhập nó để giao khoá cho ssh-agent; tệp vẫn giữ nguyên.

# Save the passphrase of {path}
ta6e38b23 = Lưu cụm mật khẩu của { $path }

# Kept in the vault, encrypted, and synced: shellwing then signs in with this key without asking, here and on your other devices.
tf45d84f1 = Giữ trong kho, đã mã hoá, và được đồng bộ: shellwing sẽ đăng nhập bằng khoá này mà không hỏi, ở đây và trên các thiết bị khác của bạn.

# Asking the agent…
tabb2eee4 = Đang hỏi agent…

# No agent, or it holds no keys.
tcad7e01e = Không có agent, hoặc agent không giữ khoá nào.

# Keys
t602b32ed = Khoá

# Import key file…
t68acce01 = Nhập tệp khoá…

# As administrator…
t51b1ff28 = Bằng quyền quản trị…

# Generate key…
t0d000853 = Tạo khoá…

# Keys for signing in to servers. Keys you generate or import here are kept in the vault, encrypted, and sync to your other devices.
t9da1da72 = Các khoá để đăng nhập vào máy chủ. Khoá bạn tạo hoặc nhập ở đây được giữ trong kho, đã mã hoá, và đồng bộ sang các thiết bị khác của bạn.

# The vault cannot be read: {p}
t650c9448 = Không đọc được kho: { $p }

# In the vault
ta13ebcfd = Trong kho

# synced · used only by shellwing
t0714e99d = đã đồng bộ · chỉ shellwing dùng

# None yet: generate one, or copy one of your key files here.
t95a0c0ba = Chưa có: hãy tạo một khoá, hoặc sao chép một tệp khoá của bạn vào đây.

# In ~/.ssh
t6420c141 = Trong ~/.ssh

# key files on this computer, shared with ssh and git
t77dbc96f = các tệp khoá trên máy tính này, dùng chung với ssh và git

# No key files.
t4c7991a8 = Không có tệp khoá.

# In ssh-agent
t98288f7c = Trong ssh-agent

# offered first when connecting
tc83ab408 = được thử trước tiên khi kết nối

# Hosts set to Automatic try the agent, then ~/.ssh, then the vault, then ask for a password.
t0d28103e = Máy chủ đặt Tự động sẽ thử agent, rồi ~/.ssh, rồi kho, rồi hỏi mật khẩu.

# Find a host, or type one to find hashed lines
te7877ac6 = Tìm máy chủ, hoặc gõ tên để tìm các dòng đã băm

# Cannot read known_hosts: {e}
t57b65f0a = Không đọc được known_hosts: { $e }

# Removed line {line}: the next connection to it asks about its key. The file as it was is known_hosts.old.
tcea0bcc6 = Đã xoá dòng { $line }: lần kết nối tới máy chủ đó sẽ hỏi lại về khoá. Tệp lúc trước được giữ là known_hosts.old.

# No hosts yet: each one you trust is added here.
t72b46d71 = Chưa có máy chủ nào: mỗi máy chủ bạn tin tưởng được thêm vào đây.

# None matches.
tc9b5b29c = Không có kết quả.

# a hashed name
t87a3980c = một tên đã băm

# {typed} (hashed)
t63339ce3 = { $typed } (đã băm)

# {names} and {hashed} hashed
ta6fa2480 = { $names } và { $hashed } đã băm

# revoked
tb4e706f5 = đã thu hồi

# certificate authority
t5299ff65 = tổ chức cấp chứng chỉ

# {fingerprint} · line {line}
t25339948 = { $fingerprint } · dòng { $line }

# Known hosts
tc951355f = Máy chủ đã biết

# Open known_hosts
t61ed7186 = Mở known_hosts

# The servers you trust, and their keys, from {path}: the same file ssh reads. A server showing another key is refused, and its pane says what changed. Removing one makes the next connection ask about it again.
tfb280692 = Các máy chủ bạn tin tưởng, cùng khoá của chúng, từ { $path }: cùng tệp mà ssh đọc. Máy chủ đưa ra khoá khác sẽ bị từ chối, và khung của nó cho biết điều gì đã thay đổi. Gỡ một máy chủ thì lần kết nối sau sẽ hỏi lại.

# {n} key | {n} keys
tc219ff12 = { $n } khoá

# Snippet library
t1212f75d = Thư viện đoạn lệnh

# Its tool (PostgreSQL)
tff6e50ee = Theo công cụ (PostgreSQL)

# Its task (Backup)
t301e1817 = Theo việc (Backup)

# Both (PostgreSQL · Backup)
t116d70a6 = Cả hai (PostgreSQL · Backup)

# Find a command: a tool, a task, a word…
tc13a8368 = Tìm lệnh: một công cụ, một việc, một từ…

# The vault is locked: unlock it in the main window.
te327c98e = Kho đang khoá: hãy mở khoá ở cửa sổ chính.

# {n} snippet added: run it from the palette. | {n} snippets added: run them from the palette.
t10cc86d5 =
    { $n ->
       *[other] Đã thêm { $n } đoạn lệnh: chạy từ bảng lệnh.
    }

# Every task
t27417099 = Mọi việc

# Not added yet
t18e34a9e = Chưa thêm

# Every tool
t72ff8f76 = Mọi công cụ

# Added
tb35c3185 = Đã thêm

# Nothing here: try other words, or every task.
ta46c06a7 = Không có gì: thử từ khác, hoặc chọn mọi việc.

# Pick the {n} not added yet | Pick all {n} not added yet
tb7c21d1f =
    { $n ->
       *[other] Chọn cả { $n } lệnh chưa thêm
    }

# Pick the {n} shown | Pick all {n} shown
tbaef77d7 =
    { $n ->
       *[other] Chọn cả { $n } lệnh đang hiện
    }

# Makes changes
te471188d = Có thay đổi

# Added ✓
t27d1ed36 = Đã thêm ✓

# Added ×{n}
t9e411fdf = Đã thêm ×{ $n }

# Click a command to see it, and adjust it before adding. Tick those to add.
t72e679a1 = Bấm vào một lệnh để xem và chỉnh trước khi thêm. Tick những lệnh muốn thêm.

# Docs ↗
tffd1857b = Tài liệu ↗

# Options
t353e0d45 = Tuỳ chọn

# Run with sudo
tf1d67ebb = Chạy với sudo

# it needs root
t992a8383 = cần quyền root

# Runs
t9a5f395b = Chạy ở đâu

# On the host
t1842b6cb = Trên máy chủ

# In a Docker container: asks which
te04a8531 = Trong một container Docker: hỏi container nào

# The files it reads or writes are the container's.
t33082a7c = Các tệp nó đọc hay ghi là của container.

# None: it asks, or goes without
tfc99399b = Không: công cụ tự hỏi, hoặc chạy không cần

# It reads {var}: give it an environment that has it.
t1a1c7252 = Nó đọc { $var }: hãy gắn một bộ biến có biến này.

# has {var}
t4d81af7a = có { $var }

# None yet: add one in Settings › Environments.
t769ef9f6 = Chưa có: thêm trong Cài đặt › Biến môi trường.

# Asked when it runs: {names}. Once added, it is yours: edit it in its window.
tfc64bf52 = Hỏi khi chạy: { $names }. Thêm rồi là của bạn: sửa trong cửa sổ của nó.

# It makes changes: added, it is typed and waits for you to press Enter.
t4d1e2e14 = Lệnh này thay đổi hệ thống: khi thêm, nó chỉ được gõ vào và chờ bạn nhấn Enter.

# In your snippets once. | In your snippets {n} times.
t028f555a =
    { $n ->
       *[other] Có { $n } lần trong đoạn lệnh của bạn.
    }

# {n} picked | {n} picked
tf375b5ad =
    { $n ->
       *[other] Đã chọn { $n }
    }

# Tick the commands to add; each becomes a snippet of your own.
t71ce4a51 = Tick các lệnh muốn thêm; mỗi lệnh thành một đoạn lệnh của riêng bạn.

# Add {n} to my snippets | Add {n} to my snippets
t9489b24d =
    { $n ->
       *[other] Thêm { $n } vào đoạn lệnh của tôi
    }

# Add to my snippets
tacccc61d = Thêm vào đoạn lệnh của tôi

# File under
t7be2ad59 = Xếp vào

# No config directory to save to.
ta5f37ee4 = Không có thư mục cấu hình để lưu.

# Theme `{want}` not found; using the default.
t1cda442a = Không tìm thấy chủ đề `{ $want }`; dùng chủ đề mặc định.

# {host} sets its own theme in hosts.toml; change it there.
tec1b7d01 = { $host } tự đặt chủ đề riêng trong hosts.toml; hãy đổi ở đó.

# Theme `{id}` not found.
tbae3cb18 = Không tìm thấy chủ đề `{ $id }`.

# Blue and slate
t35054fdd = Xanh dương và xám xanh

# Purple and pink
t6bae17ce = Tím và hồng

# Green and teal
tfc91f0a1 = Xanh lá và xanh ngọc

# Warm
t04a11b58 = Ấm

# Gradient
t993c73c5 = Chuyển màu

# Gradient, light
td685ec1b = Chuyển màu, sáng

# Light, cool
tf5e42e16 = Sáng, lạnh

# Light, warm
tdd571ace = Sáng, ấm

# Your themes
tb2e83d5c = Chủ đề của bạn

# About shellwing
t884dc61f = Giới thiệu shellwing

# Settings…
t64d0d0b4 = Cài đặt…

# Services
t63b30055 = Dịch vụ

# Hide shellwing
t0b646e04 = Ẩn shellwing

# Hide Others
tb1ea29d0 = Ẩn ứng dụng khác

# Show All
ta23c130f = Hiện tất cả

# Edit
tc2c76cb1 = Sửa

# Cut
t58e25863 = Cắt

# Select All
tcd7e3b12 = Chọn tất cả

# Window
te78631fd = Cửa sổ

# Minimize
tf0ffec5d = Thu nhỏ

# Zoom
t62399752 = Phóng to/thu nhỏ

# Help
tb89df01a = Trợ giúp

# shellwing Website
t2900a847 = Trang web shellwing

# Image from {host}
t4b45629c = Ảnh từ { $host }

# Loading the image…
t457184d7 = Đang tải ảnh…

# Image not synced yet
tf2f8e6ad = Ảnh chưa đồng bộ xong

# The image cannot be shown
teac0ac18 = Không hiển thị được ảnh

# The pasted image
t10124f90 = Ảnh vừa dán

# {name} is too large to be an image here.
t6bd6209b = { $name } quá lớn để làm ảnh ở đây.

# {name} cannot be read: {e}
teff3eb8d = Không đọc được { $name }: { $e }

# {name} is not an image that can be read.
t53d0e31f = { $name } không phải ảnh đọc được.

# {name} is too large an image ({width} × {height}).
tad4a609d = { $name } là ảnh quá lớn ({ $width } × { $height }).

# {host} is on a private network: its image was not downloaded.
tf2d8cf64 = { $host } nằm trong mạng nội bộ: không tải ảnh của nó.

# {name} could not be downloaded: {e}
t66ad539b = Không tải được { $name }: { $e }

# New note
t788c7123 = Ghi chú mới

# Title
t24d471a9 = Tiêu đề

# No category
t44662d06 = Chưa phân loại

# Write here; Markdown shows as you type.
t117b6c23 = Viết ở đây; Markdown hiện ngay khi gõ.

# Copy Image
tf77eb889 = Sao chép ảnh

# Save Image As…
t4504c6b5 = Lưu ảnh thành…

# It is not in the vault any more.
td11af590 = Tệp không còn trong kho.

# Images show in Markdown notes; this note is plain text.
tb31ba949 = Ảnh chỉ hiện trong ghi chú Markdown; ghi chú này là văn bản thường.

# Images go in while the note is edited.
t6f2c9191 = Chỉ chèn được ảnh khi đang sửa ghi chú.

# shellwing downloads them from {hosts}, which learn your address. They are then kept in the vault, encrypted, and the links in the note are replaced.
t4f35c5e2 = shellwing tải ảnh từ { $hosts }, và các máy chủ này sẽ biết địa chỉ của bạn. Sau đó ảnh được lưu trong kho, có mã hoá, và các liên kết trong ghi chú được thay thế.

# Some come over plain http: they could be altered on the way.
tfe0055bd = Một số ảnh đến qua http thường: chúng có thể bị sửa trên đường đi.

# Download the note's image from the web? | Download the note's {n} images from the web?
t81c8cf06 =
    { $n ->
       *[other] Tải { $n } ảnh của ghi chú từ web?
    }

# Export
te86349d3 = Xuất

# Export the note?
t3fc8daf1 = Xuất ghi chú?

# The note and its images are written as files, not encrypted: anyone who can read the folder can read them.
t599b6331 = Ghi chú và ảnh của nó được ghi thành tệp, không mã hoá: ai đọc được thư mục cũng đọc được chúng.

# Exported without an image not synced yet. | Exported without {n} images not synced yet.
t9b7fcb65 =
    { $n ->
       *[other] Đã xuất, thiếu { $n } ảnh chưa đồng bộ xong.
    }

# Not exported: {e}
t9d93dffa = Chưa xuất được: { $e }

# Insert
t0f317948 = Chèn

# this note
t4545c373 = ghi chú này

# It goes from the vault, and from your other devices once they sync.
t3c6666da = Nó sẽ bị xoá khỏi kho, và khỏi các thiết bị khác của bạn khi chúng đồng bộ.

# The vault's passphrase
tb66334ea = Passphrase của kho

# Wrong passphrase.
t2ebec270 = Sai passphrase.

# For a host ▾
tfa622581 = Cho máy chủ ▾

# No hosts yet.
t71734b03 = Chưa có máy chủ.

# Saving…
tbd79b37d = Đang lưu…

# Saved
t8a6979e4 = Đã lưu

# Plain text
tb7fc0ade = Văn bản thường

# Preview
tfdda4cf7 = Xem trước

# Sensitive
tf603feef = Nhạy cảm

# Show to AI
t2c763301 = Hiện cho AI

# Download Image | Download {n} Images
t2594894c =
    { $n ->
       *[other] Tải { $n } ảnh
    }

# Export…
tc8865b2d = Xuất…

# Sensitive: its text shows once it is you.
tb81fab1b = Nhạy cảm: nội dung chỉ hiện khi xác nhận là bạn.

# Show the text
t0ff690fe = Hiện nội dung

# Confirm it is you in the system's prompt…
t3ab56316 = Xác nhận là bạn trong hộp thoại của hệ thống…

# No passphrase guards the vault, so anyone at this device can show it.
t41e36c52 = Kho không có passphrase bảo vệ, nên ai ngồi ở máy này cũng xem được.

# Insert into {pane}
t3d5eaffc = Chèn vào { $pane }

# No shell to insert into
t825e7370 = Không có shell để chèn vào

# Insert Image…
t012e861b = Chèn ảnh…

# Copy as Markdown
t944799cd = Sao chép dạng Markdown

# Turn into
t10726570 = Chuyển thành

# Text
t3e142d5e = Văn bản

# Heading 1
ta590c41a = Tiêu đề 1

# Heading 2
ta490c287 = Tiêu đề 2

# Heading 3
ta390c0f4 = Tiêu đề 3

# Bulleted list
t1721be78 = Danh sách gạch đầu dòng

# Numbered list
t910847bb = Danh sách đánh số

# To-do
t082e6fd6 = Việc cần làm

# Quote
t5abe5677 = Trích dẫn

# Callout
t10591ec3 = Khung chú thích

# Code block
t3026e515 = Khối code

# Insert row above
t2f1931cd = Chèn hàng phía trên

# Insert row below
t870e8f41 = Chèn hàng phía dưới

# Duplicate row
te898fcce = Nhân đôi hàng

# Insert column left
tb49d3fc3 = Chèn cột bên trái

# Insert column right
t60f12dcc = Chèn cột bên phải

# Align left
tbdd22217 = Căn trái

# Align center
t76127b0f = Căn giữa

# Align right
t1a76ce88 = Căn phải

# Grid style
t531d1674 = Kiểu lưới

# Striped style
t10b52f0d = Kiểu sọc

# Header style
te7eb6c45 = Kiểu tiêu đề

# Minimal style
t70f1e7d5 = Kiểu tối giản

# Delete row
t33de1b52 = Xoá hàng

# Delete column
tea682d34 = Xoá cột

# Delete table
t29ccb392 = Xoá bảng

# Untitled note
t4ce277c4 = Ghi chú chưa đặt tên

# Recent
t50e888fe = Gần đây

# Snippets
t648fcbf7 = Đoạn lệnh

# Environments
t273b1ccb = Biến môi trường

# Config files
t16261310 = Tệp cấu hình

# Notes
t0ff01b6a = Ghi chú

# Actions
te65fb504 = Thao tác

# Find a host, or type user@host
t18f005c7 = Tìm máy chủ, hoặc gõ user@host

# Find a saved password or passphrase
t8452d3bc = Tìm mật khẩu hoặc cụm mật khẩu đã lưu

# Find a theme
ta5e61028 = Tìm chủ đề

# Connect
tdb89a899 = Kết nối

# Connect to {typed}
t51c5c888 = Kết nối tới { $typed }

# a new address; a Host block in ~/.ssh/config applies
t69b58e6c = một địa chỉ mới; khối Host trong ~/.ssh/config sẽ được áp dụng

# {n} more in the snippet library… | {n} more in the snippet library…
t51d15edf =
    { $n ->
       *[other] Còn { $n } lệnh trong thư viện đoạn lệnh…
    }

# Enter again to forget
t850e9777 = Nhấn Enter lần nữa để quên

# Nothing matches.
tf8e003c3 = Không có kết quả.

# ↑↓ move   Tab next group   Enter go to   {new_tab} new tab   Esc close   type > for actions only
tb494b680 = ↑↓ di chuyển   Tab sang nhóm khác   Enter tới   { $new_tab } tab mới   Esc đóng   gõ > để chỉ xem thao tác

# ↑↓ preview   Enter keep   Esc go back
t60259b3c = ↑↓ xem trước   Enter giữ   Esc quay lại

# ↑↓ move   Enter twice forget   Esc close   secrets are never shown
tbc202ae0 = ↑↓ di chuyển   Enter hai lần để quên   Esc đóng   bí mật không bao giờ được hiển thị

# Enter copies   Esc close
t39061ccf = Enter sao chép   Esc đóng

# Enter answers   Esc cancels
tbfdc091c = Enter trả lời   Esc huỷ

# ↑↓ move   Enter choose   Esc cancel
te39c67c2 = ↑↓ di chuyển   Enter chọn   Esc huỷ

# Find hosts
t1f19b271 = Tìm máy chủ

# sudo password
t6f1147fd = Mật khẩu sudo

# Run on hosts
t20ee87e4 = Chạy trên các máy chủ

# Choose at least one host.
t98a361a0 = Hãy chọn ít nhất một máy chủ.

# Type a command or a script first.
tc08b2b46 = Hãy gõ lệnh hoặc script trước.

# The script is larger than {kb} KB.
t3c583c57 = Script lớn hơn { $kb } KB.

# none chosen
t23b63bc7 = chưa chọn

# {picked} of {all}
tb6c0f13d = { $picked } / { $all }

# No hosts yet: add one in the host list.
tb1cb1380 = Chưa có máy chủ: hãy thêm trong danh sách máy chủ.

# chosen
t88efc3c3 = đã chọn

# from #!
te59619bf = theo #!

# default
t933b5bde = mặc định

# Command or script
t9263b49e = Lệnh hoặc script

# Open file…
teb1476db = Mở tệp…

# From a snippet…
t5b2e9f81 = Từ đoạn lệnh…

# From the first line
t4eea1d86 = Theo dòng đầu tiên

# No snippets yet.
ta1f34f58 = Chưa có đoạn lệnh nào.

# At most
tc4220f87 = Tối đa

# at once
t73078e59 = cùng lúc

# Give up after
t72dfc173 = Ngừng chờ sau

# seconds
t66b6cdea = giây

# One host first, the rest when you say
t2dc320ca = Một máy chủ trước, các máy chủ còn lại khi bạn đồng ý

# Cmd+Enter runs
tc5c50a00 = Cmd+Enter để chạy

# Ctrl+Enter runs
t1e0dc7f1 = Ctrl+Enter để chạy

# Run
t8d57e66a = Chạy

# Run on {n} host | Run on {n} hosts
t9f3562b2 =
    { $n ->
       *[other] Chạy trên { $n } máy chủ
    }

# Run it on {first} first, then the other {n}?
tdeeed76d = Chạy trên { $first } trước, rồi trên { $n } máy chủ còn lại?

# Run it on {n} host? | Run it on {n} hosts?
t15434ee6 =
    { $n ->
       *[other] Chạy trên { $n } máy chủ?
    }

# {interpreter}, {n} line | {interpreter}, {n} lines
t8077e5da =
    { $n ->
       *[other] { $interpreter }, { $n } dòng
    }

# signing in to {n} of {all}…
t6d7d8e5a = đang đăng nhập { $n } / { $all } máy chủ…

# {n} of {all} signed in
t11ab0d58 = đã đăng nhập { $n } / { $all }

# at most {n} at once
td03e9105 = tối đa { $n } cùng lúc

# Signing in: asked now, once
t41418846 = Đăng nhập: hỏi một lần, ngay bây giờ

# {target}'s password, again: that one was refused
t39e81801 = Mật khẩu của { $target }, nhập lại: mật khẩu vừa rồi bị từ chối

# {target}'s password
t8989af6d = Mật khẩu của { $target }

# The passphrase of {key}
tb9a076ee = Cụm mật khẩu của { $key }

# A host key never seen before: {algorithm} {fingerprint}
t064ebede = Khoá máy chủ chưa từng thấy: { $algorithm } { $fingerprint }

# Leave it out
taaff8ec9 = Bỏ qua

# Trust it
tf80adc72 = Tin khoá này

# OK
t85e4b82f = OK

# {host} is left out: {why}
ta0fb8060 = { $host } bị bỏ ra: { $why }

# sudo password, for every host
tf9f4ad8f = Mật khẩu sudo, cho mọi máy chủ

# The same on every host
t09beea56 = Giống nhau trên mọi máy chủ

# The script uses sudo: the password goes to each host with it, for sudo there to read, never on a command line, in a file or in what is shown. It is forgotten once the run starts.
t893beb5f = Script dùng sudo: mật khẩu được gửi kèm tới từng máy chủ để sudo ở đó đọc, không bao giờ nằm trên dòng lệnh, trong tệp hay trong những gì được hiển thị. Mật khẩu bị quên ngay khi bắt đầu chạy.

# Run on {host}
t53629f2b = Chạy trên { $host }

# started {when}
t0addf546 = bắt đầu lúc { $when }

# ran at {when}
tc1949fbd = đã chạy lúc { $when }

# Again on the {n} that failed | Again on the {n} that failed
t40c7552d =
    { $n ->
       *[other] Chạy lại trên { $n } máy chủ thất bại
    }

# Run again
t7e879b86 = Chạy lại

# {n} ok
t230daddb = { $n } thành công

# {n} failed
t747c50a8 = { $n } thất bại

# {n} to go
t9b6bf176 = { $n } còn lại

# {n} stopped
td3275eca = { $n } đã dừng

# By output
t58a5f0b1 = Theo đầu ra

# By host
ta32dd06e = Theo máy chủ

# The first host is done. The other {n} wait for you.
tdc76953e = Máy chủ đầu tiên đã xong. { $n } máy chủ còn lại đang chờ bạn.

# Run on the other {n} | Run on the other {n}
t4cc1f343 =
    { $n ->
       *[other] Chạy trên { $n } máy chủ còn lại
    }

# Still going
t1099eee7 = Vẫn đang chạy

# Stopped before they ended
t0c0b45b9 = Đã dừng trước khi chạy xong

# It printed more than {mb} MB: the rest is not kept.
t3b5e54ea = Đầu ra dài hơn { $mb } MB: phần còn lại không được giữ.

# Open a tab
t85019429 = Mở tab

# Given up on after {s} seconds.
tf245d128 = Đã ngừng chờ sau { $s } giây.

# sudo did not take the password
tb2c3fb01 = sudo không nhận mật khẩu

# sudo asked for a password
t31a388e9 = sudo đã hỏi mật khẩu

# did not connect
t7efff279 = không kết nối được

# given up on
t4eec5298 = hết giờ

# signing in
t727e0a33 = đang đăng nhập

# asks something
tf96d1b57 = đang hỏi

# signed in
t1a42c214 = đã đăng nhập

# left out
t73aeedd4 = đã bỏ ra

# waiting
teeda06a8 = đang chờ

# sudo refused
tdd8b1f54 = sudo đã từ chối

# sudo takes no askpass
teac38fc7 = sudo không nhận askpass

# An old sudo-rs: the password cannot reach it. The host's classic sudo takes it.
tb15d7c10 = sudo-rs bản cũ: không thể chuyển mật khẩu cho nó. sudo cổ điển trên host thì nhận được.

# What each host says shows here, grouped by output.
taede9a2c = Những gì từng máy chủ trả về hiện ở đây, nhóm theo đầu ra.

# It runs as ssh host 'command' would, with no terminal, read whole before it starts, so nothing in it reads the rest of it. sudo's password is asked once, before it runs; anything else that asks (a y/n) gets no answer.
t82319ee2 = Lệnh chạy như ssh host 'command', không có terminal, được đọc trọn trước khi bắt đầu, nên không phần nào trong đó đọc phần còn lại của nó. Mật khẩu của sudo được hỏi một lần, trước khi chạy; mọi thứ khác cần hỏi (một câu y/n) sẽ không được trả lời.

# About
t58e096de = Giới thiệu

# © {year} HivePaaS. The shellwing name and logo are trademarks of HivePaaS.
ta956e96f = © { $year } HivePaaS. Tên và logo shellwing là nhãn hiệu của HivePaaS.

# A native SSH client for Linux, macOS and Windows.
t182e3bec = Ứng dụng SSH gốc cho Linux, macOS và Windows.

# Version {version} · {os} {arch}
t6bead5ae = Phiên bản { $version } · { $os } { $arch }

# Copy version info
t3d37483c = Sao chép thông tin phiên bản

# Copied: {info}
t183c7f9f = Đã sao chép: { $info }

# Updates
t483075a5 = Cập nhật

# The App Store keeps shellwing up to date.
tdd0bcfd9 = App Store giữ cho shellwing luôn được cập nhật.

# Rate shellwing
t6ed327fe = Đánh giá shellwing

# This build has no release keys, so it cannot tell of updates.
t378182cb = Bản build này không có khoá phát hành, nên không thể báo khi có bản cập nhật.

# shellwing {version} is ready
t3f4cfe3f = shellwing { $version } đã sẵn sàng

# It is installed when you quit, or now with Restart.
t6fecac86 = Bản mới được cài khi bạn thoát app, hoặc ngay bây giờ bằng Khởi động lại.

# Restart now
t54001a7c = Khởi động lại ngay

# shellwing {version}
tfc977e10 = shellwing { $version }

# Looking for a newer version…
tf1905fe9 = Đang tìm phiên bản mới hơn…

# shellwing {version} is out
t5b33836c = Đã có shellwing { $version }

# Run these in a terminal. They check the download against the signed list of releases, and sudo asks for your password.
t98b9753c = Chạy các lệnh này trong terminal. Chúng kiểm tra bản tải về theo danh sách phát hành đã ký, và sudo sẽ hỏi mật khẩu của bạn.

# Copied.
t53842cb1 = Đã sao chép.

# Open in a local terminal
t556d080c = Mở trong terminal cục bộ

# Skip this version
t2c33d756 = Bỏ qua phiên bản này

# How to update
t3603428f = Cách cập nhật

# Download and install
t1a99173f = Tải xuống và cài đặt

# {by} updates it: {command}
tdf2cab9c = { $by } sẽ cập nhật nó: { $command }

# {by} updates it.
t84b27295 = { $by } sẽ cập nhật nó.

# It is downloaded and checked, then installed when you quit.
tb46c0678 = Bản mới được tải xuống và kiểm tra, rồi cài khi bạn thoát app.

# Download the package for your system, and install it with {tool}.
tb4036d6e = Tải gói cho hệ thống của bạn, rồi cài bằng { $tool }.

# Download it, and install it in place of this one.
t39312eae = Tải về và cài đè lên bản này.

# The download failed: {why}
t5e96c075 = Tải xuống thất bại: { $why }

# The last look failed: {why}
td122a092 = Lần kiểm tra trước bị lỗi: { $why }

# Up to date (looked {when}).
t4665ef60 = Đang là bản mới nhất (kiểm tra { $when }).

# Not looked yet.
t5a3ba058 = Chưa kiểm tra lần nào.

# This is a beta: you are told of newer betas, and of the release that follows them.
t1d6a96bc = Đây là bản beta: bạn sẽ được báo khi có beta mới hơn, và khi có bản chính thức tiếp theo.

# This is a release: you are told of newer releases, not of betas.
t9d2d8250 = Đây là bản chính thức: bạn chỉ được báo khi có bản chính thức mới hơn, không báo bản beta.

# Check now
t4f0e0677 = Kiểm tra ngay

# Look for updates once a day
tcc27ace1 = Kiểm tra cập nhật mỗi ngày một lần

# It reads the list of releases from GitHub, and believes it only when its signatures verify. Nothing is downloaded or installed without you.
t258cdfd9 = App đọc danh sách bản phát hành từ GitHub, và chỉ tin khi chữ ký của nó hợp lệ. Không có gì được tải xuống hay cài đặt nếu bạn không đồng ý.

# Visit shellwing.app
t1d2ed540 = Xem shellwing.app

# Report a problem
t7b1728e7 = Báo lỗi

# Release notes
tc52ab62f = Ghi chú phát hành

# Open source
ta04619ce = Mã nguồn mở

# shellwing is free and open source, under the GPL-3.0-or-later license. Read the code, build it yourself, report a problem or send a fix.
tcde8081b = shellwing là phần mềm miễn phí, mã nguồn mở theo giấy phép GPL-3.0-or-later. Bạn có thể đọc mã, tự build, báo lỗi hoặc gửi bản sửa.

# A native HTTP(S) debugging proxy that keeps up with big sessions.
t86e5ad3e = Proxy gỡ lỗi HTTP(S) chạy native, vẫn mượt với những phiên lớn.

# See, pause and change every request your apps make: mobile and desktop apps, servers and AI agents.
tb382bdc2 = Xem, tạm dừng và sửa mọi request mà ứng dụng của bạn gửi đi: ứng dụng di động và máy tính, server và AI agent.

# Visit tracewing.app
t4668641f = Xem tracewing.app

# A file archiver that puts every core to work and opens archives safely.
t5d2a9fa0 = Trình nén tệp tận dụng mọi nhân của máy và mở tệp nén an toàn.

# ZIP, 7z, RAR, tar and more, on macOS, Windows and Linux.
tc05c7ec9 = ZIP, 7z, RAR, tar và nhiều định dạng khác, trên macOS, Windows và Linux.

# Visit packwing.app
t11cbc28f = Xem packwing.app

# From the same author
te0bcddcb = Cùng tác giả

# Open source · Apache-2.0
tf33a768c = Mã nguồn mở · Apache-2.0

# A self-hosted platform for your apps, built on Docker Swarm
t92f3d8ce = Nền tảng self-hosted cho ứng dụng của bạn, chạy trên Docker Swarm

# On your servers
te5da903f = Trên máy chủ của bạn

# Deploy from Git or a Docker image, with domains and automatic TLS, logs, metrics and scaling across a cluster.
t1671a837 = Triển khai từ Git hoặc Docker image, kèm tên miền và TLS tự động, log, metrics và mở rộng trên cả cụm máy chủ.

# On your own computer
t75086b1c = Ngay trên máy của bạn

# Install it on your own computer in place of Docker Desktop or Portainer, and still get full app management on top.
te7416212 = Cài ngay trên máy local thay cho Docker Desktop hay Portainer, mà vẫn có nhiều tính năng quản lý ứng dụng cao cấp.

# 300+ one-click apps
t6a770b0a = 300+ ứng dụng cài một chạm

# Deploy on push
tb0bfc3e9 = Deploy khi push

# Pull request previews
t4e4180fc = Bản xem trước cho pull request

# Automatic TLS
t9e9776ed = TLS tự động

# Live logs and metrics
tebe3a172 = Log và metrics trực tiếp

# Functions
t69d796ee = Functions

# Visit hivepaas.com
t0632975a = Xem hivepaas.com

# You might also like HivePaaS, from the same author: an open-source, self-hosted alternative to Heroku, Render and Coolify.
t1f5d9e97 = Có thể bạn quan tâm: HivePaaS, ứng dụng từ cùng tác giả. Một giải pháp self-hosted, mã nguồn mở thay thế cho Heroku, Render và Coolify.

# Press a digit from 1 to 9 with the keys to hold, such as {example}: the digit picks the tab.
t78f1fce3 = Nhấn một chữ số từ 1 đến 9 cùng các phím cần giữ, ví dụ { $example }: chữ số chọn tab.

# Reset
t0ac8a560 = Đặt lại

# Every shortcut back to its own keys?
t0990da9d = Đưa mọi phím tắt về phím mặc định?

# Reset all
t3c3d9373 = Đặt lại tất cả

# Keyboard
t27d1a714 = Bàn phím

# Window shortcuts never reach the remote host. Click a key to change it and press the new one (Esc stops); + gives a shortcut one more key, × takes one away. They are kept in config.toml, under [shortcuts].
t1bbd6fbd = Phím tắt của cửa sổ không bao giờ tới máy chủ từ xa. Bấm vào một phím để đổi rồi nhấn phím mới (Esc để dừng); + thêm một phím cho phím tắt, × bỏ một phím. Chúng được lưu trong config.toml, mục [shortcuts].

# In a pane, cannot be changed
t8cb028d3 = Trong khung, không đổi được

# Use it anyway
t52386b1a = Vẫn dùng

# Swap
te519d36e = Hoán đổi

# {key} is {what}'s. Swap: {what} gets {old}.
t6f1711d7 = { $key } đang là của "{ $what }". Hoán đổi: "{ $what }" nhận { $old }.

# Move it here
t8c848ead = Chuyển sang đây

# {key} is {what}'s. Move it here: {what} loses it.
t010b909d = { $key } đang là của "{ $what }". Chuyển sang đây: "{ $what }" mất phím này.

# Programs in the terminal use {key} (as Ctrl+R searches the shell's history, Alt+B goes back a word): taken here, they never get it.
t13aa6dfa = Các chương trình trong terminal dùng { $key } (như Ctrl+R tìm trong lịch sử shell, Alt+B lùi một từ): gán ở đây thì chúng không bao giờ nhận được nữa.

# Press keys…
t2b545ab4 = Nhấn phím…

# License
t38e70ee4 = Giấy phép

# Plus, monthly, from the App Store
tbaef90af = Plus, theo tháng, từ App Store

# Plus, yearly, from the App Store
t0c9b32d6 = Plus, theo năm, từ App Store

# Renews {day}
t83e9c94f = Gia hạn ngày { $day }

# Ends {day}
t34a7f3d3 = Kết thúc ngày { $day }

# Current
tb3d0c37a = Đang dùng

# Your subscription
t28aa1e33 = Gói đăng ký của bạn

# Manage Subscription
t11820d57 = Quản lý gói đăng ký

# Your other devices
t347df3d7 = Các thiết bị khác của bạn

# Link the subscription to an account on the portal, in your browser: its key then works in shellwing on your other devices, and renews with the subscription. Only the App Store's record of the subscription is sent.
tde84d8f9 = Liên kết gói đăng ký với một tài khoản trên portal, trong trình duyệt: key của nó sẽ dùng được trong shellwing trên các thiết bị khác của bạn, và gia hạn theo gói đăng ký. Chỉ bản ghi của App Store về gói đăng ký được gửi đi.

# Use Plus on your other devices
tecf0e2cd = Dùng Plus trên các thiết bị khác

# Not linked: {why}
taa104503 = Chưa liên kết: { $why }

# {yearly} a year, or {monthly} a month
t4341aaa0 = { $yearly } một năm, hoặc { $monthly } một tháng

# Not sold in your country's App Store
t589a9b3c = Không bán trên App Store ở quốc gia của bạn

# Subscribe for a year
tbd520104 = Đăng ký một năm

# Subscribe for a month
tf3cf4d6d = Đăng ký một tháng

# Waiting for approval: Plus is yours once it is given.
t1916aaf7 = Đang chờ phê duyệt: Plus là của bạn ngay khi được duyệt.

# The App Store found no subscription of yours to restore.
ta4460358 = App Store không tìm thấy gói đăng ký nào của bạn để khôi phục.

# The App Store said: {why}
t63db2287 = App Store báo: { $why }

# Plans
t88c56053 = Các gói

# Coming soon
t91ee7fb9 = Sắp có

# Restore Purchases
t8ade61c5 = Khôi phục giao dịch mua

# Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your iPhone counts here too.
t92e6e85d = Thanh toán qua Tài khoản Apple của bạn, và tự gia hạn cho đến khi bạn huỷ trong App Store. Plus mua trên iPhone cũng dùng được ở đây.

# shellwing {plan}, a trial
tba91ceb2 = shellwing { $plan }, bản dùng thử

# shellwing {plan}
t1473b1a3 = shellwing { $plan }

# Your key
tef1ffe45 = Khoá của bạn

# Issued to
t44ef5cad = Cấp cho

# Valid
td2661011 = Hiệu lực

# Seats
t8f706321 = Số người dùng

# Manage subscription
ta4d53e37 = Quản lý gói đăng ký

# Asking for a newer key…
t4f3129ec = Đang lấy khoá mới hơn…

# The last refresh failed: {why}
t983c8222 = Lần làm mới gần nhất thất bại: { $why }

# Ask for a newer key once a day
te0f1a844 = Lấy khoá mới hơn mỗi ngày một lần

# It sends the key alone to the portal it came from, so that a renewal, a change of plan or a cancel reaches this device within a day. Off, the key lasts to its end.
tea0c1e7d = Chỉ gửi riêng khoá đến portal đã cấp nó, để việc gia hạn, đổi gói hay huỷ đến được thiết bị này trong vòng một ngày. Khi tắt, khoá dùng được đến hết hạn.

# $1.99 a month, or $19.99 a year
t2b071dec = $1.99 một tháng, hoặc $19.99 một năm

# Or try it free for 14 days, once, from the same page.
tc858f7b6 = Hoặc dùng thử miễn phí 14 ngày, một lần, ngay trên trang đó.

# Enter a key
tcff591bd = Nhập khoá

# The key was emailed to you, and is on your account's page. Paste it whole: line breaks do not matter. It stays on this device: each of yours takes it once.
td0b781e2 = Khoá đã được gửi qua email cho bạn, và có trên trang tài khoản của bạn. Hãy dán nguyên khoá: xuống dòng không sao cả. Khoá chỉ nằm trên thiết bị này: mỗi thiết bị của bạn nhập một lần.

# Activate
t3b8f0190 = Kích hoạt

# Open the vault to keep a key on this device.
t72582353 = Mở kho để lưu khoá trên thiết bị này.

# Paste your license key first.
t3a7a91f5 = Hãy dán khoá giấy phép trước.

# General
t5561fd0b = Chung

# Appearance
t31018b9f = Giao diện

# SSH and security
t699a801a = SSH và bảo mật

# Vault
td432914f = Kho

# AI
t23d5135f = AI

# Off Apple devices, iCloud asks more: you sign in to your Apple ID in the browser, with its password and code, and again whenever Apple ends the sign-in. It syncs slower than on a Mac or iPhone, and a first sync of a big vault takes minutes.
t607f81d5 = Ngoài thiết bị Apple, iCloud đòi hỏi nhiều hơn: bạn đăng nhập Apple ID trong trình duyệt, với mật khẩu và mã, và đăng nhập lại mỗi khi Apple kết thúc phiên đăng nhập. Đồng bộ chậm hơn trên Mac hay iPhone, và lần đồng bộ đầu tiên của một kho lớn mất vài phút.

# Its password (an app password, where it has them)
t22e462e2 = Mật khẩu của nó (mật khẩu ứng dụng, nếu dịch vụ có)

# none: the top of the bucket
t863402f7 = để trống: gốc của bucket

# Its secret
t5709e2db = Khoá bí mật của nó

# https://github.com/you/vault.git, or git@github.com:you/vault.git
t367f2cde = https://github.com/you/vault.git, hoặc git@github.com:you/vault.git

# its default
t7a9ad2ec = mặc định của nó

# one that may push there
t4399d721 = một token được phép push lên đó

# none: git signs in as it does for you
ta76cffea = để trống: git đăng nhập như với bạn

# any (Gitea: yours)
t97f35ca8 = tuỳ ý (Gitea: tên của bạn)

# The address the browser shows
te5cbb3fd = Địa chỉ trình duyệt đang hiện

# choose a folder
tcaf5dc69 = chọn một thư mục

# Fill in the server's address.
tce72be65 = Hãy nhập địa chỉ của máy chủ.

# The address starts with https://.
t2ed84724 = Địa chỉ bắt đầu bằng https://.

# Fill in the address, the user and the password.
t164fba4d = Hãy điền địa chỉ, người dùng và mật khẩu.

# Fill in the endpoint, the bucket, the access key and its secret.
t03a28947 = Hãy điền endpoint, bucket, access key và khoá bí mật của nó.

# The endpoint starts with https://.
t64b883b1 = Endpoint bắt đầu bằng https://.

# Fill in the repository's address.
t5a34e5a8 = Hãy điền địa chỉ của repository.

# The git built into shellwing reaches a repository over HTTPS: its https:// address.
tc591a707 = Git tích hợp sẵn trong shellwing truy cập repository qua HTTPS: bằng địa chỉ https:// của nó.

# Fill in a token: the git built into shellwing signs in with one.
tbeeaf8d8 = Hãy điền token: git tích hợp sẵn trong shellwing đăng nhập bằng token.

# {shell} (yours)
tb016dc00 = { $shell } (của bạn)

# e.g. code -n, or /path/to/editor --flag
t455dc834 = ví dụ code -n, hoặc /đường/dẫn/trình-soạn-thảo --flag

# Paste your license key
t3c4da5cf = Dán khoá giấy phép của bạn

# Keep logs here
t18df5c77 = Lưu nhật ký ở đây

# Cannot sign in: {e}
tf98212fb = Không thể đăng nhập: { $e }

# That is another Apple ID than the one this vault syncs with: sign in with that one.
t313429f3 = Đó là một Apple ID khác với Apple ID mà kho này đang đồng bộ: hãy đăng nhập bằng Apple ID đó.

# No iCloud sign-in in that: paste the whole address the browser shows after signing in.
tbe35dd99 = Không có phiên đăng nhập iCloud nào trong đó: hãy dán toàn bộ địa chỉ trình duyệt hiện sau khi đăng nhập.

# If the browser did not come back to shellwing after you signed in, copy the address it shows and paste it here.
t7822a154 = Nếu trình duyệt không quay lại shellwing sau khi bạn đăng nhập, hãy chép địa chỉ nó đang hiện và dán vào đây.

# git {version} is installed: Connect again.
t92082827 = Đã cài git { $version }: hãy Kết nối lại.

# When Apple's installer is done, Connect again.
t2a710b03 = Khi trình cài đặt của Apple xong, hãy Kết nối lại.

# git was not installed: {e}
t7a63a93e = Chưa cài được git: { $e }

# Default ({font})
ta4f51a30 = Mặc định ({ $font })

# Default (the system's)
te8f5418b = Mặc định (của hệ thống)

# Font
ta77a5eb0 = Phông chữ

# App text
t3b9aa6d3 = Chữ của ứng dụng

# Tabs, the host list, the palette, panels and this page.
t494aba4f = Tab, danh sách máy chủ, bảng lệnh, các bảng và trang này.

# Size
ta6478e7c = Cỡ chữ

# Given
t6aa6fc16 = Đã cho phép

# Not given
t36c438c3 = Chưa cho phép

# Forget
t6e3fab8c = Quên

# Forgotten: shellwing asks for it again at its next start.
t1e7b87f0 = Đã bỏ: shellwing sẽ hỏi lại ở lần mở sau.

# Give access…
t2944867e = Cho phép truy cập…

# Folders
t542fed8a = Thư mục

# The App Store's shellwing reaches only the folders you give it, and keeps them from one start to the next.
t7b03139b = shellwing bản App Store chỉ truy cập được các thư mục bạn cho phép, và giữ chúng cho những lần mở sau.

# Downloads
t539307de = Downloads

# The system's
t520575b7 = Của hệ thống

# Custom…
ta391dade = Tuỳ chỉnh…

# The file's path is added at the end. Enter saves.
tdd20b80e = Đường dẫn của tệp được thêm vào cuối. Enter để lưu.

# As the system ({language})
t4956cc50 = Theo hệ thống ({ $language })

# Language
t9a73db9b = Ngôn ngữ

# shellwing's own words: menus, Settings, questions and notices. What the terminal shows is the server's. This device's own: it does not sync.
t74b71048 = Chữ của shellwing: menu, Cài đặt, câu hỏi và thông báo. Nội dung terminal là của máy chủ. Riêng thiết bị này: không đồng bộ.

# Text editor for remote files
tdc31a941 = Trình soạn thảo cho tệp từ xa

# Edit in text editor, in the Files panel, opens a copy with it and writes the file back each time you save. The system's is the desktop's app for plain text.
t3110b5e8 = Sửa bằng trình soạn thảo, trong bảng Tệp, mở một bản sao bằng nó và ghi tệp lại mỗi lần bạn lưu. Của hệ thống là ứng dụng văn bản thuần của desktop.

# Open the last tabs at start
tf7087aa7 = Mở lại các tab lần trước khi khởi động

# When shellwing starts without a host, it opens the tabs and splits it had.
t2b27326b = Khi shellwing khởi động mà không có máy chủ, nó mở lại các tab và các khung chia đã có.

# Hosts from another app
tffafddac = Máy chủ từ app khác

# PuTTY, KiTTY, MobaXterm, SecureCRT, Xshell, Tabby, ~/.ssh/config or a CSV file: their hosts, groups, jump hosts and forwards, shown first to choose from. Passwords are not imported.
tdd2c4842 = PuTTY, KiTTY, MobaXterm, SecureCRT, Xshell, Tabby, ~/.ssh/config hoặc file CSV: máy chủ, nhóm, máy chủ trung gian và chuyển tiếp cổng của chúng, được hiện trước để chọn. Mật khẩu không được nhập.

# Import…
tecc08160 = Nhập…

# These settings, for this device. Edits in the file apply at once.
ta0344de9 = Các cài đặt này, cho thiết bị này. Sửa trong tệp có hiệu lực ngay.

# Hosts and groups. Synced. No secrets.
t4f70346f = Máy chủ và nhóm. Được đồng bộ. Không chứa bí mật.

# Your own themes.
t69ba4c4a = Chủ đề của riêng bạn.

# Passwords and passphrases, encrypted.
te7f92b47 = Mật khẩu và cụm mật khẩu, đã mã hoá.

# System keychain
t6e83d178 = Kho khoá của hệ thống

# The vault's unlock key.
tdda85be9 = Khoá mở kho.

# Where settings live
tf63ebef5 = Nơi lưu cài đặt

# Open folder
t713a842f = Mở thư mục

# System
t8f3184bc = Hệ thống

# Dark
t45570065 = Tối

# Light
t8ad2f8cf = Sáng

# Block
tbd074002 = Khối

# Bar
tdbbc7dba = Thanh dọc

# Underline
t9a85011f = Gạch dưới

# When scrolling
t3d08a81e = Khi cuộn

# Terminal text
t77332e04 = Chữ trong terminal

# Line height
t64697aa2 = Giãn dòng

# Cursor
t558a502f = Con trỏ

# Scrollbar
ta18bd919 = Thanh cuộn

# Padding at the sides
tb8eb2bd4 = Lề hai bên

# Top and bottom
t56cbbc10 = Trên và dưới

# Mode
t534e7732 = Chế độ

# The system is light now.
t50316f27 = Hệ thống đang ở chế độ sáng.

# The system is dark now.
t03050ee1 = Hệ thống đang ở chế độ tối.

# App colors
tfb1bbe48 = Màu của ứng dụng

# The app's own: the title bar, the host list, panels and menus. The terminal takes its theme's.
t04d02208 = Màu riêng của ứng dụng: thanh tiêu đề, danh sách máy chủ, các khung và menu. Terminal dùng màu theo chủ đề của nó.

# Terminal theme, light
t7d52a2a4 = Chủ đề terminal, sáng

# Terminal theme, dark
tf112a1cc = Chủ đề terminal, tối

# The terminal's, while the app is light; the dark mode keeps its own. A host can have its own in its editor.
t0b71dd99 = Của terminal, khi ứng dụng ở chế độ sáng; chế độ tối giữ chủ đề riêng. Một máy chủ có thể có chủ đề riêng trong trình sửa của nó.

# The terminal's, while the app is dark; the light mode keeps its own. A host can have its own in its editor.
te0303bcd = Của terminal, khi ứng dụng ở chế độ tối; chế độ sáng giữ chủ đề riêng. Một máy chủ có thể có chủ đề riêng trong trình sửa của nó.

# Open themes folder
t64678e0b = Mở thư mục chủ đề

# A .toml file there is a theme of your own.
t39d886ba = Mỗi tệp .toml ở đó là một chủ đề của riêng bạn.

# The app's accent from the theme
t44bdb829 = Màu nhấn của ứng dụng theo chủ đề

# The logo, what is chosen and the main buttons take the theme's accent color, in place of the app's blue. One too close to the app's background is not taken.
tb5bd008b = Logo, mục đang chọn và các nút chính lấy màu nhấn của chủ đề, thay cho màu xanh của ứng dụng. Màu quá gần màu nền của ứng dụng sẽ không được dùng.

# {k} k
t450902df = { $k } nghìn

# Reconnect
tcf289b06 = Kết nối lại

# Close
tcd86acc3 = Đóng

# Scrollback
tc94c2be7 = Lịch sử cuộn

# Lines kept per pane, now {lines}. More uses more memory; new tabs get it.
tc5513217 = Số dòng giữ cho mỗi khung, hiện là { $lines }. Nhiều hơn thì tốn bộ nhớ hơn; tab mới sẽ dùng giá trị này.

# When a connection drops
ted68d834 = Khi mất kết nối

# Reconnect tries again by itself, waiting longer each time. After exit, Enter connects again.
t0b750ede = Kết nối lại sẽ tự thử lại, mỗi lần chờ lâu hơn. Sau khi exit, nhấn Enter để kết nối lại.

# Local shell
tef7cec6a = Shell cục bộ

# The App Store's shellwing has no local terminal: macOS keeps it in a sandbox, where a shell would not see this Mac's files. The shellwing downloaded from shellwing.app has one.
tba8e7b20 = shellwing bản App Store không có terminal cục bộ: macOS đặt app trong sandbox, nơi shell không thấy được file của máy Mac này. shellwing tải từ shellwing.app thì có.

# Not in the App Store's shellwing
tabc20fb7 = Không có trong shellwing bản App Store

# What a local terminal runs (This computer, in the host list), with its arguments. Empty: your own shell. Enter saves; new local tabs get it.
t235223ca = Lệnh mà terminal cục bộ chạy (Máy tính này, trong danh sách máy chủ), kèm tham số. Để trống: shell của bạn. Enter để lưu; tab cục bộ mới sẽ dùng nó.

# Raw
ta689aa91 = Thô

# Change…
t16f90b63 = Đổi…

# Use the default
tb4d20336 = Dùng mặc định

# Session logs
t6a227ff6 = Nhật ký phiên

# Log every session
t31c190d6 = Ghi nhật ký mọi phiên

# From its start, to a file of its own. A host can say otherwise in its editor, and Start Logging in a pane's menu logs it from then on.
t8375a4d9 = Từ lúc bắt đầu, vào một tệp riêng. Một máy chủ có thể đặt khác trong trình sửa của nó, và Bắt đầu ghi nhật ký trong menu của khung sẽ ghi từ lúc đó.

# Format
tffb0ff72 = Định dạng

# Text: the lines as they were left, colors gone; what full-screen programs (vim, htop) draw is left out. Raw: every byte as it came, which cat or less -R shows in color.
taebfec38 = Văn bản: các dòng như lúc chúng còn lại, bỏ màu; những gì chương trình toàn màn hình (vim, htop) vẽ sẽ bị bỏ qua. Thô: mọi byte như khi nhận, cat hoặc less -R hiển thị có màu.

# The time on each line
t2324a143 = Thời gian trên mỗi dòng

# Each line of a text log starts with the date and time it was written.
taf5ab76c = Mỗi dòng của nhật ký văn bản bắt đầu bằng ngày giờ nó được ghi.

# Folder
t06357afd = Thư mục

# Logs go to {folder}. Only you can read them: they hold whatever the sessions showed.
t6395d795 = Nhật ký được lưu vào { $folder }. Chỉ bạn đọc được: chúng chứa mọi thứ các phiên đã hiển thị.

# No folder for logs: choose one.
tc4affc27 = Chưa có thư mục nhật ký: hãy chọn một thư mục.

# Found. Its keys are tried first.
tc1d15743 = Đã tìm thấy. Các khoá của nó được thử trước.

# Not found (SSH_AUTH_SOCK is not set).
tb9e9f472 = Không tìm thấy (chưa đặt SSH_AUTH_SOCK).

# Refuse
t9bcada35 = Từ chối

# Unknown host keys
t2534790f = Khoá máy chủ chưa biết

# Ask shows the fingerprint and sends nothing until you accept it. Accept new records it and goes on; Refuse turns it away. A changed key is always refused. A host can have its own in its editor.
t2abc37ff = Hỏi: hiện dấu vân tay và không gửi gì cho tới khi bạn chấp nhận. Chấp nhận khoá mới: ghi lại khoá và tiếp tục; Từ chối: không cho kết nối. Khoá đã thay đổi luôn bị từ chối. Một máy chủ có thể có cài đặt riêng trong trình sửa của nó.

# A check every so often, so idle connections are not dropped and dead ones are noticed after 3 misses. Now {now}. A host's own (or its ServerAliveInterval) wins.
t1b853e51 = Kiểm tra định kỳ, để kết nối đang rảnh không bị ngắt và kết nối đã chết được phát hiện sau 3 lần không phản hồi. Hiện là { $now }. Cài đặt riêng của máy chủ (hoặc ServerAliveInterval của nó) được ưu tiên.

# off
tab3a8a0a = tắt

# known_hosts file
t2e38efc6 = Tệp known_hosts

# Shared with ssh. shellwing adds the keys you trust.
t43d70395 = Dùng chung với ssh. shellwing thêm các khoá bạn tin tưởng.

# ssh config file
t70767f0d = Tệp cấu hình ssh

# Read only. Its hosts show in the host list.
tc5c7d789 = Chỉ đọc. Các máy chủ trong đó hiện ở danh sách máy chủ.

# Agent
tf5a4f646 = Agent

# Keys in ssh-agent (Pageant or the OpenSSH agent on Windows).
t28b5b26a = Các khoá trong ssh-agent (Pageant hoặc agent của OpenSSH trên Windows).

# Sync settings too
ta578f67d = Đồng bộ cả cài đặt

# The look (dark or light, themes, fonts), the terminal's and SSH's defaults, and logging. Each device keeps its own sync folder, log folder, local shell, editor and keyboard shortcuts.
t27d3016a = Giao diện (sáng hay tối, chủ đề, phông chữ), mặc định của terminal và SSH, và nhật ký. Mỗi thiết bị giữ riêng thư mục đồng bộ, thư mục nhật ký, shell cục bộ, trình soạn thảo và phím tắt.

# Let a passphrase join new devices
t6906cf2c = Cho phép thiết bị mới tham gia bằng cụm mật khẩu

# A new device that syncs the same place types it instead of the recovery key or being approved here. It is kept there, sealed by the passphrase: anyone who can read the place can try to guess it, so it has to be hard to guess.
t637858c5 = Thiết bị mới đồng bộ cùng nơi sẽ nhập cụm mật khẩu này thay vì khoá khôi phục hoặc chờ được duyệt ở đây. Nó được giữ ở đó, niêm phong bằng chính cụm mật khẩu: ai đọc được nơi đó cũng có thể thử đoán, nên nó phải thật khó đoán.

# Hosts kept on this device only (in their editor) stay out of it.
t06079f7b = Các máy chủ chỉ giữ trên thiết bị này (trong trình sửa của chúng) không được đồng bộ.

# Where to sync
taa6d7944 = Nơi đồng bộ

# When it syncs
t4849994e = Khi đồng bộ

# Or a place of your own
t7b88a644 = Hoặc một chỗ của riêng bạn

# Hosts, saved passwords, keys and snippets travel through a folder another app syncs (iCloud Drive, Syncthing, Dropbox), a WebDAV server, S3-compatible storage or Git. Everything there is encrypted with your recovery key; the server never sees a secret.
t99dee6c8 = Máy chủ, mật khẩu đã lưu, khoá và đoạn lệnh được chuyển qua một thư mục mà ứng dụng khác đồng bộ (iCloud Drive, Syncthing, Dropbox), một máy chủ WebDAV, kho lưu trữ tương thích S3 hoặc Git. Mọi thứ ở đó đều được mã hoá bằng khoá khôi phục của bạn; máy chủ không bao giờ thấy được bí mật nào.

# With {shown}
tabf6bc68 = Với { $shown }

# Sign in to iCloud again
t1bb0a9e4 = Đăng nhập lại iCloud

# Show the recovery key
t16f62979 = Hiện khoá khôi phục

# Stop syncing
t59fdbd70 = Ngừng đồng bộ

# Your place
t63cb5f41 = Chỗ đồng bộ của bạn

# A folder
te84ceb50 = Một thư mục

# S3-compatible
tdfb04144 = Tương thích S3

# shellwing server
t5fee1d8d = Máy chủ shellwing

# Sign in to iCloud
tdce120f8 = Đăng nhập iCloud

# Use iCloud
tffdd46ac = Dùng iCloud

# Sign in with Google
t5f146018 = Đăng nhập bằng Google

# Sign in with Microsoft
t6f1ccc7d = Đăng nhập bằng Microsoft

# Sign in with Dropbox
t3d35f56b = Đăng nhập bằng Dropbox

# iCloud Drive, Syncthing, a Dropbox or OneDrive folder, a network share.
tc7eed334 = iCloud Drive, Syncthing, thư mục Dropbox hoặc OneDrive, một ổ mạng chia sẻ.

# Choose a folder…
t6268d49f = Chọn thư mục…

# Nextcloud, ownCloud, Synology, Koofr, Fastmail: the address of a folder there.
t5f763441 = Nextcloud, ownCloud, Synology, Koofr, Fastmail: địa chỉ của một thư mục ở đó.

# AWS S3, Cloudflare R2, Backblaze B2, MinIO, Wasabi: a bucket, and a key that can read and write it.
t179167f5 = AWS S3, Cloudflare R2, Backblaze B2, MinIO, Wasabi: một bucket, và một khoá đọc ghi được bucket đó.

# Endpoint
t27e7d69c = Endpoint

# Region (if it asks for one)
t23e4c7d3 = Region (nếu dịch vụ cần)

# Bucket
te34e3557 = Bucket

# Folder in the bucket
t4c3f6707 = Thư mục trong bucket

# Access key
t837b43b8 = Access key

# Secret key
t47252d7a = Khoá bí mật

# A hidden folder of shellwing's own in your Google account's Drive: you sign in in the browser, on each device with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t1497df80 = Một thư mục ẩn riêng của shellwing trong Drive của tài khoản Google của bạn: bạn đăng nhập trong trình duyệt, trên mỗi thiết bị bằng cùng một tài khoản. shellwing không thấy gì khác trong Drive của bạn, và những gì nó giữ ở đó đều được mã hoá.

# On the phones too: Android and iPhone.
t1edf3b7f = Có cả trên điện thoại: Android và iPhone.

# A folder of shellwing's own in your OneDrive, Apps › shellwing: you sign in in the browser, on each device with the same Microsoft account. shellwing sees nothing else in your OneDrive, and what it keeps there is encrypted.
t0b6ce2b1 = Một thư mục riêng của shellwing trong OneDrive của bạn, Apps › shellwing: bạn đăng nhập trong trình duyệt, trên mỗi thiết bị bằng cùng một tài khoản Microsoft. shellwing không thấy gì khác trong OneDrive của bạn, và những gì nó giữ ở đó đều được mã hoá.

# A personal Microsoft account; work and school accounts are not supported yet.
t494d4ea3 = Một tài khoản Microsoft cá nhân; tài khoản công việc và trường học chưa được hỗ trợ.

# A folder of shellwing's own in your Dropbox, Apps › shellwing: you sign in in the browser, on each device with the same Dropbox account. shellwing sees nothing else in your Dropbox, and what it keeps there is encrypted.
tb2cb90fd = Một thư mục riêng của shellwing trong Dropbox của bạn, Apps › shellwing: bạn đăng nhập trong trình duyệt, trên mỗi thiết bị bằng cùng một tài khoản Dropbox. shellwing không thấy gì khác trong Dropbox của bạn, và những gì nó giữ ở đó đều được mã hoá.

# shellwing's own storage in your iCloud, reached through Apple's web service: your Macs, iPhones and iPads signed in to the same Apple ID sync there too. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted.
t7bc8c95e = Một vùng lưu trữ riêng của shellwing trong iCloud của bạn, truy cập qua dịch vụ web của Apple: các máy Mac, iPhone và iPad đăng nhập cùng một Apple ID cũng đồng bộ ở đó. shellwing không thấy gì khác trong iCloud của bạn, và những gì nó giữ ở đó đều được mã hoá.

# shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. Windows and Linux reach it too, signing in in the browser.
t2589344a = Một vùng lưu trữ riêng của shellwing trong iCloud của bạn: các máy Mac, iPhone và iPad đăng nhập cùng một Apple ID sẽ đồng bộ ở đó. shellwing không thấy gì khác trong iCloud của bạn, và những gì nó giữ ở đó đều được mã hoá. Windows và Linux cũng truy cập được, bằng cách đăng nhập trong trình duyệt.

# A shellwing server your company or you run: you sign in in the browser. It keeps your data encrypted and never has your keys.
t16c496e4 = Máy chủ shellwing do bạn hoặc công ty bạn vận hành: bạn đăng nhập trong trình duyệt. Máy chủ giữ dữ liệu của bạn ở dạng mã hóa và không bao giờ có khóa của bạn.

# This computer's git ({version})
t3d37179d = Git của máy tính này ({ $version })

# This computer's git
t9fe8b3ac = Git của máy tính này

# Built into shellwing
tf9b92fd6 = Tích hợp sẵn trong shellwing

# A private repository on GitHub, GitLab, Gitea or your own server. Each change is a commit.
t71022442 = Một repository riêng tư trên GitHub, GitLab, Gitea hoặc máy chủ của bạn. Mỗi thay đổi là một commit.

# Git keeps every version: images in notes stay in the repository's history, encrypted, even after they are removed, so it only grows.
t7d448954 = Git giữ mọi phiên bản: ảnh trong ghi chú vẫn nằm trong lịch sử của kho, ở dạng mã hoá, kể cả sau khi đã xoá, nên kho chỉ lớn dần.

# Git
tb6b5540b = Git

# shellwing's own git: over HTTPS, signed in with a token. The system's git is not used, even where there is one, nor its sign-ins and SSH keys.
t1f77937d = Git riêng của shellwing: qua HTTPS, đăng nhập bằng token. Không dùng git của hệ thống, kể cả khi máy có sẵn, cũng không dùng thông tin đăng nhập và khoá SSH của nó.

# It signs in as it does for you: its credential manager, your SSH keys and agent.
tc7858704 = Nó đăng nhập như với bạn: trình quản lý thông tin đăng nhập, khoá SSH và agent của bạn.

# Repository
te763c8b5 = Repository

# Branch
ta3e27665 = Nhánh

# Token
t3a355bd2 = Token

# Token (if git cannot sign in by itself)
t7919b94b = Token (nếu git không tự đăng nhập được)

# The token's user
tb1ad1226 = Người dùng của token

# The password, secret key or token stays on this device, in the vault; other devices sign in with their own.
t2527393b = Mật khẩu, khoá bí mật hoặc token được giữ trên thiết bị này, trong kho; các thiết bị khác tự đăng nhập bằng thông tin của chúng.

# Installing git…
t77685894 = Đang cài git…

# Sign in in your browser, then come back here.
t53007abd = Hãy đăng nhập trong trình duyệt rồi quay lại đây.

# Session logs need Plus: on Free, no session is logged, whatever is set here. Logs written before stay.
t0f6a434c = Nhật ký phiên cần gói Plus: với gói Free, không phiên nào được ghi nhật ký, dù ở đây đặt thế nào. Nhật ký đã ghi trước đó vẫn được giữ.

# See the plans
td4a315e7 = Xem các gói

# Syncing through {service} needs Plus. Free syncs through a folder, WebDAV, S3, Git or a shellwing server.
tc5d1e980 = Đồng bộ qua { $service } cần gói Plus. Gói Free đồng bộ qua thư mục, WebDAV, S3, Git hoặc máy chủ shellwing.

# macOS installs it with Apple's Command Line Tools, in a dialog of its own.
t4d2669ba = macOS cài git cùng Command Line Tools của Apple, trong hộp thoại riêng của nó.

# Install git…
te826846c = Cài git…

# Windows installs it with winget, and asks to allow it.
t1f4d87c1 = Windows cài git bằng winget, và hỏi cho phép.

# Download git
te5143d09 = Tải git

# Install it in a terminal, then Connect again:
t6e62c13a = Cài nó trong terminal, rồi Kết nối lại:

# Install a newer git (git-scm.com), then Connect again.
t9a84a209 = Cài git bản mới hơn (git-scm.com), rồi Kết nối lại.

# None saved yet.
t0c60ecfc = Chưa lưu gì.

# {n} saved. | {n} saved.
t2764bcb7 = Đã lưu { $n }.

# The vault is not open.
t3636924b = Kho chưa mở.

# Locked: its passphrase or recovery key opens it.
t351c2ed0 = Đang khoá: cụm mật khẩu hoặc khoá khôi phục sẽ mở được.

# Not open.
tcd6d61d0 = Chưa mở.

# In the system keychain, and kept by a passphrase too.
tc986f88d = Trong kho khoá của hệ thống, và cũng được giữ bằng cụm mật khẩu.

# Kept by its passphrase: typed when shellwing starts.
t31c62b2e = Được giữ bằng cụm mật khẩu: nhập khi shellwing khởi động.

# In the system keychain.
te1cb09c0 = Trong kho khoá của hệ thống.

# Open, but nothing keeps its key: set a passphrase.
teba6e9a1 = Đang mở, nhưng không gì giữ khoá của nó: hãy đặt cụm mật khẩu.

# Unlock…
tc671ed6b = Mở khoá…

# Change the passphrase…
t9653b30a = Đổi cụm mật khẩu…

# Set a passphrase…
tc40202f8 = Đặt cụm mật khẩu…

# Lock now
t1aa78686 = Khoá ngay

# Ask for it at every start
t1535bdfc = Hỏi mỗi lần khởi động

# Remove the passphrase
tc153db4a = Bỏ cụm mật khẩu

# Keep it in the system keychain
tc01bbcf0 = Giữ trong kho khoá của hệ thống

# {m} min
t7eebb6a4 = { $m } phút

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until Touch ID or your Mac's password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
ta9231ed4 = Khi shellwing khởi động, và sau khoảng thời gian này không có phím nào được nhấn hay cú nhấp nào, các cửa sổ của nó sẽ ẩn đi cho tới khi Touch ID hoặc mật khẩu máy Mac xác nhận đó là bạn. Một lớp bảo vệ nhẹ khi quên khoá màn hình: các phiên vẫn tiếp tục chạy bên dưới.

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until Windows Hello or your Windows password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
t34186d03 = Khi shellwing khởi động, và sau khoảng thời gian này không có phím nào được nhấn hay cú nhấp nào, các cửa sổ của nó sẽ ẩn đi cho tới khi Windows Hello hoặc mật khẩu Windows xác nhận đó là bạn. Một lớp bảo vệ nhẹ khi quên khoá màn hình: các phiên vẫn tiếp tục chạy bên dưới.

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until your login password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
teb40e26b = Khi shellwing khởi động, và sau khoảng thời gian này không có phím nào được nhấn hay cú nhấp nào, các cửa sổ của nó sẽ ẩn đi cho tới khi mật khẩu đăng nhập xác nhận đó là bạn. Một lớp bảo vệ nhẹ khi quên khoá màn hình: các phiên vẫn tiếp tục chạy bên dưới.

# Lock shellwing when away
t7ad7e7d1 = Khoá shellwing khi vắng mặt

# Saved passwords and passphrases
t4b07c4a2 = Mật khẩu và cụm mật khẩu đã lưu

# Offered for saving after you type one that works, and tried before asking next time. Kept in vault.db, encrypted.
ta9eeda13 = Được đề nghị lưu sau khi bạn nhập đúng, và được thử trước khi hỏi ở lần sau. Giữ trong vault.db, đã mã hoá.

# Manage…
t4f2e18b6 = Quản lý…

# The vault's key
td09ac71d = Khoá của kho

# What opens vault.db. A passphrase keeps it where there is no system keychain (or as well as one); the recovery key always opens it, if the passphrase is forgotten or the keychain loses it.
t6a54a5a7 = Thứ mở được vault.db. Cụm mật khẩu giữ nó ở nơi không có kho khoá của hệ thống (hoặc cùng với kho khoá đó); khoá khôi phục luôn mở được, khi quên cụm mật khẩu hoặc kho khoá làm mất nó.

# From shellwing.app
te789423d = Từ shellwing.app

# Copies the hosts, settings and vault of the shellwing downloaded from shellwing.app on this Mac: they take the place of what is here when shellwing starts again, and what is here is kept beside them. shellwing.app keeps its own.
t6052b22d = Chép các host, cài đặt và kho của bản shellwing tải từ shellwing.app trên máy Mac này: chúng thay chỗ những gì đang có ở đây khi shellwing mở lại, còn những gì đang có được giữ bên cạnh. shellwing.app vẫn giữ bản của nó.

# Use the vault from shellwing.app…
t070f28a3 = Dùng kho từ shellwing.app…

# When the vault is locked, {name} opens it, as its passphrase does (which still works). The fingers enrolled now: adding one stops it, until it is turned on again. Needs a signed build of shellwing.
t056f7fb9 = Khi kho bị khoá, { $name } sẽ mở nó, như cụm mật khẩu (vẫn dùng được). Theo các ngón tay đang đăng ký: thêm một ngón thì cách này ngừng hoạt động, cho tới khi bật lại. Cần bản shellwing đã được ký.

# When the vault is locked, {name} (a fingerprint, the face or this device's PIN) opens it, as its passphrase does (which still works). The key is kept by this device's security chip.
t0baa8f35 = Khi kho bị khoá, { $name } (vân tay, khuôn mặt hoặc mã PIN của thiết bị này) sẽ mở nó, như cụm mật khẩu (vẫn dùng được). Khoá được chip bảo mật của thiết bị này giữ.

# Unlock with {name}
t7c964cc4 = Mở khoá bằng { $name }

# Lock when idle
ta18da274 = Khoá khi không dùng

# After this long without a key pressed or a click, the vault locks until its passphrase is typed. Only while the system keychain does not hold its key: each start asks for the passphrase then.
tf6c5f76d = Sau khoảng thời gian này không có phím nào được nhấn hay cú nhấp nào, kho sẽ khoá cho tới khi nhập cụm mật khẩu. Chỉ khi kho khoá của hệ thống không giữ khoá của nó: khi đó mỗi lần khởi động đều hỏi cụm mật khẩu.

# Open config.toml
t07a52335 = Mở config.toml

# Filter by name, tag or address
t84bd523e = Lọc theo tên, thẻ hoặc địa chỉ

# connected
t54eed4d0 = đã kết nối

# connecting
t5fb60aa7 = đang kết nối

# connection lost
te76d62e9 = mất kết nối

# could not connect
t87553579 = không kết nối được

# closed
tebee50c5 = đã đóng

# One command, many hosts
t05dcb762 = Một lệnh, nhiều máy chủ

# What AI clients run
t81fb801a = Những gì client AI chạy

# ACTIONS
t62d7de84 = THAO TÁC

# Cmd+click to add or take away
t36133970 = Cmd+click để thêm hoặc bỏ

# Ctrl+click to add or take away
t47785603 = Ctrl+click để thêm hoặc bỏ

# Give to AI…
ta74a1e27 = Cấp cho AI…

# Run on the {n} host of {group} | Run on the {n} hosts of {group}
t4ecd858a =
    { $n ->
       *[other] Chạy trên { $n } máy chủ của { $group }
    }

# No hosts yet
ta58f36ff = Chưa có máy chủ

# No host matches.
t2a8f8871 = Không có máy chủ nào khớp.

# No hosts yet. Add one, or Host blocks to ~/.ssh/config.
tbbe50baa = Chưa có máy chủ. Hãy thêm một máy chủ, hoặc các khối Host vào ~/.ssh/config.

# Import hosts from another app…
tb00d665f = Nhập máy chủ từ app khác…

# Give access to ~/.ssh…
te934cb9e = Cho phép truy cập ~/.ssh…

# + Host
t0e963f08 = + Máy chủ

# + Group
t9585c651 = + Nhóm

# HOSTS
t0d325d34 = MÁY CHỦ

# New snippet
tff3f7838 = Đoạn lệnh mới

# What it does, to find it in the palette
td9b8e02f = Nó làm gì, để tìm trong bảng lệnh

# A name and a command are needed.
t7f4c69bb = Cần có tên và lệnh.

# this snippet
t155d1e08 = đoạn lệnh này

# Every host
t77846bfe = Mọi máy chủ

# A group ▾
tcd864ec5 = Một nhóm ▾

# One host ▾
t1864f915 = Một máy chủ ▾

# Offered for
tbafebe63 = Dành cho

# No groups yet: make one in the host list.
t31c54e54 = Chưa có nhóm: hãy tạo trong danh sách máy chủ.

# The palette lists it in panes of those hosts only.
t66336218 = Bảng lệnh chỉ hiện nó trong khung của những máy chủ đó.

# (deleted)
tb7bba50b = (đã xoá)

# + Add
ta0ef59dd = + Thêm

# Environments it needs
tebd9fda9 = Bộ biến cần dùng

# {n} variable | {n} variables
te4598f62 =
    { $n ->
       *[other] { $n } biến
    }

# It runs in a subshell that has their variables; they go when it ends.
td5ccd9da = Nó chạy trong một subshell có các biến này; chạy xong là biến mất.

# Values
t8d4d225b = Giá trị

# from the pane's host
t0607dcd8 = lấy từ máy chủ của khung

# asked when it runs
t8ee70b94 = hỏi khi chạy

# {{host}}, {{user}} and {{address}} are filled in; any other {{name}} is asked for when it runs.
t482910da = {"{{"}host{"}}"}, {"{{"}user{"}}"} và {"{{"}address{"}}"} được điền sẵn; mọi {"{{"}name{"}}"} khác sẽ được hỏi khi chạy.

# Run it: press Enter after typing it
t32122ee4 = Chạy luôn: nhấn Enter sau khi gõ

# Off: it is typed, and waits for you to read it.
t2ccc04b4 = Tắt: lệnh chỉ được gõ vào, và chờ bạn đọc lại.

# {n} line | {n} lines
t5c4bb67a =
    { $n ->
       *[other] { $n } dòng
    }

# Run in {pane}
t27e0e0f9 = Chạy trong { $pane }

# Connect a tab in the main window to run it there.
tc580324f = Kết nối một tab ở cửa sổ chính để chạy ở đó.

# {n} byte | {n} bytes
te8f231ba =
    { $n ->
       *[other] { $n } byte
    }

# {n} MB
t3258fa2a = { $n } MB

# {n} KB
te253ff0c = { $n } KB

# The file's text
t7fb1322b = Nội dung văn bản của tệp

# What it is, such as kube prod
t2c4b7067 = Tệp gì, ví dụ kube prod

# It is not text, or longer than {max} KB: replace it from a file instead.
t70f95162 = Tệp không phải văn bản, hoặc dài hơn { $max } KB: hãy thay bằng một tệp khác.

# Where it goes: a path from / or from ~/, such as ~/.kube/config.
t2b706ff4 = Vị trí đặt: đường dẫn bắt đầu bằng / hoặc ~/, ví dụ ~/.kube/config.

# Where it goes: a file's path, not a folder's.
t0038f509 = Vị trí đặt: phải là đường dẫn tệp, không phải thư mục.

# Permissions: three octal digits, such as 600.
t5dde13fd = Quyền: ba chữ số bát phân, ví dụ 600.

# {size}, not text
t5956f56a = { $size }, không phải văn bản

# Edit…
t8e7efcd7 = Sửa…

# It goes from the vault, and from your other devices once they sync. Where it was placed, it stays.
t9903435f = Tệp bị xoá khỏi kho, và khỏi các thiết bị khác khi chúng đồng bộ. Những nơi đã đặt tệp thì vẫn giữ.

# Choose a file…
t28a576c9 = Chọn tệp…

# {file}: {size}, kept as it is
t9e564235 = { $file }: { $size }, giữ nguyên

# Content
tc1679f62 = Nội dung

# Text up to {edited} is edited here; any file up to {max} can be taken from this computer.
t992520da = Văn bản tới { $edited } sửa được ngay ở đây; mọi tệp tới { $max } đều lấy được từ máy này.

# Until the tab closes
t5ad5ff54 = Tới khi đóng tab

# To stay
t89fb6375 = Giữ lại luôn

# When placed
t82fcea82 = Khi đặt

# What placing it offers first, for Enter: taken away when the tab closes, or left on the host.
t9867bbe6 = Cách đặt mà Enter chọn: gỡ đi khi đóng tab, hoặc để lại trên máy chủ.

# The palette offers to place it in panes of those hosts only.
tdc9acac2 = Bảng lệnh chỉ đề nghị đặt nó trong các pane của những máy chủ đó.

# Where it goes on the host
taf38972d = Vị trí trên máy chủ

# Permissions
t8700fd83 = Quyền

# New config file
td0fa9fed = Tệp cấu hình mới

# Edit config file
t56c9aeed = Sửa tệp cấu hình

# Category
tafb3e591 = Phân loại

# The vault's passphrase, to show the values
teecb1d4f = Passphrase của kho, để hiện giá trị

# No passphrase guards the vault, so anyone at this device can show them. Show the values?
tc7928fa4 = Kho không có passphrase bảo vệ, nên ai ngồi ở máy này cũng hiện được. Hiện giá trị?

# value
t425ed3ca = giá trị

# What they are for, such as AWS production
tb620b1e5 = Dùng cho việc gì, ví dụ AWS production

# {name} is not a variable's name.
tdd2c4c4b = { $name } không phải tên biến hợp lệ.

# {name} is there twice.
te1458d84 = { $name } bị trùng.

# {name} has no value.
t387a8908 = { $name } chưa có giá trị.

# Add a variable: a name and its value.
t6150163b = Thêm một biến: tên và giá trị của nó.

# The clipboard holds no NAME=value lines.
tbf497c49 = Clipboard không có dòng NAME=value nào.

# Not NAME=value: {e}
t65a67e1e = Không đúng dạng NAME=value: { $e }

# needed by {n} snippet | needed by {n} snippets
t79d75da2 =
    { $n ->
       *[other] { $n } đoạn lệnh cần dùng
    }

# Its variables go from the vault, and from your other devices once they sync. Shells it is loaded in keep them until unloaded.
td2d90383 = Các biến của nó bị xoá khỏi kho, và khỏi các thiết bị khác khi chúng đồng bộ. Các shell đang nạp nó vẫn giữ biến cho tới khi gỡ.

# The palette offers to load it in panes of those hosts only.
t67715aad = Bảng lệnh chỉ đề nghị nạp nó trong các pane của những máy chủ đó.

# Variables
t7996f062 = Biến

# Add a variable
tf53dee25 = Thêm biến

# Paste a .env file
tf0c57252 = Dán tệp .env

# A value can take several lines: Enter starts another, {save} saves.
ta46f6540 = Giá trị có thể nhiều dòng: Enter để xuống dòng, { $save } để lưu.

# New environment
tf3955dbc = Bộ biến mới

# Edit environment
t79646cbc = Sửa bộ biến

# sensitive
ta2bd2f4f = nhạy cảm

# Start from the library
t401f9cb9 = Bắt đầu từ thư viện

# {n} ready commands for {tools} and more: check a server, back it up, clean it, test it. Pick the ones you want; they become your own snippets, to edit as you like.
tffb7b170 = { $n } lệnh có sẵn cho { $tools } và hơn nữa: kiểm tra máy chủ, sao lưu, dọn dẹp, kiểm thử. Chọn những lệnh bạn muốn; chúng thành đoạn lệnh của riêng bạn, sửa tuỳ ý.

# Open the library
t79d7b3ad = Mở thư viện

# from the library
td908f0d1 = từ thư viện

# from {client}
t541be172 = từ { $client }

# typed, not run
td4e41905 = chỉ gõ, không chạy

# with {envs}
tba31f3bb = kèm { $envs }

# None yet.
t786bc275 = Chưa có.

# Library…
t3d769c8c = Thư viện…

# New snippet…
tec3111a4 = Đoạn lệnh mới…

# New environment…
t0c42d278 = Bộ biến mới…

# New config file…
t58dfdc93 = Tệp cấu hình mới…

# New note…
tdad71f9d = Ghi chú mới…

# Variables for the shell, such as an API's keys, kept encrypted in the vault and synced with it. Load one into a pane from the palette ({chord}, under Environments) or the pane's menu, and unload it when done; or let a snippet that needs it have it for itself alone.
t7baa8160 = Biến cho shell, như khoá của một API, được mã hoá trong kho và đồng bộ cùng kho. Nạp vào một pane từ bảng lệnh ({ $chord }, nhóm Biến môi trường) hoặc menu của pane, rồi gỡ ra khi xong; hoặc để một đoạn lệnh cần nó dùng riêng.

# Commands you run often. Run one from the palette ({chord}, then type its name): Enter runs it in the pane, {alt} in every pane of the tab. Kept in the vault, so they sync with your hosts.
tb1ca142d = Các lệnh bạn hay chạy. Chạy từ bảng lệnh ({ $chord }, rồi gõ tên của nó): Enter chạy trong khung, { $alt } chạy trong mọi khung của tab. Giữ trong kho, nên được đồng bộ cùng máy chủ của bạn.

# Free text, kept encrypted in the vault and synced with it: what a server is for, how to restart it, codes to keep. Each opens in a window of its own, from here or the palette ({chord}, under Notes); plain text or Markdown, saved as you type.
t5a3830ee = Văn bản tự do, được mã hoá trong kho và đồng bộ cùng kho: máy chủ dùng để làm gì, cách khởi động lại, các mã cần giữ. Mỗi ghi chú mở trong một cửa sổ riêng, từ đây hoặc từ bảng lệnh ({ $chord }, nhóm Ghi chú); văn bản thường hoặc Markdown, tự lưu khi gõ.

# Files to place on hosts, such as ~/.kube/config or ~/.aws/credentials, kept encrypted in the vault and synced with it. Place one from the palette ({chord}, under Config files) or the pane's menu: until the tab closes, or to stay.
ta84c0f04 = Các tệp để đặt lên máy chủ, như ~/.kube/config hay ~/.aws/credentials, được mã hoá trong kho và đồng bộ cùng kho. Đặt từ bảng lệnh ({ $chord }, nhóm Tệp cấu hình) hoặc menu của pane: tới khi đóng tab, hoặc giữ lại luôn.

# More in the library: {n} not added yet › | More in the library: {n} not added yet ›
tf7e18b27 =
    { $n ->
       *[other] Thêm trong thư viện: { $n } lệnh chưa thêm ›
    }

# While loaded, the server can read them
te60c8275 = Khi đang nạp, máy chủ có thể đọc được

# Values are sent with the echo off and kept out of the shell's history, but a shell that has them holds them in its memory: whoever has root on that server, or runs as your user there, can read them until they are unloaded or the shell ends.
t87b5db80 = Giá trị được gửi khi đã tắt echo và không vào lịch sử của shell, nhưng shell đang giữ chúng trong bộ nhớ: ai có root trên máy chủ đó, hoặc chạy dưới user của bạn ở đó, đều đọc được cho tới khi gỡ ra hoặc shell kết thúc.

# Load them on servers you trust, unload them when done, and prefer keys that expire or can do little, such as short-lived tokens or a role with only what the work needs.
t16991c40 = Chỉ nạp trên máy chủ bạn tin cậy, gỡ ra khi xong, và nên dùng khoá có hạn hoặc ít quyền, như token ngắn hạn hay một role chỉ có đúng quyền công việc cần.

# A placed file is on the server's disk, with its permissions: whoever has root there can read it until it is removed. Place secrets on servers you trust, until the tab closes.
t1d5d16cc = Tệp đã đặt nằm trên đĩa của máy chủ, với quyền của nó: ai có root ở đó đều đọc được cho tới khi tệp bị gỡ. Chỉ đặt bí mật trên máy chủ bạn tin cậy, và chỉ tới khi đóng tab.

# {{host}}, {{user}} and {{address}} are filled in for the pane's host; any other {{name}} is asked for when the snippet runs.
t95cfcc45 = {"{{"}host{"}}"}, {"{{"}user{"}}"} và {"{{"}address{"}}"} được điền theo máy chủ của khung; mọi {"{{"}name{"}}"} khác sẽ được hỏi khi đoạn lệnh chạy.

# The App Store has no subscription of yours to link.
t9dee58ba = App Store không có gói đăng ký nào của bạn để liên kết.

# {n} password | {n} passwords
tf07ec59c = { $n } mật khẩu

# {n} snippet | {n} snippets
t4a5f7c7a = { $n } đoạn lệnh

# {n} environment | {n} environments
t97db2cda =
    { $n ->
       *[other] { $n } biến môi trường
    }

# {n} config file | {n} config files
tc9aa46c2 =
    { $n ->
       *[other] { $n } tệp cấu hình
    }

# {n} note | {n} notes
t9adc29da =
    { $n ->
       *[other] { $n } ghi chú
    }

# NOT SYNCING
t7c7f0ba3 = CHƯA ĐỒNG BỘ

# Your hosts on every device. Just sign in.
t88dd5f11 = Máy chủ của bạn trên mọi thiết bị. Chỉ cần đăng nhập.

# Hosts, passwords, keys and snippets stay on this computer for now.
td2cff7db = Máy chủ, mật khẩu, khoá và đoạn lệnh hiện chỉ nằm trên máy này.

# See shellwing cloud
t88cbb4e0 = Xem shellwing cloud

# A folder, WebDAV, S3 or Git of your own:
t42ad626a = Thư mục, WebDAV, S3 hoặc Git của riêng bạn:

# Settings › Sync
t6790eaeb = Cài đặt › Đồng bộ

# SYNC
t476c685a = ĐỒNG BỘ

# Open Settings › Sync
tbef0fba1 = Mở Cài đặt › Đồng bộ

# With {place} · {how}
t9b0b52b1 = Với { $place } · { $how }

# With {place}
t6c9fa51a = Với { $place }

# Synced · {when}
ta250b3ba = Đã đồng bộ · { $when }

# Set up
t43c06abc = Đã thiết lập

# Syncing…
t8ad2ae06 = Đang đồng bộ…

# Not synced
t4d1a6724 = Chưa đồng bộ

# Paused: the vault is locked
tfff0fb2a = Tạm dừng: kho đang khoá

# With {place}, once it is open
tf75bc464 = Với { $place }, khi kho được mở

# Sync through {service} needs Plus
t62388dc7 = Đồng bộ qua { $service } cần gói Plus

# Nothing syncs until a key is back. The vault and {place} are left as they are.
t5f79de7f = Không có gì được đồng bộ cho đến khi có lại khoá. Kho và { $place } được giữ nguyên.

# Renew
t9a23808e = Gia hạn

# Sync now
ta34dd8fe = Đồng bộ ngay

# Hosts, saved passwords, keys and snippets follow you to every computer.
t025d99af = Máy chủ, mật khẩu đã lưu, khoá và đoạn lệnh theo bạn sang mọi máy tính.

# Nothing to set up: no folder, no server, no key to type on a new device.
tde7b1d58 = Không phải cài đặt gì: không thư mục, không máy chủ, không khoá nào phải nhập trên thiết bị mới.

# Encrypted on your devices: shellwing never sees your secrets.
t35aecaf3 = Được mã hoá trên thiết bị của bạn: shellwing không bao giờ thấy bí mật của bạn.

# Create an account
td7f6c093 = Tạo tài khoản

# or continue with
t2f60c9bf = hoặc tiếp tục với

# Your hosts on every device, through a place you choose.
t4c93dc54 = Máy chủ của bạn trên mọi thiết bị, qua một nơi bạn chọn.

# Hosts, saved passwords, keys and snippets follow you to every device.
t692b2012 = Máy chủ, mật khẩu đã lưu, khoá và đoạn lệnh theo bạn sang mọi thiết bị.

# End-to-end encrypted: everything is encrypted on your device, with your vault's key, before it leaves.
t8c0f4059 = Mã hoá đầu cuối: mọi thứ được mã hoá trên thiết bị của bạn, bằng khoá của kho, trước khi rời khỏi nó.

# The place keeps only encrypted files: neither it nor whoever runs it sees a host, a password or a key.
tfb9f74c2 = Nơi đó chỉ giữ các tệp đã mã hoá: cả nơi đó lẫn người vận hành nó đều không thấy được máy chủ, mật khẩu hay khoá nào.

# Rather not keep it yourself?
t616f184a = Không muốn tự giữ?

# shellwing cloud keeps it for you: sign in on each device, and that is all. Still end-to-end encrypted.
t81dee99e = shellwing cloud giữ giúp bạn: đăng nhập trên mỗi thiết bị, vậy là xong. Vẫn mã hoá đầu-cuối.

# shellwing cloud is coming: signing in opens with it.
t8de35792 = shellwing cloud sắp ra mắt: đăng nhập sẽ mở cùng lúc.

# {n} host · coming soon | {n} hosts · coming soon
t08904d1a = { $n } máy chủ · sắp có

# unlimited · coming soon
t7c4d88dd = không giới hạn · sắp có

# just now
ta715ef0f = vừa xong

# a minute ago
t85ac693d = một phút trước

# {n} minute ago | {n} minutes ago
t6c7302d6 = { $n } phút trước

# an hour ago
t84377069 = một giờ trước

# {n} hour ago | {n} hours ago
t137b052e = { $n } giờ trước

# {n} day ago | {n} days ago
tb9fa7744 = { $n } ngày trước

# Find a tab: host, user, title
t187bd0b5 = Tìm tab: máy chủ, người dùng, tiêu đề

# {n} tab | {n} tabs
t09a24eca = { $n } tab

# {n} pane | {n} panes
tb53e7b62 = { $n } khung

# this tab
tfd01d10a = tab này

# Tab {number}
te154cf6f = Tab { $number }

# No tab matches.
t9b01e94e = Không có tab nào khớp.

# ↑↓ choose
t983339a6 = ↑↓ chọn

# Enter go to it
td90b12ab = Enter để tới

# Cmd+W close it
t6246d272 = Cmd+W để đóng

# Ctrl+W close it
t82a6adaf = Ctrl+W để đóng

# Find
t3e1cd17a = Tìm

# Invalid pattern
t5b9dcaca = Mẫu không hợp lệ

# No results
tdd4785bc = Không có kết quả

# {current} of {total}{more}
ta6206114 = { $current } / { $total }{ $more }

# {total} found{more}
t59fb4764 = Tìm thấy { $total }{ $more }

# ↓ Back to bottom (Shift+End)
t5a2b7304 = ↓ Về cuối (Shift+End)

# A full-screen program is running in this pane: leave it, then try again.
t20301272 = Một chương trình toàn màn hình đang chạy trong pane này: thoát nó rồi thử lại.

# Removed {n} file. | Removed {n} files.
t0f179fa4 =
    { $n ->
       *[other] Đã gỡ { $n } tệp.
    }

# Not kept: {e}
tc12e4203 = Chưa giữ: { $e }

# {path} stays when the tab closes.
t4d349d57 = { $path } vẫn ở đó khi đóng tab.

# {n} file stays when the tab closes. | {n} files stay when the tab closes.
t500558bd =
    { $n ->
       *[other] { $n } tệp vẫn ở đó khi đóng tab.
    }

# What was there before is {path}.
td07a4718 = Tệp có ở đó trước kia giờ là { $path }.

# {name} is loaded into this shell.
t5bc879d1 = Đã nạp { $name } vào shell này.

# Log saved: {path}
tcc43a8d9 = Đã lưu nhật ký: { $path }

# Logging to {path}
td2342a94 = Đang ghi nhật ký vào { $path }

# Cannot log: {e}
tb673f869 = Không ghi nhật ký được: { $e }

# Saved as HTML: {path}
t21558f46 = Đã lưu dạng HTML: { $path }

# Saved as text: {path}
t17977298 = Đã lưu dạng văn bản: { $path }

# Keep
t555cbe68 = Giữ

# logging
t897ecb9e = đang ghi nhật ký

# listening
t77104bea = đang nghe

# Installing {key} on {host}…
t9e6d8462 = Đang cài { $key } lên { $host }…

# the connection ended
t36d02558 = kết nối đã đóng

# {key} is installed on {host}.
t4ae79143 = Đã cài { $key } lên { $host }.

# {host} has {key} already.
t12a2b3c2 = { $host } đã có { $key }.

# {key} was not installed on {host}: {why}
t25610553 = Chưa cài được { $key } lên { $host }: { $why }

# Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this computer: allow it only if you trust them.
t108152c1 = Đã kết nối mà không dùng những gì các máy chủ này trong bộ sưu tập của tổ chức yêu cầu. Người có quyền sửa bộ sưu tập đặt chúng, và chúng chạy trên máy tính này: chỉ cho phép nếu bạn tin họ.

# Not now
t2c3d6fce = Để sau

# Allow and reconnect
t6f3784ee = Cho phép và kết nối lại

# {key} is installed on {host}. Sign in to {host} with it from now on?
ta04e62fb = Đã cài { $key } lên { $host }. Từ giờ đăng nhập { $host } bằng khoá này?

# Use it for {host}
t704df588 = Dùng cho { $host }

# Match case (Alt+C)
t692d685e = Phân biệt hoa thường (Alt+C)

# Regular expression (Alt+R)
tc1b10302 = Biểu thức chính quy (Alt+R)

# Drop to type their paths
t65840017 = Thả để gõ đường dẫn của chúng

# Drop to upload to {dir}
ta7f589b0 = Thả để tải lên { $dir }

# Drop to upload to the home folder
t1514f805 = Thả để tải lên thư mục home

# The Files panel browses a server over SFTP; this pane is a shell on this computer.
t0e83f1c9 = Bảng Tệp duyệt máy chủ qua SFTP; khung này là shell trên máy tính này.

# Saved in the vault.
t0d69c4e6 = Đã lưu vào kho.

# Save the password for {target} in the vault?
tceb19137 = Lưu mật khẩu cho { $target } vào kho?

# Save the passphrase of {key_path} in the vault?
tc75d3456 = Lưu cụm mật khẩu của { $key_path } vào kho?

# The host key for {host} has changed.
t1e510d66 = Khoá máy chủ của { $host } đã thay đổi.

# If the server was reinstalled or its key replaced, trust the new key. If you do not know why it changed, do not: someone may be between you and the server, reading what you send.
t26f8b8a1 = Nếu máy chủ được cài lại hoặc khoá của nó được thay, hãy tin khoá mới. Nếu bạn không biết vì sao nó thay đổi, đừng tin: có thể ai đó đang đứng giữa bạn và máy chủ, đọc những gì bạn gửi.

# Known
t3f42d62c = Đã biết

# {old}  (known_hosts line {line})
t8797a1b8 = { $old }  (dòng { $line } trong known_hosts)

# Now
t8b3dc597 = Hiện tại

# Trust the new key and connect
t48aebd90 = Tin khoá mới và kết nối

# Not trusted: {e}
tdfcff622 = Chưa tin: { $e }

# Connection lost. Trying again in {seconds} s (attempt {attempt} of {attempts}).
t63f1b6c3 = Mất kết nối. Thử lại sau { $seconds } giây (lần { $attempt } / { $attempts }).

# Gave up after {n} attempt. Enter tries again. | Gave up after {n} attempts. Enter tries again.
t446dfb2c = Đã bỏ cuộc sau { $n } lần thử. Enter để thử lại.

# Connection lost. Enter tries again.
t1ca41f48 = Mất kết nối. Enter để thử lại.

# {why}. Enter starts it again.
tcad1f44f = { $why }. Enter để chạy lại.

# {why}. Enter reconnects.
t9788f089 = { $why }. Enter để kết nối lại.

# Could not connect. Enter tries again.
tfbba91f8 = Không kết nối được. Enter để thử lại.

# Stop (Esc)
t47aaed65 = Dừng (Esc)

# Start again (Enter)
tbfd489be = Chạy lại (Enter)

# Reconnect (Enter)
t06029ac3 = Kết nối lại (Enter)

# Font size {size}
t3fc7bcbc = Cỡ chữ { $size }

# The pasted text could run commands. Paste again within 5 s to send it anyway.
t6e9aeddb = Đoạn văn bản vừa dán có thể chạy lệnh. Dán lại trong vòng 5 giây để vẫn gửi đi.

# Logging stopped: {e}
t435e7ac0 = Đã ngừng ghi nhật ký: { $e }

# Command Palette…
t14aa6ff7 = Bảng lệnh…

# Snippets…
t2b3c5b61 = Đoạn lệnh…

# Load Environment…
td34b2cc0 = Nạp biến môi trường…

# Place Config File…
t49f82f0c = Đặt tệp cấu hình…

# Keep a File in the Vault…
t25c07703 = Lưu một tệp vào kho…

# Keep {names} on the host
t80142336 = Giữ { $names } trên máy chủ

# Remove {names}
t4efeb00b = Gỡ { $names }

# Unload {names}
t362b9a48 = Gỡ { $names }

# Find…
t1ecb565a = Tìm…

# Hide Files
t55bc30ae = Ẩn bảng Tệp

# Browse Files (SFTP)
tf41b1da0 = Duyệt tệp (SFTP)

# Forward a Port…
te7550adc = Chuyển tiếp một cổng…

# Save Output as Text…
tffbf1682 = Lưu nội dung thành văn bản…

# Save Output as HTML…
t30c151b0 = Lưu nội dung thành HTML…

# with colors
te0d866bb = có màu

# Stop Logging
td281e470 = Ngừng ghi nhật ký

# Start Logging
t72c41b76 = Bắt đầu ghi nhật ký

# Stop AI Reading This Pane
t9880e65f = Dừng cho AI đọc khung này

# Let AI Read This Pane…
ta9b9606a = Cho AI đọc khung này…

# Split Right
t50db06c1 = Chia sang phải

# Split Down
t1165de29 = Chia xuống dưới

# Close Pane
t21a947cf = Đóng khung

# {client} may read this pane · {n} min left
ta9958111 = { $client } được đọc khung này · còn { $n } phút

# {client} wants to reach {host}, whose host key is not in known_hosts: AI activity has it, waiting for you.
tb7c4470c = { $client } muốn kết nối tới { $host }, nhưng khoá máy chủ không có trong known_hosts: yêu cầu đang chờ bạn trong Hoạt động AI.

# {client} wants to run a command on {host}: AI activity has it, waiting for you.
tc4369c9f = { $client } muốn chạy một lệnh trên { $host }: lệnh đang chờ bạn trong Hoạt động AI.

# Paused: {client} waits until you let it go on.
t56154080 = Tạm dừng: { $client } chờ tới khi bạn cho nó tiếp tục.

# {client} is using this tab: {n} command so far. | {client} is using this tab: {n} commands so far.
ta805a0f4 =
    { $n ->
       *[other] { $client } đang dùng tab này: tới giờ đã có { $n } lệnh.
    }

# Let it go on
t6f36d148 = Cho tiếp tục

# Take access back
td619baa7 = Thu hồi quyền

# No AI client is let in yet: Settings › AI adds one.
tdabeeb56 = Chưa có AI client nào: thêm trong Cài đặt › AI.

# Let an AI client read this pane for {n} minutes?
t5bc3e821 = Cho một AI client đọc khung này trong { $n } phút?

# It reads the pane's text: what programs printed, and what you typed at the prompt. It types nothing. You can stop it at any time.
tbabe0f81 = Nó đọc text của khung: những gì chương trình in ra và những gì bạn gõ ở dấu nhắc. Nó không gõ gì. Bạn có thể dừng bất cứ lúc nào.

# Config files · {category}
t59edc3e9 = Tệp cấu hình · { $category }

# placed: Enter places it again
taf8f6d41 = đã đặt: Enter để đặt lại

# {name} · {size} · permissions {mode}
ta22bb64e = { $name } · { $size } · quyền { $mode }

# Where on {host}
t0f76d445 = Vị trí trên { $host }

# Cannot place {name}: {e}
t1383f29b = Không đặt được { $name }: { $e }

# Replace the one placed here until the tab closes
t5ca1c37e = Thay tệp đã đặt ở đây, tới khi đóng tab

# What was there before still comes back when the tab closes.
t55130ddc = Tệp có sẵn trước đó vẫn được trả lại khi đóng tab.

# Keep the one placed here
t840a8b5a = Giữ tệp đã đặt ở đây

# It stays when the tab closes.
tb2bc8f3b = Tệp vẫn ở đó khi đóng tab.

# {path} holds it already.
t3ec4172b = { $path } đã có đúng tệp này.

# Place it to stay
t698a38cf = Đặt và giữ lại luôn

# Place it until the tab closes
t19537c52 = Đặt tới khi đóng tab

# Then it is taken away.
t1302797a = Sau đó tệp được gỡ đi.

# Replace it, keeping the old one
tc95f7291 = Thay, giữ lại bản cũ

# As {path}
tfb10a76a = Thành { $path }

# Replace it
t1e17fc0c = Thay luôn

# The one there now is gone.
t7fa127b9 = Tệp đang có sẽ mất.

# Replace the file there until the tab closes
t7e646019 = Thay tệp đang có, tới khi đóng tab

# The one there now is set aside, and comes back when the tab closes.
t8c121382 = Tệp đang có được cất sang bên, và trả lại khi đóng tab.

# {path} is there already…
td716b366 = { $path } đã có tệp…

# Place at {path}…
tdcc97a76 = Đặt vào { $path }…

# Placed {name} at {path} until the tab closes.
t59328aae = Đã đặt { $name } vào { $path } tới khi đóng tab.

# Placed {name} at {path}.
tfce33e2b = Đã đặt { $name } vào { $path }.

# Took away {n} config file left here from before. | Took away {n} config files left here from before.
ta674430e =
    { $n ->
       *[other] Đã gỡ { $n } tệp cấu hình còn sót từ lần trước.
    }

# Left {path} as it is: it changed since it was placed.
tccbb9d92 = Giữ nguyên { $path }: tệp đã thay đổi từ lúc được đặt.

# Kept encrypted as a config file, for this host, up to {max} KB.
tf7742770 = Lưu mã hoá thành tệp cấu hình cho máy chủ này, tối đa { $max } KB.

# A file on {host} to keep in the vault
t63904f7b = Tệp trên { $host } để lưu vào kho

# Kept {path} in the vault: see Settings › Config files.
t8589664d = Đã lưu { $path } vào kho: xem Cài đặt › Tệp cấu hình.

# Removing the config files placed…
tbd123099 = Đang gỡ các tệp cấu hình đã đặt…

# shellwing {plan} is yours on this device.
t747af1aa = shellwing { $plan } giờ là của bạn trên thiết bị này.

# The license key is removed from this device.
t30d0a5c0 = Đã gỡ khoá giấy phép khỏi thiết bị này.

# The vault is not open: open it to keep a license key.
tf741233b = Kho chưa mở: hãy mở kho để lưu khoá giấy phép.

# Cannot keep the license key: {e}
t38dd3fb5 = Không thể lưu khoá giấy phép: { $e }

# Open a tab first
t6460fddf = Hãy mở một tab trước

# Connect first
t0b55252f = Hãy kết nối trước

# Notes for {host}
ta77bd589 = Ghi chú cho { $host }

# Notes · {category}
tbb112cdf = Ghi chú · { $category }

# The window closed.
t26993482 = Cửa sổ đã đóng.

# its collection's settings for {names} wait until you allow them, on a tab to it
t3306232b = cài đặt của bộ sưu tập cho { $names } đang chờ bạn cho phép, trên một tab tới máy chủ đó

# Stop and close
tb789bdac = Dừng và đóng

# Close the tab?
tc626ae98 = Đóng tab?

# It is still running: closing stops it on the hosts it has not ended on.
t853369a2 = Lệnh vẫn đang chạy: đóng sẽ dừng nó trên những máy chủ chưa chạy xong.

# the system's package manager
t11465c20 = trình quản lý gói của hệ thống

# the App Store
ta8cbd72e = App Store

# the Microsoft Store
t1df799a1 = Microsoft Store

# shellwing {version} is out: {by} updates it ({command}).
t270e30ba = Đã có shellwing { $version }: { $by } sẽ cập nhật nó ({ $command }).

# shellwing {version} is out: {by} updates it.
t34c8e3f2 = Đã có shellwing { $version }: { $by } sẽ cập nhật nó.

# No folder to download to.
t2bfc1370 = Không có thư mục để tải xuống.

# shellwing {version} is ready: it is installed when you quit, or now with Restart.
t4cc4357e = shellwing { $version } đã sẵn sàng: bản mới được cài khi bạn thoát app, hoặc ngay bây giờ bằng Khởi động lại.

# Restart to update
tbbbbda26 = Khởi động lại để cập nhật

# Update available
t676409df = Có bản cập nhật

# Downloading… {got} of {total}
taee668c2 = Đang tải xuống… { $got } / { $total }

# Downloading… {got}
t4873b921 = Đang tải xuống… { $got }

# New host…
t13806b73 = Máy chủ mới…

# Manage access…
t4003f650 = Quản lý quyền truy cập…

# Give its key…
t5f2231e7 = Trao khoá…

# Secrets to change…
tdba41f83 = Bí mật cần đổi…

# shellwing reads your SSH config and keys from this folder, and adds the hosts you trust to known_hosts.
tca1caced = shellwing đọc cấu hình SSH và key của bạn từ thư mục này, và thêm các host bạn tin cậy vào known_hosts.

# shellwing syncs your vault through this folder.
t43080182 = shellwing đồng bộ kho của bạn qua thư mục này.

# shellwing keeps session logs in this folder.
t376f3374 = shellwing lưu log của các phiên trong thư mục này.

# shellwing copies your hosts, settings and vault from this folder, shellwing.app's. shellwing.app keeps them too.
tf6a02287 = shellwing chép các host, cài đặt và kho của bạn từ thư mục này, thư mục của shellwing.app. shellwing.app vẫn giữ chúng.

# Copied. Quit shellwing and open it again: it opens with the vault from shellwing.app.
t3d64bce0 = Đã chép. Thoát shellwing rồi mở lại: app sẽ mở với kho từ shellwing.app.

# Copied, without its key: quit shellwing and open it again, then open the vault with its passphrase or recovery key.
tc0528c95 = Đã chép, nhưng không có khoá của kho: thoát shellwing rồi mở lại, sau đó mở kho bằng cụm mật khẩu hoặc khoá khôi phục.

# Over SSH only
t14e43465 = Chỉ qua SSH

# Snippets · {category}
t85f58d76 = Đoạn lệnh · { $category }

# Enter · Alt+Enter: {n} pane | Enter · Alt+Enter: {n} panes
t3bbceccc = Enter · Alt+Enter: { $n } khung

# Snippet library…
tff254ce3 = Thư viện đoạn lệnh…

# {n} ready command to add | {n} ready commands to add
t134e12f0 =
    { $n ->
       *[other] { $n } lệnh có sẵn để thêm
    }

# Open a tab first · Alt+Enter: add…
tcd0bb8f7 = Hãy mở một tab trước · Alt+Enter: thêm…

# Enter types it · Alt+Enter: add…
t7556b445 = Enter để gõ vào · Alt+Enter: thêm…

# Library · {tool}
t8f5c1ee7 = Thư viện · { $tool }

# Open a tab first: a snippet runs in the focused pane.
t45260fd2 = Hãy mở một tab trước: đoạn lệnh chạy trong pane đang chọn.

# in this pane
t57139bb8 = trong khung này

# in {n} pane | in {n} panes
tca97c422 = trong { $n } khung

# {snippet} · {panes} · {name} ({at} of {total})
t6748f755 = { $snippet } · { $panes } · { $name } ({ $at } / { $total })

# Will run
teaaf5750 = Sẽ chạy

# An environment this needs was deleted: edit the snippet.
tb37e7456 = Một bộ biến mà đoạn lệnh này cần đã bị xoá: hãy sửa đoạn lệnh.

# loaded: Enter loads it again
t1a97d76a = đã nạp: Enter để nạp lại

# Split the tab first: there is one pane to type in.
t72699bd1 = Hãy chia tab trước: chỉ có một khung để gõ.

# Close the pane?
tf2b43783 = Đóng khung?

# The connection to {one} is open; closing ends it.
t7958d376 = Kết nối tới { $one } đang mở; đóng sẽ ngắt kết nối.

# {n} connection is open; closing ends it. | {n} connections are open; closing ends them.
tbac763bb = { $n } kết nối đang mở; đóng sẽ ngắt các kết nối đó.

# Not allowed: {e}
t839d4e8b = Chưa cho phép được: { $e }

# Cannot open a terminal: {e}
t3ffc1c98 = Không mở được terminal: { $e }

# shellwing cannot lock here: this system has no way to ask that it is you.
t222eeef4 = shellwing không thể khoá ở đây: hệ thống này không có cách nào để xác nhận đó là bạn.

# A connection is open; quitting closes it.
tf3732b18 = Một kết nối đang mở; thoát sẽ đóng nó.

# {n} connection is open; quitting closes it. | {n} connections are open; quitting closes them.
td41065cb = { $n } kết nối đang mở; thoát sẽ đóng các kết nối đó.

# Restart
t2f44ed8c = Khởi động lại

# Restart to install the update?
tdab4b0cf = Khởi động lại để cài bản cập nhật?

# Quit shellwing?
tfa31f588 = Thoát shellwing?

# Syncing the notes before quitting…
tb66945de = Đang đồng bộ ghi chú trước khi thoát…

# Choose a host on the left to connect.
tf7759ebb = Chọn một máy chủ bên trái để kết nối.

# Unlock the vault…
tdf659182 = Mở khoá kho…

# Snippets, environments and config files are in it.
t1646a763 = Đoạn lệnh, biến môi trường và tệp cấu hình nằm trong đó.

# Another tab to {title}
ta46c00f0 = Tab khác tới { $title }

# Split right, to {title}
tef0930dc = Chia sang phải, tới { $title }

# Split down, to {title}
tfe6ae2e4 = Chia xuống dưới, tới { $title }

# Close the tab
t1c6c1637 = Đóng tab

# Stop typing in every pane
tfa86f71a = Ngừng gõ vào mọi khung

# Type in every pane of this tab
t047bdf97 = Gõ vào mọi khung của tab này

# All {count} tabs, by host…
t4780291e = Cả { $count } tab, theo máy chủ…

# Find in {title}…
t9f86553f = Tìm trong { $title }…

# Save the output of {title} as text…
t8947128e = Lưu nội dung của { $title } thành văn bản…

# Save the output of {title} as HTML, with colors…
t1c2d8b8c = Lưu nội dung của { $title } thành HTML, có màu…

# Stop logging {title}
t87730020 = Ngừng ghi nhật ký { $title }

# Log {title} to a file
t2f1b2b25 = Ghi nhật ký { $title } vào tệp

# Hide the files
td567c539 = Ẩn các tệp

# Files on {title}
t13c5bc91 = Tệp trên { $title }

# Forward a port through {title}…
t9f033387 = Chuyển tiếp một cổng qua { $title }…

# Unload environment: {names}
tbe80f7b5 = Gỡ biến môi trường: { $names }

# Run on hosts…
t8ceaeff0 = Chạy trên các máy chủ…

# Change theme…
t85a401b4 = Đổi chủ đề…

# Hide the host list
td7560c88 = Ẩn danh sách máy chủ

# Show the host list
t4754a8f9 = Hiện danh sách máy chủ

# Saved passwords and passphrases…
tdfc17c92 = Mật khẩu và cụm mật khẩu đã lưu…

# Lock the vault
tc05449a1 = Khoá kho

# Lock shellwing
ta4580143 = Khoá shellwing

# Sync now with {place}
t8aad97ad = Đồng bộ ngay với { $place }

# Secrets to change in {name}…
t6dbdbc5f = Bí mật cần đổi trong { $name }…

# Somebody who lost access could read them
t19bcc0de = Người đã mất quyền truy cập có thể đọc được chúng

# Manage access to {name}…
t56bf0afe = Quản lý quyền truy cập { $name }…

# Who may connect, edit or manage it
t63fb49f5 = Ai được kết nối, sửa hoặc quản lý nó

# Give the key of {name}…
t57ffca8e = Trao khoá của { $name }…

# To the people granted it who wait for it
tee158d1d = Cho những người được cấp quyền đang chờ khoá

# Sync passwords with a folder…
t74de6b57 = Đồng bộ mật khẩu qua một thư mục…

# Sync passwords with a server…
tc73a9bf6 = Đồng bộ mật khẩu qua một máy chủ…

# Restart to install shellwing {version}
taadea299 = Khởi động lại để cài shellwing { $version }

# shellwing {version} is out…
tab699ac8 = Đã có shellwing { $version }…

# Check for updates
t70ad7706 = Kiểm tra cập nhật

# New group…
t2c0113fa = Nhóm mới…

# Undo import from {app}
t971f8deb = Hoàn tác lần nhập từ { $app }

# Edit host {name}…
te6b404e6 = Sửa máy chủ { $name }…

# Edit hosts.toml
tbfa1762c = Sửa hosts.toml

# Edit config.toml
tf108a14d = Sửa config.toml

# No snippet for this host: add one in Settings › Snippets.
tdd2847bb = Không có đoạn lệnh nào cho máy chủ này: thêm trong Cài đặt › Đoạn lệnh.

# No config file for this host: add one in Settings › Config files.
t4b38a37d = Không có tệp cấu hình nào cho máy chủ này: thêm trong Cài đặt › Tệp cấu hình.

# No environment for this host: add one in Settings › Environments.
t1b95315b = Không có bộ biến nào cho máy chủ này: thêm trong Cài đặt › Biến môi trường.

# This host uses the theme `{t}` from hosts.toml; change it there.
td55512c8 = Máy chủ này dùng chủ đề `{ $t }` từ hosts.toml; hãy đổi ở đó.

# Synced {n} change from other devices. | Synced {n} changes from other devices.
tffe9e6a0 = Đã đồng bộ { $n } thay đổi từ các thiết bị khác.

# A note was changed on two devices: the other version is kept as {title}.
t9024ea9c = Một ghi chú đã được sửa trên hai thiết bị: bản còn lại được giữ thành { $title }.

# {n} note was changed on two devices: the other version is kept beside it. | {n} notes were changed on two devices: the other versions are kept beside them.
tbe970732 = { $n } ghi chú đã được sửa trên hai thiết bị: các bản còn lại được giữ ngay bên cạnh.

# Somebody lost access to {name}: its key is replaced. Change what they could read: Secrets to change in {name}, in the palette.
t6b22b8e8 = Có người đã mất quyền truy cập { $name }: khoá của bộ sưu tập đã được thay. Hãy đổi những gì họ có thể đọc: Bí mật cần đổi trong { $name }, trong bảng lệnh.

# Somebody lost access to {name}: its key is replaced.
t189f91dc = Có người đã mất quyền truy cập { $name }: khoá của bộ sưu tập đã được thay.

# Another device started over at {place}: this device stopped syncing there. Connect again in Settings › Sync to join the vault there.
tc6181798 = Một thiết bị khác đã bắt đầu lại ở { $place }: thiết bị này đã dừng đồng bộ ở đó. Hãy kết nối lại trong Cài đặt › Đồng bộ để tham gia kho ở đó.

# Sync: {e}
t8cb8c8c3 = Đồng bộ: { $e }

# The other device refused to let this one in.
t1d4ed983 = Thiết bị kia đã từ chối cho thiết bị này vào.

# No device let this one in within 10 minutes. Ask again, or use the recovery key.
t410f845d = Không có thiết bị nào cho thiết bị này vào trong vòng 10 phút. Hãy hỏi lại, hoặc dùng khoá khôi phục.

# Pairing: {e}
te7df26f8 = Ghép thiết bị: { $e }

# Let {device} into this vault?
tfab743ab = Cho { $device } vào kho này?

# It gets everything the vault holds: passwords, keys, snippets and hosts. Approve only if {device} shows the code {code}.
tc6029096 = Thiết bị đó sẽ nhận mọi thứ trong kho: mật khẩu, khoá, đoạn lệnh và máy chủ. Chỉ đồng ý nếu { $device } hiện mã { $code }.

# Approve
te6edf55a = Đồng ý

# The vault is locked
t78b7a6ee = Kho đang khoá

# Its passphrase opens it, or its recovery key (13 groups of four). Esc leaves it locked: Unlock the vault, in the palette, asks again.
t5eb207c8 = Cụm mật khẩu sẽ mở được, hoặc khoá khôi phục (13 nhóm bốn ký tự). Esc để vẫn khoá: Mở khoá kho, trong bảng lệnh, sẽ hỏi lại.

# The system keychain lost the vault's key
t444b9525 = Kho khoá của hệ thống đã mất khoá của kho

# Its recovery key (13 groups of four) opens it, and puts the key back in the keychain.
ta628efeb = Khoá khôi phục (13 nhóm bốn ký tự) sẽ mở được, và đưa khoá về lại kho khoá.

# {name} is asking
ta753cd6b = { $name } đang hỏi

# Or type the passphrase here.
tb78be92d = Hoặc nhập cụm mật khẩu ở đây.

# The vault's passphrase, or its recovery key
t81044cdb = Cụm mật khẩu của kho, hoặc khoá khôi phục

# The recovery key
tbaa8dc18 = Khoá khôi phục

# The vault is open.
t3773d56a = Kho đã mở.

# Not opened that way: {e}
t7693053c = Không mở được bằng cách đó: { $e }

# Type it again
ta4c19926 = Nhập lại

# To be sure of it.
te7d01782 = Để chắc chắn.

# There is no system keychain to keep the vault's key
t04970b55 = Không có kho khoá của hệ thống để giữ khoá của kho

# A passphrase keeps it instead: you type it when shellwing starts. At least {min} characters. Esc: no saved passwords, keys or sync this time.
t2fd0f1b3 = Thay vào đó, một cụm mật khẩu sẽ giữ nó: bạn nhập khi shellwing khởi động. Ít nhất { $min } ký tự. Esc: lần này không có mật khẩu đã lưu, khoá hay đồng bộ.

# A passphrase for the vault
t25841dd8 = Cụm mật khẩu cho kho

# It opens the vault where the system keychain cannot. At least {min} characters.
tf7ebf632 = Nó mở được kho ở nơi kho khoá của hệ thống không mở được. Ít nhất { $min } ký tự.

# Easy to guess: strength {strength} of 4
tfef8d16e = Dễ đoán: độ mạnh { $strength } / 4

# Someone with this computer's files could find it and open the vault. Type it again to keep it, or type a stronger one instead: several unrelated words work well.
t1c53c624 = Ai có được các tệp của máy tính này có thể dò ra nó và mở kho. Gõ lại để giữ nó, hoặc gõ một cụm mạnh hơn thay vào: vài từ không liên quan nhau sẽ tốt.

# For this computer only
t74f54351 = Chỉ cho máy tính này

# It keeps the vault's key here, and never leaves it. What syncs is sealed with other keys: the recovery key, and the sync passphrase if one is set.
t2b0ec831 = Nó giữ khoá của kho ở đây và không bao giờ rời khỏi máy này. Những gì được đồng bộ được niêm phong bằng các khoá khác: khoá khôi phục, và cụm mật khẩu đồng bộ nếu đã đặt.

# A passphrase
tf2500b30 = Một cụm mật khẩu

# That does not open it: {e}.
tdcd34ef8 = Không mở được: { $e }.

# The vault stays locked: {e}
t05ea3b39 = Kho vẫn khoá: { $e }

# Too short: at least {min} characters.
tff7b3675 = Quá ngắn: ít nhất { $min } ký tự.

# The two were not the same.
t60aece29 = Hai lần nhập không giống nhau.

# Recovery key
t02904a59 = Khoá khôi phục

# Enter copies
t4cc7b1ae = Enter để sao chép

# Write this key down and keep it safe.
t86925e9b = Hãy ghi lại khoá này và cất giữ cẩn thận.

# It opens the vault if the passphrase is forgotten; Settings › Vault shows it again.
t1de04861 = Nó mở được kho nếu quên cụm mật khẩu; Cài đặt › Kho sẽ hiện lại nó.

# The vault is ready; its passphrase keeps it.
t41eb3235 = Kho đã sẵn sàng; cụm mật khẩu giữ nó.

# The passphrase opens the vault too now.
tb612b2c2 = Giờ cụm mật khẩu cũng mở được kho.

# No passphrase set: {e}
t41c038bf = Chưa đặt cụm mật khẩu: { $e }

# A passphrase that joins new devices
tde75a705 = Cụm mật khẩu để thiết bị mới tham gia

# Typed on a new device that syncs the same folder, instead of the recovery key. Anyone who can read the folder can try to guess it: four or more unrelated words, at least {min} characters.
t703339bb = Nhập trên thiết bị mới đồng bộ cùng thư mục, thay cho khoá khôi phục. Ai đọc được thư mục cũng có thể thử đoán: hãy dùng bốn từ trở lên không liên quan nhau, ít nhất { $min } ký tự.

# A sync passphrase
ta0a73805 = Một cụm mật khẩu đồng bộ

# {place} lets a passphrase join its vault
t2ac4c55f = { $place } cho phép tham gia kho bằng cụm mật khẩu

# The one set on a device that syncs (Settings › Sync). Secrets saved here are kept and merged.
t14a40721 = Cụm mật khẩu đã đặt trên một thiết bị đang đồng bộ (Cài đặt › Đồng bộ). Các bí mật đã lưu ở đây được giữ và gộp lại.

# The sync passphrase
t9fb2f5f5 = Cụm mật khẩu đồng bộ

# Too easy to guess (strength {strength} of 4; 3 is needed). Several unrelated words work well.
tb51562c6 = Quá dễ đoán (độ mạnh { $strength } / 4; cần 3). Vài từ không liên quan nhau sẽ tốt.

# Not set: this device does not sync.
t3aadb1e5 = Chưa đặt: thiết bị này không đồng bộ.

# Setting the sync passphrase…
tbf6d3ccf = Đang đặt cụm mật khẩu đồng bộ…

# New devices can join with the sync passphrase now.
t2bd178bc = Giờ thiết bị mới có thể tham gia bằng cụm mật khẩu đồng bộ.

# Not set: {e}
t8229a0e7 = Chưa đặt: { $e }

# Joining…
taa884c51 = Đang tham gia…

# Cannot join: {e}
t6d9d6813 = Không tham gia được: { $e }

# Approve it on a device that syncs
t70c052c8 = Duyệt trên một thiết bị đang đồng bộ

# That device asks whether to let this one in; you check both show the same code.
tb533a5e4 = Thiết bị đó hỏi có cho thiết bị này vào không; bạn kiểm tra cả hai hiện cùng một mã.

# Type the recovery key
te9ca27fa = Nhập khoá khôi phục

# The 13 groups of four from when syncing started.
t23f96b77 = 13 nhóm bốn ký tự từ lúc bắt đầu đồng bộ.

# Type the sync passphrase
t8cd53b17 = Nhập cụm mật khẩu đồng bộ

# The one a device that syncs set to let new devices join.
taf23bf2b = Cụm mật khẩu mà một thiết bị đang đồng bộ đã đặt để thiết bị mới tham gia.

# Start over here
taae11fcb = Bắt đầu lại ở đây

# Delete the vault there, for every device, and sync this one instead.
t2f052f15 = Xoá kho ở đó, cho mọi thiết bị, và đồng bộ kho này thay vào.

# {folder} holds a vault from another device: join it
t3ef84906 = { $folder } chứa kho của một thiết bị khác: hãy tham gia

# It is deleted for every device. The devices that sync there stop syncing, and join the vault from here again. What each device holds stays on it.
t4724ef65 = Kho sẽ bị xoá cho mọi thiết bị. Các thiết bị đang đồng bộ ở đó sẽ dừng đồng bộ và tham gia lại kho từ đây. Những gì mỗi thiết bị đang có vẫn được giữ trên thiết bị đó.

# Delete and start over
t09c44b27 = Xoá và bắt đầu lại

# Delete the vault at {place}?
tf1213c1e = Xoá kho ở { $place }?

# Starting over…
t977f653f = Đang bắt đầu lại…

# Cannot sync: {e}
td3aecb42 = Không đồng bộ được: { $e }

# Code {code}
t0e7c074b = Mã { $code }

# {device} asks whether to let this device in. Approve there if it shows this same code.
t24c15ff5 = { $device } hỏi có cho thiết bị này vào không. Hãy đồng ý ở đó nếu nó hiện đúng mã này.

# Waiting for a device that syncs
t6e41520f = Đang chờ một thiết bị đang đồng bộ

# Open shellwing on a device that syncs this folder: it asks whether to let this one in. Esc cancels.
ted2b04ee = Mở shellwing trên một thiết bị đồng bộ thư mục này: nó sẽ hỏi có cho thiết bị này vào không. Esc để huỷ.

# Sync with this folder
t8eb0599a = Đồng bộ với thư mục này

# Cannot keep the password: {e}
tcf7fa2ce = Không giữ được mật khẩu: { $e }

# it is still opening
tdc19bf2a = nó vẫn đang mở

# Cannot sync: the vault: {why}.
tad5847da = Không đồng bộ được: kho: { $why }.

# This vault synced with another Microsoft account here
t2a5f6a77 = Kho này từng đồng bộ ở đây với một tài khoản Microsoft khác

# Your devices sync through one Microsoft account's OneDrive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t09c91085 = Các thiết bị của bạn đồng bộ qua OneDrive của một tài khoản Microsoft. Nếu ý bạn là tài khoản đã dùng trước đó, hãy đăng nhập bằng tài khoản đó; { $account } là tài khoản khác, nơi không có các thiết bị khác của bạn.

# Not connected: another Microsoft account.
teaa1105d = Chưa kết nối: tài khoản Microsoft khác.

# This vault synced with another Dropbox account here
t6eac4fcd = Kho này từng đồng bộ ở đây với một tài khoản Dropbox khác

# Your devices sync through one Dropbox account. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t6eefe9fd = Các thiết bị của bạn đồng bộ qua một tài khoản Dropbox. Nếu ý bạn là tài khoản đã dùng trước đó, hãy đăng nhập bằng tài khoản đó; { $account } là tài khoản khác, nơi không có các thiết bị khác của bạn.

# Not connected: another Dropbox account.
t50118333 = Chưa kết nối: tài khoản Dropbox khác.

# This vault synced with another Google account here
t034ab2ca = Kho này từng đồng bộ ở đây với một tài khoản Google khác

# Your devices sync through one Google account's Drive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t081948c0 = Các thiết bị của bạn đồng bộ qua Drive của một tài khoản Google. Nếu ý bạn là tài khoản đã dùng trước đó, hãy đăng nhập bằng tài khoản đó; { $account } là tài khoản khác, nơi không có các thiết bị khác của bạn.

# Not connected: another Google account.
t49ca10e8 = Chưa kết nối: tài khoản Google khác.

# Use {account}
t6031bd93 = Dùng { $account }

# Connecting to {place}…
tea99befd = Đang kết nối tới { $place }…

# What the vault keeps there is encrypted, but anyone can see how many hosts it holds and when your devices sync. A private repository is safer.
t5376e59a = Những gì Kho lưu ở đó đều được mã hoá, nhưng ai cũng thấy được Kho có bao nhiêu máy chủ và các thiết bị của bạn đồng bộ lúc nào. Một repository riêng tư sẽ an toàn hơn.

# Use another repository
tbbd1ade5 = Dùng repository khác

# Anyone can read this repository
t8df04abb = Ai cũng đọc được repository này

# Not connected: anyone can read this repository.
t649a5b7d = Chưa kết nối: ai cũng đọc được repository này.

# Connecting…
t4d2cf951 = Đang kết nối…

# The vault: {why}.
t775cecf8 = Kho: { $why }.

# Joined: this device syncs with {place}.
t8992145b = Đã tham gia: thiết bị này đồng bộ với { $place }.

# Cannot save where the vault syncs: {e}
t7eec807c = Không lưu được nơi kho đồng bộ: { $e }

# {folder} holds a vault from another device.
tccddb8cb = { $folder } chứa kho của một thiết bị khác.

# Type its recovery key to share it. Secrets saved here are kept and merged.
t7915bff9 = Nhập khoá khôi phục của nó để dùng chung. Các bí mật đã lưu ở đây được giữ và gộp lại.

# That recovery key does not open it.
t2418fa69 = Khoá khôi phục đó không mở được.

# Check each group of four; letters and case do not need to be exact.
t6a984230 = Kiểm tra từng nhóm bốn ký tự; không cần đúng chữ hoa chữ thường.

# Recovery key: XXXX-XXXX-…
t931d6f73 = Khoá khôi phục: XXXX-XXXX-…

# Connected
t7bf69370 = Đã kết nối

# Other hosts · connected first
t63758b2c = Máy chủ khác · đã kết nối xếp trước

# Install {key} on…
t80b2a794 = Cài { $key } lên…

# {key} goes on here once connected.
t02f786c3 = { $key } sẽ được cài lên đây khi đã kết nối.

# no config directory
t33e2c7cb = không có thư mục cấu hình

# {host} signs in with {key} from now on.
t054dfae0 = Từ giờ { $host } đăng nhập bằng { $key }.

# Cannot edit hosts.toml: {e}
t917924da = Không sửa được hosts.toml: { $e }

# Saved {name}.
t966c9f6d = Đã lưu { $name }.

# Collections need syncing with a shellwing server.
t2c569ab8 = Bộ sưu tập cần được đồng bộ với máy chủ shellwing.

# Cannot list who waits: {e}
t27666c65 = Không liệt kê được ai đang chờ: { $e }

# Fingerprint {fingerprint}: compare it with the one on their Profile page, then give.
te5720513 = Dấu vân tay { $fingerprint }: so sánh với dấu vân tay trên trang Hồ sơ của họ, rồi mới trao.

# Suspended in the organization: they can have it once they are back.
t52d41370 = Bị tạm ngưng trong tổ chức: họ có thể nhận khoá khi quay lại.

# Has no encryption key yet: they sync the shellwing app with the server once.
t7c7319f3 = Chưa có khoá mã hoá: họ cần đồng bộ ứng dụng shellwing với máy chủ một lần.

# Everybody with access holds the key.
td9e661ee = Mọi người có quyền truy cập đều đã có khoá.

# Give the key of {name} to whom?
t2cdda213 = Trao khoá của { $name } cho ai?

# Cannot read who has access: {e}
t5566362d = Không đọc được ai có quyền truy cập: { $e }

# {permission}, a group
t7a59c6dc = { $permission }, một nhóm

# Grant somebody…
td007775d = Cấp quyền truy cập cho ai đó…

# A person or a group of the organization
tf1974207 = Một người hoặc một nhóm trong tổ chức

# Who has access to {name}
t7a73df49 = Những ai có quyền truy cập { $name }

# Owner: has Manage already
t430fba35 = Chủ sở hữu: đã có quyền Quản lý

# Suspended: has it once active again
td816223c = Bị tạm ngưng: có quyền khi hoạt động lại

# A group: everybody in it
t185fe798 = Một nhóm: mọi người trong nhóm

# Everybody of the organization has access already.
t65fbe8e5 = Mọi người trong tổ chức đều đã có quyền truy cập.

# Grant {name} to whom?
tc1a460bb = Cấp quyền truy cập { $name } cho ai?

# {detail} · now
t9ca9aebd = { $detail } · hiện tại

# Take access away
t095b309e = Thu hồi quyền truy cập

# The collection gets a new key, which they never have
tf16d52b6 = Bộ sưu tập nhận khoá mới mà họ không bao giờ có

# What may {who} do in {name}?
tcfce5912 = { $who } được làm gì trong { $name }?

# {who} no longer has access to {name}.
tc39eb663 = { $who } không còn quyền truy cập { $name }.

# {who} has {permission} on {name} now.
tf84e42da = { $who } giờ có quyền { $permission } trên { $name }.

# {who} has {permission} on {name}. Give them its key once they wait for it: Give the key of {name}, in the palette.
t73393a50 = { $who } có quyền { $permission } trên { $name }. Hãy trao khoá cho họ khi họ chờ khoá: Trao khoá của { $name }, trong bảng lệnh.

# Access was not changed: {e}
tdf3aeb2c = Chưa đổi được quyền truy cập: { $e }

# All changed: take this list away
tc0346301 = Đã đổi hết: bỏ danh sách này

# Change each where it is used, then here in the collection.
t4e94b74c = Đổi từng cái ở nơi dùng nó, rồi ở đây trong bộ sưu tập.

# Somebody who lost access to {name} could read these: change them
t4bd96d3f = Người đã mất quyền truy cập { $name } có thể đọc được những thứ này: hãy đổi chúng

# {name} has the key of {collection} now.
t4dd83f7b = { $name } giờ đã có khoá của { $collection }.

# The key was not given: {e}
t9260982f = Chưa trao được khoá: { $e }

# Saved the group {name}.
t58507cbd = Đã lưu nhóm { $name }.

# Deleted the group {name}.
t2dbe70db = Đã xoá nhóm { $name }.

# Imported {n} host from {app}. | Imported {n} hosts from {app}.
t57e0e370 = Đã nhập { $n } máy chủ từ { $app }.

# {n} left out. | {n} left out.
t96ae7881 = { $n } mục bị bỏ qua.

# The palette can undo it.
t21bfdf84 = Có thể hoàn tác trong bảng lệnh.

# The import from {app} is undone.
t5f37b9b7 = Đã hoàn tác lần nhập từ { $app }.

# Session logs need Plus.
t02e04eec = Nhật ký phiên cần gói Plus.

# Port 8080 here reaches localhost:80 as the server sees it.
t51796bc3 = Cổng 8080 ở đây tới localhost:80 theo cách máy chủ nhìn thấy.

# Port 9000 on the server reaches localhost:3000 here.
t79226dc9 = Cổng 9000 trên máy chủ tới localhost:3000 ở đây.

# A SOCKS proxy on port 1080 here; connections go out from the server.
t8be5905e = Một proxy SOCKS ở cổng 1080 ở đây; các kết nối đi ra từ máy chủ.

# For this tab, until it is closed
tfe049b9e = Cho tab này, đến khi nó đóng

# To forward on every connection, add it to the host's forward list in hosts.toml.
te97c1f00 = Để chuyển tiếp ở mọi lần kết nối, hãy thêm vào danh sách forward của máy chủ trong hosts.toml.

# Syncing. Write this key down and keep it safe.
t967ce868 = Đang đồng bộ. Hãy ghi lại khoá này và cất giữ cẩn thận.

# The key of the synced vault.
te0a56fe7 = Khoá của kho được đồng bộ.

# Another device needs it to join; it also opens the vault if this device is lost.
ta32e11fd = Thiết bị khác cần nó để tham gia; nó cũng mở được kho nếu mất thiết bị này.

# the vault is still opening
t0cf7277a = kho vẫn đang mở

# No saved passwords: {why}.
tf97d3647 = Không có mật khẩu đã lưu: { $why }.

# Password for {target}
t2cd4c302 = Mật khẩu cho { $target }

# Enter to forget
t7512451f = Enter để quên

# Passphrase of {key_path}
t328fcceb = Cụm mật khẩu của { $key_path }

# Cannot read the vault: {e}
taee646ba = Không đọc được kho: { $e }

# Nothing saved yet: after a password works, the pane offers to save it.
t586cd916 = Chưa lưu gì: sau khi một mật khẩu dùng được, khung sẽ đề nghị lưu.

# Pairing cancelled.
t9bf01ace = Đã huỷ ghép thiết bị.

# Cannot take the list away: {e}
t65900621 = Không bỏ được danh sách: { $e }

# Forgotten.
te8ff7bb9 = Đã quên.

# Theme: {name}
ted8446cd = Chủ đề: { $name }

# Cannot read the key: {e}
t744465b3 = Không đọc được khoá: { $e }

# the system keychain does not hold the vault's key: without a passphrase, only the recovery key would open it
td554dbfe = kho khoá của hệ thống không giữ khoá của kho: không có cụm mật khẩu thì chỉ khoá khôi phục mở được kho

# The vault opens with the system keychain alone now.
t5426fdee = Giờ kho mở chỉ bằng kho khoá của hệ thống.

# Passphrase kept: {e}.
tcc4fe4d2 = Vẫn giữ cụm mật khẩu: { $e }.

# Presence
t834965a4 = Xác thực

# {name} opens the vault now, as its passphrase does.
t30f109d1 = Giờ { $name } mở được kho, như cụm mật khẩu.

# {name} no longer opens the vault.
t92f8fdac = { $name } không còn mở được kho.

# The vault is locked.
tc91b8040 = Kho đã khoá.

# The vault cannot lock: the system keychain opens it, or it has no passphrase.
t2e6801fd = Kho không khoá được: kho khoá của hệ thống mở được nó, hoặc nó chưa có cụm mật khẩu.

# The vault's key is out of the system keychain: each start asks for the passphrase.
tc8dd0fb9 = Khoá của kho đã ra khỏi kho khoá của hệ thống: mỗi lần khởi động sẽ hỏi cụm mật khẩu.

# The key stays in the keychain: {e}.
tdbb24cfc = Khoá vẫn ở trong kho khoá: { $e }.

# New devices join with the recovery key, or by approving them.
t4b5eba19 = Thiết bị mới tham gia bằng khoá khôi phục, hoặc bằng cách duyệt.

# Not stopped: {e}
t3ea0b584 = Chưa dừng: { $e }

# The system keychain keeps the vault's key now.
tbdfd4327 = Giờ kho khoá của hệ thống giữ khoá của kho.

# Stopped syncing. What is there and the secrets here are kept.
t4ba0ed42 = Đã ngừng đồng bộ. Những gì ở đó và các bí mật ở đây vẫn được giữ.

# Cannot create the file: {e}
te92446ce = Không tạo được tệp: { $e }

# No config directory.
t16df9b1f = Không có thư mục cấu hình.

# The vault locked: {n} minute without use. | The vault locked: {n} minutes without use.
t9abc648a = Kho đã khoá: { $n } phút không dùng.

# Passwords cannot be saved: {p}
t1ce3459e = Không lưu được mật khẩu: { $p }

# this computer
t7d16e2ca = máy tính này

# Local terminal
t50537e20 = Terminal cục bộ

# Typing goes to {listening} of {n} pane. Click a pane's badge to leave it out or bring it back. | Typing goes to {listening} of {n} panes. Click a pane's badge to leave it out or bring it back.
t3023d2ae = Đang gõ vào { $listening } / { $n } khung. Nhấp vào huy hiệu của một khung để bỏ nó ra hoặc đưa lại vào.

# Stop ({keys})
t6ae11828 = Dừng ({ $keys })

# This computer
tfa0d176a = Máy tính này

# Favorites
t7c2c53ba = Yêu thích

# read only
t0d7ec241 = chỉ đọc

# waiting for its key
tb827ed42 = đang chờ khoá

# Shared · {org}
t280d0e57 = Dùng chung · { $org }

# Shared
teb0bbef4 = Dùng chung

# find a host, connect, run an action
t4b795631 = tìm máy chủ, kết nối, chạy thao tác

# a new tab
t8ed35e75 = tab mới

# close the tab
teb891a97 = đóng tab

# next tab
ta7702de7 = tab tiếp theo

# go to a tab
tf70ede40 = tới một tab

# show or hide the host list
t9489dcc2 = hiện hoặc ẩn danh sách máy chủ

# Choose a host on the left to connect
t8354c717 = Chọn một máy chủ bên trái để kết nối

# or press {keys} to find one, or to connect to user@host
t4f67c373 = hoặc nhấn { $keys } để tìm, hoặc để kết nối tới user@host

# Added by {client}, {date}
t54bde893 = { $client } đã thêm, { $date }

# Connects to its hosts; cannot change them
t316bd4ec = Kết nối tới các máy chủ của nó; không sửa được chúng

# Changes its hosts
t8d9014d3 = Sửa các máy chủ của nó

# Manage
td7aff116 = Quản lý

# Edits, grants access and gives the key
t7c52884e = Sửa, cấp quyền truy cập và trao khoá

# Shared in {org}: everybody granted it sees its hosts, end-to-end encrypted.
t2b0a441e = Dùng chung trong { $org }: mọi người có quyền truy cập đều thấy các máy chủ của nó, được mã hoá đầu-cuối.

# Shared in an organization: everybody granted it sees its hosts, end-to-end encrypted.
tb7742f20 = Dùng chung trong một tổ chức: mọi người có quyền truy cập đều thấy các máy chủ của nó, được mã hoá đầu-cuối.

# Runs a command on this computer to connect: {command}
tb315c6bd = Chạy một lệnh trên máy tính này để kết nối: { $command }

# Goes through {hosts} first, as this computer knows them
t819b0018 = Đi qua { $hosts } trước, theo cách máy tính này biết chúng

# Forwards ports: {forward}
tde2adb5a = Chuyển tiếp cổng: { $forward }

# Lets the host use your ssh-agent while connected
t848bef88 = Cho máy chủ dùng ssh-agent của bạn trong lúc kết nối

# Lets its programs open windows here and read your keyboard (trusted X11)
ted3d4c0e = Cho các chương trình của nó mở cửa sổ ở đây và đọc bàn phím của bạn (X11 tin cậy)

# Lets its programs open windows here (X11)
t7d003faa = Cho các chương trình của nó mở cửa sổ ở đây (X11)

# Takes the host's key the first time without asking you
tbda4f1d9 = Nhận khoá của máy chủ ở lần đầu mà không hỏi bạn

# Types a command into its shell once connected: {command}
t0a40f947 = Gõ một lệnh vào shell của nó sau khi kết nối: { $command }

# Name: another host has this name.
tcf956656 = Tên: đã có máy chủ khác tên này.

# Alias: another host uses this.
t6d4194b8 = Tên gọi: máy chủ khác đã dùng.

# The command is {size} KB; {max} KB at most.
ta78b9fbd = Lệnh dài { $size } KB; tối đa { $max } KB.

# {name}: a name takes {max} characters at most.
t190cce46 = { $name }: tên biến tối đa { $max } ký tự.

# {name} is {size} KB; a value takes {max} KB at most.
t8a0064ca = { $name } dài { $size } KB; mỗi giá trị tối đa { $max } KB.

# {count} variables; {max} at most.
t1c9f770c = { $count } biến; tối đa { $max }.

# The variables come to {size} KB; {max} KB at most.
tdbf76954 = Tổng các biến là { $size } KB; tối đa { $max } KB.

# The file is {size} KB; {max} KB at most.
tf2bc7ef2 = Tệp dài { $size } KB; tối đa { $max } KB.

# The note is {size} KB; {max} KB at most.
td5e1ea7c = Ghi chú dài { $size } KB; tối đa { $max } KB.

# The image is {size} KB; {max} KB at most.
t7bb41ed9 = Ảnh dài { $size } KB; tối đa { $max } KB.

# The note's images come to {size} MB; {max} MB at most.
t085c57f3 = Ảnh của ghi chú tổng cộng { $size } MB; tối đa { $max } MB.

# Not an image that can be kept: a PNG or a JPEG.
tccae79a4 = Không phải ảnh có thể lưu: chỉ PNG hoặc JPEG.

# The shell did not take the variables: it is not at its prompt, or not a POSIX shell (sh, bash, zsh).
ta1a9b215 = Shell không nhận các biến: nó không ở dấu nhắc lệnh, hoặc không phải shell POSIX (sh, bash, zsh).

# It has no variables.
t0993a534 = Nó không có biến nào.

# With the ones loaded, that comes to {size} KB; a shell takes {max} KB at most: unload one first.
t3883bd87 = Cộng với các bộ đang nạp là { $size } KB; một shell nhận tối đa { $max } KB: hãy gỡ bớt một bộ trước.

# Server
t6d7302f2 = Máy chủ

# Database
tf09430d8 = Cơ sở dữ liệu

# Web
t72645431 = Web

# Container
tb23d4718 = Container

# Firewall
tce907b11 = Tường lửa

# Router
t922ed124 = Router

# Storage
t34eddf06 = Lưu trữ

# Home network
t674f73a8 = Mạng gia đình

# Compute
t5bc0161a = Tính toán

# Mail
t53707c4e = Thư

# Desktop
t64215c53 = Máy bàn

# Bastion
tad4e4b8f = Bastion

# Test
t2ffcbe05 = Thử nghiệm

# Sync through a folder, WebDAV, S3, Git or a shellwing server; up to {count} hosts given to AI.
tdb330614 = Đồng bộ qua thư mục, WebDAV, S3, Git hoặc máy chủ shellwing; tối đa { $count } máy chủ được cấp cho AI.

# Sync through Google Drive, OneDrive, iCloud and Dropbox too, and AI and session logs without limits.
t6ac3c7f4 = Đồng bộ cả qua Google Drive, OneDrive, iCloud và Dropbox, cùng AI và nhật ký phiên không giới hạn.

# Plus, with shellwing cloud.
tec960429 = Mọi thứ của Plus, thêm shellwing cloud.

# Pro for an organization, by the person.
td589724e = Pro cho tổ chức, tính theo người.

# Trial, until {day}
te47bf0ad = Dùng thử, đến { $day }

# Until {day}
t78539927 = Đến { $day }

# Ended {day}: it keeps working until {until}.
taa03ef53 = Đã hết hạn { $day }: vẫn dùng được đến { $until }.

# Ended {day}: Free since {since}.
t2339fb55 = Đã hết hạn { $day }: về gói Free từ { $since }.

# This is not a valid shellwing license key.
tb120175c = Đây không phải là khoá giấy phép shellwing hợp lệ.

# this device syncs with no shellwing server: connect one in Settings › Sync
t10561845 = thiết bị này không đồng bộ với máy chủ shellwing nào: hãy kết nối một máy chủ trong Cài đặt › Đồng bộ

# this device is not signed in to the server: connect again in Settings › Sync
t0ce953a7 = thiết bị này chưa đăng nhập vào máy chủ: hãy kết nối lại trong Cài đặt › Đồng bộ

# every host
t444612de = mọi máy chủ

# changes arrive at once
tef9f1437 = thay đổi đến ngay

# connecting; checked every minute meanwhile
t58ac831c = đang kết nối; trong lúc đó kiểm tra mỗi phút

# checked every 30 seconds while open
t2933ae50 = kiểm tra mỗi 30 giây khi đang mở

# busy; checked again in {n} minute | busy; checked again in {n} minutes
tb198727a =
    { $n ->
       *[other] đang bận; kiểm tra lại sau { $n } phút
    }

# checked every minute
tb90fdfdb = kiểm tra mỗi phút

# its password is not saved on this device: connect again in Settings › Sync
td2fdfc60 = mật khẩu của nó chưa được lưu trên thiết bị này: hãy kết nối lại trong Cài đặt › Đồng bộ

# {title} (from {device})
t63a0d436 = { $title } (từ { $device })

# {title} (from another device)
t0e55da75 = { $title } (từ thiết bị khác)

# hosts not synced: {e}
te7d5212e = chưa đồng bộ được máy chủ: { $e }

# settings not synced: {e}
tf8592ea2 = chưa đồng bộ được cài đặt: { $e }

# settings not written: {e}
t60f438b7 = chưa ghi được cài đặt: { $e }

# hosts not written: {e}
t00f3a4eb = chưa ghi được máy chủ: { $e }

# Where it goes: a file's path from / or from ~/, such as ~/.kube/config.
t37ca034c = Vị trí đặt: đường dẫn tệp bắt đầu bằng / hoặc ~/, ví dụ ~/.kube/config.

# Nothing is at {path}.
ta5cf42ea = Không có gì ở { $path }.

# This host is not one of yours to change.
t0f1f752a = Máy chủ này không thuộc về bạn nên bạn không thể thay đổi.

# This host runs a command after connecting: add tmux to it in the host's settings.
t0885207b = Máy chủ này chạy một lệnh sau khi kết nối: hãy thêm tmux vào lệnh đó trong cài đặt của máy chủ.

# They do not wait for its key any more.
tf982de37 = Họ không còn chờ khoá nữa.

# Address: an address is needed.
t3f9c8dd7 = Địa chỉ: cần có địa chỉ.

# Address: no spaces.
t1a9d2c69 = Địa chỉ: không có khoảng trắng.

# Alias: no spaces.
t240468fd = Tên gọi: không có khoảng trắng.

# Port: 1 to 65535.
t48e7bff2 = Cổng: từ 1 đến 65535.

# User: no spaces.
t7b146164 = Người dùng: không có khoảng trắng.

# Key: choose a key.
t96503d0f = Khoá: hãy chọn một khoá.

# Keepalive: seconds, 0 to 3600 (0: none).
t868fa0cd = Giữ kết nối: số giây, từ 0 đến 3600 (0: không dùng).

# Jump: a host cannot jump through itself.
tf5b576a7 = Máy nhảy: máy chủ không thể nhảy qua chính nó.

# Forward {forward}: {e}
t575e8c34 = Chuyển tiếp { $forward }: { $e }

# the password for {target}
t33a923dd = mật khẩu cho { $target }

# the passphrase of {path}
t847f4536 = cụm mật khẩu của { $path }

# A full-screen program is running: leave it, then try again.
t1dca493f = Một chương trình toàn màn hình đang chạy: thoát nó rồi thử lại.

# iCloud did not send a sign-in back: sign in again.
t74f14cc8 = iCloud không gửi lại phiên đăng nhập: hãy đăng nhập lại.

# Another device started over at {place}: this phone stopped syncing there. Connect again to join the vault there.
tcf615a6b = Một thiết bị khác đã bắt đầu lại ở { $place }: điện thoại này đã dừng đồng bộ ở đó. Hãy kết nối lại để tham gia kho ở đó.

# iCloud is not available here.
t7f6937e9 = iCloud không dùng được ở đây.

# The vault is locked: open it in Settings, under Vault.
t7c6654d9 = Kho đang khoá: hãy mở ở Cài đặt, mục Kho.

# A native SSH client for iPhone, iPad, Android, Linux, macOS and Windows.
tbe5acf9e = Ứng dụng SSH gốc cho iPhone, iPad, Android, Linux, macOS và Windows.

# Copied
t8dc21305 = Đã sao chép

# Unlock shellwing
t25d6e4bc = Mở khoá shellwing

# {biometry} or your passcode unlocks it.
t22b7de26 = { $biometry } hoặc mật mã của bạn sẽ mở khoá.

# Your passcode unlocks it.
t22c93782 = Mật mã của bạn sẽ mở khoá.

# {n} session stays connected underneath. | {n} sessions stay connected underneath.
t8f2f0709 =
    { $n ->
       *[other] { $n } phiên vẫn kết nối bên dưới.
    }

# iCloud is restricted on this device.
tbb1215bb = iCloud bị giới hạn trên thiết bị này.

# iCloud is not available right now: check that you are signed in, in the Settings app.
t5bc6f50e = Hiện không dùng được iCloud: hãy kiểm tra xem bạn đã đăng nhập chưa, trong app Cài đặt.

# This device is not signed in to iCloud: sign in in the Settings app, then try again.
t5e3a886e = Thiết bị này chưa đăng nhập iCloud: hãy đăng nhập trong app Cài đặt rồi thử lại.

# No config files yet: files kept in the vault (a kubeconfig, an .npmrc), placed on a host from a session.
t773e80be = Chưa có tệp cấu hình nào: các tệp giữ trong kho (một kubeconfig, một .npmrc), đặt lên máy chủ từ một phiên.

# stays
t6210bca9 = giữ lại

# Placed to stay
t326d488a = Đặt và giữ lại luôn

# Placed, it stays when the session ends.
t596dc3ba = Khi đặt, tệp vẫn ở đó khi phiên kết thúc.

# Placed, it is taken away when the session ends.
tcb169849 = Khi đặt, tệp được gỡ đi khi phiên kết thúc.

# Binary, {size}: kept as it is.
td3506722 = Nhị phân, { $size }: giữ nguyên.

# Replace from Files…
t910b03ca = Thay bằng tệp từ Tệp…

# Only a text file can be imported here.
t94955dee = Chỉ nhập được tệp văn bản ở đây.

# Permissions: three digits from 0 to 7, such as 600.
tad710134 = Quyền: ba chữ số từ 0 đến 7, ví dụ 600.

# No config files for this host. Keep them in Library › Files.
t31aa06de = Không có tệp cấu hình nào cho máy chủ này. Hãy lưu chúng trong Thư viện › Tệp.

# Place a config file
t2bd139bb = Đặt một tệp cấu hình

# Replace the one placed until the session ends
t72427900 = Thay tệp đã đặt, tới khi phiên kết thúc

# Place it until the session ends
tf442be28 = Đặt tới khi phiên kết thúc

# Replace it until the session ends
t96406163 = Thay tới khi phiên kết thúc

# Cannot place {name}: {error}
t816e11b0 = Không đặt được { $name }: { $error }

# {name} is at {path} until the session ends.
t10182ed5 = { $name } nằm ở { $path } tới khi phiên kết thúc.

# {name} is at {path}.
t3b2e2230 = { $name } nằm ở { $path }.

# If the vault syncs, it goes from your other devices too.
t3c800198 = Nếu kho đang đồng bộ, nó cũng bị xoá khỏi các thiết bị khác của bạn.

# The folder and everything in it are deleted on {host}.
t200fdede = Thư mục và mọi thứ bên trong sẽ bị xoá trên { $host }.

# It is deleted on {host}.
td57ed776 = Nó sẽ bị xoá trên { $host }.

# Upload from Files…
t3efaa7bd = Tải lên từ Tệp…

# Hidden files
t3f0de492 = Tệp ẩn

# Add
t9dc3aa14 = Thêm

# Make
t486bedcf = Tạo

# Download the folder
t1c6b8ca2 = Tải xuống thư mục

# Keep in the vault
t08dcb490 = Lưu vào kho

# Copy the path
t095d064e = Sao chép đường dẫn

# A name without /, please.
t7055c52a = Hãy đặt tên không có dấu /.

# Making {name}…
t431597d3 = Đang tạo { $name }…

# Renaming…
t87125000 = Đang đổi tên…

# Deleting {name}…
ta17d02e6 = Đang xoá { $name }…

# {name} deleted.
tf36570a5 = Đã xoá { $name }.

# Downloading {name}…
t49917320 = Đang tải xuống { $name }…

# Opening {name}…
t24b03450 = Đang mở { $name }…

# Uploading {name}…
t763593ef = Đang tải lên { $name }…

# Uploading {n} item… | Uploading {n} items…
t4d21b20c =
    { $n ->
       *[other] Đang tải lên { $n } mục…
    }

# {name} uploaded.
t0b81da1e = Đã tải lên { $name }.

# {n} item uploaded. | {n} items uploaded.
tbf7cc840 =
    { $n ->
       *[other] Đã tải lên { $n } mục.
    }

# Keeping {name}…
tbb0f5ffb = Đang lưu { $name } vào kho…

# {name} is in the vault: Library › Files.
t71be4d4c = { $name } đã ở trong kho: Thư viện › Tệp.

# {path} changed on {host} since it was opened.
ta4924204 = { $path } đã thay đổi trên { $host } từ lúc được mở.

# Replace it with this
tf329d9b0 = Thay bằng bản này

# Not saved: {error}
t2fe29775 = Chưa lưu: { $error }

# A host's own theme wins over its group's. Choose the group in a host's editor to put the host in it.
t3ff468c2 = Chủ đề riêng của máy chủ được ưu tiên hơn của nhóm. Chọn nhóm trong trình sửa của máy chủ để đưa máy chủ vào nhóm.

# Delete {group}?
t6801beba = Xoá { $group }?

# Delete {group}? Its {n} host stays, in no group. | Delete {group}? Its {n} hosts stay, in no group.
t8d5eff39 =
    { $n ->
       *[other] Xoá { $group }? { $n } máy chủ của nhóm vẫn được giữ, không thuộc nhóm nào.
    }

# No color
te96206b1 = Không màu

# as the server says
ta204abe7 = theo máy chủ

# Alias
t22e1f2f7 = Tên gọi

# Make a key for this host
tfc47113a = Tạo khoá cho máy chủ này

# Make a key for {host}
tc4091336 = Tạo khoá cho { $host }

# {name} is new: the host does not have it yet. Connect once another way (a password), then install it from the session's menu.
t14c6a565 = { $name } là khoá mới: máy chủ chưa có nó. Hãy kết nối một lần bằng cách khác (mật khẩu), rồi cài nó từ menu của phiên.

# Tries the keys in the vault, then asks for a password, like ssh.
t4c5dd8b2 = Thử các khoá trong kho, rồi hỏi mật khẩu, như ssh.

# A key file of another device: this phone signs in with the vault's keys.
t85abc601 = Tệp khoá của thiết bị khác: điện thoại này đăng nhập bằng các khoá trong kho.

# Uses the keys in an ssh-agent: a desktop's; a phone has none.
t4b96b415 = Dùng các khoá trong ssh-agent: của máy tính; điện thoại không có agent.

# Add a jump
t16c79e2d = Thêm máy nhảy

# Straight to the host. A jump goes through another host first (a bastion).
t31e98c98 = Kết nối thẳng tới máy chủ. Với máy nhảy, kết nối đi qua một máy chủ khác trước (bastion).

# Favorite: listed first
t7bd2a9c8 = Yêu thích: xếp đầu danh sách

# Keep the shell on the host (tmux)
ta3e2fb16 = Giữ shell trên máy chủ (tmux)

# In tmux, a connection made again finds the same shell, its programs still running: the phone may lose it in the background. tmux has to be on the host; without it, the shell is as usual.
t6b4d9cba = Với tmux, kết nối lại sẽ gặp đúng shell cũ, các chương trình trong đó vẫn đang chạy: khi ứng dụng chạy nền, điện thoại có thể làm mất kết nối. Máy chủ cần có tmux; nếu không có, shell vẫn như thường.

# Host keys
t2f5a3205 = Khoá máy chủ

# As in Settings
t46210079 = Như trong Cài đặt

# Accept new ones
tc99d0b88 = Chấp nhận khoá mới

# Known ones only
t2234971d = Chỉ khoá đã biết

# Keepalive (s)
t13e524f5 = Giữ kết nối (giây)

# as in Settings
tf8e77e19 = như trong Cài đặt

# Another session
t4d6f66b8 = Phiên khác

# Edit {name}
t4688b082 = Sửa { $name }

# Waiting for somebody who manages it to give you its key.
t42b71640 = Đang chờ người quản lý bộ sưu tập trao khoá cho bạn.

# Add a host
t38d39c8f = Thêm máy chủ

# A collection has a new key
t0dc9c1a6 = Một bộ sưu tập có khoá mới

# Somebody lost access to {name}: its key is replaced. Change what they could read: they are listed above your hosts.
t4672bd05 = Có người đã mất quyền truy cập { $name }: khoá của bộ sưu tập đã được thay. Hãy đổi những gì họ có thể đọc: chúng được liệt kê phía trên các máy chủ của bạn.

# Add one with +, or sync the hosts of your other devices.
tceb03600 = Thêm bằng +, hoặc đồng bộ máy chủ từ các thiết bị khác của bạn.

# Give
t1978793c = Trao

# Give the key to {name}?
t51bb693b = Trao khoá cho { $name }?

# Permission
t9bc44a22 = Quyền

# Access saved. Anybody newly granted waits for the key: give it from the key button.
tffdfd275 = Đã lưu quyền truy cập. Người mới được cấp quyền sẽ chờ khoá: hãy trao khoá từ nút khoá.

# Access saved.
t59c55f0a = Đã lưu quyền truy cập.

# The connection was lost: the shell it opened again is a new one, and what ran in the old one has stopped.
tdd6ae665 = Mất kết nối: shell được mở lại là shell mới, và những gì đang chạy trong shell cũ đã dừng.

# Turn it on for this host
tc65b7761 = Bật cho máy chủ này

# On {host}, with its package manager:
t835c083f = Trên { $host }, bằng trình quản lý gói của nó:

# On the host, as its system installs it:
t8201e0c7 = Trên máy chủ, theo cách hệ thống của nó cài đặt:

# Type it into the shell
t6e43a7cd = Gõ vào shell

# Type the first one into the shell
ta492c163 = Gõ lệnh đầu tiên vào shell

# Typed into the shell: press Enter to run it.
td263f566 = Đã gõ vào shell: nhấn Enter để chạy.

# Install tmux
tb7e0554e = Cài tmux

# Or another program
tffd505cb = Hoặc một chương trình khác

# Put its command in the host's Run after connecting.
t90547ea2 = Đặt lệnh của nó vào "Chạy sau khi kết nối" của máy chủ.

# Don't suggest it for this host
t7fbbe969 = Không gợi ý cho máy chủ này

# From the next connection, {host} opens in tmux.
t79539125 = Từ lần kết nối tiếp theo, { $host } sẽ mở trong tmux.

# the Keychain said {status}
tc1738579 = Keychain báo { $status }

# Envs
tf645a165 = Biến

# Part
te3596034 = Mục

# Library
ta8532270 = Thư viện

# No snippets yet. Make one with +, or sync those of your other devices.
tf81b77f9 = Chưa có đoạn lệnh nào. Tạo bằng +, hoặc đồng bộ đoạn lệnh từ các thiết bị khác của bạn.

# No snippets for this host.
tbf3767c5 = Không có đoạn lệnh nào cho máy chủ này.

# Browse the snippet library
t63787b2e = Xem thư viện đoạn lệnh

# Filter snippets
tbb9b10c7 = Lọc đoạn lệnh

# Offered
t2bd643c4 = Dành cho

# Everywhere
t327a596f = Mọi nơi

# Group: {group}
t0d904ce9 = Nhóm: { $group }

# Host: {host}
t3fb3f6b3 = Máy chủ: { $host }

# Press Enter after it
te4ce8331 = Nhấn Enter sau khi gõ

# Command
tc67c8f52 = Lệnh

# {{name}} asks for a value when it runs; {{host}}, {{user}} and {{address}} come from the session.
td02256f4 = {"{{"}name{"}}"} sẽ hỏi giá trị khi chạy; {"{{"}host{"}}"}, {"{{"}user{"}}"} và {"{{"}address{"}}"} lấy từ phiên.

# Runs with
te90c2175 = Chạy kèm

# Their variables are given to it alone, in a subshell, without showing their values.
t4ef64333 = Các biến của chúng chỉ được cấp riêng cho nó, trong một subshell, không hiện giá trị.

# No environments yet: variables kept in the vault, loaded into a session's shell without showing their values.
tbcdba796 = Chưa có bộ biến nào: các biến giữ trong kho, được nạp vào shell của một phiên mà không hiện giá trị.

# Hide values
tab6d76ed = Ẩn giá trị

# Show values
t68f568ba = Hiện giá trị

# NAME=value, a line. A name with nothing after = keeps the value it has.
tae47acf2 = NAME=value, mỗi dòng một biến. Tên không có gì sau dấu = sẽ giữ giá trị hiện có.

# Values shown hide again after a minute, or when you leave the app.
t9608e14a = Giá trị đang hiện sẽ tự ẩn sau một phút, hoặc khi bạn rời ứng dụng.

# Not shown, of several lines: {names}. The desktop shows them.
tf0ef55de = Không hiện, vì có nhiều dòng: { $names }. Ứng dụng máy tính hiện được các giá trị này.

# Show the values of {name}
t02678451 = Hiện giá trị của { $name }

# No notes yet.
t4be168d5 = Chưa có ghi chú nào.

# Untitled
t2e35a678 = Chưa đặt tên

# this host
t4b4cbe3d = máy chủ này

# Delete this note?
t9d3e3253 = Xoá ghi chú này?

# Filter notes
tde67183a = Lọc ghi chú

# Markdown
tf651116c = Markdown

# Show a sensitive note
t905684dd = Hiện ghi chú nhạy cảm

# For hosts…
t4d6ecc3d = Cho máy chủ…

# Insert an image…
t2d3653b2 = Chèn ảnh…

# Note
t1440c15d = Ghi chú

# That image cannot be read.
tc5fceb9b = Không đọc được ảnh đó.

# For hosts
t350fa483 = Cho máy chủ

# Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your Mac counts here too.
t19519013 = Thanh toán qua Tài khoản Apple của bạn, và tự gia hạn cho đến khi bạn huỷ trong App Store. Plus mua trên Mac cũng dùng được ở đây.

# Bold
t45768d96 = Đậm

# Italic
t8db0c08d = Nghiêng

# Strikethrough
t2504f1e4 = Gạch ngang

# Code
t795db914 = Mã

# Link
t8e08e589 = Liên kết

# Heading
tfc3003b5 = Tiêu đề

# Table
td70ceb7f = Bảng

# Outdent
ta6a77b16 = Giảm thụt lề

# Indent
t5f8d60db = Tăng thụt lề

# Undo
t71fd4acf = Hoàn tác

# Redo
t7412e5e9 = Làm lại

# Hide the keyboard
t5cadc433 = Ẩn bàn phím

# Not done
t0f88a146 = Chưa xong

# Image
t590ca79a = Ảnh

# Tip
t1d97162a = Mẹo

# Important
tc93c9dc5 = Quan trọng

# Warning
t37c4fc8f = Cảnh báo

# Caution
tec06ed06 = Thận trọng

# No sessions open
t483ac645 = Chưa có phiên nào đang mở

# Open one from Hosts.
t7a72807e = Mở một phiên từ Máy chủ.

# Sessions
tb69a8aec = Phiên

# Connect again
t05dc6981 = Kết nối lại

# {n} minute | {n} minutes
tf77c9aaa =
    { $n ->
       *[other] { $n } phút
    }

# Lock
t71b42d62 = Khoá

# When shellwing starts, and after this long in the background, it hides until {biometry} or your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
taaa2c58c = Khi shellwing khởi động, và sau khoảng thời gian này ở chế độ nền, nó sẽ ẩn đi cho tới khi { $biometry } hoặc mật mã xác nhận đó là bạn. Một lớp bảo vệ nhẹ khi quên khoá điện thoại: các phiên vẫn tiếp tục chạy bên dưới.

# When shellwing starts, and after this long in the background, it hides until your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
t5b7bea20 = Khi shellwing khởi động, và sau khoảng thời gian này ở chế độ nền, nó sẽ ẩn đi cho tới khi mật mã xác nhận đó là bạn. Một lớp bảo vệ nhẹ khi quên khoá điện thoại: các phiên vẫn tiếp tục chạy bên dưới.

# This phone has no passcode, so nothing could ask that it is you.
td366e372 = Điện thoại này không có mật mã, nên không có cách nào để xác nhận đó là bạn.

# As the phone
t8ad2f046 = Theo điện thoại

# Text size
t2c041143 = Cỡ chữ

# History
t7d96597f = Lịch sử cuộn

# Sessions opened after a change take it. A pinch on the terminal sizes its text too; the size is this phone's own.
tde3581cd = Các phiên mở sau khi thay đổi sẽ dùng giá trị mới. Chụm hai ngón trên terminal cũng đổi được cỡ chữ; cỡ chữ là riêng của điện thoại này.

# New host keys
t48a98987 = Khoá máy chủ mới

# Accept them
t2dd33559 = Chấp nhận

# Refuse them
t2483aa25 = Từ chối

# Every {n} second | Every {n} seconds
t0877f108 =
    { $n ->
       *[other] Mỗi { $n } giây
    }

# Connections
t25db363e = Kết nối

# A host's own, in its editor, wins. A key that changed is always refused: forget the host in Known hosts to accept its new one.
t25360db5 = Cài đặt riêng của máy chủ, trong trình sửa của nó, được ưu tiên. Khoá đã thay đổi luôn bị từ chối: hãy quên máy chủ trong Máy chủ đã biết để chấp nhận khoá mới của nó.

# iOS stops an app soon after it leaves the screen, and its connections with it. Reconnect makes a lost one again by itself, waiting longer each time, and at once when you come back; a host's shell kept in tmux (in its editor) is found as it was.
t8012e2b7 = iOS dừng ứng dụng ngay sau khi nó rời màn hình, kéo theo các kết nối của nó. Với "Kết nối lại", kết nối bị mất sẽ tự được nối lại, mỗi lần chờ lâu hơn, và nối lại ngay khi bạn quay lại; shell của máy chủ được giữ trong tmux (bật trong trình sửa máy chủ) vẫn nguyên như cũ.

# SSH keys
t7e7cad2b = Khoá SSH

# Saved passwords
tcdae5fca = Mật khẩu đã lưu

# The vault is opening…
t12986dd4 = Kho đang mở…

# Passwords and keys, encrypted on this phone; its key is in the iOS Keychain, on this phone only.
t8cae68cf = Mật khẩu và khoá, được mã hoá trên điện thoại này; khoá của kho nằm trong iOS Keychain, chỉ trên điện thoại này.

# Configuration
t1a5ee459 = Cấu hình

# hosts.toml, in the app's own folder
tcdaeae19 = hosts.toml, trong thư mục riêng của ứng dụng

# Problem
t448c5c7c = Sự cố

# No host keys known yet: a host's is kept the first time you connect.
ta5bda1d5 = Chưa biết khoá máy chủ nào: khoá của một máy chủ được lưu lần đầu bạn kết nối.

# A hashed name
t97c138ac = Một tên đã băm

# Forget the key of {host}?
t25034152 = Quên khoá của { $host }?

# It is shown to check again the next time you connect.
t51c13890 = Lần kết nối tới, khoá sẽ được hiện ra để bạn kiểm tra lại.

# Filter by name
tbcb12ca7 = Lọc theo tên

# {n} snippet added: run it from a session's Snippets key. | {n} snippets added: run them from a session's Snippets key.
tcc9793a7 =
    { $n ->
       *[other] Đã thêm { $n } đoạn lệnh: chạy bằng phím Đoạn lệnh trong phiên.
    }

# Asked when it runs: {names}. Once added, it is yours to edit.
t2b67b8d3 = Hỏi khi chạy: { $names }. Thêm rồi là của bạn, sửa tuỳ ý.

# None yet: add one in Library › Envs.
te4d214e4 = Chưa có: thêm trong Thư viện › Biến.

# Picked
t71962a99 = Đã chọn

# shellwing may not use that folder.
t39f14b58 = shellwing không được phép dùng thư mục đó.

# This phone syncs there now. The recovery key opens the vault on your other devices: write it down.
t237ca793 = Giờ điện thoại này đồng bộ ở đó. Khoá khôi phục mở được kho trên các thiết bị khác của bạn: hãy ghi lại.

# Place
t9ad2489c = Chỗ đồng bộ

# Last synced
t2d4f851d = Lần đồng bộ cuối

# not yet
t6d9d33dc = chưa có

# End-to-end encrypted: the place holds only what the vault's key opens. It syncs every minute while shellwing is open, and when something changes.
tac696b8b = Mã hoá đầu-cuối: chỗ đồng bộ chỉ chứa những gì khoá của kho mở được. Đồng bộ mỗi phút khi shellwing đang mở, và khi có thay đổi.

# {device} asks to join
tf44b389c = { $device } xin tham gia

# Approve only if it shows {code}. It gets everything the vault holds: passwords, keys, snippets and hosts.
t329319cf = Chỉ đồng ý nếu nó hiện mã { $code }. Thiết bị đó sẽ nhận mọi thứ trong kho: mật khẩu, khoá, đoạn lệnh và máy chủ.

# Devices asking
t49658daf = Thiết bị đang xin tham gia

# Stop syncing on this phone?
t7ca0b094 = Ngừng đồng bộ trên điện thoại này?

# The vault stays here, and the copy at the place stays for your other devices.
t7b47ff6d = Kho vẫn ở đây, và bản ở chỗ đồng bộ vẫn được giữ cho các thiết bị khác của bạn.

# Waiting for a device that syncs there…
tb119de8b = Đang chờ một thiết bị đồng bộ ở đó…

# Open shellwing on it: it asks whether to let this phone in.
t5b4d0d2f = Mở shellwing trên thiết bị đó: nó sẽ hỏi có cho điện thoại này vào không.

# {device} answered
t89d183da = { $device } đã trả lời

# Approve on {device} if it shows the same code.
tbc9bc44d = Hãy đồng ý trên { $device } nếu nó hiện cùng mã.

# Joined: this phone syncs there now.
tfb82a94e = Đã tham gia: giờ điện thoại này đồng bộ ở đó.

# Where
t91dad0f8 = Nơi đồng bộ

# Password or app password
t9cc53273 = Mật khẩu hoặc mật khẩu ứng dụng

# Endpoint: https://s3.eu-west-1.amazonaws.com
t9deef30d = Endpoint: https://s3.eu-west-1.amazonaws.com

# Region (empty: auto)
t6689bdf6 = Region (để trống: tự động)

# Folder in the bucket (optional)
t7c04f452 = Thư mục trong bucket (không bắt buộc)

# Choose another folder…
tcba15eff = Chọn thư mục khác…

# Sync the vault
tff5adbd9 = Đồng bộ kho

# Another device's vault is there. Join it to get its hosts, keys, passwords and snippets on this phone.
tfd5abd9b = Ở đó có kho của một thiết bị khác. Hãy tham gia để có máy chủ, khoá, mật khẩu và đoạn lệnh của nó trên điện thoại này.

# Pair with a device that syncs there
tb3c83579 = Ghép với một thiết bị đồng bộ ở đó

# Join
t30025399 = Tham gia

# XXXX-XXXX-…, 13 groups of 4
t1d59283c = XXXX-XXXX-…, 13 nhóm 4 ký tự

# Join with the recovery key
t20a260d4 = Tham gia bằng khoá khôi phục

# The passphrase set on the other device
t71d27652 = Cụm mật khẩu đã đặt trên thiết bị kia

# Join with the passphrase
t97bef16c = Tham gia bằng cụm mật khẩu

# To start over instead
tbeb79b84 = Để bắt đầu lại

# shellwing did not start.
td364ab30 = shellwing không khởi động được.

# shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. On Windows, Linux and Android, use Google Drive.
t0b506582 = Một vùng lưu trữ riêng của shellwing trong iCloud của bạn: các máy Mac, iPhone và iPad đăng nhập cùng một Apple ID sẽ sync ở đó. shellwing không thấy gì khác trong iCloud của bạn, và những gì nó giữ ở đó đều được mã hoá. Trên Windows, Linux và Android, hãy dùng Google Drive.

# A hidden folder of shellwing's own in your Google account's Drive: every device signs in with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t6ffb5a15 = Một thư mục ẩn riêng của shellwing trong Drive của tài khoản Google của bạn: mọi thiết bị đều đăng nhập bằng cùng một tài khoản. shellwing không thấy gì khác trong Drive của bạn, và những gì nó giữ ở đó đều được mã hoá.

# A folder another device syncs in too, such as shellwing's in iCloud Drive.
t679b365b = Một thư mục mà thiết bị khác cũng đồng bộ, như thư mục của shellwing trong iCloud Drive.

# A private repository on GitHub, GitLab, Gitea or your own server, by its https:// address, with a token that may push there (on GitHub, a fine-grained token with Contents: read and write). Each change is a commit. The token is kept in this phone's vault.
t9526bd07 = Một repository riêng tư trên GitHub, GitLab, Gitea hoặc máy chủ của bạn, theo địa chỉ https://, với một token được phép push lên đó (trên GitHub là token fine-grained có quyền Contents: đọc và ghi). Mỗi thay đổi là một commit. Token được giữ trong kho của điện thoại này.

# The password is kept in this phone's vault, never in the place.
t76c422df = Mật khẩu được giữ trong kho của điện thoại này, không bao giờ ở chỗ đồng bộ.

# Column {n}
tb3578e13 = Cột { $n }

# Row {n}
tf0d5ffc7 = Hàng { $n }

# Load an environment
tfd1fc961 = Nạp một bộ biến

# Keep it there
t3cd7dd37 = Giữ lại ở đó

# Take it away now
te025e6eb = Gỡ đi ngay

# {name}, placed until the session ends
t7fad2b94 = { $name }, đã đặt tới khi phiên kết thúc

# Unload {name}
t4f418d0b = Gỡ { $name }

# {path} stays when the session ends.
t3ef97d99 = { $path } vẫn ở đó khi phiên kết thúc.

# {path} taken away.
tb65f4b23 = Đã gỡ { $path }.

# Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this device: allow it only if you trust them.
t5e57676a = Đã kết nối mà không dùng những gì các máy chủ này trong bộ sưu tập của tổ chức yêu cầu. Người có quyền sửa bộ sưu tập đặt chúng, và chúng chạy trên thiết bị này: chỉ cho phép nếu bạn tin họ.

# Save {offer} in the vault? It is tried first next time.
t3fd5ca20 = Lưu { $offer } vào kho? Lần sau sẽ được thử trước tiên.

# Files (SFTP)…
tf423ea3c = Tệp (SFTP)…

# Load an environment…
t8b267127 = Nạp một bộ biến…

# Notes…
te20662aa = Ghi chú…

# Place a config file…
tdc9941e5 = Đặt một tệp cấu hình…

# Install a key on this host…
te5f3e2ad = Cài một khoá lên máy chủ này…

# Left
t92773890 = Trái

# Up
t42f35940 = Lên

# Down
ta4995035 = Xuống

# Right
t1e9e9f85 = Phải

# Show the keyboard
t6884a1b4 = Hiện bàn phím

# Keys in the vault
t9c92000f = Khoá trong kho

# Make an Ed25519 key and install it
t1913ae2f = Tạo khoá Ed25519 và cài lên

# A new key
t93b96abd = Khoá mới

# Kept in the vault, encrypted; only its public line goes to {host}.
teb44b03c = Giữ trong kho, đã mã hoá; chỉ dòng khoá công khai được gửi tới { $host }.

# Install a key
td8f1fd20 = Cài khoá

# {name} is on {host}: it signs in from now on.
tcc1f38f4 = { $name } đã có trên { $host }: từ giờ sẽ đăng nhập bằng khoá này.

# {name} was on {host} already.
t1b42e91e = { $name } đã có sẵn trên { $host }.

# Its passphrase opens it, or its recovery key (13 groups of four).
td54cf94c = Cụm mật khẩu sẽ mở được, hoặc khoá khôi phục (13 nhóm bốn ký tự).

# No keys yet. Make one, then install it on a host from a session's menu: it signs in from then on, without a password.
td823bccd = Chưa có khoá nào. Hãy tạo một khoá, rồi cài lên máy chủ từ menu của phiên: từ đó sẽ đăng nhập bằng khoá, không cần mật khẩu.

# Share
t4f856dd8 = Chia sẻ

# Hosts that sign in with it need another way in.
te6d5f68b = Các máy chủ đăng nhập bằng khoá này sẽ cần cách đăng nhập khác.

# Make a key
ta2572fcb = Tạo khoá

# A new Ed25519 key
t97812638 = Khoá Ed25519 mới

# Kept in the vault, encrypted, with your other secrets.
t698b5927 = Giữ trong kho, đã mã hoá, cùng các bí mật khác của bạn.

# Nothing saved yet. When a password typed in a session works, shellwing offers to keep it.
t8e21fd8c = Chưa lưu gì. Khi mật khẩu nhập trong một phiên dùng được, shellwing sẽ đề nghị lưu lại.

# A key's passphrase
tdf0a144f = Cụm mật khẩu của khoá

# Forget {name}?
t5b101fa2 = Quên { $name }?

# It is asked for again next time.
t736fd9ad = Lần sau sẽ được hỏi lại.

# Write it down and keep it apart from this phone. It opens the vault where nothing else can.
t91c53986 = Hãy ghi lại và cất ở nơi tách biệt với điện thoại này. Nó mở được kho khi không còn cách nào khác.

# Show the vault's recovery key
t45dffa07 = Hiện khoá khôi phục của kho

# Not confirmed: the key stays hidden.
t899a4de3 = Chưa xác nhận: khoá vẫn được ẩn.

# shellwing was not allowed its folder in Google Drive: sign in again and leave its box ticked
t795937df = shellwing không được phép dùng thư mục của nó trong Google Drive: hãy đăng nhập lại và để nguyên ô đó được đánh dấu

# Google did not give a token: {e}
t3897e44e = Google không cấp token: { $e }

# Google wants you to sign in again: Settings › Sync
tdc03152b = Google muốn bạn đăng nhập lại: Cài đặt › Đồng bộ

# {n} session open | {n} sessions open
t113905d0 =
    { $n ->
       *[other] { $n } phiên đang mở
    }

# Close all
td20a2320 = Đóng tất cả

# Your fingerprint, face or screen lock unlocks it.
t218f9703 = Vân tay, khuôn mặt hoặc khoá màn hình của bạn sẽ mở khoá.

# Keep sessions connected
t0bc12e52 = Giữ các phiên luôn kết nối

# While a session is open, a notification shows it and Android keeps it connected.
t1bfce276 = Khi có phiên đang mở, một thông báo sẽ hiện phiên đó và Android giữ cho nó kết nối.

# Battery use
taa2fc90d = Sử dụng pin

# Unrestricted: Android leaves the sessions alone.
tbc0972ef = Không hạn chế: Android không đóng các phiên.

# Optimized: Android may close the sessions in the background. Tap to allow unrestricted use.
tfabc103e = Tối ưu hoá: Android có thể đóng các phiên khi chạy nền. Chạm để cho phép không hạn chế.

# Choose the place your other devices sync with. Another place starts a vault of its own there, which they do not see.
te5bb2bfe = Hãy chọn đúng chỗ đồng bộ mà các thiết bị khác của bạn đang dùng. Chọn chỗ khác sẽ tạo ở đó một kho riêng, các thiết bị kia không thấy.

# A folder another app keeps in step with your other devices, such as Syncthing or Nextcloud: shellwing keeps its files in a shellwing folder in it, encrypted.
tc61cfef5 = Một thư mục mà ứng dụng khác giữ khớp với các thiết bị khác của bạn, như Syncthing hay Nextcloud: shellwing để tệp của mình trong thư mục shellwing bên trong, đã mã hoá.

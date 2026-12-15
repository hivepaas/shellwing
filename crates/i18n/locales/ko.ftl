# shellwing in ko. Each message is found by its English, the
# comment above it; scripts/i18n.py keeps this file in step with the code.

# shellwing saves the files you download from your hosts in this folder.
te769830e = shellwing은 호스트에서 내려받은 파일을 이 폴더에 저장합니다.

# Allow
t546d19d2 = 허용

# unknown client
t2b53b71c = 알 수 없는 클라이언트

# over stdio
t33a24392 = stdio로

# over HTTP
tca59252d = HTTP로

# {n} call refused: no token, or one not known | {n} calls refused: no token, or one not known
t5601443e = 호출 { $n }건 거부: 토큰이 없거나 알 수 없는 토큰

# token not known
tea390748 = 알 수 없는 토큰

# waiting for you
t49268f5c = 확인 대기 중

# running
t147eb74c = 실행 중

# exit 0
tf83c441d = 종료 코드 0

# exit {code}
te0c7c2fc = 종료 코드 { $code }

# ended by a signal
t450a0cd5 = 시그널로 종료됨

# did not run
tf05d1c4a = 실행 안 됨

# stopped
t6ee2f34e = 중지됨

# may still run on its host
t7962a4e6 = 호스트에서 아직 실행 중일 수 있음

# refused by you
t2fd484b3 = 직접 거부함

# All
t75afe364 = 전체

# Waiting for you
te8233afc = 확인 대기 중

# Running
t452925ec = 실행 중

# Failed
t5579c3d4 = 실패

# No AI client has run a command yet.
td29d28d8 = 아직 AI 클라이언트가 실행한 명령이 없습니다.

# Nothing here.
ta7006e9a = 아무것도 없습니다.

# Stop all AI
tddf9c9cc = 모든 AI 중지

# {size} of {most} MB kept on this computer
te9de4c17 = 이 컴퓨터에 { $most } MB 중 { $size } MB 보관

# Show in folder
t63890d31 = 폴더에서 보기

# Clear…
t725be072 = 지우기…

# Clear activity
t80bab37b = 활동 지우기

# Cancel
t35afca3b = 취소

# Clear AI activity?
t1d96272a = AI 활동을 지울까요?

# The commands AI ran and what they printed go, from this computer too. Those running or waiting for you stay.
t812504dc = AI가 실행한 명령과 출력이 이 컴퓨터에서도 사라집니다. 실행 중이거나 승인을 기다리는 명령은 남습니다.

# {place} · from {from} to {to}
tc55cf2fb = { $place } · { $from }부터 { $to }까지

# A client called shellwing with no token, or with one shellwing does not know: most often a client removed in Settings › AI whose config still has its old token, or a session started before its client was added again. Copy the client's config into it again and start it again, or take shellwing out of its config. Refused calls are kept here once a minute at most.
ta15d479a = 어떤 클라이언트가 토큰 없이, 또는 shellwing이 모르는 토큰으로 shellwing을 호출했습니다. 대개 설정 › AI에서 삭제한 클라이언트의 설정에 예전 토큰이 남아 있거나, 클라이언트를 다시 추가하기 전에 시작한 세션입니다. 클라이언트의 설정을 다시 복사해 넣고 다시 시작하거나, 설정에서 shellwing을 빼세요. 거부된 호출은 여기에 최대 1분에 한 번 기록됩니다.

# {client} · {host} · started {when} · {job}
tafbed557 = { $client } · { $host } · { $when } 시작 · { $job }

# The snippet {name}
t6e8860fa = 스니펫 { $name }

# {client} wants to reach {host}, and {shows} shows a host key not in known_hosts. Trust it only if it is that host's key, as its owner gave it to you: it is kept in known_hosts, and what waits for it goes on.
t8595135e = { $client }이(가) { $host }에 연결하려 하는데, { $shows }이(가) known_hosts에 없는 호스트 키를 보여 줍니다. 관리자가 알려 준 그 호스트의 키가 맞을 때만 신뢰하세요. 신뢰하면 known_hosts에 저장되고, 이를 기다리던 작업이 계속됩니다.

# {client} wants to read your pane on {host}: the text programs printed, and what you typed at the prompt. Allowed, it may read it for {n} minutes; it types nothing.
taeedb0b4 = { $client }이(가) { $host }의 창을 읽으려고 합니다(프로그램 출력과 프롬프트에서 입력한 내용). 허용하면 { $n }분 동안 읽을 수 있으며, 아무것도 입력하지 않습니다.

# {client} wants to run this on {host} with sudo's password. It waits for you every time: type the password, which {client} never sees.
tb61899bb = { $client }이(가) sudo 비밀번호로 { $host }에서 이것을 실행하려고 합니다. 매번 지시를 기다립니다. 비밀번호를 입력하세요. { $client }은(는) 볼 수 없습니다.

# {client} suggests this snippet for {host}. It waits for you: where risky ones wait, every snippet suggested does. Added, it is typed without Enter, for you to read before it runs.
tccc5ba87 = { $client }이(가) { $host }용으로 이 스니펫을 제안합니다. 지시를 기다립니다. '위험한 명령은 확인'에서는 모든 제안에 확인이 필요합니다. 추가되면 Enter 없이 입력되어 실행 전에 읽을 수 있습니다.

# {client} wants to add this to the notes about {host}. It waits for you: where risky ones wait, every addition to a note does.
tf83dfd33 = { $client }이(가) { $host }에 관한 노트에 이것을 추가하려고 합니다. 지시를 기다립니다. '위험한 명령은 확인'에서는 노트에 추가할 때마다 확인이 필요합니다.

# {client} wants to run this snippet on {host}, with the environments {envs}. It waits for you every time: their values go in, though {client} never sees them, and what it prints goes back.
tc50e2e47 = { $client }이(가) 환경 { $envs }을(를) 사용해 { $host }에서 이 스니펫을 실행하려고 합니다. 매번 지시를 기다립니다. 값은 전달되지만 { $client }은(는) 볼 수 없고, 출력은 { $client }에게 돌아갑니다.

# {client} wants to run this snippet on {host}. It waits for you every time: it is typed without Enter, to be read first.
t67420739 = { $client }이(가) { $host }에서 이 스니펫을 실행하려고 합니다. 매번 지시를 기다립니다. Enter 없이 입력되어 먼저 읽어야 합니다.

# {client} wants to copy this between this computer and {host}. It waits for you: where risky ones wait, every copy does.
tadb87f1e = { $client }이(가) 이 컴퓨터와 { $host } 사이에서 이것을 복사하려고 합니다. 지시를 기다립니다. '위험한 명령은 확인'에서는 모든 복사에 확인이 필요합니다.

# {client} wants to write this on {host}. It waits for you: where risky ones wait, every write does.
t2b63bd77 = { $client }이(가) { $host }에 이것을 쓰려고 합니다. 지시를 기다립니다. '위험한 명령은 확인'에서는 모든 쓰기에 확인이 필요합니다.

# {client} wants to run this on {host}. It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t4a3d83a5 = { $client }이(가) { $host }에서 이것을 실행하려고 합니다. 지시를 기다립니다. 프로그램이 변수, 다른 명령 또는 파이프에서 오므로 shellwing은 무엇이 실행되는지 알 수 없습니다.

# {client} wants to run this on {host}. It waits for you: its grant asks for every command.
t2a306810 = { $client }이(가) { $host }에서 이것을 실행하려고 합니다. 지시를 기다립니다. 이 허용은 모든 명령마다 확인을 요구합니다.

# {client} wants to run this on {host}. It waits for you: it has {words}, from the risky list.
t85e6d49e = { $client }이(가) { $host }에서 이것을 실행하려고 합니다. 지시를 기다립니다. 위험 목록에 있는 { $words }이(가) 들어 있습니다.

# Trust and go on
tc457169b = 신뢰하고 계속

# Refuse it
tbea0b112 = 거부

# Add it
t6cac0f01 = 추가

# Remember it for {n} minute | Remember it for {n} minutes
t4f9d0788 =
    { $n ->
       *[other] { $n }분 동안 기억
    }

# Run it
t72430853 = 실행

# Use the saved password
ta3f63985 = 저장된 비밀번호 사용

# Allow for 15 minutes
t6bdfbaf4 = 15분 동안 허용

# Run it, and this command again this session
t2efebee7 = 실행하고, 이 세션 동안 같은 명령도 실행

# Stop
t4b7f7705 = 중지

# Copy output
t64749f61 = 출력 복사

# connected over stdio and HTTP
t97b6d512 = stdio와 HTTP로 연결됨

# connected over HTTP
td155a9e6 = HTTP로 연결됨

# connected over stdio
tbe5f3c4f = stdio로 연결됨

# Not connected yet: Claude Code reads its MCP servers when a session starts. Start a new session, or run /mcp in an open one and reconnect shellwing.
tafc1b3da = 아직 연결되지 않음: Claude Code는 세션을 시작할 때 MCP 서버를 읽습니다. 새 세션을 시작하거나, 열린 세션에서 /mcp를 실행해 shellwing을 다시 연결하세요.

# Not connected yet: a client reads its MCP servers when it starts. Start it again once this config is in.
t46c09cc3 = 아직 연결되지 않음: 클라이언트는 시작할 때 MCP 서버를 읽습니다. 이 설정을 넣은 뒤 다시 시작하세요.

# Not connected yet: {client} reads its MCP servers when it starts. Start it again once this config is in.
t2551707a = 아직 연결되지 않음: { $client }은(는) 시작할 때 MCP 서버를 읽습니다. 이 설정을 넣은 뒤 다시 시작하세요.

# Add this to {file}:
t314ece69 = { $file }에 다음을 추가하세요:

# Add this to {file}, then press refresh in Customize › MCPs:
tca9c40e7 = 이것을 { $file }에 추가한 뒤 Customize › MCPs에서 새로 고침을 누르세요:

# Run this once in a terminal:
t2a18fdaf = 터미널에서 다음을 한 번 실행하세요:

# In Claude Desktop, Settings › Developer › Edit Config, add this to claude_desktop_config.json:
td57f67eb = Claude Desktop의 Settings › Developer › Edit Config에서 claude_desktop_config.json에 다음을 추가하세요:

# In Cline, MCP Servers › Configure, add this to cline_mcp_settings.json:
t0ff991db = Cline의 MCP Servers › Configure에서 cline_mcp_settings.json에 다음을 추가하세요:

# A client that starts its MCP server itself, over stdio:
td4ff0be4 = MCP 서버를 직접 시작하는 클라이언트(stdio 사용):

# A client that takes an MCP server's address, over Streamable HTTP:
t5f0eb008 = MCP 서버의 주소를 받는 클라이언트(Streamable HTTP 사용):

# Port {port} is used by another shellwing (its config: {config}): AI clients cannot reach this one over HTTP.
tb0328ba4 = 포트 { $port }을(를) 다른 shellwing이 사용 중입니다(그 설정: { $config }). AI 클라이언트가 HTTP로 이 shellwing에 접근할 수 없습니다.

# Port {port} is used by another program: AI clients cannot reach shellwing over HTTP.
t82d31e03 = 포트 { $port }을(를) 다른 프로그램이 사용 중입니다. AI 클라이언트가 HTTP로 shellwing에 접근할 수 없습니다.

# AI clients cannot reach shellwing over HTTP, on port {port}: {why}
t559ddcef = AI 클라이언트가 포트 { $port }에서 HTTP로 shellwing에 접근할 수 없습니다: { $why }

# Run freely
t77cb7aab = 자유롭게 실행

# Commands run at once. Each is kept in AI activity, as it runs.
t1bfe0ae2 = 명령이 바로 실행됩니다. 각 명령은 실행되는 동안에도 AI 활동에 기록됩니다.

# Ask for risky ones
td43721d0 = 위험한 명령은 확인

# A command with words from the list below waits for you; the rest run.
t846e6005 = 아래 목록의 단어가 들어간 명령은 지시를 기다리고, 나머지는 실행됩니다.

# Ask every time
t26ab736e = 매번 확인

# Each command waits until you allow it, or allow it for the session.
tdcef213b = 각 명령은 허용하거나 이 세션 동안 허용할 때까지 기다립니다.

# Find a host
t5f515591 = 호스트 찾기

# A command with these words waits
t1678b953 = 이 단어가 들어간 명령은 대기합니다

# Try a command: sudo rm -f -r /srv/old
teae21d5e = 명령 시험해 보기: sudo rm -f -r /srv/old

# Local folders
t285839dd = 로컬 폴더

# none: it copies no file to or from this computer
tffc89e05 = 없음: 이 컴퓨터와 파일을 주고받지 않습니다

# Add folder…
t85f0d8d4 = 폴더 추가…

# Let the AI client use this folder
tf5add2cf = AI 클라이언트가 이 폴더를 사용하도록 허용

# AI clients
ta302119f = AI 클라이언트

# Agents that reach your hosts through shellwing, over MCP. They never see a key, a password or a passphrase: shellwing signs in for them.
t6c56bef3 = shellwing을 통해 MCP로 호스트에 접근하는 에이전트입니다. 에이전트는 키, 비밀번호, 암호 문구를 볼 수 없으며, 로그인은 shellwing이 대신 합니다.

# Add client
td53111fb = 클라이언트 추가

# Which client?
t278d359e = 어떤 클라이언트인가요?

# No client yet: Add client lets one in.
t6815a21c = 아직 클라이언트가 없습니다. '클라이언트 추가'로 허용하세요.

# token …{end}
t4a145d1b = 토큰 …{ $end }

# its config changed: copy it again
t7717ce5b = 설정이 바뀌었습니다. 다시 복사하세요

# paused
t0a1997cb = 일시 중지됨

# last seen {when}
ta3577b28 = 마지막 연결 · { $when }

# not connected
tb83f675d = 연결되지 않음

# Resume
t454d1d8a = 재개

# Pause
t44f9bf2d = 일시 중지

# Config
t6a12e0e7 = 설정

# Remove
t21a5901d = 제거

# Pause stops a client for now, and keeps its token and the hosts given it. Remove takes its token back.
t00a3399a = 일시 중지하면 토큰과 허용된 호스트는 그대로 두고 클라이언트를 당분간 멈춥니다. 제거하면 토큰이 회수됩니다.

# (the token shown when it was added)
t9375386f = (추가할 때 표시된 토큰)

# Connection
t09ea4ff9 = 연결

# Started by the client (stdio)
t382762d3 = 클라이언트가 시작(stdio)

# Over HTTP, shellwing has to be open when the client starts: if it is not, the client has no shellwing tools until it reconnects. Started by the client (stdio), it always has them, and is told to open shellwing.
t18e68d3c = HTTP에서는 클라이언트가 시작할 때 shellwing이 열려 있어야 합니다. 그렇지 않으면 다시 연결할 때까지 클라이언트에 shellwing 도구가 없습니다. 클라이언트가 시작(stdio)하면 도구가 항상 있으며, shellwing을 열라는 안내를 받습니다.

# The HTTP endpoint is off: no client reaches it until it is on.
t4fd418c8 = HTTP 엔드포인트가 꺼져 있습니다. 켤 때까지 어떤 클라이언트도 접근할 수 없습니다.

# Turn it on
t931c2d84 = 켜기

# Copy
t658f3664 = 복사

# The token shows this once: shellwing keeps only its hash. Remove takes it back.
t6ebf1609 = 토큰은 이번 한 번만 표시됩니다. shellwing은 해시만 보관합니다. '제거'하면 회수됩니다.

# The token is not kept, only its hash: to see one again, remove the client and add it again.
tf69e6847 = 토큰은 보관되지 않고 해시만 남습니다. 다시 보려면 클라이언트를 제거한 뒤 다시 추가하세요.

# Listening at {url}
td11f0ae6 = { $url }에서 수신 대기 중

# Off: AI clients reach shellwing over stdio only.
ta723113b = 끔: AI 클라이언트는 stdio로만 shellwing에 접근합니다.

# Starting…
t73727cef = 시작하는 중…

# HTTP endpoint
t47bbeda2 = HTTP 엔드포인트

# For a client that takes a URL, or that runs where shellwing cannot be started (WSL, a container): MCP over HTTP, at this computer's 127.0.0.1. Each client still needs its token.
tedf80962 = URL을 받는 클라이언트나, shellwing을 시작할 수 없는 곳(WSL, 컨테이너)에서 실행되는 클라이언트용: 이 컴퓨터의 127.0.0.1에서 HTTP로 MCP를 사용합니다. 각 클라이언트에는 여전히 토큰이 필요합니다.

# Off
t0dc6b4aa = 끔

# On
t60e47df0 = 켬

# Try again
t213e90fa = 다시 시도

# Use another port
t2f3ad9d6 = 다른 포트 사용

# Port
te2c53cc6 = 포트

# Use it
t1e77da81 = 사용

# A port from 1024 to 65535.
tfd235465 = 1024부터 65535까지의 포트입니다.

# On a computer shared with others, use stdio: any program here can reach a port, while only you can open stdio's socket.
t0658f1b7 = 다른 사람과 함께 쓰는 컴퓨터에서는 stdio를 사용하세요. 이곳의 모든 프로그램이 포트에 접근할 수 있지만, stdio의 소켓은 본인만 열 수 있습니다.

# Port {port} is in use: it was not kept.
ta354086e = 포트 { $port }은(는) 사용 중이라 저장되지 않았습니다.

# {given} of {most} hosts on Free
t6f4267ba = Free: 호스트 { $most }개 중 { $given }개 허용됨

# Hosts given
t1ef9da69 = 허용된 호스트

# A client reaches only these. Its commands run in the background, on a connection of their own, and each is kept in AI activity.
t396f69c1 = 클라이언트는 이 호스트에만 접근할 수 있습니다. 명령은 별도의 연결로 백그라운드에서 실행되며, 각 명령은 AI 활동에 기록됩니다.

# AI activity
t07e2f764 = AI 활동

# Take every one back
tb3911aec = 모두 회수

# Give hosts…
t30b956e9 = 호스트 허용…

# No host is given to an AI client.
t654696aa = AI 클라이언트에 허용된 호스트가 없습니다.

# {n} host | {n} hosts
t2489674e = 호스트 { $n }개

# {n} paused | {n} paused
t7fb84985 =
    { $n ->
       *[other] { $n }개 일시 중지됨
    }

# Client paused
te9192f58 = 클라이언트 일시 중지됨

# Take all back
t4a2d0a34 = 모두 회수

# in the background
t04874b67 = 백그라운드에서

# through a tab
t6bca7a6e = 탭을 통해

# reads files
te3f10929 = 파일 읽기

# writes files
t0a7257de = 파일 쓰기

# reads notes
tf5190423 = 노트 읽기

# adds to notes
tc82ac79b = 노트에 추가

# uses snippets
ta3eb0945 = 스니펫 사용

# while shellwing stays open
t938960ff = shellwing이 열려 있는 동안

# until taken back
tba10b16b = 회수할 때까지

# ended
t1a30bf3b = 종료됨

# for {n} min more
t955674cd = { $n }분 남음

# Paused
tde281feb = 일시 중지됨

# Take back
t0650c681 = 회수

# Clear group
tc2447199 = 그룹 선택 해제

# Select all
t6af21072 = 모두 선택

# given already
t0912be5e = 이미 허용됨

# No host chosen yet.
t99637c8e = 아직 선택한 호스트가 없습니다.

# {n} host chosen | {n} hosts chosen
tf9b0b9a0 =
    { $n ->
       *[other] 호스트 { $n }개 선택됨
    }

# Clear
t04a57fc2 = 선택 해제

# Keep the time left: {n} min
t3825b051 = 남은 시간 유지: { $n }분

# Until I take it back
taacfb8db = 직접 회수할 때까지

# While shellwing stays open
tdb1d179f = shellwing이 열려 있는 동안

# 1 hour
t0c43fb4a = 1시간

# 8 hours
t63affd14 = 8시간

# Save
t4d2d5d68 = 저장

# Give access
te96c4c6e = 접근 허용

# Give access to {n} host | Give access to {n} hosts
t58ec7fe6 =
    { $n ->
       *[other] 호스트 { $n }개에 접근 허용
    }

# Hosts
tcf9aefb4 = 호스트

# To
t41f59644 = 대상

# For
t0f7e1b30 = 기간

# How
t644e442d = 방식

# In the background
t206da987 = 백그라운드에서

# On a connection of its own, with no tab. Each command and its output are in AI activity.
t4353fb5e = 탭 없이 별도의 연결로 실행됩니다. 각 명령과 출력은 AI 활동에 기록됩니다.

# Through a tab
tfe61838e = 탭을 통해

# Typed into a tab to the host, in its shell, where you see it; a tab opens if none is. A password the host asks for there is yours to type.
ta797f7de = 호스트에 연결된 탭의 셸에 입력되어 직접 볼 수 있습니다. 탭이 없으면 새로 열립니다. 호스트가 그곳에서 묻는 비밀번호는 직접 입력해야 합니다.

# It may
t5c846351 = 허용할 작업

# Run commands
t65b79874 = 명령 실행

# and see what they print
tef4e221a = 출력도 볼 수 있습니다

# Read files
te1736866 = 파일 읽기

# list folders and read files, over SFTP
tf3b3e2e7 = SFTP로 폴더 목록을 보고 파일을 읽습니다

# Write files
tc9796e43 = 파일 쓰기

# over SFTP; where risky ones wait, every write waits for you
t2d9c8c34 = SFTP 사용. '위험한 명령은 확인'에서는 모든 쓰기가 지시를 기다립니다

# Read notes
t199095f4 = 노트 읽기

# the notes about the host, but never a sensitive one
t422cccaf = 호스트에 관한 노트. 민감 정보 노트는 제외됩니다

# Add to notes
tb80fd9c4 = 노트에 추가

# a new note about the host, or more at the end of one; never changes what is there
tb972781e = 호스트에 관한 새 노트, 또는 노트 끝에 내용 추가. 기존 내용은 바꾸지 않습니다

# Use snippets
t7dbb24e6 = 스니펫 사용

# list the snippets offered for the host, and run one where it may run commands
t7b7c08af = 호스트에 제공되는 스니펫 목록을 보고, 명령을 실행할 수 있으면 하나를 실행합니다

# Commands
t971550f3 = 명령

# Given to {client} already: {hosts}. Giving them again replaces what they had; to change one alone, click it under Hosts given.
tbe5d1d91 = { $client }에 이미 허용됨: { $hosts }. 다시 허용하면 기존 설정이 바뀝니다. 하나만 바꾸려면 허용된 호스트에서 해당 호스트를 클릭하세요.

# It never sees a key, a password or a passphrase: a host that would ask for one is refused, and one whose key is not known yet waits for you to trust it. A host's output can carry words meant to steer an agent: give hosts to one you trust with them.
t37801a34 = 클라이언트는 키, 비밀번호, 암호 문구를 볼 수 없습니다. 이 중 하나를 요구하는 호스트는 거부되며, 키를 아직 알 수 없는 호스트는 사용자가 신뢰할 때까지 기다립니다. 호스트의 출력에는 에이전트를 조종하려는 문구가 담길 수 있으니, 이를 맡길 만큼 신뢰하는 에이전트에게만 호스트를 허용하세요.

# {given} of {most} hosts on Free: take one back, or get Plus to give AI as many as you like.
td4cda0c4 = Free에서는 호스트 { $most }개 중 { $given }개가 허용되었습니다. 하나를 회수하거나, Plus를 구매하면 AI에 원하는 만큼 허용할 수 있습니다.

# Subscribe
t006ab0a3 = 구독하기

# Buy Plus
tafc5ca81 = Plus 구매

# When AI runs a command
tc94fc353 = AI가 명령을 실행할 때

# For hosts given from now on; each can be set apart in the table above. Every command is kept in AI activity, whichever this is.
t608375b2 = 앞으로 허용하는 호스트에 적용되며, 각 호스트는 위 표에서 따로 설정할 수 있습니다. 어느 쪽이든 모든 명령은 AI 활동에 기록됩니다.

# Risky: a command with any of these, a line each, waits for you
te371b0dd = 위험: 이 중 하나라도 들어간 명령은 지시를 기다립니다(한 줄에 하나씩)

# The usual list
tcc58d242 = 기본 목록

# Lines of the usual list this one does not have: a click puts one in where the cursor is in the list, or at its end.
t99899f7d = 기본 목록에는 있지만 이 목록에는 없는 줄입니다. 클릭하면 목록의 커서 위치나 목록 끝에 넣습니다.

# Add them
t2ad0d606 = 추가

# It runs at once where risky ones wait: no line of the list is in it.
t3bec247c = 위험한 명령이 기다리는 곳에서도 바로 실행됩니다. 목록의 어떤 줄도 들어 있지 않습니다.

# It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t8810b528 = 지시를 기다립니다. 프로그램이 변수, 다른 명령 또는 파이프에서 오므로 shellwing은 무엇이 실행되는지 알 수 없습니다.

# It waits for you: it has {words}, from the risky list.
tf2b709df = 지시를 기다립니다. 위험 목록에 있는 { $words }이(가) 들어 있습니다.

# Kept on this computer, as plain text, in parts of {part} MB: what each command printed, its first 64 KB. When they are more than this, the oldest part goes. AI activity shows the last 1000, and clears them all.
tc60b799b = 이 컴퓨터에 평문으로, { $part } MB씩 나눠 보관됩니다: 각 명령 출력의 처음 64 KB. 이 크기를 넘으면 가장 오래된 부분이 지워집니다. AI 활동은 최근 1000개를 보여 주고, 모두 지울 수 있습니다.

# At least {least} MB: {mb} MB is kept until then.
t4a3240e4 = 최소 { $least } MB: 그 전까지는 { $mb } MB로 유지됩니다.

# sudo's password
t056c2757 = sudo 비밀번호

# An agent's command that needs sudo's password waits for you to type it, every time; it never sees it. Allowed, it may be kept for that agent on that host this long, at most {most} minutes; 0: never kept.
t1f477160 = sudo 비밀번호가 필요한 에이전트의 명령은 매번 비밀번호 입력을 기다립니다. 에이전트는 볼 수 없습니다. 허용하면 해당 에이전트와 호스트에 대해 이 시간 동안 기억할 수 있습니다(최대 { $most }분, 0은 기억하지 않음).

# minutes
tadbcc5ee = 분

# unlock its windows
t7c69953e = 창 잠금 해제

# Confirm it is you to unlock shellwing.
t31ace1f1 = shellwing 잠금을 해제하려면 본인임을 확인하세요.

# Checking…
t87f62cb7 = 확인 중…

# Not confirmed: shellwing stays locked.
t1db04c44 = 확인되지 않았습니다. shellwing은 잠긴 상태로 유지됩니다.

# That is not the password.
t06b4bdb7 = 비밀번호가 올바르지 않습니다.

# Cannot confirm it is you: {e}
t0a90c137 = 본인임을 확인할 수 없습니다: { $e }

# Windows Hello or your Windows password unlocks it.
tfe68d2e0 = Windows Hello 또는 Windows 비밀번호로 잠금을 해제할 수 있습니다.

# Touch ID or your Mac's password unlocks it.
tdd855245 = Touch ID 또는 Mac 비밀번호로 잠금을 해제할 수 있습니다.

# Your login password unlocks it.
t8eeb5228 = 로그인 비밀번호로 잠금을 해제할 수 있습니다.

# Unlock
t9c799975 = 잠금 해제

# Quit shellwing
t8857c967 = shellwing 종료

# shellwing is locked
t665c7b6c = shellwing이 잠겨 있습니다

# Your login password
t2348e42c = 로그인 비밀번호

# shellwing is locked: unlock it in its main window.
tf4ae07e3 = shellwing이 잠겨 있습니다. 기본 창에서 잠금을 해제하세요.

# {what} is not in the App Store's shellwing.
t26a3e825 = { $what }은(는) App Store의 shellwing에는 없습니다.

# The local terminal
t3c0a6ff9 = 로컬 터미널

# Daylight
t29cc3b47 = 데이라이트

# Paper
tfea8bfd9 = 페이퍼

# Soft gray
t6d3b9d7c = 소프트 그레이

# High contrast
tdc2a9fd1 = 고대비

# Mist
td071b28c = 미스트

# Sage
t5152348d = 세이지

# Lavender
t40f6ad0e = 라벤더

# Sand
t3e40cd83 = 샌드

# Dusk
t44655688 = 황혼

# Neutral
te9330778 = 중립 톤

# Graphite
tcc5f9dad = 그래파이트

# Midnight
tfc321421 = 미드나이트

# Slate
t9637e38e = 슬레이트

# Dim
t35691dd9 = 딤

# Deep sea
t372a2e54 = 딥 시

# Espresso
t77f4d515 = 에스프레소

# Forest
t953ca480 = 포레스트

# Plum
t1d8d478b = 플럼

# An edit of {remote} was not written back to the server; the file is kept as {path}.
t62769e5b = { $remote }의 편집 내용이 서버에 반영되지 않았습니다. 파일은 { $path }에 보관됩니다.

# {n} edited file was not written back to the server; it is kept in Downloads: {files}. | {n} edited files were not written back to the server; they are kept in Downloads: {files}.
td8a345bd = 편집한 파일 { $n }개가 서버에 반영되지 않았습니다. Downloads에 보관됩니다: { $files }.

# no editor command
tbf2a5d3a = 편집기 명령 없음

# no text editor found
t6256b3da = 텍스트 편집기를 찾을 수 없음

# Name
t0fe07306 = 이름

# The connection ended.
tc85117e2 = 연결이 종료되었습니다.

# The connection ended while writing back.
t424caf2a = 서버에 반영하는 중 연결이 종료되었습니다.

# Not connected.
tc9ec8929 = 연결되지 않았습니다.

# Cannot make a folder to edit in: {err}
t4d82727e = 편집용 폴더를 만들 수 없습니다: { $err }

# the text editor
t91cdab0c = 텍스트 편집기

# Cannot start {who}: {e}
tc39185d1 = { $who }을(를) 시작할 수 없습니다: { $e }

# Not connected: written back once it is.
t8345869d = 연결되지 않음: 연결되면 서버에 반영됩니다.

# Not written back: {e}
t6b172035 = 서버에 반영되지 않음: { $e }

# Cannot move it to Downloads: {e}
t33407575 = Downloads로 옮길 수 없습니다: { $e }

# not written back to the server: discard your changes?
t1adcdad0 = 서버에 반영되지 않음: 변경 사항을 버리시겠습니까?

# opening…
t185c4e41 = 여는 중…

# in the editor; each save is written back
tcf8122af = 편집기에서 열림, 저장할 때마다 서버에 반영됨

# written back at {t}
t4a0a44e2 = { $t }에 서버에 반영됨

# writing back…
ta2088cca = 서버에 반영하는 중…

# changed on the server since you opened it
tf8056821 = 연 이후 서버에서 변경됨

# not on the server; moved to Downloads as {name}
tbc889b90 = 서버에 없음: Downloads에 { $name }(으)로 옮김

# Open
t538b10e9 = 열기

# Discard
t1e706c21 = 버리기

# Keep in Downloads
t3052af2e = Downloads에 보관

# Show
t29742e5c = 보기

# Overwrite
t78ff0e92 = 덮어쓰기

# Retry
t8036af59 = 재시도

# Upload
t826f7f7c = 업로드

# Not deleted: {err}
t74196840 = 삭제되지 않음: { $err }

# Edit in text editor
td8d39fb8 = 텍스트 편집기에서 편집

# Edit in {editor}
te44cd57b = { $editor }에서 편집

# Open with default app
t5ef80ec5 = 기본 앱으로 열기

# Download
t6964bb19 = 다운로드

# Download As…
t955e4fd1 = 다른 이름으로 다운로드…

# New folder…
t4f4860f1 = 새 폴더…

# Upload…
tb19d9b38 = 업로드…

# Refresh
t0815aad4 = 새로 고침

# Copy path
tf165cb2b = 경로 복사

# Rename…
t8628af0d = 이름 바꾸기…

# Delete…
t2fed07aa = 삭제…

# link
t0ddb0669 = 링크

# {percent}% · {rate}/s
td8a3a0d4 = { $percent }% · { $rate }/s

# starting…
t1a0ebe8f = 시작하는 중…

# already there
te2f6c72d = 이미 있음

# Merge
t8b725bc7 = 병합

# Replace
te4d54f63 = 바꾸기

# Skip
tc197c7e2 = 건너뛰기

# done · {size}
t38ca2d3b = 완료 · { $size }

# Files
te71d1b30 = 파일

# Home
t52f50eae = 홈

# New folder
t1926d127 = 새 폴더

# Rename {old}
t2a3708da = { $old } 이름 바꾸기

# Enter to save · Esc to cancel
t9abaa44e = Enter: 저장 · Esc: 취소

# Delete the folder {name} and everything in it?
t219d4be7 = { $name } 폴더와 그 안의 모든 항목을 삭제하시겠습니까?

# Delete {name}?
t4397aaa4 = { $name }을(를) 삭제하시겠습니까?

# Delete
t5797ea6a = 삭제

# Opening SFTP…
t6c4d75a4 = SFTP 여는 중…

# Loading…
tc4e2f181 = 불러오는 중…

# Empty folder.
t56515154 = 빈 폴더입니다.

# Right-click a file or folder for its actions; drop files here to upload them.
t1377d961 = 파일이나 폴더를 마우스 오른쪽 버튼으로 클릭하면 작업 메뉴가 열립니다. 여기에 파일을 끌어다 놓으면 업로드됩니다.

# Production
t89cb4f3a = 프로덕션

# A name is needed.
tad1c356c = 이름이 필요합니다.

# Another group has this name.
tc0f2f206 = 같은 이름의 그룹이 이미 있습니다.

# There is no config directory to save in.
t24dff34a = 저장할 설정 디렉터리가 없습니다.

# This group cannot be found in hosts.toml.
tbc9872ca = hosts.toml에서 이 그룹을 찾을 수 없습니다.

# New group
tb7b3f75a = 새 그룹

# Group in hosts.toml
tfc009326 = hosts.toml의 그룹

# Not saved yet
t8662a2eb = 아직 저장되지 않음

# Same as the app
tf3e994b9 = 앱과 동일

# Theme for its hosts
t9d045818 = 소속 호스트의 테마

# None
t304ff7fb = 없음

# Certificates from
te7ecc3f7 = 인증서 발급처

# No hosts yet. Choose this group in a host's editor.
t73e08796 = 아직 호스트가 없습니다. 호스트 편집기에서 이 그룹을 선택하세요.

# Choose the group in a host's editor to put the host in it.
t880fbefc = 호스트를 이 그룹에 넣으려면 호스트 편집기에서 그룹을 선택하세요.

# {n} host: {names} | {n} hosts: {names}
t79084a5c = 호스트 { $n }개: { $names }

# Group
t0574902c = 그룹

# Color
te5b43cf8 = 색상

# A host's own theme wins over its group's.
tad991bdd = 호스트 자체 테마가 그룹 테마보다 우선합니다.

# Its hosts sign in with a certificate from this organization on your shellwing server, good for a few hours. Its admins choose the accounts you may log in as.
t441237fe = 이 그룹의 호스트는 shellwing 서버에 있는 이 조직의 인증서로 로그인하며, 인증서는 몇 시간 동안 유효합니다. 로그인할 수 있는 계정은 조직 관리자가 정합니다.

# Delete {title}?
ta14ea5b3 = { $title }을(를) 삭제하시겠습니까?

# Delete {title}? Its {n} host stay. | Delete {title}? Its {n} hosts stay.
t7eb2e426 = { $title }을(를) 삭제하시겠습니까? 소속 호스트 { $n }개는 유지됩니다.

# Automatic
t616a6784 = 자동

# Key file
t6ed7c612 = 키 파일

# Password
t2cc30838 = 비밀번호

# Agent only
t80e1a754 = 에이전트만

# optional
t49c5d8f9 = 선택 사항

# 10.0.0.5 or host.example.com
t685963cf = 10.0.0.5 또는 host.example.com

# your login name
t62d0236a = 로그인 이름

# a host here, an ssh alias, or user@host
tdcf5544b = 여기의 호스트, ssh 별칭 또는 user@host

# Staging
tcb81d7c6 = 스테이징

# Search icons
t024abc2b = 아이콘 검색

# Another host has this name.
te27e50cd = 같은 이름의 호스트가 이미 있습니다.

# No spaces.
t02933ecd = 공백은 사용할 수 없습니다.

# Another host uses this.
t946bf8e8 = 다른 호스트가 이미 사용 중입니다.

# An address is needed.
t140a0aeb = 주소가 필요합니다.

# 1 to 65535.
t1bbc0d91 = 1~65535.

# Choose a key.
t6e8ece2a = 키를 선택하세요.

# Seconds, 0 to 3600 (0: none).
tc0567af7 = 초 단위, 0~3600 (0: 없음).

# A host cannot jump through itself.
t272071b9 = 호스트는 자기 자신을 경유할 수 없습니다.

# Jump hosts or a command: one of them, not both.
t1a129586 = 경유 호스트와 명령 중 하나만 사용할 수 있습니다.

# new key
t2aaac45a = 새 키

# the vault is not open
t97a4b927 = 보관함이 열려 있지 않음

# No key made: {e}
t4e14e42b = 키를 만들지 못함: { $e }

# A full path, such as /root/.ssh/id_ed25519.
ta80b048d = /root/.ssh/id_ed25519 같은 전체 경로.

# Its passphrase
t279e8bbb = 암호 문구

# That passphrase does not open it.
t05c6a9c1 = 이 암호 문구로는 열 수 없습니다.

# {path} is not an OpenSSH private key.
te16bf944 = { $path }은(는) OpenSSH 개인 키가 아닙니다.

# Not copied: {e}
t03370a6b = 복사되지 않음: { $e }

# Waiting for the password…
tc4be2aeb = 암호를 기다리는 중…

# Add to the vault
t236cfbb2 = 보관함에 추가

# Read as administrator
t44c7c72e = 관리자로 읽기

# Key file, read as administrator
t023daf07 = 관리자로 읽는 키 파일

# The system asks for an administrator's password, once. The key then goes into the vault as one of your own: from then on your vault keeps it, not the file's owner, and it syncs to your other devices.
tfd88dc14 = 시스템이 관리자 암호를 한 번 묻습니다. 그다음 키는 내 키로 보관함에 들어갑니다. 그때부터는 파일 소유자가 아니라 보관함이 키를 지키며, 다른 기기와 동기화됩니다.

# This host cannot be found in hosts.toml.
ta0e18527 = hosts.toml에서 이 호스트를 찾을 수 없습니다.

# You may connect to the hosts of {name}, not change them.
t90a5554d = { $name }의 호스트에 연결할 수는 있지만 변경할 수는 없습니다.

# This host's collection is no longer synced here.
tdd3d6aa3 = 이 호스트의 컬렉션은 더 이상 여기에서 동기화되지 않습니다.

# {name} copy
t0d616a81 = { $name } 사본

# Choose
t73c66160 = 선택

# Chosen here: the host is not asked which system it runs.
tcef39ba0 = 여기서 선택함: 호스트에 실행 중인 시스템을 묻지 않습니다.

# Automatic: {system}
td31d5fc9 = 자동: { $system }

# Seen on the host, which is asked again at most once a day.
tfafb596b = 호스트에서 확인함. 하루에 최대 한 번 다시 묻습니다.

# The host would not say which system it runs. It is asked again at most once a day.
t65649443 = 호스트가 실행 중인 시스템을 알려 주지 않았습니다. 하루에 최대 한 번 다시 묻습니다.

# Shows the system the host runs, once it has connected.
t1cc0e6ad = 연결되면 호스트에서 실행 중인 시스템을 표시합니다.

# Icon
t68e6cb10 = 아이콘

# Change
ta1de2fdd = 변경

# Systems
t39f411dd = 시스템

# Cloud
tc0821b1e = 클라우드

# Themes
tbf419633 = 테마

# No icon matches.
t23c804ac = 일치하는 아이콘이 없습니다.

# host name
t8465975e = 호스트 이름

# Reaches
t9a71395c = 대상

# Key
tcd1ac90c = 키

# Through
t2e38a41a = 경유

# Forwards
t5567756b = 포워딩

# It could not be read.
t54886f1b = 읽을 수 없습니다.

# From ~/.ssh/config
t85f5968b = ~/.ssh/config에서 가져옴

# Host from ~/.ssh/config
t6a7dc843 = ~/.ssh/config의 호스트

# shellwing reads this file but never writes to it. Edit it in your editor, or make a copy here to add a group, a theme, forwards or a saved password.
t509e342f = shellwing은 이 파일을 읽기만 하고 쓰지 않습니다. 편집기에서 편집하거나, 여기에 사본을 만들어 그룹, 테마, 포워딩, 저장된 비밀번호를 추가하세요.

# Open config file
t54ea8995 = 설정 파일 열기

# Copy to my hosts
t72c32fa6 = 내 호스트로 복사

# New host
t5c18d08d = 새 호스트

# Saved in hosts.toml
teae7befe = hosts.toml에 저장됨

# Alias for the command line
ted5013c8 = 명령줄 별칭

# Address
t700560f3 = 주소

# User
te0a63e12 = 사용자

# Sign in
t744be623 = 로그인

# {name} · in the vault · {kind}
tbf1c044e = { $name } · 보관함에 있음 · { $kind }

# Choose a key
t32d1fb40 = 키 선택

# {name}   in the vault · {kind}
ta6d50f9b = { $name }   보관함에 있음 · { $kind }

# Another key file…
t6f4497c1 = 다른 키 파일…

# Key file as administrator…
t7c2b0195 = 관리자로 키 파일 읽기…

# + Generate a key for this host
ta1a39e38 = + 이 호스트용 키 생성

# + Generate a key for {host}
t2065d130 = + { $host }용 키 생성

# the host
t39dac2c6 = 호스트

# {name} is new: {host} does not have it yet. Saving and installing signs in once another way (a password, say), then adds it.
t7ecf0d6d = { $name }은(는) 새 키이며 { $host }에는 아직 없습니다. 저장 및 설치 시 다른 방법(예: 비밀번호)으로 한 번 로그인한 뒤 키를 추가합니다.

# Save and install on {host}
t1707b1d3 = 저장하고 { $host }에 설치

# This key is in your own vault: the others with access to {name} cannot sign in with it. Choose a key file they have, a password, or the organization's certificates.
t123028f6 = 이 키는 내 보관함에 있습니다. { $name }에 접근 권한이 있는 다른 사용자는 이 키로 로그인할 수 없습니다. 그들이 가진 키 파일, 비밀번호 또는 조직의 인증서를 선택하세요.

# Tries the agent, then your keys in ~/.ssh and the vault, then asks for a password, like ssh.
t786a9bff = ssh와 마찬가지로 에이전트, ~/.ssh와 보관함의 키를 차례로 시도한 뒤 비밀번호를 묻습니다.

# Kept in the vault: no passphrase to ask for.
t74ee0f69 = 보관함에 보관됨: 암호 문구를 묻지 않습니다.

# Passphrase: asked for when needed, and can be saved in the vault.
tbdfc0bf6 = 암호 문구: 필요할 때 묻고, 보관함에 저장할 수 있습니다.

# Asked for when connecting, and can be saved in the vault.
ta6140863 = 연결할 때 묻고, 보관함에 저장할 수 있습니다.

# Uses the keys in your ssh-agent.
t3a4ba988 = ssh-agent의 키를 사용합니다.

# {name} (from the group)
t5d454f47 = { $name } (그룹 설정)

# Same as the group
t046bf19d = 그룹과 동일

# A certificate from the organization is tried first, before the way above.
t07c38387 = 조직의 인증서를 위 방법보다 먼저 시도합니다.

# + Add jump
t3f09cb93 = + 경유 호스트 추가

# Route
td7d630be = 경로

# Jump through, in order
tfc8a9b1f = 순서대로 경유

# Enter adds what you typed · Esc stops adding
ta13c2c20 = Enter: 입력한 항목 추가 · Esc: 추가 중지

# Or through a command
t7ba76a07 = 또는 명령을 통해

# Its input and output carry the connection, as ssh's ProxyCommand: %h, %p, %r and %n are the host, port, user and name. It runs on computers, not phones.
t011a46a2 = ssh의 ProxyCommand처럼 명령의 입출력이 연결을 전달합니다. %h, %p, %r, %n은 호스트, 포트, 사용자, 이름입니다. 컴퓨터에서 실행되며 휴대폰에서는 실행되지 않습니다.

# + Add forward
tcfdf6ef4 = + 포워딩 추가

# Port forwarding
tb033f949 = 포트 포워딩

# Set up every time this host connects.
t0d74aaf9 = 이 호스트에 연결할 때마다 설정됩니다.

# Sync
t89a71bba = 동기화

# Keep on this device only
t20b0191f = 이 기기에만 보관

# Not synced: other devices do not see this host.
t657130a6 = 동기화되지 않음: 다른 기기에는 이 호스트가 표시되지 않습니다.

# Synced with your other devices when sync is on.
tb80f1c8f = 동기화가 켜져 있으면 다른 기기와 동기화됩니다.

# {n} (this host only)
tb6562d26 = { $n } (이 호스트만)

# Organize
t6ddb17ec = 정리

# My hosts
tcb6506f0 = 내 호스트

# Saved in
tf3fe99c3 = 저장 위치

# Everybody with access to the collection sees it, end-to-end encrypted.
t4152ce3a = 컬렉션에 접근 권한이 있는 모든 사용자가 볼 수 있으며, 종단 간 암호화됩니다.

# Only you see it, on your devices.
t6f22a0a3 = 내 기기에서 나만 볼 수 있습니다.

# Saving moves it from {from} to {to}: it is deleted for everybody with access to {from}.
t4c0827d7 = 저장하면 { $from }에서 { $to }(으)로 이동합니다. { $from }에 접근 권한이 있는 모든 사용자에게서 삭제됩니다.

# Saving moves it from {from} to {to}.
taf4375c8 = 저장하면 { $from }에서 { $to }(으)로 이동합니다.

# In the collection {name}: everybody with access to it sees it.
t98d877a2 = 컬렉션 { $name }에 있음: 접근 권한이 있는 모든 사용자가 볼 수 있습니다.

# Tags
t76bda0c0 = 태그

# + New group…
t9d11ac85 = + 새 그룹…

# New group's name
t2e4cb82f = 새 그룹 이름

# Made when you save this host.
taf695c2c = 이 호스트를 저장할 때 만들어집니다.

# Shown on the tab and the pane border
t090fc8f1 = 탭과 창 테두리에 표시

# Favorite: listed first in the host list
t527b0c5e = 즐겨찾기: 호스트 목록 맨 위에 표시

# Terminal
t93c562d1 = 터미널

# Theme
t4eaf7c92 = 테마

# Run after connecting
t2b3c50ce = 연결 후 실행

# Typed into the shell once it is ready, after every connect and reconnect.
t2ac048fc = 연결 및 재연결할 때마다 셸이 준비되면 입력됩니다.

# App setting
t4e528c40 = 앱 설정

# Ask
t7cfd61b2 = 묻기

# Accept new
ta6e1de9b = 새 키 수락

# Strict
t6d561894 = 엄격

# Always
tad4bbd04 = 항상

# Never
tb2ff2b29 = 안 함

# none
tada7afdb = 없음

# {s} s
te78896af = { $s }초

# Advanced
t60f3de7b = 고급

# Unknown host key
t57114866 = 알 수 없는 호스트 키

# The app's setting is {app_key} now. A changed key is always refused.
t6669805b = 현재 앱 설정은 { $app_key }입니다. 변경된 키는 항상 거부됩니다.

# Session log
t54c8d181 = 세션 로그

# Always: each session is logged to a file from its start. Never: not even when the app logs every session. The app logs {logs} now.
t9ccf92c6 = 항상: 각 세션을 시작부터 파일에 기록합니다. 안 함: 앱이 모든 세션을 기록하더라도 기록하지 않습니다. 현재 앱의 기록 대상: { $logs }.

# every session
t4dbfb628 = 모든 세션

# Keepalive
t3d5b35a9 = 연결 유지

# Seconds between checks; 0: none. Empty: the app's setting ({app_alive}).
t66f5835d = 확인 간격(초), 0: 없음. 비워 두면 앱 설정({ $app_alive })을 따릅니다.

# Forward my agent to this host
t80664148 = 이 호스트로 에이전트 전달

# While you are connected, whoever is root on this host can sign in elsewhere with your keys too. Only for hosts you trust.
t741afb89 = 연결되어 있는 동안 이 호스트의 root 권한을 가진 사람은 누구나 내 키로 다른 곳에 로그인할 수 있습니다. 신뢰하는 호스트에서만 사용하세요.

# From this host you could then git push or ssh further with the keys on this computer; they are never copied there.
t01f5f399 = 그러면 이 호스트에서 이 컴퓨터의 키로 git push나 ssh를 할 수 있습니다. 키는 호스트에 복사되지 않습니다.

# X11 windows
td33b1f40 = X11 창

# As ~/.ssh/config
tff363503 = ~/.ssh/config 따름

# Untrusted
tb69519d9 = 신뢰 안 함

# Trusted
t102c70dc = 신뢰함

# Lets programs on the host open windows here, on an X server. Untrusted ones are kept from your other windows and keyboard; trusted ones are not, so only for hosts you trust.
t07477a92 = 호스트의 프로그램이 이곳의 X 서버에 창을 열 수 있게 합니다. 신뢰하지 않는 프로그램은 다른 창과 키보드에서 격리되지만, 신뢰하는 프로그램은 그렇지 않으므로 믿을 수 있는 호스트에만 사용하세요.

# Some fields need a look.
teaa35f1a = 일부 필드를 확인하세요.

# Delete {title} for everybody with access to {collection}?
t29fd2554 = { $collection }에 접근 권한이 있는 모든 사용자에게서 { $title }을(를) 삭제하시겠습니까?

# Delete {title} from hosts.toml?
t596a83da = hosts.toml에서 { $title }을(를) 삭제하시겠습니까?

# Duplicate
tfc330336 = 복제

# Save and connect
t83731197 = 저장 후 연결

# Command palette
td54729b1 = 명령 팔레트

# New tab
td3a5555a = 새 탭

# Close the pane
tc4b0686e = 창 닫기

# Split right
t7c661b21 = 오른쪽으로 분할

# Split down
t8ebf2909 = 아래로 분할

# Pane to the left
tbf1cdf5c = 왼쪽 창

# Pane to the right
tddc060a9 = 오른쪽 창

# Pane above
t842141d6 = 위쪽 창

# Pane below
t46005f86 = 아래쪽 창

# Next tab
tb7610e87 = 다음 탭

# Previous tab
t2908a747 = 이전 탭

# Go to tab 1–9
t412f3292 = 탭 1–9로 이동

# Every tab, by host
td3226d58 = 호스트별 전체 탭

# Host list
t2c78c1d9 = 호스트 목록

# Find in the pane
t9dcfe91c = 창에서 찾기

# Type in every pane
t5938c30b = 모든 창에 입력

# Settings
t4b058728 = 설정

# Next theme
t9f747e2d = 다음 테마

# Previous theme
t4c4139ed = 이전 테마

# Quit
tc7b3d356 = 종료

# Paste
tb34a0288 = 붙여넣기

# Larger text
t0acf4d25 = 글자 크게

# Smaller text
t3c9ae792 = 글자 작게

# Text at its set size
tfd1aa132 = 설정한 글자 크기로

# Scroll up a page
t3904cd21 = 한 페이지 위로 스크롤

# Scroll down a page
t6cd6ecda = 한 페이지 아래로 스크롤

# Back to the bottom
t8f497cc3 = 맨 아래로

# {key} alone is for typing: hold Cmd, Ctrl or Option with it.
ta81ce4ca = { $key }만 누르면 입력이 됩니다. Cmd, Ctrl 또는 Option을 함께 누르세요.

# {key} alone is for typing: hold Ctrl or Alt with it.
t834f7024 = { $key }만 누르면 입력이 됩니다. Ctrl 또는 Alt를 함께 누르세요.

# {key} belongs to the system: it never reaches Shellwing.
tcf75feb6 = { $key }은(는) 시스템이 사용합니다. Shellwing에는 전달되지 않습니다.

# {key} is {what}, which cannot be changed.
t01906ac3 = { $key }은(는) '{ $what }'에 쓰이며 변경할 수 없습니다.

# config.toml, [shortcuts]: no shortcut is named `{name}`.
t331b3467 = config.toml, [shortcuts]: `{ $name }`(이)라는 단축키가 없습니다.

# config.toml, [shortcuts] {name}: `{key}`: {error}
tb915b010 = config.toml, [shortcuts] { $name }: `{ $key }`: { $error }

# config.toml, [shortcuts] {name}: {why}
t71adda1f = config.toml, [shortcuts] { $name }: { $why }

# config.toml, [shortcuts]: `{key}` is given to both {kept} and {lost}; {kept} keeps it.
te833da37 = config.toml, [shortcuts]: `{ $key }`이(가) { $kept }과(와) { $lost }에 모두 지정되어 있습니다. { $kept }에 유지됩니다.

# config.toml, [shortcuts] {name}: `{key}` does not fit; only go_to_tab takes `digit` (1 to 9), and it takes nothing else.
ta357f31b = config.toml, [shortcuts] { $name }: `{ $key }`은(는) 쓸 수 없습니다. `digit`(1–9)은 go_to_tab에만 쓸 수 있고, go_to_tab에는 그 밖의 것을 쓸 수 없습니다.

# Import
t573e0af4 = 가져오기

# No hosts in it.
tbb05fee9 = 호스트가 없습니다.

# Looking for other SSH apps…
tb71f4415 = 다른 SSH 앱을 찾는 중…

# No other SSH app with hosts was found here.
tecba4271 = 호스트가 있는 다른 SSH 앱을 찾지 못했습니다.

# Import hosts
t956d1e67 = 호스트 가져오기

# Found on this computer
td811df9d = 이 컴퓨터에서 찾음

# Or a file another app exported
t9e7f0266 = 또는 다른 앱에서 내보낸 파일

# Choose a file or folder…
t379a2c2c = 파일 또는 폴더 선택…

# PuTTY or KiTTY .reg, MobaXterm .mxtsessions, SecureCRT's XML or Sessions folder, Xshell .xts or Sessions folder, Tabby's config.yaml, an ssh config, or CSV with a header.
tf846074b = PuTTY 또는 KiTTY의 .reg, MobaXterm의 .mxtsessions, SecureCRT의 XML 또는 Sessions 폴더, Xshell의 .xts 또는 Sessions 폴더, Tabby의 config.yaml, ssh config, 머리글이 있는 CSV.

# Passwords are not imported: a host asks for its own the first time, and offers to keep it in the vault.
t1b7a0685 = 비밀번호는 가져오지 않습니다. 각 호스트가 처음 접속할 때 비밀번호를 묻고 보관함에 저장할지 제안합니다.

# Import from {app}
tb591e273 = { $app }에서 가져오기

# {n} host checked, of {total}. | {n} hosts checked, of {total}.
t18f6360c = { $total }개 중 { $n }개 호스트 선택됨.

# {was} here is another host: named apart.
t3dd0ab4e = { $was }(이)라는 다른 호스트가 이미 있어 이름을 바꿨습니다.

# Already here as {name}.
t536acaec = 이미 { $name }(으)로 있습니다.

# Added: other hosts go through it.
te8d2ba16 = 추가됨: 다른 호스트가 이 호스트를 경유합니다.

# No group
t2721e1c1 = 그룹 없음

# {n} left out | {n} left out
t1e072c4b = { $n }개 제외됨

# This is not a file hosts can be imported from.
tad56c9e9 = 이 파일에서는 호스트를 가져올 수 없습니다.

# {app} keeps this file encrypted, so it cannot be read here.
t63a77bb5 = { $app }이(가) 이 파일을 암호화해 두어 여기서 읽을 수 없습니다.

# Cannot read it: {e}
t4fd94e68 = 읽을 수 없습니다: { $e }

# Its key is PuTTY's .ppk: convert it with puttygen (OpenSSH format) to sign in with it.
t484769a7 = 키가 PuTTY의 .ppk입니다. 로그인에 쓰려면 puttygen으로 OpenSSH 형식으로 변환하세요.

# Its key {name} is in {app}'s own store: export it there, then add it under Keys.
t09682d64 = 키 { $name }은(는) { $app }의 자체 저장소에 있습니다. 거기서 내보낸 뒤 키에 추가하세요.

# Its jump host {name} is not among the hosts: left out.
t00d9e5b4 = 경유 호스트 { $name }이(가) 호스트 목록에 없어 제외했습니다.

# {name}: not SSH ({protocol})
te0c47344 = { $name }: SSH 아님 ({ $protocol })

# {name}: no address
t9f701d25 = { $name }: 주소 없음

# Reading…
t6aad8485 = 읽는 중…

# Back
tc2954bc2 = 뒤로

# Import {n} host | Import {n} hosts
t040b2da6 = 호스트 { $n }개 가져오기

# Hide the password
te44ecfcb = 비밀번호 숨기기

# Show the password
t6d746fd8 = 비밀번호 표시

# Not read: the password was not given.
tf6b727a9 = 읽지 못함: 암호를 입력하지 않았습니다.

# Not read: the system did not allow it.
t0def7028 = 읽지 못함: 시스템이 허용하지 않았습니다.

# This system cannot ask for an administrator's password.
t8f851e9c = 이 시스템은 관리자 암호를 물을 수 없습니다.

# Not read: {why}
t9133669c = 읽지 못함: { $why }

# Ed25519 (recommended)
t7294b934 = Ed25519 (권장)

# A name, to tell your keys apart
t6c2bbece = 키를 구별할 이름

# Copied the public key.
t66ef7116 = 공개 키를 복사했습니다.

# Not renamed: {e}
t836adf69 = 이름을 바꾸지 못함: { $e }

# Servers that have its public key will not let it in from here any more, from any of your devices.
tf9cc53bc = 공개 키가 등록된 서버라도 이제 어느 기기에서도 이 키로 로그인할 수 없습니다.

# {hosts} sign in with it: they will try the other ways (the agent, ~/.ssh, a password) instead. Servers that have its public key keep it until you remove it there.
t20cb489a = { $hosts }은(는) 이 키로 로그인합니다. 삭제하면 대신 다른 방법(에이전트, ~/.ssh, 비밀번호)을 시도합니다. 공개 키는 서버에서 직접 제거할 때까지 서버에 남아 있습니다.

# Deleted {name}.
t0c7abd07 = { $name }을(를) 삭제했습니다.

# Not deleted: {e}
t12e9b880 = 삭제되지 않음: { $e }

# The two passphrases differ.
teb0402b1 = 두 암호 문구가 다릅니다.

# the key is not in the vault
t7ab0b044 = 키가 보관함에 없음

# the key does not read
t25447ed3 = 키를 읽을 수 없음

# Written to {path} and its .pub.
td30d7d74 = { $path } 및 해당 .pub 파일에 저장했습니다.

# Not written: {e}
t3ccd278a = 저장되지 않음: { $e }

# Cannot read {path}: {e}
t7b24cd24 = { $path }을(를) 읽을 수 없습니다: { $e }

# Saved the passphrase of {file_name}: it is not asked for again.
t181d393f = { $file_name }의 암호 문구를 저장했습니다. 다시 묻지 않습니다.

# Not saved: {e}
ta9354472 = 저장되지 않음: { $e }

# {name} is in the vault now, and syncs to your other devices.
td3d8b162 = 이제 { $name }이(가) 보관함에 있으며 다른 기기와 동기화됩니다.

# {name} is in the ssh-agent now, until it stops.
tf6d081d4 = 이제 { $name }이(가) ssh-agent에 있습니다. ssh-agent가 종료될 때까지 유지됩니다.

# Not added: {e}
t6ff07db9 = 추가되지 않음: { $e }

# {name} is out of the ssh-agent.
t5ed55b5e = { $name }을(를) ssh-agent에서 제거했습니다.

# Not removed: {e}
t7b4feb23 = 제거되지 않음: { $e }

# The key is not in the vault.
t16ca2ffe = 키가 보관함에 없습니다.

# Forgot the passphrase of {path}: it is asked for again.
t4b242af5 = { $path }의 저장된 암호 문구를 삭제했습니다. 다시 묻게 됩니다.

# Not forgotten: {e}
t0e3fb3a1 = 삭제되지 않음: { $e }

# not used by a host yet
t7a67a5ad = 아직 사용하는 호스트 없음

# used by {one}
tefe52e8f = { $one }에서 사용 중

# used by {a}, {b}
t72e17f0a = { $a }, { $b }에서 사용 중

# used by {n} host | used by {n} hosts
tb629858a = 호스트 { $n }개에서 사용 중

# Copy public key
tccf653ee = 공개 키 복사

# Install on…
t0dfc84df = 호스트에 설치…

# no passphrase
ta9025922 = 암호 문구 없음

# passphrase saved in the vault
t2c083e8e = 암호 문구가 보관함에 저장됨

# passphrase
t643fc8a5 = 암호 문구

# also in the vault
t867e5d66 = 보관함에도 있음

# the same key as {path}
t0e1c7d80 = { $path }과(와) 같은 키

# the same key as {name} in the vault
tdfa4ba60 = 보관함의 { $name }과(와) 같은 키

# only in the agent
t3c2bc198 = 에이전트에만 있음

# the agent's key
t7e7cc13c = 에이전트의 키

# (no comment)
t786863d8 = (주석 없음)

# Export to file…
t7b929ace = 파일로 내보내기…

# A passphrase, or none
t79f95085 = 암호 문구 (비워 두어도 됨)

# The passphrase again
tc3b3d2cc = 암호 문구 다시 입력

# Remove from ssh-agent
td745f8e9 = ssh-agent에서 제거

# Add to ssh-agent
t44341cdb = ssh-agent에 추가

# Copy to vault
t7ac5f049 = 보관함으로 복사

# Save its passphrase…
tf91e6d9a = 암호 문구 저장…

# Forget its saved passphrase
tc70cfa3b = 저장된 암호 문구 삭제

# Generate a key
t1824e4f6 = 키 생성

# Only for you, to tell your keys apart.
te5c40fac = 키를 구별하기 위한 이름이며, 나에게만 표시됩니다.

# Type
td155d06d = 유형

# Ed25519 is short, fast and taken by OpenSSH 6.5 and later. RSA for very old servers.
t4146388b = Ed25519는 짧고 빠르며 OpenSSH 6.5 이상에서 지원됩니다. 아주 오래된 서버에는 RSA를 사용하세요.

# Comment
t984f9ffe = 주석

# Written at the end of the public key: what a server's authorized_keys shows.
t2a1f71fd = 공개 키 끝에 기록되며, 서버의 authorized_keys에 표시되는 내용입니다.

# Kept in the vault, encrypted, and synced to your other devices, so it needs no passphrase. To use it with ssh or git too, export it to a file, with a passphrase if you like.
t504dc243 = 보관함에 암호화되어 보관되고 다른 기기와 동기화되므로 암호 문구가 필요 없습니다. ssh나 git에서도 사용하려면 파일로 내보내세요. 원하면 암호 문구를 설정할 수 있습니다.

# Generating…
t12235a6b = 생성하는 중…

# Generate
tc75562b2 = 생성

# {name} is ready
t17060a6b = { $name } 준비 완료

# A server lets this key in once its public key is in the server's ~/.ssh/authorized_keys. Install it on a host from here, or copy it into a web console (GitHub, GitLab, a cloud provider).
tb989d6aa = 서버의 ~/.ssh/authorized_keys에 공개 키가 등록되면 서버가 이 키로 로그인을 허용합니다. 여기에서 호스트에 설치하거나 웹 콘솔(GitHub, GitLab, 클라우드 제공업체)에 복사하세요.

# Public key
t9981f45f = 공개 키

# Done
t8dd31791 = 완료

# Install on a host…
ta8313af0 = 호스트에 설치…

# Import a key file as administrator
t74d1b96b = 관리자로 키 파일 가져오기

# Rename the key
t2c552c07 = 키 이름 바꾸기

# Rename
tc80631f3 = 이름 바꾸기

# Export {name}
t78124df8 = { $name } 내보내기

# Written as an OpenSSH key file, for ssh, git and other tools, with its .pub beside it. A passphrase locks the file; the key in the vault stays as it is.
teb4d5edb = ssh, git 등 다른 도구에서 쓸 수 있도록 OpenSSH 키 파일로 저장되며, .pub 파일이 함께 저장됩니다. 암호 문구를 설정하면 파일이 잠기며, 보관함의 키는 그대로 유지됩니다.

# Passphrase
t191a2dc5 = 암호 문구

# Again
t58fb56ef = 다시 입력

# Choose where…
t65990425 = 위치 선택…

# Unlock {path}
ta8940d72 = { $path } 잠금 해제

# This key file has a passphrase. Type it to copy the key into the vault, where it needs none; the file stays as it is.
tc1aba63d = 이 키 파일에는 암호 문구가 있습니다. 암호 문구를 입력하면 키가 보관함으로 복사되며, 보관함에서는 암호 문구가 필요 없습니다. 파일은 그대로 유지됩니다.

# This key file has a passphrase. Type it to hand the key to the ssh-agent; the file stays as it is.
td51093f3 = 이 키 파일에는 암호 문구가 있습니다. 암호 문구를 입력하면 키를 ssh-agent에 전달합니다. 파일은 그대로 유지됩니다.

# Save the passphrase of {path}
ta6e38b23 = { $path }의 암호 문구 저장

# Kept in the vault, encrypted, and synced: shellwing then signs in with this key without asking, here and on your other devices.
tf45d84f1 = 보관함에 암호화되어 보관되고 동기화됩니다. 이후 shellwing은 이 기기와 다른 기기에서 묻지 않고 이 키로 로그인합니다.

# Asking the agent…
tabb2eee4 = 에이전트에 요청하는 중…

# No agent, or it holds no keys.
tcad7e01e = 에이전트가 없거나 에이전트에 키가 없습니다.

# Keys
t602b32ed = 키

# Import key file…
t68acce01 = 키 파일 가져오기…

# As administrator…
t51b1ff28 = 관리자로…

# Generate key…
t0d000853 = 키 생성…

# Keys for signing in to servers. Keys you generate or import here are kept in the vault, encrypted, and sync to your other devices.
t9da1da72 = 서버 로그인에 사용하는 키입니다. 여기에서 생성하거나 가져온 키는 보관함에 암호화되어 보관되고 다른 기기와 동기화됩니다.

# The vault cannot be read: {p}
t650c9448 = 보관함을 읽을 수 없습니다: { $p }

# In the vault
ta13ebcfd = 보관함

# synced · used only by shellwing
t0714e99d = 동기화됨 · shellwing 전용

# None yet: generate one, or copy one of your key files here.
t95a0c0ba = 아직 없습니다. 키를 생성하거나 키 파일을 여기로 복사하세요.

# In ~/.ssh
t6420c141 = ~/.ssh

# key files on this computer, shared with ssh and git
t77dbc96f = 이 컴퓨터의 키 파일, ssh 및 git과 공유

# No key files.
t4c7991a8 = 키 파일이 없습니다.

# In ssh-agent
t98288f7c = ssh-agent

# offered first when connecting
tc83ab408 = 연결할 때 가장 먼저 사용

# Hosts set to Automatic try the agent, then ~/.ssh, then the vault, then ask for a password.
t0d28103e = 자동으로 설정된 호스트는 에이전트, ~/.ssh, 보관함 순서로 시도한 뒤 비밀번호를 묻습니다.

# Find a host, or type one to find hashed lines
te7877ac6 = 호스트 찾기 (해시된 줄은 호스트 이름을 정확히 입력)

# Cannot read known_hosts: {e}
t57b65f0a = known_hosts를 읽을 수 없습니다: { $e }

# Removed line {line}: the next connection to it asks about its key. The file as it was is known_hosts.old.
tcea0bcc6 = { $line }번 줄을 삭제했습니다. 다음에 연결할 때 해당 키를 다시 묻습니다. 이전 파일은 known_hosts.old입니다.

# No hosts yet: each one you trust is added here.
t72b46d71 = 아직 호스트가 없습니다. 신뢰한 호스트가 여기에 추가됩니다.

# None matches.
tc9b5b29c = 일치하는 항목이 없습니다.

# a hashed name
t87a3980c = 해시된 이름

# {typed} (hashed)
t63339ce3 = { $typed } (해시됨)

# {names} and {hashed} hashed
ta6fa2480 = { $names } 외 해시된 이름 { $hashed }개

# revoked
tb4e706f5 = 폐기됨

# certificate authority
t5299ff65 = 인증 기관

# {fingerprint} · line {line}
t25339948 = { $fingerprint } · { $line }번 줄

# Known hosts
tc951355f = 알려진 호스트

# Open known_hosts
t61ed7186 = known_hosts 열기

# The servers you trust, and their keys, from {path}: the same file ssh reads. A server showing another key is refused, and its pane says what changed. Removing one makes the next connection ask about it again.
tfb280692 = 신뢰하는 서버와 그 키 목록이며, ssh가 읽는 파일과 같은 { $path }에서 가져옵니다. 다른 키를 제시하는 서버는 거부되며, 해당 창에 변경 내용이 표시됩니다. 항목을 제거하면 다음 연결 시 다시 묻습니다.

# {n} key | {n} keys
tc219ff12 = 키 { $n }개

# Snippet library
t1212f75d = 스니펫 라이브러리

# Its tool (PostgreSQL)
tff6e50ee = 도구 (PostgreSQL)

# Its task (Backup)
t301e1817 = 작업 (백업)

# Both (PostgreSQL · Backup)
t116d70a6 = 둘 다 (PostgreSQL · 백업)

# Find a command: a tool, a task, a word…
tc13a8368 = 명령 찾기: 도구, 작업, 단어…

# The vault is locked: unlock it in the main window.
te327c98e = 보관함이 잠겨 있습니다. 기본 창에서 잠금을 해제하세요.

# {n} snippet added: run it from the palette. | {n} snippets added: run them from the palette.
t10cc86d5 =
    { $n ->
       *[other] 스니펫 { $n }개를 추가했습니다. 팔레트에서 실행하세요.
    }

# Every task
t27417099 = 모든 작업

# Not added yet
t18e34a9e = 아직 추가하지 않음

# Every tool
t72ff8f76 = 모든 도구

# Added
tb35c3185 = 추가됨

# Nothing here: try other words, or every task.
ta46c06a7 = 결과 없음: 다른 단어를 입력하거나 모든 작업에서 찾아보세요.

# Pick the {n} not added yet | Pick all {n} not added yet
tb7c21d1f =
    { $n ->
       *[other] 아직 추가하지 않은 { $n }개 모두 선택
    }

# Pick the {n} shown | Pick all {n} shown
tbaef77d7 =
    { $n ->
       *[other] 표시된 { $n }개 모두 선택
    }

# Makes changes
te471188d = 변경 작업

# Added ✓
t27d1ed36 = 추가됨 ✓

# Added ×{n}
t9e411fdf = 추가됨 ×{ $n }

# Click a command to see it, and adjust it before adding. Tick those to add.
t72e679a1 = 명령을 클릭하면 내용을 보고 추가하기 전에 조정할 수 있습니다. 추가할 명령에 체크하세요.

# Docs ↗
tffd1857b = 문서 ↗

# Options
t353e0d45 = 옵션

# Run with sudo
tf1d67ebb = sudo로 실행

# it needs root
t992a8383 = root 권한 필요

# Runs
t9a5f395b = 실행 위치

# On the host
t1842b6cb = 호스트에서

# In a Docker container: asks which
te04a8531 = Docker 컨테이너에서: 어느 컨테이너인지 묻기

# The files it reads or writes are the container's.
t33082a7c = 읽거나 쓰는 파일은 컨테이너의 파일입니다.

# None: it asks, or goes without
tfc99399b = 없음: 직접 묻거나 비밀번호 없이 진행

# It reads {var}: give it an environment that has it.
t1a1c7252 = { $var }을(를) 읽습니다. { $var }이(가) 있는 환경을 지정하세요.

# has {var}
t4d81af7a = { $var } 있음

# None yet: add one in Settings › Environments.
t769ef9f6 = 아직 없음: 설정 › 환경에서 추가하세요.

# Asked when it runs: {names}. Once added, it is yours: edit it in its window.
tfc64bf52 = 실행할 때 묻기: { $names }. 추가하면 내 스니펫이 되므로 해당 창에서 편집할 수 있습니다.

# It makes changes: added, it is typed and waits for you to press Enter.
t4d1e2e14 = 변경 작업입니다. 추가하면 입력만 되고 Enter를 누를 때까지 기다립니다.

# In your snippets once. | In your snippets {n} times.
t028f555a =
    { $n ->
       *[other] 내 스니펫에 { $n }번 추가됨.
    }

# {n} picked | {n} picked
tf375b5ad =
    { $n ->
       *[other] { $n }개 선택됨
    }

# Tick the commands to add; each becomes a snippet of your own.
t71ce4a51 = 추가할 명령에 체크하세요. 각 명령은 내 스니펫이 됩니다.

# Add {n} to my snippets | Add {n} to my snippets
t9489b24d =
    { $n ->
       *[other] 내 스니펫에 { $n }개 추가
    }

# Add to my snippets
tacccc61d = 내 스니펫에 추가

# File under
t7be2ad59 = 분류 기준

# No config directory to save to.
ta5f37ee4 = 저장할 설정 디렉터리가 없습니다.

# Theme `{want}` not found; using the default.
t1cda442a = `{ $want }` 테마를 찾을 수 없어 기본 테마를 사용합니다.

# {host} sets its own theme in hosts.toml; change it there.
tec1b7d01 = { $host }은(는) hosts.toml에서 자체 테마를 지정합니다. 그곳에서 변경하세요.

# Theme `{id}` not found.
tbae3cb18 = `{ $id }` 테마를 찾을 수 없습니다.

# Blue and slate
t35054fdd = 블루와 슬레이트

# Purple and pink
t6bae17ce = 퍼플과 핑크

# Green and teal
tfc91f0a1 = 그린과 틸

# Warm
t04a11b58 = 따뜻한 톤

# Gradient
t993c73c5 = 그라데이션

# Gradient, light
td685ec1b = 밝은 그라데이션

# Light, cool
tf5e42e16 = 밝은 차가운 톤

# Light, warm
tdd571ace = 밝은 따뜻한 톤

# Your themes
tb2e83d5c = 내 테마

# About shellwing
t884dc61f = shellwing 정보

# Settings…
t64d0d0b4 = 설정…

# Services
t63b30055 = 서비스

# Hide shellwing
t0b646e04 = shellwing 가리기

# Hide Others
tb1ea29d0 = 기타 가리기

# Show All
ta23c130f = 모두 보기

# Edit
tc2c76cb1 = 편집

# Cut
t58e25863 = 잘라내기

# Select All
tcd7e3b12 = 모두 선택

# Window
te78631fd = 윈도우

# Minimize
tf0ffec5d = 최소화

# Zoom
t62399752 = 확대/축소

# Help
tb89df01a = 도움말

# shellwing Website
t2900a847 = shellwing 웹사이트

# Image from {host}
t4b45629c = { $host }의 이미지

# Loading the image…
t457184d7 = 이미지를 불러오는 중…

# Image not synced yet
tf2f8e6ad = 이미지가 아직 동기화되지 않음

# The image cannot be shown
teac0ac18 = 이미지를 표시할 수 없음

# The pasted image
t10124f90 = 붙여 넣은 이미지

# {name} is too large to be an image here.
t6bd6209b = { $name }은(는) 여기서 이미지로 쓰기에 너무 큽니다.

# {name} cannot be read: {e}
teff3eb8d = { $name }을(를) 읽을 수 없습니다: { $e }

# {name} is not an image that can be read.
t53d0e31f = { $name }은(는) 읽을 수 있는 이미지가 아닙니다.

# {name} is too large an image ({width} × {height}).
tad4a609d = { $name }은(는) 너무 큰 이미지입니다({ $width } × { $height }).

# {host} is on a private network: its image was not downloaded.
tf2d8cf64 = { $host }은(는) 사설 네트워크에 있어 이미지를 내려받지 않았습니다.

# {name} could not be downloaded: {e}
t66ad539b = { $name }을(를) 내려받을 수 없습니다: { $e }

# New note
t788c7123 = 새 노트

# Title
t24d471a9 = 제목

# No category
t44662d06 = 카테고리 없음

# Write here; Markdown shows as you type.
t117b6c23 = 여기에 작성하세요. Markdown은 입력하는 대로 표시됩니다.

# Copy Image
tf77eb889 = 이미지 복사

# Save Image As…
t4504c6b5 = 이미지를 다른 이름으로 저장…

# It is not in the vault any more.
td11af590 = 더 이상 보관함에 없습니다.

# Images show in Markdown notes; this note is plain text.
tb31ba949 = 이미지는 Markdown 노트에서 표시됩니다. 이 노트는 일반 텍스트입니다.

# Images go in while the note is edited.
t6f2c9191 = 이미지는 노트를 편집하는 동안 넣을 수 있습니다.

# shellwing downloads them from {hosts}, which learn your address. They are then kept in the vault, encrypted, and the links in the note are replaced.
t4f35c5e2 = shellwing은 { $hosts }에서 이미지를 내려받으며, 이 서버들은 사용자의 주소를 알게 됩니다. 이미지는 암호화되어 보관함에 저장되고 노트의 링크는 바뀝니다.

# Some come over plain http: they could be altered on the way.
tfe0055bd = 일부는 암호화되지 않은 http로 오므로 도중에 변조될 수 있습니다.

# Download the note's image from the web? | Download the note's {n} images from the web?
t81c8cf06 =
    { $n ->
       *[other] 노트의 이미지 { $n }개를 웹에서 내려받을까요?
    }

# Export
te86349d3 = 내보내기

# Export the note?
t3fc8daf1 = 노트를 내보낼까요?

# The note and its images are written as files, not encrypted: anyone who can read the folder can read them.
t599b6331 = 노트와 이미지는 암호화되지 않은 파일로 기록됩니다. 폴더를 읽을 수 있는 사람은 누구나 읽을 수 있습니다.

# Exported without an image not synced yet. | Exported without {n} images not synced yet.
t9b7fcb65 =
    { $n ->
       *[other] 아직 동기화되지 않은 이미지 { $n }개를 빼고 내보냈습니다.
    }

# Not exported: {e}
t9d93dffa = 내보내지 못함: { $e }

# Insert
t0f317948 = 삽입

# this note
t4545c373 = 이 노트

# It goes from the vault, and from your other devices once they sync.
t3c6666da = 보관함에서 삭제되며, 다른 기기에서도 동기화되면 삭제됩니다.

# The vault's passphrase
tb66334ea = 보관함 암호 문구

# Wrong passphrase.
t2ebec270 = 암호 문구가 틀렸습니다.

# For a host ▾
tfa622581 = 호스트 지정 ▾

# No hosts yet.
t71734b03 = 아직 호스트가 없습니다.

# Saving…
tbd79b37d = 저장 중…

# Saved
t8a6979e4 = 저장됨

# Plain text
tb7fc0ade = 일반 텍스트

# Preview
tfdda4cf7 = 미리 보기

# Sensitive
tf603feef = 민감 정보

# Show to AI
t2c763301 = AI에 표시

# Download Image | Download {n} Images
t2594894c =
    { $n ->
       *[other] 이미지 { $n }개 내려받기
    }

# Export…
tc8865b2d = 내보내기…

# Sensitive: its text shows once it is you.
tb81fab1b = 민감 정보: 본인 확인 후 텍스트가 표시됩니다.

# Show the text
t0ff690fe = 텍스트 표시

# Confirm it is you in the system's prompt…
t3ab56316 = 시스템 대화 상자에서 본인임을 확인하세요…

# No passphrase guards the vault, so anyone at this device can show it.
t41e36c52 = 보관함을 보호하는 암호 문구가 없어 이 기기를 쓰는 누구나 볼 수 있습니다.

# Insert into {pane}
t3d5eaffc = { $pane }에 삽입

# No shell to insert into
t825e7370 = 삽입할 셸이 없습니다

# Insert Image…
t012e861b = 이미지 삽입…

# Copy as Markdown
t944799cd = Markdown으로 복사

# Turn into
t10726570 = 변환

# Text
t3e142d5e = 텍스트

# Heading 1
ta590c41a = 제목 1

# Heading 2
ta490c287 = 제목 2

# Heading 3
ta390c0f4 = 제목 3

# Bulleted list
t1721be78 = 글머리 기호 목록

# Numbered list
t910847bb = 번호 목록

# To-do
t082e6fd6 = 할 일

# Quote
t5abe5677 = 인용

# Callout
t10591ec3 = 콜아웃

# Code block
t3026e515 = 코드 블록

# Insert row above
t2f1931cd = 위에 행 삽입

# Insert row below
t870e8f41 = 아래에 행 삽입

# Duplicate row
te898fcce = 행 복제

# Insert column left
tb49d3fc3 = 왼쪽에 열 삽입

# Insert column right
t60f12dcc = 오른쪽에 열 삽입

# Align left
tbdd22217 = 왼쪽 정렬

# Align center
t76127b0f = 가운데 정렬

# Align right
t1a76ce88 = 오른쪽 정렬

# Grid style
t531d1674 = 격자 스타일

# Striped style
t10b52f0d = 줄무늬 스타일

# Header style
te7eb6c45 = 머리글 스타일

# Minimal style
t70f1e7d5 = 최소 스타일

# Delete row
t33de1b52 = 행 삭제

# Delete column
tea682d34 = 열 삭제

# Delete table
t29ccb392 = 표 삭제

# Untitled note
t4ce277c4 = 제목 없는 노트

# Recent
t50e888fe = 최근

# Snippets
t648fcbf7 = 스니펫

# Environments
t273b1ccb = 환경

# Config files
t16261310 = 설정 파일

# Notes
t0ff01b6a = 노트

# Actions
te65fb504 = 작업

# Find a host, or type user@host
t18f005c7 = 호스트 찾기 또는 user@host 입력

# Find a saved password or passphrase
t8452d3bc = 저장된 비밀번호 또는 암호 문구 찾기

# Find a theme
ta5e61028 = 테마 찾기

# Connect
tdb89a899 = 연결

# Connect to {typed}
t51c5c888 = { $typed }에 연결

# a new address; a Host block in ~/.ssh/config applies
t69b58e6c = 새 주소, ~/.ssh/config의 Host 블록이 적용됨

# {n} more in the snippet library… | {n} more in the snippet library…
t51d15edf =
    { $n ->
       *[other] 스니펫 라이브러리에 { $n }개 더…
    }

# Enter again to forget
t850e9777 = 삭제하려면 Enter를 한 번 더 누르세요

# Nothing matches.
tf8e003c3 = 일치하는 항목이 없습니다.

# ↑↓ move   Tab next group   Enter go to   {new_tab} new tab   Esc close   type > for actions only
tb494b680 = ↑↓ 이동   Tab 다음 그룹   Enter 열기   { $new_tab } 새 탭   Esc 닫기   > 입력 시 작업만 표시

# ↑↓ preview   Enter keep   Esc go back
t60259b3c = ↑↓ 미리 보기   Enter 적용   Esc 돌아가기

# ↑↓ move   Enter twice forget   Esc close   secrets are never shown
tbc202ae0 = ↑↓ 이동   Enter 두 번: 삭제   Esc 닫기   비밀 값은 표시되지 않음

# Enter copies   Esc close
t39061ccf = Enter 복사   Esc 닫기

# Enter answers   Esc cancels
tbfdc091c = Enter 응답   Esc 취소

# ↑↓ move   Enter choose   Esc cancel
te39c67c2 = ↑↓ 이동   Enter 선택   Esc 취소

# Find hosts
t1f19b271 = 호스트 찾기

# sudo password
t6f1147fd = sudo 비밀번호

# Run on hosts
t20ee87e4 = 호스트에서 실행

# Choose at least one host.
t98a361a0 = 호스트를 하나 이상 선택하세요.

# Type a command or a script first.
tc08b2b46 = 먼저 명령 또는 스크립트를 입력하세요.

# The script is larger than {kb} KB.
t3c583c57 = 스크립트가 { $kb }KB보다 큽니다.

# none chosen
t23b63bc7 = 선택 없음

# {picked} of {all}
tb6c0f13d = { $picked }/{ $all }

# No hosts yet: add one in the host list.
tb1cb1380 = 아직 호스트가 없습니다. 호스트 목록에서 추가하세요.

# chosen
t88efc3c3 = 직접 선택

# from #!
te59619bf = #!에서

# default
t933b5bde = 기본값

# Command or script
t9263b49e = 명령 또는 스크립트

# Open file…
teb1476db = 파일 열기…

# From a snippet…
t5b2e9f81 = 스니펫에서…

# From the first line
t4eea1d86 = 첫 줄에서

# No snippets yet.
ta1f34f58 = 아직 스니펫이 없습니다.

# At most
tc4220f87 = 한 번에 최대

# at once
t73078e59 = 개씩

# Give up after
t72dfc173 = 중단까지

# seconds
t66b6cdea = 초

# One host first, the rest when you say
t2dc320ca = 먼저 호스트 하나에서 실행하고, 나머지는 지시할 때

# Cmd+Enter runs
tc5c50a00 = Cmd+Enter로 실행

# Ctrl+Enter runs
t1e0dc7f1 = Ctrl+Enter로 실행

# Run
t8d57e66a = 실행

# Run on {n} host | Run on {n} hosts
t9f3562b2 =
    { $n ->
       *[other] 호스트 { $n }개에서 실행
    }

# Run it on {first} first, then the other {n}?
tdeeed76d = 먼저 { $first }에서 실행한 다음 나머지 { $n }개에서 실행하시겠습니까?

# Run it on {n} host? | Run it on {n} hosts?
t15434ee6 =
    { $n ->
       *[other] 호스트 { $n }개에서 실행하시겠습니까?
    }

# {interpreter}, {n} line | {interpreter}, {n} lines
t8077e5da =
    { $n ->
       *[other] { $interpreter }, { $n }줄
    }

# signing in to {n} of {all}…
t6d7d8e5a = { $all }개 중 { $n }개에 로그인하는 중…

# {n} of {all} signed in
t11ab0d58 = { $all }개 중 { $n }개 로그인됨

# at most {n} at once
td03e9105 = 한 번에 최대 { $n }개

# Signing in: asked now, once
t41418846 = 로그인: 지금 한 번만 묻습니다

# {target}'s password, again: that one was refused
t39e81801 = { $target }의 비밀번호, 다시 입력: 이전 비밀번호가 거부되었습니다

# {target}'s password
t8989af6d = { $target }의 비밀번호

# The passphrase of {key}
tb9a076ee = { $key }의 암호 문구

# A host key never seen before: {algorithm} {fingerprint}
t064ebede = 처음 보는 호스트 키: { $algorithm } { $fingerprint }

# Leave it out
taaff8ec9 = 제외하기

# Trust it
tf80adc72 = 신뢰하기

# OK
t85e4b82f = 확인

# {host} is left out: {why}
ta0fb8060 = { $host }은(는) 제외되었습니다: { $why }

# sudo password, for every host
tf9f4ad8f = sudo 비밀번호 (모든 호스트 공통)

# The same on every host
t09beea56 = 모든 호스트에서 동일

# The script uses sudo: the password goes to each host with it, for sudo there to read, never on a command line, in a file or in what is shown. It is forgotten once the run starts.
t893beb5f = 스크립트가 sudo를 사용합니다. 비밀번호는 스크립트와 함께 각 호스트로 전달되어 그곳의 sudo가 읽으며, 명령줄이나 파일, 화면에 표시되는 내용에는 절대 들어가지 않습니다. 실행이 시작되면 삭제됩니다.

# Run on {host}
t53629f2b = { $host }에서 실행

# started {when}
t0addf546 = { $when } 시작

# ran at {when}
tc1949fbd = { $when } 실행

# Again on the {n} that failed | Again on the {n} that failed
t40c7552d =
    { $n ->
       *[other] 실패한 { $n }개에서 다시 실행
    }

# Run again
t7e879b86 = 다시 실행

# {n} ok
t230daddb = { $n }개 성공

# {n} failed
t747c50a8 = { $n }개 실패

# {n} to go
t9b6bf176 = { $n }개 남음

# {n} stopped
td3275eca = { $n }개 중지됨

# By output
t58a5f0b1 = 출력별

# By host
ta32dd06e = 호스트별

# The first host is done. The other {n} wait for you.
tdc76953e = 첫 번째 호스트가 끝났습니다. 나머지 { $n }개는 지시를 기다립니다.

# Run on the other {n} | Run on the other {n}
t4cc1f343 =
    { $n ->
       *[other] 나머지 { $n }개에서 실행
    }

# Still going
t1099eee7 = 아직 실행 중

# Stopped before they ended
t0c0b45b9 = 끝나기 전에 중지됨

# It printed more than {mb} MB: the rest is not kept.
t3b5e54ea = { $mb }MB 넘게 출력하여 나머지는 보관하지 않습니다.

# Open a tab
t85019429 = 탭 열기

# Given up on after {s} seconds.
tf245d128 = { $s }초 후 중단했습니다.

# sudo did not take the password
tb2c3fb01 = sudo가 비밀번호를 받아들이지 않았습니다

# sudo asked for a password
t31a388e9 = sudo가 비밀번호를 물었습니다

# did not connect
t7efff279 = 연결 실패

# given up on
t4eec5298 = 중단됨

# signing in
t727e0a33 = 로그인 중

# asks something
tf96d1b57 = 입력 필요

# signed in
t1a42c214 = 로그인됨

# left out
t73aeedd4 = 제외됨

# waiting
teeda06a8 = 대기 중

# sudo refused
tdd8b1f54 = sudo 거부

# sudo takes no askpass
teac38fc7 = sudo가 askpass를 받지 않음

# An old sudo-rs: the password cannot reach it. The host's classic sudo takes it.
tb15d7c10 = 오래된 sudo-rs: 비밀번호를 전달할 수 없습니다. 호스트의 기존 sudo는 받습니다.

# What each host says shows here, grouped by output.
taede9a2c = 각 호스트의 출력이 같은 출력끼리 묶여 여기에 표시됩니다.

# It runs as ssh host 'command' would, with no terminal, read whole before it starts, so nothing in it reads the rest of it. sudo's password is asked once, before it runs; anything else that asks (a y/n) gets no answer.
t82319ee2 = ssh host 'command'처럼 터미널 없이 실행되며, 시작하기 전에 전체를 읽어 들이므로 그 안의 어떤 명령도 나머지 부분을 읽지 않습니다. sudo 비밀번호는 실행 전에 한 번 묻습니다. 그 밖에 묻는 것(y/n 등)에는 응답하지 않습니다.

# About
t58e096de = 정보

# © {year} HivePaaS. The shellwing name and logo are trademarks of HivePaaS.
ta956e96f = © { $year } HivePaaS. shellwing 이름과 로고는 HivePaaS의 상표입니다.

# A native SSH client for Linux, macOS and Windows.
t182e3bec = Linux, macOS, Windows용 네이티브 SSH 클라이언트.

# Version {version} · {os} {arch}
t6bead5ae = 버전 { $version } · { $os } { $arch }

# Copy version info
t3d37483c = 버전 정보 복사

# Copied: {info}
t183c7f9f = 복사함: { $info }

# Updates
t483075a5 = 업데이트

# The App Store keeps shellwing up to date.
tdd0bcfd9 = App Store가 shellwing을 최신 상태로 유지합니다.

# Rate shellwing
t6ed327fe = shellwing 평가하기

# This build has no release keys, so it cannot tell of updates.
t378182cb = 이 빌드에는 릴리스 키가 없어 업데이트를 알릴 수 없습니다.

# shellwing {version} is ready
t3f4cfe3f = shellwing { $version } 준비 완료

# It is installed when you quit, or now with Restart.
t6fecac86 = 종료할 때 설치되며, 다시 시작을 누르면 지금 설치됩니다.

# Restart now
t54001a7c = 지금 다시 시작

# shellwing {version}
tfc977e10 = shellwing { $version }

# Looking for a newer version…
tf1905fe9 = 새 버전을 확인하는 중…

# shellwing {version} is out
t5b33836c = shellwing { $version } 출시

# Run these in a terminal. They check the download against the signed list of releases, and sudo asks for your password.
t98b9753c = 터미널에서 이 명령을 실행하세요. 서명된 릴리스 목록과 대조해 다운로드를 확인하며, sudo가 비밀번호를 묻습니다.

# Copied.
t53842cb1 = 복사했습니다.

# Open in a local terminal
t556d080c = 로컬 터미널에서 열기

# Skip this version
t2c33d756 = 이 버전 건너뛰기

# How to update
t3603428f = 업데이트 방법

# Download and install
t1a99173f = 다운로드 및 설치

# {by} updates it: {command}
tdf2cab9c = { $by }에서 업데이트합니다: { $command }

# {by} updates it.
t84b27295 = { $by }에서 업데이트합니다.

# It is downloaded and checked, then installed when you quit.
tb46c0678 = 다운로드하고 확인한 뒤, 종료할 때 설치합니다.

# Download the package for your system, and install it with {tool}.
tb4036d6e = 시스템에 맞는 패키지를 다운로드한 뒤 { $tool }(으)로 설치하세요.

# Download it, and install it in place of this one.
t39312eae = 다운로드한 뒤 현재 버전 대신 설치하세요.

# The download failed: {why}
t5e96c075 = 다운로드 실패: { $why }

# The last look failed: {why}
td122a092 = 마지막 확인에 실패했습니다: { $why }

# Up to date (looked {when}).
t4665ef60 = 최신 버전입니다({ $when } 확인).

# Not looked yet.
t5a3ba058 = 아직 확인하지 않았습니다.

# This is a beta: you are told of newer betas, and of the release that follows them.
t1d6a96bc = 베타 버전입니다: 새 베타 버전과 그 뒤에 나오는 정식 버전의 알림을 받습니다.

# This is a release: you are told of newer releases, not of betas.
t9d2d8250 = 정식 버전입니다: 새 정식 버전의 알림을 받으며, 베타 버전 알림은 받지 않습니다.

# Check now
t4f0e0677 = 지금 확인

# Look for updates once a day
tcc27ace1 = 하루에 한 번 업데이트 확인

# It reads the list of releases from GitHub, and believes it only when its signatures verify. Nothing is downloaded or installed without you.
t258cdfd9 = GitHub에서 릴리스 목록을 읽고, 서명이 검증될 때만 신뢰합니다. 사용자 동의 없이는 아무것도 다운로드하거나 설치하지 않습니다.

# Visit shellwing.app
t1d2ed540 = shellwing.app 방문

# Report a problem
t7b1728e7 = 문제 신고

# Release notes
tc52ab62f = 릴리스 노트

# Open source
ta04619ce = 오픈 소스

# shellwing is free and open source, under the GPL-3.0-or-later license. Read the code, build it yourself, report a problem or send a fix.
tcde8081b = shellwing은 GPL-3.0-or-later 라이선스의 무료 오픈 소스 소프트웨어입니다. 코드를 읽고, 직접 빌드하고, 문제를 신고하거나 수정 사항을 보내 주세요.

# A native HTTP(S) debugging proxy that keeps up with big sessions.
t86e5ad3e = 큰 세션도 거뜬히 처리하는 네이티브 HTTP(S) 디버깅 프록시.

# See, pause and change every request your apps make: mobile and desktop apps, servers and AI agents.
tb382bdc2 = 앱이 보내는 모든 요청을 보고, 멈추고, 바꾸세요. 모바일·데스크톱 앱, 서버, AI 에이전트까지.

# Visit tracewing.app
t4668641f = tracewing.app 방문

# A file archiver that puts every core to work and opens archives safely.
t5d2a9fa0 = 모든 코어를 활용하고 압축 파일을 안전하게 여는 파일 압축 프로그램.

# ZIP, 7z, RAR, tar and more, on macOS, Windows and Linux.
tc05c7ec9 = ZIP, 7z, RAR, tar 등. macOS, Windows, Linux 지원.

# Visit packwing.app
t11cbc28f = packwing.app 방문

# From the same author
te0bcddcb = 같은 개발자의 앱

# Open source · Apache-2.0
tf33a768c = 오픈 소스 · Apache-2.0

# A self-hosted platform for your apps, built on Docker Swarm
t92f3d8ce = Docker Swarm 기반의 셀프 호스팅 앱 플랫폼

# On your servers
te5da903f = 내 서버에서

# Deploy from Git or a Docker image, with domains and automatic TLS, logs, metrics and scaling across a cluster.
t1671a837 = Git이나 Docker 이미지로 배포하고, 도메인과 자동 TLS, 로그, 메트릭, 클러스터 전체 확장까지 제공합니다.

# On your own computer
t75086b1c = 내 컴퓨터에서

# Install it on your own computer in place of Docker Desktop or Portainer, and still get full app management on top.
te7416212 = Docker Desktop이나 Portainer 대신 내 컴퓨터에 설치해도, 완전한 앱 관리 기능을 그대로 쓸 수 있습니다.

# 300+ one-click apps
t6a770b0a = 원클릭 앱 300개 이상

# Deploy on push
tb0bfc3e9 = push 시 자동 배포

# Pull request previews
t4e4180fc = 풀 리퀘스트 미리보기

# Automatic TLS
t9e9776ed = 자동 TLS

# Live logs and metrics
tebe3a172 = 실시간 로그와 메트릭

# Functions
t69d796ee = Functions

# Visit hivepaas.com
t0632975a = hivepaas.com 방문

# You might also like HivePaaS, from the same author: an open-source, self-hosted alternative to Heroku, Render and Coolify.
t1f5d9e97 = 이런 앱은 어떠세요? 같은 개발자가 만든 HivePaaS는 Heroku, Render, Coolify를 대체하는 오픈 소스 셀프 호스팅 솔루션입니다.

# Press a digit from 1 to 9 with the keys to hold, such as {example}: the digit picks the tab.
t78f1fce3 = 누르고 있을 키와 함께 1–9 숫자를 누르세요(예: { $example }). 숫자로 탭을 고릅니다.

# Reset
t0ac8a560 = 초기화

# Every shortcut back to its own keys?
t0990da9d = 모든 단축키를 기본 키로 되돌릴까요?

# Reset all
t3c3d9373 = 모두 초기화

# Keyboard
t27d1a714 = 키보드

# Window shortcuts never reach the remote host. Click a key to change it and press the new one (Esc stops); + gives a shortcut one more key, × takes one away. They are kept in config.toml, under [shortcuts].
t1bbd6fbd = 앱 단축키는 원격 호스트로 전달되지 않습니다. 키를 클릭한 뒤 새 키를 누르면 바뀝니다(Esc로 중단). +는 단축키에 키를 하나 더하고, ×는 하나 뺍니다. config.toml의 [shortcuts]에 보관됩니다.

# In a pane, cannot be changed
t8cb028d3 = 창 안에서 (변경 불가)

# Use it anyway
t52386b1a = 그래도 사용

# Swap
te519d36e = 맞바꾸기

# {key} is {what}'s. Swap: {what} gets {old}.
t6f1711d7 = { $key }은(는) '{ $what }'에 지정되어 있습니다. 맞바꾸기: '{ $what }'에는 { $old }이(가) 지정됩니다.

# Move it here
t8c848ead = 여기로 옮기기

# {key} is {what}'s. Move it here: {what} loses it.
t010b909d = { $key }은(는) '{ $what }'에 지정되어 있습니다. 여기로 옮기기: '{ $what }'에서는 { $key }이(가) 빠집니다.

# Programs in the terminal use {key} (as Ctrl+R searches the shell's history, Alt+B goes back a word): taken here, they never get it.
t13aa6dfa = 터미널의 프로그램은 { $key }을(를) 사용합니다(예: Ctrl+R은 셸 기록 검색, Alt+B는 한 단어 뒤로 이동). 여기서 지정하면 프로그램에는 전달되지 않습니다.

# Press keys…
t2b545ab4 = 키를 누르세요…

# License
t38e70ee4 = 라이선스

# Plus, monthly, from the App Store
tbaef90af = Plus, 월간, App Store

# Plus, yearly, from the App Store
t0c9b32d6 = Plus, 연간, App Store

# Renews {day}
t83e9c94f = { $day }에 갱신

# Ends {day}
t34a7f3d3 = { $day }에 종료

# Current
tb3d0c37a = 사용 중

# Your subscription
t28aa1e33 = 내 구독

# Manage Subscription
t11820d57 = 구독 관리

# Your other devices
t347df3d7 = 다른 기기

# Link the subscription to an account on the portal, in your browser: its key then works in shellwing on your other devices, and renews with the subscription. Only the App Store's record of the subscription is sent.
tde84d8f9 = 브라우저에서 구독을 포털 계정에 연결하면, 그 키를 다른 기기의 shellwing에서도 쓸 수 있고 구독과 함께 갱신됩니다. App Store의 구독 기록만 전송됩니다.

# Use Plus on your other devices
tecf0e2cd = 다른 기기에서 Plus 사용

# Not linked: {why}
taa104503 = 연결되지 않음: { $why }

# {yearly} a year, or {monthly} a month
t4341aaa0 = 연 { $yearly } 또는 월 { $monthly }

# Not sold in your country's App Store
t589a9b3c = 해당 국가의 App Store에서는 판매하지 않습니다

# Subscribe for a year
tbd520104 = 1년 구독하기

# Subscribe for a month
tf3cf4d6d = 1개월 구독하기

# Waiting for approval: Plus is yours once it is given.
t1916aaf7 = 승인 대기 중: 승인되면 Plus를 사용할 수 있습니다.

# The App Store found no subscription of yours to restore.
ta4460358 = App Store에서 복원할 구독을 찾지 못했습니다.

# The App Store said: {why}
t63db2287 = App Store 응답: { $why }

# Plans
t88c56053 = 요금제

# Coming soon
t91ee7fb9 = 곧 출시

# Restore Purchases
t8ade61c5 = 구입 내역 복원

# Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your iPhone counts here too.
t92e6e85d = Apple 계정으로 결제되며, App Store에서 취소할 때까지 갱신됩니다. iPhone에서 구입한 Plus도 여기서 사용할 수 있습니다.

# shellwing {plan}, a trial
tba91ceb2 = shellwing { $plan } 체험판

# shellwing {plan}
t1473b1a3 = shellwing { $plan }

# Your key
tef1ffe45 = 내 라이선스 키

# Issued to
t44ef5cad = 발급 대상

# Valid
td2661011 = 유효 기간

# Seats
t8f706321 = 사용자 수

# Manage subscription
ta4d53e37 = 구독 관리

# Asking for a newer key…
t4f3129ec = 새 키를 요청하는 중…

# The last refresh failed: {why}
t983c8222 = 마지막 새로 고침 실패: { $why }

# Ask for a newer key once a day
te0f1a844 = 하루에 한 번 새 키 요청

# It sends the key alone to the portal it came from, so that a renewal, a change of plan or a cancel reaches this device within a day. Off, the key lasts to its end.
tea0c1e7d = 키만 발급처 포털로 보내므로, 갱신, 요금제 변경, 해지가 하루 안에 이 기기에 반영됩니다. 끄면 키는 만료될 때까지 유효합니다.

# $1.99 a month, or $19.99 a year
t2b071dec = 월 $1.99 또는 연 $19.99

# Or try it free for 14 days, once, from the same page.
tc858f7b6 = 또는 같은 페이지에서 14일 무료 체험을 한 번 할 수 있습니다.

# Enter a key
tcff591bd = 키 입력

# The key was emailed to you, and is on your account's page. Paste it whole: line breaks do not matter. It stays on this device: each of yours takes it once.
td0b781e2 = 키는 이메일로 받으셨으며 계정 페이지에도 있습니다. 줄바꿈은 상관없으니 전체를 붙여넣으세요. 키는 이 기기에만 보관되며, 기기마다 한 번씩 입력합니다.

# Activate
t3b8f0190 = 활성화

# Open the vault to keep a key on this device.
t72582353 = 이 기기에 키를 보관하려면 보관함을 여세요.

# Paste your license key first.
t3a7a91f5 = 먼저 라이선스 키를 붙여넣으세요.

# General
t5561fd0b = 일반

# Appearance
t31018b9f = 모양

# SSH and security
t699a801a = SSH 및 보안

# Vault
td432914f = 보관함

# AI
t23d5135f = AI

# Off Apple devices, iCloud asks more: you sign in to your Apple ID in the browser, with its password and code, and again whenever Apple ends the sign-in. It syncs slower than on a Mac or iPhone, and a first sync of a big vault takes minutes.
t607f81d5 = Apple 기기가 아닌 곳에서는 iCloud가 더 많은 것을 요구합니다. 브라우저에서 Apple 계정에 암호와 코드로 로그인해야 하고, Apple이 로그인을 끝낼 때마다 다시 로그인해야 합니다. Mac이나 iPhone보다 동기화가 느리고, 큰 보관함의 첫 동기화에는 몇 분이 걸립니다.

# Its password (an app password, where it has them)
t22e462e2 = 비밀번호 (앱 비밀번호를 지원하면 앱 비밀번호)

# none: the top of the bucket
t863402f7 = 없음: 버킷 최상위

# Its secret
t5709e2db = 시크릿 키

# https://github.com/you/vault.git, or git@github.com:you/vault.git
t367f2cde = https://github.com/you/vault.git 또는 git@github.com:you/vault.git

# its default
t7a9ad2ec = 기본값

# one that may push there
t4399d721 = 그곳에 푸시할 수 있는 토큰

# none: git signs in as it does for you
ta76cffea = 없음: git이 평소와 같이 인증

# any (Gitea: yours)
t97f35ca8 = 아무 값 (Gitea: 본인 사용자 이름)

# The address the browser shows
te5cbb3fd = 브라우저에 표시된 주소

# choose a folder
tcaf5dc69 = 폴더 선택

# Fill in the server's address.
tce72be65 = 서버 주소를 입력하세요.

# The address starts with https://.
t2ed84724 = 주소는 https://로 시작해야 합니다.

# Fill in the address, the user and the password.
t164fba4d = 주소, 사용자, 비밀번호를 입력하세요.

# Fill in the endpoint, the bucket, the access key and its secret.
t03a28947 = 엔드포인트, 버킷, 액세스 키와 시크릿 키를 입력하세요.

# The endpoint starts with https://.
t64b883b1 = 엔드포인트는 https://로 시작해야 합니다.

# Fill in the repository's address.
t5a34e5a8 = 저장소 주소를 입력하세요.

# The git built into shellwing reaches a repository over HTTPS: its https:// address.
tc591a707 = shellwing에 내장된 git은 HTTPS로 저장소에 연결합니다. https:// 주소를 입력하세요.

# Fill in a token: the git built into shellwing signs in with one.
tbeeaf8d8 = 토큰을 입력하세요. shellwing에 내장된 git은 토큰으로 인증합니다.

# {shell} (yours)
tb016dc00 = { $shell } (내 셸)

# e.g. code -n, or /path/to/editor --flag
t455dc834 = 예: code -n 또는 /path/to/editor --flag

# Paste your license key
t3c4da5cf = 라이선스 키 붙여넣기

# Keep logs here
t18df5c77 = 로그 보관 위치

# Cannot sign in: {e}
tf98212fb = 로그인할 수 없습니다: { $e }

# That is another Apple ID than the one this vault syncs with: sign in with that one.
t313429f3 = 이 보관함이 동기화하는 Apple 계정과 다른 계정입니다. 그 계정으로 로그인하세요.

# No iCloud sign-in in that: paste the whole address the browser shows after signing in.
tbe35dd99 = iCloud 로그인 정보가 없습니다. 로그인한 뒤 브라우저에 표시되는 주소 전체를 붙여 넣으세요.

# If the browser did not come back to shellwing after you signed in, copy the address it shows and paste it here.
t7822a154 = 로그인한 뒤 브라우저가 shellwing으로 돌아오지 않았다면, 표시된 주소를 복사해 여기에 붙여 넣으세요.

# git {version} is installed: Connect again.
t92082827 = git { $version }이(가) 설치되었습니다. 다시 연결하세요.

# When Apple's installer is done, Connect again.
t2a710b03 = Apple 설치 프로그램이 완료되면 다시 연결하세요.

# git was not installed: {e}
t7a63a93e = git이 설치되지 않았습니다: { $e }

# Default ({font})
ta4f51a30 = 기본값 ({ $font })

# Default (the system's)
te8f5418b = 기본값 (시스템)

# Font
ta77a5eb0 = 글꼴

# App text
t3b9aa6d3 = 앱 텍스트

# Tabs, the host list, the palette, panels and this page.
t494aba4f = 탭, 호스트 목록, 팔레트, 패널 및 이 페이지.

# Size
ta6478e7c = 크기

# Given
t6aa6fc16 = 허용됨

# Not given
t36c438c3 = 허용 안 됨

# Forget
t6e3fab8c = 삭제

# Forgotten: shellwing asks for it again at its next start.
t1e7b87f0 = 해제했습니다. shellwing이 다음 시작 때 다시 묻습니다.

# Give access…
t2944867e = 접근 허용…

# Folders
t542fed8a = 폴더

# The App Store's shellwing reaches only the folders you give it, and keeps them from one start to the next.
t7b03139b = App Store의 shellwing은 허용한 폴더에만 접근하며, 다음 시작 때도 이를 유지합니다.

# Downloads
t539307de = 다운로드

# The system's
t520575b7 = 시스템 기본값

# Custom…
ta391dade = 사용자 지정…

# The file's path is added at the end. Enter saves.
tdd20b80e = 파일 경로가 끝에 추가됩니다. Enter를 누르면 저장됩니다.

# As the system ({language})
t4956cc50 = 시스템과 동일 ({ $language })

# Language
t9a73db9b = 언어

# shellwing's own words: menus, Settings, questions and notices. What the terminal shows is the server's. This device's own: it does not sync.
t74b71048 = shellwing 자체의 문구(메뉴, 설정, 질문, 알림)에 적용됩니다. 터미널에 표시되는 내용은 서버가 보낸 것입니다. 이 기기 전용 설정이며 동기화되지 않습니다.

# Text editor for remote files
tdc31a941 = 원격 파일용 텍스트 편집기

# Edit in text editor, in the Files panel, opens a copy with it and writes the file back each time you save. The system's is the desktop's app for plain text.
t3110b5e8 = 파일 패널의 '텍스트 편집기에서 편집'은 이 편집기로 사본을 열고, 저장할 때마다 파일을 서버에 반영합니다. 시스템 기본값은 데스크톱의 일반 텍스트용 앱입니다.

# Open the last tabs at start
tf7087aa7 = 시작 시 마지막 탭 열기

# When shellwing starts without a host, it opens the tabs and splits it had.
t2b27326b = 호스트 없이 shellwing을 시작하면 이전의 탭과 분할 창을 다시 엽니다.

# Hosts from another app
tffafddac = 다른 앱의 호스트

# PuTTY, KiTTY, MobaXterm, SecureCRT, Xshell, Tabby, ~/.ssh/config or a CSV file: their hosts, groups, jump hosts and forwards, shown first to choose from. Passwords are not imported.
tdd2c4842 = PuTTY, KiTTY, MobaXterm, SecureCRT, Xshell, Tabby, ~/.ssh/config 또는 CSV 파일: 호스트, 그룹, 경유 호스트, 포워딩을 먼저 보여 주고 고르게 합니다. 비밀번호는 가져오지 않습니다.

# Import…
tecc08160 = 가져오기…

# These settings, for this device. Edits in the file apply at once.
ta0344de9 = 이 기기의 설정입니다. 파일을 편집하면 즉시 적용됩니다.

# Hosts and groups. Synced. No secrets.
t4f70346f = 호스트와 그룹. 동기화됨. 비밀 정보 없음.

# Your own themes.
t69ba4c4a = 내 테마.

# Passwords and passphrases, encrypted.
te7f92b47 = 암호화된 비밀번호와 암호 문구.

# System keychain
t6e83d178 = 시스템 키체인

# The vault's unlock key.
tdda85be9 = 보관함 잠금 해제 키.

# Where settings live
tf63ebef5 = 설정 저장 위치

# Open folder
t713a842f = 폴더 열기

# System
t8f3184bc = 시스템

# Dark
t45570065 = 다크

# Light
t8ad2f8cf = 라이트

# Block
tbd074002 = 블록

# Bar
tdbbc7dba = 막대

# Underline
t9a85011f = 밑줄

# When scrolling
t3d08a81e = 스크롤할 때

# Terminal text
t77332e04 = 터미널 텍스트

# Line height
t64697aa2 = 줄 높이

# Cursor
t558a502f = 커서

# Scrollbar
ta18bd919 = 스크롤 막대

# Padding at the sides
tb8eb2bd4 = 좌우 여백

# Top and bottom
t56cbbc10 = 상하 여백

# Mode
t534e7732 = 모드

# The system is light now.
t50316f27 = 현재 시스템은 라이트 모드입니다.

# The system is dark now.
t03050ee1 = 현재 시스템은 다크 모드입니다.

# App colors
tfb1bbe48 = 앱 색상

# The app's own: the title bar, the host list, panels and menus. The terminal takes its theme's.
t04d02208 = 앱 자체의 색상: 제목 표시줄, 호스트 목록, 패널, 메뉴. 터미널은 테마의 색상을 씁니다.

# Terminal theme, light
t7d52a2a4 = 터미널 테마, 라이트

# Terminal theme, dark
tf112a1cc = 터미널 테마, 다크

# The terminal's, while the app is light; the dark mode keeps its own. A host can have its own in its editor.
t0b71dd99 = 앱이 라이트 모드일 때의 터미널 테마입니다. 다크 모드는 별도의 테마를 유지합니다. 호스트별 테마는 호스트 편집기에서 지정할 수 있습니다.

# The terminal's, while the app is dark; the light mode keeps its own. A host can have its own in its editor.
te0303bcd = 앱이 다크 모드일 때의 터미널 테마입니다. 라이트 모드는 별도의 테마를 유지합니다. 호스트별 테마는 호스트 편집기에서 지정할 수 있습니다.

# Open themes folder
t64678e0b = 테마 폴더 열기

# A .toml file there is a theme of your own.
t39d886ba = 이 폴더의 .toml 파일은 각각 내 테마가 됩니다.

# The app's accent from the theme
t44bdb829 = 테마의 강조 색을 앱에 적용

# The logo, what is chosen and the main buttons take the theme's accent color, in place of the app's blue. One too close to the app's background is not taken.
tb5bd008b = 로고, 선택된 항목, 주요 버튼에 앱의 파란색 대신 테마의 강조 색을 사용합니다. 앱 배경과 너무 비슷한 색은 적용되지 않습니다.

# {k} k
t450902df = { $k }k

# Reconnect
tcf289b06 = 다시 연결

# Close
tcd86acc3 = 닫기

# Scrollback
tc94c2be7 = 스크롤백

# Lines kept per pane, now {lines}. More uses more memory; new tabs get it.
tc5513217 = 창마다 보관하는 줄 수입니다(현재 { $lines }). 늘릴수록 메모리를 더 사용하며, 새 탭부터 적용됩니다.

# When a connection drops
ted68d834 = 연결이 끊어졌을 때

# Reconnect tries again by itself, waiting longer each time. After exit, Enter connects again.
t0b750ede = 다시 연결은 대기 시간을 점점 늘리며 자동으로 재시도합니다. 종료된 뒤에는 Enter를 누르면 다시 연결합니다.

# Local shell
tef7cec6a = 로컬 셸

# The App Store's shellwing has no local terminal: macOS keeps it in a sandbox, where a shell would not see this Mac's files. The shellwing downloaded from shellwing.app has one.
tba8e7b20 = App Store의 shellwing에는 로컬 터미널이 없습니다. macOS가 앱을 샌드박스에 두기 때문에 셸이 이 Mac의 파일을 볼 수 없습니다. shellwing.app에서 내려받은 shellwing에는 있습니다.

# Not in the App Store's shellwing
tabc20fb7 = App Store의 shellwing에는 없음

# What a local terminal runs (This computer, in the host list), with its arguments. Empty: your own shell. Enter saves; new local tabs get it.
t235223ca = 로컬 터미널(호스트 목록의 이 컴퓨터)에서 실행할 명령과 인수입니다. 비워 두면 내 셸을 사용합니다. Enter를 누르면 저장되며, 새 로컬 탭부터 적용됩니다.

# Raw
ta689aa91 = 원시

# Change…
t16f90b63 = 변경…

# Use the default
tb4d20336 = 기본값 사용

# Session logs
t6a227ff6 = 세션 로그

# Log every session
t31c190d6 = 모든 세션 기록

# From its start, to a file of its own. A host can say otherwise in its editor, and Start Logging in a pane's menu logs it from then on.
t8375a4d9 = 세션 시작부터 개별 파일에 기록합니다. 호스트 편집기에서 호스트별로 다르게 지정할 수 있으며, 창 메뉴의 로그 기록 시작을 누르면 그때부터 기록합니다.

# Format
tffb0ff72 = 형식

# Text: the lines as they were left, colors gone; what full-screen programs (vim, htop) draw is left out. Raw: every byte as it came, which cat or less -R shows in color.
taebfec38 = 텍스트: 화면에 남은 그대로의 줄을 색상 없이 기록하며, 전체 화면 프로그램(vim, htop)이 그린 내용은 제외합니다. 원시: 받은 그대로 모든 바이트를 기록하며, cat이나 less -R로 보면 색상이 표시됩니다.

# The time on each line
t2324a143 = 줄마다 시간 표시

# Each line of a text log starts with the date and time it was written.
taf5ab76c = 텍스트 로그의 각 줄 앞에 기록된 날짜와 시간이 붙습니다.

# Folder
t06357afd = 폴더

# Logs go to {folder}. Only you can read them: they hold whatever the sessions showed.
t6395d795 = 로그는 { $folder }에 저장됩니다. 세션에 표시된 모든 내용이 담기므로 본인만 읽을 수 있습니다.

# No folder for logs: choose one.
tc4affc27 = 로그 폴더가 없습니다. 폴더를 선택하세요.

# Found. Its keys are tried first.
tc1d15743 = 찾았습니다. 에이전트의 키를 먼저 시도합니다.

# Not found (SSH_AUTH_SOCK is not set).
tb9e9f472 = 찾을 수 없습니다(SSH_AUTH_SOCK이 설정되지 않음).

# Refuse
t9bcada35 = 거부

# Unknown host keys
t2534790f = 알 수 없는 호스트 키

# Ask shows the fingerprint and sends nothing until you accept it. Accept new records it and goes on; Refuse turns it away. A changed key is always refused. A host can have its own in its editor.
t2abc37ff = 묻기: 지문을 표시하고 수락할 때까지 아무것도 보내지 않습니다. 새 키 수락: 키를 기록하고 계속합니다. 거부: 연결을 거부합니다. 변경된 키는 항상 거부됩니다. 호스트별 설정은 호스트 편집기에서 지정할 수 있습니다.

# A check every so often, so idle connections are not dropped and dead ones are noticed after 3 misses. Now {now}. A host's own (or its ServerAliveInterval) wins.
t1b853e51 = 주기적으로 확인하여 유휴 연결이 끊기지 않게 하고, 3회 응답이 없으면 끊어진 연결로 판단합니다. 현재 { $now }. 호스트 자체 설정(또는 ServerAliveInterval)이 우선합니다.

# off
tab3a8a0a = 끔

# known_hosts file
t2e38efc6 = known_hosts 파일

# Shared with ssh. shellwing adds the keys you trust.
t43d70395 = ssh와 공유합니다. 신뢰한 키는 shellwing이 추가합니다.

# ssh config file
t70767f0d = ssh 설정 파일

# Read only. Its hosts show in the host list.
tc5c7d789 = 읽기 전용. 이 파일의 호스트가 호스트 목록에 표시됩니다.

# Agent
tf5a4f646 = 에이전트

# Keys in ssh-agent (Pageant or the OpenSSH agent on Windows).
t28b5b26a = ssh-agent의 키 (Windows에서는 Pageant 또는 OpenSSH 에이전트).

# Sync settings too
ta578f67d = 설정도 동기화

# The look (dark or light, themes, fonts), the terminal's and SSH's defaults, and logging. Each device keeps its own sync folder, log folder, local shell, editor and keyboard shortcuts.
t27d3016a = 모양(다크 또는 라이트, 테마, 글꼴), 터미널과 SSH 기본값, 로그 설정. 동기화 폴더, 로그 폴더, 로컬 셸, 편집기, 단축키는 기기마다 따로 유지됩니다.

# Let a passphrase join new devices
t6906cf2c = 암호 문구로 새 기기 추가 허용

# A new device that syncs the same place types it instead of the recovery key or being approved here. It is kept there, sealed by the passphrase: anyone who can read the place can try to guess it, so it has to be hard to guess.
t637858c5 = 같은 위치를 동기화하는 새 기기에서 복구 키를 입력하거나 여기서 승인하는 대신 이 암호 문구를 입력합니다. 암호 문구로 봉인되어 그 위치에 보관되므로, 그 위치를 읽을 수 있는 사람은 누구나 추측을 시도할 수 있습니다. 추측하기 어려운 암호 문구를 사용하세요.

# Hosts kept on this device only (in their editor) stay out of it.
t06079f7b = 호스트 편집기에서 이 기기에만 보관하도록 설정한 호스트는 제외됩니다.

# Where to sync
taa6d7944 = 동기화할 곳

# When it syncs
t4849994e = 동기화할 때

# Or a place of your own
t7b88a644 = 또는 내 저장소

# Hosts, saved passwords, keys and snippets travel through a folder another app syncs (iCloud Drive, Syncthing, Dropbox), a WebDAV server, S3-compatible storage or Git. Everything there is encrypted with your recovery key; the server never sees a secret.
t99dee6c8 = 호스트, 저장된 비밀번호, 키, 스니펫을 다른 앱이 동기화하는 폴더(iCloud Drive, Syncthing, Dropbox), WebDAV 서버, S3 호환 스토리지 또는 Git을 통해 주고받습니다. 그곳의 모든 내용은 복구 키로 암호화되며, 서버는 비밀 정보를 볼 수 없습니다.

# With {shown}
tabf6bc68 = { $shown }과(와) 동기화

# Sign in to iCloud again
t1bb0a9e4 = iCloud에 다시 로그인

# Show the recovery key
t16f62979 = 복구 키 보기

# Stop syncing
t59fdbd70 = 동기화 중지

# Your place
t63cb5f41 = 내 저장소

# A folder
te84ceb50 = 폴더

# S3-compatible
tdfb04144 = S3 호환

# shellwing server
t5fee1d8d = shellwing 서버

# Sign in to iCloud
tdce120f8 = iCloud에 로그인

# Use iCloud
tffdd46ac = iCloud 사용

# Sign in with Google
t5f146018 = Google로 로그인

# Sign in with Microsoft
t6f1ccc7d = Microsoft로 로그인

# Sign in with Dropbox
t3d35f56b = Dropbox로 로그인

# iCloud Drive, Syncthing, a Dropbox or OneDrive folder, a network share.
tc7eed334 = iCloud Drive, Syncthing, Dropbox 또는 OneDrive 폴더, 네트워크 공유.

# Choose a folder…
t6268d49f = 폴더 선택…

# Nextcloud, ownCloud, Synology, Koofr, Fastmail: the address of a folder there.
t5f763441 = Nextcloud, ownCloud, Synology, Koofr, Fastmail: 해당 서비스의 폴더 주소.

# AWS S3, Cloudflare R2, Backblaze B2, MinIO, Wasabi: a bucket, and a key that can read and write it.
t179167f5 = AWS S3, Cloudflare R2, Backblaze B2, MinIO, Wasabi: 버킷과 해당 버킷을 읽고 쓸 수 있는 키.

# Endpoint
t27e7d69c = 엔드포인트

# Region (if it asks for one)
t23e4c7d3 = 리전 (필요한 경우)

# Bucket
te34e3557 = 버킷

# Folder in the bucket
t4c3f6707 = 버킷 내 폴더

# Access key
t837b43b8 = 액세스 키

# Secret key
t47252d7a = 시크릿 키

# A hidden folder of shellwing's own in your Google account's Drive: you sign in in the browser, on each device with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t1497df80 = Google 계정 드라이브에 있는 shellwing 전용 숨김 폴더입니다. 브라우저에서 로그인하며, 모든 기기에서 같은 계정을 사용합니다. shellwing은 드라이브의 다른 내용을 보지 않으며, 그곳에 보관하는 것은 암호화되어 있습니다.

# On the phones too: Android and iPhone.
t1edf3b7f = 휴대폰에서도 사용할 수 있습니다: Android와 iPhone.

# A folder of shellwing's own in your OneDrive, Apps › shellwing: you sign in in the browser, on each device with the same Microsoft account. shellwing sees nothing else in your OneDrive, and what it keeps there is encrypted.
t0b6ce2b1 = OneDrive에 있는 shellwing 전용 폴더(Apps › shellwing)입니다. 브라우저에서 로그인하며, 모든 기기에서 같은 Microsoft 계정을 사용합니다. shellwing은 OneDrive의 다른 내용을 보지 않으며, 그곳에 보관하는 것은 암호화되어 있습니다.

# A personal Microsoft account; work and school accounts are not supported yet.
t494d4ea3 = 개인 Microsoft 계정입니다. 회사 및 학교 계정은 아직 지원되지 않습니다.

# A folder of shellwing's own in your Dropbox, Apps › shellwing: you sign in in the browser, on each device with the same Dropbox account. shellwing sees nothing else in your Dropbox, and what it keeps there is encrypted.
tb2cb90fd = Dropbox에 있는 shellwing 전용 폴더(Apps › shellwing)입니다. 브라우저에서 로그인하며, 모든 기기에서 같은 Dropbox 계정을 사용합니다. shellwing은 Dropbox의 다른 내용을 보지 않으며, 그곳에 보관하는 것은 암호화되어 있습니다.

# shellwing's own storage in your iCloud, reached through Apple's web service: your Macs, iPhones and iPads signed in to the same Apple ID sync there too. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted.
t7bc8c95e = iCloud 안의 shellwing 전용 저장 공간으로, Apple의 웹 서비스를 통해 연결합니다. 같은 Apple 계정으로 로그인한 Mac, iPhone, iPad도 여기서 동기화됩니다. shellwing은 iCloud의 다른 내용은 보지 않으며, 그곳에 보관하는 것은 암호화됩니다.

# shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. Windows and Linux reach it too, signing in in the browser.
t2589344a = iCloud 안의 shellwing 전용 저장 공간입니다. 같은 Apple 계정으로 로그인한 Mac, iPhone, iPad가 여기서 동기화됩니다. shellwing은 iCloud의 다른 내용은 보지 않으며, 그곳에 보관하는 것은 암호화됩니다. Windows와 Linux에서도 브라우저로 로그인해 사용할 수 있습니다.

# A shellwing server your company or you run: you sign in in the browser. It keeps your data encrypted and never has your keys.
t16c496e4 = 본인이나 회사가 운영하는 shellwing 서버입니다. 브라우저에서 로그인합니다. 데이터는 암호화되어 보관되며 서버는 키를 갖지 않습니다.

# This computer's git ({version})
t3d37179d = 이 컴퓨터의 git ({ $version })

# This computer's git
t9fe8b3ac = 이 컴퓨터의 git

# Built into shellwing
tf9b92fd6 = shellwing 내장

# A private repository on GitHub, GitLab, Gitea or your own server. Each change is a commit.
t71022442 = GitHub, GitLab, Gitea 또는 자체 서버의 비공개 저장소입니다. 변경 사항마다 커밋이 하나씩 생성됩니다.

# Git keeps every version: images in notes stay in the repository's history, encrypted, even after they are removed, so it only grows.
t7d448954 = Git은 모든 버전을 보관합니다. 노트의 이미지는 삭제한 뒤에도 암호화된 채 저장소 기록에 남으므로 저장소는 계속 커지기만 합니다.

# Git
tb6b5540b = Git

# shellwing's own git: over HTTPS, signed in with a token. The system's git is not used, even where there is one, nor its sign-ins and SSH keys.
t1f77937d = shellwing 자체 git: HTTPS로 연결하고 토큰으로 인증합니다. 시스템의 git은 설치되어 있더라도 사용하지 않으며, 그 인증 정보와 SSH 키도 사용하지 않습니다.

# It signs in as it does for you: its credential manager, your SSH keys and agent.
tc7858704 = git은 평소와 같은 방식(자격 증명 관리자, SSH 키 및 에이전트)으로 인증합니다.

# Repository
te763c8b5 = 저장소

# Branch
ta3e27665 = 브랜치

# Token
t3a355bd2 = 토큰

# Token (if git cannot sign in by itself)
t7919b94b = 토큰 (git이 자체적으로 인증할 수 없는 경우)

# The token's user
tb1ad1226 = 토큰 사용자

# The password, secret key or token stays on this device, in the vault; other devices sign in with their own.
t2527393b = 비밀번호, 시크릿 키, 토큰은 이 기기의 보관함에 보관되며, 다른 기기는 각자의 정보로 인증합니다.

# Installing git…
t77685894 = git 설치하는 중…

# Sign in in your browser, then come back here.
t53007abd = 브라우저에서 로그인한 뒤 여기로 돌아오세요.

# Session logs need Plus: on Free, no session is logged, whatever is set here. Logs written before stay.
t0f6a434c = 세션 로그에는 Plus가 필요합니다. Free에서는 여기서 무엇을 설정하든 세션이 기록되지 않습니다. 이전에 기록된 로그는 그대로 남습니다.

# See the plans
td4a315e7 = 요금제 보기

# Syncing through {service} needs Plus. Free syncs through a folder, WebDAV, S3, Git or a shellwing server.
tc5d1e980 = { $service }(으)로 동기화하려면 Plus가 필요합니다. Free에서는 폴더, WebDAV, S3, Git 또는 shellwing 서버로 동기화할 수 있습니다.

# macOS installs it with Apple's Command Line Tools, in a dialog of its own.
t4d2669ba = macOS가 별도의 대화 상자에서 Apple의 Command Line Tools와 함께 설치합니다.

# Install git…
te826846c = git 설치…

# Windows installs it with winget, and asks to allow it.
t1f4d87c1 = Windows가 winget으로 설치하며, 허용 여부를 묻습니다.

# Download git
te5143d09 = git 다운로드

# Install it in a terminal, then Connect again:
t6e62c13a = 터미널에서 설치한 뒤 다시 연결하세요:

# Install a newer git (git-scm.com), then Connect again.
t9a84a209 = 최신 git(git-scm.com)을 설치한 뒤 다시 연결하세요.

# None saved yet.
t0c60ecfc = 아직 저장된 항목이 없습니다.

# {n} saved. | {n} saved.
t2764bcb7 = { $n }개 저장됨.

# The vault is not open.
t3636924b = 보관함이 열려 있지 않습니다.

# Locked: its passphrase or recovery key opens it.
t351c2ed0 = 잠김: 암호 문구 또는 복구 키로 열 수 있습니다.

# Not open.
tcd6d61d0 = 열리지 않음.

# In the system keychain, and kept by a passphrase too.
tc986f88d = 시스템 키체인에 보관되며, 암호 문구로도 보호됩니다.

# Kept by its passphrase: typed when shellwing starts.
t31c62b2e = 암호 문구로 보호됨: shellwing을 시작할 때 입력합니다.

# In the system keychain.
te1cb09c0 = 시스템 키체인에 보관됨.

# Open, but nothing keeps its key: set a passphrase.
teba6e9a1 = 열려 있지만 키를 보관하는 곳이 없습니다. 암호 문구를 설정하세요.

# Unlock…
tc671ed6b = 잠금 해제…

# Change the passphrase…
t9653b30a = 암호 문구 변경…

# Set a passphrase…
tc40202f8 = 암호 문구 설정…

# Lock now
t1aa78686 = 지금 잠그기

# Ask for it at every start
t1535bdfc = 시작할 때마다 묻기

# Remove the passphrase
tc153db4a = 암호 문구 제거

# Keep it in the system keychain
tc01bbcf0 = 시스템 키체인에 보관

# {m} min
t7eebb6a4 = { $m }분

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until Touch ID or your Mac's password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
ta9231ed4 = shellwing이 시작될 때, 그리고 키 입력이나 클릭 없이 이 시간이 지나면 Touch ID 또는 Mac 비밀번호로 본인임이 확인될 때까지 창이 숨겨집니다. 화면 잠금을 잊었을 때를 위한 가벼운 보호 장치이며, 세션은 그 아래에서 계속 실행됩니다.

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until Windows Hello or your Windows password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
t34186d03 = shellwing이 시작될 때, 그리고 키 입력이나 클릭 없이 이 시간이 지나면 Windows Hello 또는 Windows 비밀번호로 본인임이 확인될 때까지 창이 숨겨집니다. 화면 잠금을 잊었을 때를 위한 가벼운 보호 장치이며, 세션은 그 아래에서 계속 실행됩니다.

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until your login password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
teb40e26b = shellwing이 시작될 때, 그리고 키 입력이나 클릭 없이 이 시간이 지나면 로그인 비밀번호로 본인임이 확인될 때까지 창이 숨겨집니다. 화면 잠금을 잊었을 때를 위한 가벼운 보호 장치이며, 세션은 그 아래에서 계속 실행됩니다.

# Lock shellwing when away
t7ad7e7d1 = 자리를 비우면 shellwing 잠그기

# Saved passwords and passphrases
t4b07c4a2 = 저장된 비밀번호 및 암호 문구

# Offered for saving after you type one that works, and tried before asking next time. Kept in vault.db, encrypted.
ta9eeda13 = 입력한 비밀번호나 암호 문구가 통하면 저장할지 묻고, 다음부터는 묻기 전에 먼저 시도합니다. vault.db에 암호화되어 보관됩니다.

# Manage…
t4f2e18b6 = 관리…

# The vault's key
td09ac71d = 보관함 키

# What opens vault.db. A passphrase keeps it where there is no system keychain (or as well as one); the recovery key always opens it, if the passphrase is forgotten or the keychain loses it.
t6a54a5a7 = vault.db를 여는 키입니다. 시스템 키체인이 없는 경우(또는 키체인과 함께) 암호 문구로 보호할 수 있습니다. 암호 문구를 잊거나 키체인에서 키가 사라져도 복구 키로는 항상 열 수 있습니다.

# From shellwing.app
te789423d = shellwing.app에서

# Copies the hosts, settings and vault of the shellwing downloaded from shellwing.app on this Mac: they take the place of what is here when shellwing starts again, and what is here is kept beside them. shellwing.app keeps its own.
t6052b22d = 이 Mac에서 shellwing.app으로부터 내려받은 shellwing의 호스트, 설정, 보관함을 복사합니다. shellwing을 다시 시작하면 지금 있는 것을 대신하며, 지금 있는 것은 그 옆에 보관됩니다. shellwing.app의 것은 그대로 남습니다.

# Use the vault from shellwing.app…
t070f28a3 = shellwing.app의 보관함 사용…

# When the vault is locked, {name} opens it, as its passphrase does (which still works). The fingers enrolled now: adding one stops it, until it is turned on again. Needs a signed build of shellwing.
t056f7fb9 = 보관함이 잠겨 있으면 암호 문구뿐 아니라 { $name }(으)로도 열 수 있습니다(암호 문구도 계속 사용 가능). 현재 등록된 지문만 사용할 수 있으며, 지문을 추가하면 다시 켤 때까지 사용이 중지됩니다. 서명된 shellwing 빌드가 필요합니다.

# When the vault is locked, {name} (a fingerprint, the face or this device's PIN) opens it, as its passphrase does (which still works). The key is kept by this device's security chip.
t0baa8f35 = 보관함이 잠겨 있으면 암호 문구뿐 아니라 { $name }(지문, 얼굴 또는 이 기기의 PIN)으로도 열 수 있습니다(암호 문구도 계속 사용 가능). 키는 이 기기의 보안 칩에 보관됩니다.

# Unlock with {name}
t7c964cc4 = { $name }(으)로 잠금 해제

# Lock when idle
ta18da274 = 유휴 시 잠금

# After this long without a key pressed or a click, the vault locks until its passphrase is typed. Only while the system keychain does not hold its key: each start asks for the passphrase then.
tf6c5f76d = 키 입력이나 클릭 없이 이 시간이 지나면 암호 문구를 입력할 때까지 보관함이 잠깁니다. 시스템 키체인에 키가 보관되지 않은 경우에만 적용되며, 이때는 시작할 때마다 암호 문구를 묻습니다.

# Open config.toml
t07a52335 = config.toml 열기

# Filter by name, tag or address
t84bd523e = 이름, 태그 또는 주소로 필터링

# connected
t54eed4d0 = 연결됨

# connecting
t5fb60aa7 = 연결 중

# connection lost
te76d62e9 = 연결 끊김

# could not connect
t87553579 = 연결 실패

# closed
tebee50c5 = 닫힘

# One command, many hosts
t05dcb762 = 명령 하나, 여러 호스트

# What AI clients run
t81fb801a = AI 클라이언트가 실행하는 명령

# ACTIONS
t62d7de84 = 작업

# Cmd+click to add or take away
t36133970 = Cmd+click으로 추가 또는 제외

# Ctrl+click to add or take away
t47785603 = Ctrl+click으로 추가 또는 제외

# Give to AI…
ta74a1e27 = AI에 허용…

# Run on the {n} host of {group} | Run on the {n} hosts of {group}
t4ecd858a =
    { $n ->
       *[other] { $group }의 호스트 { $n }개에서 실행
    }

# No hosts yet
ta58f36ff = 아직 호스트 없음

# No host matches.
t2a8f8871 = 일치하는 호스트가 없습니다.

# No hosts yet. Add one, or Host blocks to ~/.ssh/config.
tbbe50baa = 아직 호스트가 없습니다. 호스트를 추가하거나 ~/.ssh/config에 Host 블록을 추가하세요.

# Import hosts from another app…
tb00d665f = 다른 앱에서 호스트 가져오기…

# Give access to ~/.ssh…
te934cb9e = ~/.ssh 접근 허용…

# + Host
t0e963f08 = + 호스트

# + Group
t9585c651 = + 그룹

# HOSTS
t0d325d34 = 호스트

# New snippet
tff3f7838 = 새 스니펫

# What it does, to find it in the palette
td9b8e02f = 용도 (팔레트에서 찾을 때 사용)

# A name and a command are needed.
t7f4c69bb = 이름과 명령이 필요합니다.

# this snippet
t155d1e08 = 이 스니펫

# Every host
t77846bfe = 모든 호스트

# A group ▾
tcd864ec5 = 그룹 ▾

# One host ▾
t1864f915 = 호스트 하나 ▾

# Offered for
tbafebe63 = 사용 대상

# No groups yet: make one in the host list.
t31c54e54 = 아직 그룹이 없습니다. 호스트 목록에서 만드세요.

# The palette lists it in panes of those hosts only.
t66336218 = 해당 호스트의 창에서만 팔레트에 표시됩니다.

# (deleted)
tb7bba50b = (삭제됨)

# + Add
ta0ef59dd = + 추가

# Environments it needs
tebd9fda9 = 필요한 환경

# {n} variable | {n} variables
te4598f62 =
    { $n ->
       *[other] 변수 { $n }개
    }

# It runs in a subshell that has their variables; they go when it ends.
td5ccd9da = 해당 변수가 있는 서브셸에서 실행되며, 끝나면 변수도 사라집니다.

# Values
t8d4d225b = 값

# from the pane's host
t0607dcd8 = 창의 호스트에서

# asked when it runs
t8ee70b94 = 실행할 때 묻기

# {{host}}, {{user}} and {{address}} are filled in; any other {{name}} is asked for when it runs.
t482910da = {"{{"}host{"}}"}, {"{{"}user{"}}"}, {"{{"}address{"}}"}는 자동으로 채워지며, 그 밖의 {"{{"}name{"}}"}은 실행할 때 묻습니다.

# Run it: press Enter after typing it
t32122ee4 = 실행: 입력 후 Enter 누르기

# Off: it is typed, and waits for you to read it.
t2ccc04b4 = 끄면: 입력만 되고, 읽어 볼 때까지 기다립니다.

# {n} line | {n} lines
t5c4bb67a =
    { $n ->
       *[other] { $n }줄
    }

# Run in {pane}
t27e0e0f9 = { $pane }에서 실행

# Connect a tab in the main window to run it there.
tc580324f = 기본 창에서 탭을 연결하면 그곳에서 실행할 수 있습니다.

# {n} byte | {n} bytes
te8f231ba =
    { $n ->
       *[other] { $n }바이트
    }

# {n} MB
t3258fa2a = { $n }MB

# {n} KB
te253ff0c = { $n }KB

# The file's text
t7fb1322b = 파일의 텍스트

# What it is, such as kube prod
t2c4b7067 = 무엇인지, 예: kube prod

# It is not text, or longer than {max} KB: replace it from a file instead.
t70f95162 = 텍스트가 아니거나 { $max }KB보다 큽니다. 대신 파일로 바꾸세요.

# Where it goes: a path from / or from ~/, such as ~/.kube/config.
t2b706ff4 = 놓을 위치: /로 시작하거나 ~/로 시작하는 경로, 예: ~/.kube/config.

# Where it goes: a file's path, not a folder's.
t0038f509 = 놓을 위치: 폴더가 아닌 파일의 경로.

# Permissions: three octal digits, such as 600.
t5dde13fd = 권한: 8진수 세 자리, 예: 600.

# {size}, not text
t5956f56a = { $size }, 텍스트 아님

# Edit…
t8e7efcd7 = 편집…

# It goes from the vault, and from your other devices once they sync. Where it was placed, it stays.
t9903435f = 보관함에서 삭제되며, 다른 기기에서도 동기화되면 삭제됩니다. 이미 배치된 곳에는 그대로 남습니다.

# Choose a file…
t28a576c9 = 파일 선택…

# {file}: {size}, kept as it is
t9e564235 = { $file }: { $size }, 그대로 가져옴

# Content
tc1679f62 = 내용

# Text up to {edited} is edited here; any file up to {max} can be taken from this computer.
t992520da = { $edited }까지의 텍스트는 여기서 편집합니다. { $max }까지의 파일은 이 컴퓨터에서 가져올 수 있습니다.

# Until the tab closes
t5ad5ff54 = 탭을 닫을 때까지

# To stay
t89fb6375 = 계속 남기기

# When placed
t82fcea82 = 배치할 때

# What placing it offers first, for Enter: taken away when the tab closes, or left on the host.
t9867bbe6 = 배치할 때 먼저 제안되는 방식(Enter로 선택): 탭을 닫으면 제거하거나 호스트에 남겨 둡니다.

# The palette offers to place it in panes of those hosts only.
tdc9acac2 = 팔레트는 이 호스트들의 창에서만 배치하도록 제안합니다.

# Where it goes on the host
taf38972d = 호스트에서 놓을 위치

# Permissions
t8700fd83 = 권한

# New config file
td0fa9fed = 새 설정 파일

# Edit config file
t56c9aeed = 설정 파일 편집

# Category
tafb3e591 = 카테고리

# The vault's passphrase, to show the values
teecb1d4f = 값을 표시하기 위한 보관함 암호 문구

# No passphrase guards the vault, so anyone at this device can show them. Show the values?
tc7928fa4 = 보관함을 보호하는 암호 문구가 없어 이 기기를 쓰는 누구나 표시할 수 있습니다. 값을 표시할까요?

# value
t425ed3ca = 값

# What they are for, such as AWS production
tb620b1e5 = 용도, 예: AWS 프로덕션

# {name} is not a variable's name.
tdd2c4c4b = { $name }은(는) 올바른 변수 이름이 아닙니다.

# {name} is there twice.
te1458d84 = { $name }이(가) 두 번 있습니다.

# {name} has no value.
t387a8908 = { $name }에 값이 없습니다.

# Add a variable: a name and its value.
t6150163b = 변수를 추가하세요: 이름과 값.

# The clipboard holds no NAME=value lines.
tbf497c49 = 클립보드에 NAME=value 줄이 없습니다.

# Not NAME=value: {e}
t65a67e1e = NAME=value 형식이 아닙니다: { $e }

# needed by {n} snippet | needed by {n} snippets
t79d75da2 =
    { $n ->
       *[other] 스니펫 { $n }개에서 필요로 함
    }

# Its variables go from the vault, and from your other devices once they sync. Shells it is loaded in keep them until unloaded.
td2d90383 = 변수는 보관함에서 삭제되며, 다른 기기에서도 동기화되면 삭제됩니다. 불러온 셸은 불러오기를 해제할 때까지 변수를 유지합니다.

# The palette offers to load it in panes of those hosts only.
t67715aad = 팔레트는 이 호스트들의 창에서만 불러오도록 제안합니다.

# Variables
t7996f062 = 변수

# Add a variable
tf53dee25 = 변수 추가

# Paste a .env file
tf0c57252 = .env 파일 붙여넣기

# A value can take several lines: Enter starts another, {save} saves.
ta46f6540 = 값은 여러 줄일 수 있습니다: Enter로 줄을 바꾸고, { $save }로 저장합니다.

# New environment
tf3955dbc = 새 환경

# Edit environment
t79646cbc = 환경 편집

# sensitive
ta2bd2f4f = 민감 정보

# Start from the library
t401f9cb9 = 라이브러리에서 시작하기

# {n} ready commands for {tools} and more: check a server, back it up, clean it, test it. Pick the ones you want; they become your own snippets, to edit as you like.
tffb7b170 = { $tools } 등을 위한 바로 쓸 수 있는 명령 { $n }개: 서버 점검, 백업, 정리, 테스트. 원하는 명령을 고르면 내 스니펫이 되어 마음대로 편집할 수 있습니다.

# Open the library
t79d7b3ad = 라이브러리 열기

# from the library
td908f0d1 = 라이브러리에서 가져옴

# from {client}
t541be172 = { $client }에서 가져옴

# typed, not run
td4e41905 = 입력만 하고 실행하지 않음

# with {envs}
tba31f3bb = { $envs } 사용

# None yet.
t786bc275 = 아직 없습니다.

# Library…
t3d769c8c = 라이브러리…

# New snippet…
tec3111a4 = 새 스니펫…

# New environment…
t0c42d278 = 새 환경…

# New config file…
t58dfdc93 = 새 설정 파일…

# New note…
tdad71f9d = 새 노트…

# Variables for the shell, such as an API's keys, kept encrypted in the vault and synced with it. Load one into a pane from the palette ({chord}, under Environments) or the pane's menu, and unload it when done; or let a snippet that needs it have it for itself alone.
t7baa8160 = API 키처럼 셸에서 쓰는 변수로, 보관함에 암호화되어 보관되고 보관함과 함께 동기화됩니다. 팔레트({ $chord }, 환경 항목) 또는 창의 메뉴에서 창에 불러오고, 다 쓰면 해제하세요. 필요로 하는 스니펫에만 따로 쓰게 할 수도 있습니다.

# Commands you run often. Run one from the palette ({chord}, then type its name): Enter runs it in the pane, {alt} in every pane of the tab. Kept in the vault, so they sync with your hosts.
tb1ca142d = 자주 실행하는 명령입니다. 팔레트({ $chord }을(를) 누른 뒤 이름 입력)에서 실행하세요. Enter는 현재 창에서, { $alt }는 탭의 모든 창에서 실행합니다. 보관함에 보관되므로 호스트와 함께 동기화됩니다.

# Free text, kept encrypted in the vault and synced with it: what a server is for, how to restart it, codes to keep. Each opens in a window of its own, from here or the palette ({chord}, under Notes); plain text or Markdown, saved as you type.
t5a3830ee = 자유 텍스트. 보관함에 암호화되어 저장되고 함께 동기화됩니다: 서버의 용도, 재시작 방법, 보관할 코드 등. 여기 또는 팔레트({ $chord }, 노트)에서 각각 별도 창으로 열립니다. 일반 텍스트 또는 Markdown이며, 입력하는 대로 저장됩니다.

# Files to place on hosts, such as ~/.kube/config or ~/.aws/credentials, kept encrypted in the vault and synced with it. Place one from the palette ({chord}, under Config files) or the pane's menu: until the tab closes, or to stay.
ta84c0f04 = ~/.kube/config나 ~/.aws/credentials처럼 호스트에 배치할 파일로, 보관함에 암호화되어 보관되고 보관함과 함께 동기화됩니다. 팔레트({ $chord }, 설정 파일 항목) 또는 창의 메뉴에서 배치하세요. 탭을 닫을 때까지만 두거나 계속 남겨 둘 수 있습니다.

# More in the library: {n} not added yet › | More in the library: {n} not added yet ›
tf7e18b27 =
    { $n ->
       *[other] 라이브러리에 아직 추가하지 않은 명령 { $n }개 ›
    }

# While loaded, the server can read them
te60c8275 = 불러온 동안 서버에서 읽을 수 있습니다

# Values are sent with the echo off and kept out of the shell's history, but a shell that has them holds them in its memory: whoever has root on that server, or runs as your user there, can read them until they are unloaded or the shell ends.
t87b5db80 = 값은 에코를 끈 상태로 전송되고 셸 기록에도 남지 않지만, 변수를 가진 셸은 메모리에 보관합니다. 해당 서버의 root 권한을 가진 사람이나 그곳에서 사용자 계정으로 실행되는 프로세스는 불러오기를 해제하거나 셸이 끝날 때까지 읽을 수 있습니다.

# Load them on servers you trust, unload them when done, and prefer keys that expire or can do little, such as short-lived tokens or a role with only what the work needs.
t16991c40 = 신뢰하는 서버에만 불러오고, 끝나면 해제하세요. 만료되는 키나 권한이 작은 키, 예를 들어 단기 토큰이나 작업에 필요한 권한만 가진 역할을 사용하는 것이 좋습니다.

# A placed file is on the server's disk, with its permissions: whoever has root there can read it until it is removed. Place secrets on servers you trust, until the tab closes.
t1d5d16cc = 배치된 파일은 권한과 함께 서버 디스크에 있으며, 삭제될 때까지 그 서버의 root 권한이 있는 사람은 읽을 수 있습니다. 비밀 정보는 신뢰할 수 있는 서버에만, 탭을 닫을 때까지만 배치하세요.

# {{host}}, {{user}} and {{address}} are filled in for the pane's host; any other {{name}} is asked for when the snippet runs.
t95cfcc45 = {"{{"}host{"}}"}, {"{{"}user{"}}"}, {"{{"}address{"}}"}는 창의 호스트에 맞게 채워지며, 그 밖의 {"{{"}name{"}}"}은 스니펫을 실행할 때 묻습니다.

# The App Store has no subscription of yours to link.
t9dee58ba = App Store에 연결할 구독이 없습니다.

# {n} password | {n} passwords
tf07ec59c = 비밀번호 { $n }개

# {n} snippet | {n} snippets
t4a5f7c7a = 스니펫 { $n }개

# {n} environment | {n} environments
t97db2cda =
    { $n ->
       *[other] 환경 { $n }개
    }

# {n} config file | {n} config files
tc9aa46c2 =
    { $n ->
       *[other] 설정 파일 { $n }개
    }

# {n} note | {n} notes
t9adc29da =
    { $n ->
       *[other] 노트 { $n }개
    }

# NOT SYNCING
t7c7f0ba3 = 동기화 안 함

# Your hosts on every device. Just sign in.
t88dd5f11 = 모든 기기에서 내 호스트를 사용하세요. 로그인만 하면 됩니다.

# Hosts, passwords, keys and snippets stay on this computer for now.
td2cff7db = 호스트, 비밀번호, 키, 스니펫은 지금은 이 컴퓨터에만 있습니다.

# See shellwing cloud
t88cbb4e0 = shellwing cloud 보기

# A folder, WebDAV, S3 or Git of your own:
t42ad626a = 직접 관리하는 폴더, WebDAV, S3 또는 Git:

# Settings › Sync
t6790eaeb = 설정 › 동기화

# SYNC
t476c685a = 동기화

# Open Settings › Sync
tbef0fba1 = 설정 › 동기화 열기

# With {place} · {how}
t9b0b52b1 = { $place } · { $how }

# With {place}
t6c9fa51a = { $place }과(와) 동기화

# Synced · {when}
ta250b3ba = 동기화됨 · { $when }

# Set up
t43c06abc = 설정

# Syncing…
t8ad2ae06 = 동기화하는 중…

# Not synced
t4d1a6724 = 동기화되지 않음

# Paused: the vault is locked
tfff0fb2a = 일시 중지됨: 보관함이 잠겨 있음

# With {place}, once it is open
tf75bc464 = 보관함이 열리면 { $place }과(와) 동기화

# Sync through {service} needs Plus
t62388dc7 = { $service }(으)로 동기화하려면 Plus 필요

# Nothing syncs until a key is back. The vault and {place} are left as they are.
t5f79de7f = 유효한 키가 다시 생길 때까지 아무것도 동기화되지 않습니다. 보관함과 { $place }은(는) 그대로 유지됩니다.

# Renew
t9a23808e = 갱신

# Sync now
ta34dd8fe = 지금 동기화

# Hosts, saved passwords, keys and snippets follow you to every computer.
t025d99af = 호스트, 저장된 비밀번호, 키, 스니펫을 모든 컴퓨터에서 사용할 수 있습니다.

# Nothing to set up: no folder, no server, no key to type on a new device.
tde7b1d58 = 설정할 것이 없습니다. 새 기기에서 폴더, 서버, 키를 입력할 필요가 없습니다.

# Encrypted on your devices: shellwing never sees your secrets.
t35aecaf3 = 기기에서 암호화되므로 shellwing은 비밀 정보를 볼 수 없습니다.

# Create an account
td7f6c093 = 계정 만들기

# or continue with
t2f60c9bf = 또는 다음으로 계속

# Your hosts on every device, through a place you choose.
t4c93dc54 = 내가 고른 곳을 통해 모든 기기에서 내 호스트를 사용하세요.

# Hosts, saved passwords, keys and snippets follow you to every device.
t692b2012 = 호스트, 저장된 비밀번호, 키, 스니펫을 모든 기기에서 사용할 수 있습니다.

# End-to-end encrypted: everything is encrypted on your device, with your vault's key, before it leaves.
t8c0f4059 = 종단 간 암호화: 모든 것은 기기를 떠나기 전에 보관함 키로 기기에서 암호화됩니다.

# The place keeps only encrypted files: neither it nor whoever runs it sees a host, a password or a key.
tfb9f74c2 = 그곳에는 암호화된 파일만 보관됩니다. 그곳도, 그곳을 운영하는 사람도 호스트, 비밀번호, 키를 볼 수 없습니다.

# Rather not keep it yourself?
t616f184a = 직접 관리하고 싶지 않으신가요?

# shellwing cloud keeps it for you: sign in on each device, and that is all. Still end-to-end encrypted.
t81dee99e = shellwing cloud가 대신 보관합니다. 각 기기에서 로그인만 하면 됩니다. 종단 간 암호화는 그대로 유지됩니다.

# shellwing cloud is coming: signing in opens with it.
t8de35792 = shellwing cloud가 곧 출시됩니다. 출시와 함께 로그인할 수 있습니다.

# {n} host · coming soon | {n} hosts · coming soon
t08904d1a = 호스트 { $n }개 · 곧 출시

# unlimited · coming soon
t7c4d88dd = 무제한 · 곧 출시

# just now
ta715ef0f = 방금

# a minute ago
t85ac693d = 1분 전

# {n} minute ago | {n} minutes ago
t6c7302d6 = { $n }분 전

# an hour ago
t84377069 = 1시간 전

# {n} hour ago | {n} hours ago
t137b052e = { $n }시간 전

# {n} day ago | {n} days ago
tb9fa7744 = { $n }일 전

# Find a tab: host, user, title
t187bd0b5 = 탭 찾기: 호스트, 사용자, 제목

# {n} tab | {n} tabs
t09a24eca = 탭 { $n }개

# {n} pane | {n} panes
tb53e7b62 = 창 { $n }개

# this tab
tfd01d10a = 이 탭

# Tab {number}
te154cf6f = 탭 { $number }

# No tab matches.
t9b01e94e = 일치하는 탭이 없습니다.

# ↑↓ choose
t983339a6 = ↑↓ 선택

# Enter go to it
td90b12ab = Enter 이동

# Cmd+W close it
t6246d272 = Cmd+W 닫기

# Ctrl+W close it
t82a6adaf = Ctrl+W 닫기

# Find
t3e1cd17a = 찾기

# Invalid pattern
t5b9dcaca = 잘못된 패턴

# No results
tdd4785bc = 결과 없음

# {current} of {total}{more}
ta6206114 = { $current }/{ $total }{ $more }

# {total} found{more}
t59fb4764 = { $total }개 찾음{ $more }

# ↓ Back to bottom (Shift+End)
t5a2b7304 = ↓ 맨 아래로 (Shift+End)

# A full-screen program is running in this pane: leave it, then try again.
t20301272 = 이 창에서 전체 화면 프로그램이 실행 중입니다. 종료한 뒤 다시 시도하세요.

# Removed {n} file. | Removed {n} files.
t0f179fa4 =
    { $n ->
       *[other] 파일 { $n }개를 삭제했습니다.
    }

# Not kept: {e}
tc12e4203 = 보관되지 않음: { $e }

# {path} stays when the tab closes.
t4d349d57 = 탭을 닫아도 { $path }은(는) 남습니다.

# {n} file stays when the tab closes. | {n} files stay when the tab closes.
t500558bd =
    { $n ->
       *[other] 탭을 닫아도 파일 { $n }개가 남습니다.
    }

# What was there before is {path}.
td07a4718 = 이전에 있던 파일은 이제 { $path }입니다.

# {name} is loaded into this shell.
t5bc879d1 = { $name }을(를) 이 셸에 불러왔습니다.

# Log saved: {path}
tcc43a8d9 = 로그 저장됨: { $path }

# Logging to {path}
td2342a94 = { $path }에 기록하는 중

# Cannot log: {e}
tb673f869 = 기록할 수 없습니다: { $e }

# Saved as HTML: {path}
t21558f46 = HTML로 저장됨: { $path }

# Saved as text: {path}
t17977298 = 텍스트로 저장됨: { $path }

# Keep
t555cbe68 = 남기기

# logging
t897ecb9e = 기록 중

# listening
t77104bea = 입력 수신

# Installing {key} on {host}…
t9e6d8462 = { $host }에 { $key } 설치하는 중…

# the connection ended
t36d02558 = 연결이 종료됨

# {key} is installed on {host}.
t4ae79143 = { $host }에 { $key }을(를) 설치했습니다.

# {host} has {key} already.
t12a2b3c2 = { $host }에 이미 { $key }이(가) 있습니다.

# {key} was not installed on {host}: {why}
t25610553 = { $host }에 { $key }을(를) 설치하지 못했습니다: { $why }

# Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this computer: allow it only if you trust them.
t108152c1 = 조직 컬렉션의 이 호스트들이 요청한 설정 없이 연결했습니다. 컬렉션을 편집할 수 있는 사람이 설정하며, 이 컴퓨터에서 동작합니다. 그 사람들을 신뢰할 때만 허용하세요.

# Not now
t2c3d6fce = 나중에

# Allow and reconnect
t6f3784ee = 허용하고 다시 연결

# {key} is installed on {host}. Sign in to {host} with it from now on?
ta04e62fb = { $host }에 { $key }을(를) 설치했습니다. 이제부터 이 키로 { $host }에 로그인하시겠습니까?

# Use it for {host}
t704df588 = { $host }에 사용

# Match case (Alt+C)
t692d685e = 대/소문자 구분 (Alt+C)

# Regular expression (Alt+R)
tc1b10302 = 정규식 (Alt+R)

# Drop to type their paths
t65840017 = 놓으면 경로를 입력합니다

# Drop to upload to {dir}
ta7f589b0 = 놓으면 { $dir }에 업로드합니다

# Drop to upload to the home folder
t1514f805 = 놓으면 홈 폴더에 업로드합니다

# The Files panel browses a server over SFTP; this pane is a shell on this computer.
t0e83f1c9 = 파일 패널은 SFTP로 서버를 탐색합니다. 이 창은 이 컴퓨터의 셸입니다.

# Saved in the vault.
t0d69c4e6 = 보관함에 저장했습니다.

# Save the password for {target} in the vault?
tceb19137 = { $target }의 비밀번호를 보관함에 저장하시겠습니까?

# Save the passphrase of {key_path} in the vault?
tc75d3456 = { $key_path }의 암호 문구를 보관함에 저장하시겠습니까?

# The host key for {host} has changed.
t1e510d66 = { $host }의 호스트 키가 변경되었습니다.

# If the server was reinstalled or its key replaced, trust the new key. If you do not know why it changed, do not: someone may be between you and the server, reading what you send.
t26f8b8a1 = 서버를 다시 설치했거나 키를 교체했다면 새 키를 신뢰하세요. 변경된 이유를 모른다면 신뢰하지 마세요. 누군가 서버와의 사이에서 전송 내용을 엿보고 있을 수 있습니다.

# Known
t3f42d62c = 기존 키

# {old}  (known_hosts line {line})
t8797a1b8 = { $old }  (known_hosts { $line }번 줄)

# Now
t8b3dc597 = 현재 키

# Trust the new key and connect
t48aebd90 = 새 키를 신뢰하고 연결

# Not trusted: {e}
tdfcff622 = 신뢰하지 못함: { $e }

# Connection lost. Trying again in {seconds} s (attempt {attempt} of {attempts}).
t63f1b6c3 = 연결이 끊어졌습니다. { $seconds }초 후 다시 시도합니다({ $attempts }회 중 { $attempt }회째).

# Gave up after {n} attempt. Enter tries again. | Gave up after {n} attempts. Enter tries again.
t446dfb2c = { $n }회 시도 후 중단했습니다. Enter를 누르면 다시 시도합니다.

# Connection lost. Enter tries again.
t1ca41f48 = 연결이 끊어졌습니다. Enter를 누르면 다시 시도합니다.

# {why}. Enter starts it again.
tcad1f44f = { $why }. Enter를 누르면 다시 시작합니다.

# {why}. Enter reconnects.
t9788f089 = { $why }. Enter를 누르면 다시 연결합니다.

# Could not connect. Enter tries again.
tfbba91f8 = 연결할 수 없습니다. Enter를 누르면 다시 시도합니다.

# Stop (Esc)
t47aaed65 = 중지 (Esc)

# Start again (Enter)
tbfd489be = 다시 시작 (Enter)

# Reconnect (Enter)
t06029ac3 = 다시 연결 (Enter)

# Font size {size}
t3fc7bcbc = 글꼴 크기 { $size }

# The pasted text could run commands. Paste again within 5 s to send it anyway.
t6e9aeddb = 붙여 넣은 텍스트가 명령을 실행할 수 있습니다. 그래도 보내려면 5초 안에 다시 붙여 넣으세요.

# Logging stopped: {e}
t435e7ac0 = 기록이 중지됨: { $e }

# Command Palette…
t14aa6ff7 = 명령 팔레트…

# Snippets…
t2b3c5b61 = 스니펫…

# Load Environment…
td34b2cc0 = 환경 불러오기…

# Place Config File…
t49f82f0c = 설정 파일 배치…

# Keep a File in the Vault…
t25c07703 = 보관함에 파일 보관…

# Keep {names} on the host
t80142336 = { $names }을(를) 호스트에 남기기

# Remove {names}
t4efeb00b = { $names } 삭제

# Unload {names}
t362b9a48 = { $names } 해제

# Find…
t1ecb565a = 찾기…

# Hide Files
t55bc30ae = 파일 숨기기

# Browse Files (SFTP)
tf41b1da0 = 파일 탐색 (SFTP)

# Forward a Port…
te7550adc = 포트 포워딩…

# Save Output as Text…
tffbf1682 = 출력을 텍스트로 저장…

# Save Output as HTML…
t30c151b0 = 출력을 HTML로 저장…

# with colors
te0d866bb = 색상 포함

# Stop Logging
td281e470 = 로그 기록 중지

# Start Logging
t72c41b76 = 로그 기록 시작

# Stop AI Reading This Pane
t9880e65f = AI의 이 창 읽기 중지

# Let AI Read This Pane…
ta9b9606a = AI가 이 창을 읽도록 허용…

# Split Right
t50db06c1 = 오른쪽으로 분할

# Split Down
t1165de29 = 아래로 분할

# Close Pane
t21a947cf = 창 닫기

# {client} may read this pane · {n} min left
ta9958111 = { $client }이(가) 이 창을 읽을 수 있음 · { $n }분 남음

# {client} wants to reach {host}, whose host key is not in known_hosts: AI activity has it, waiting for you.
tb7c4470c = { $client }이(가) { $host }에 연결하려 하지만 호스트 키가 known_hosts에 없습니다. AI 활동에서 지시를 기다리고 있습니다.

# {client} wants to run a command on {host}: AI activity has it, waiting for you.
tc4369c9f = { $client }이(가) { $host }에서 명령을 실행하려고 합니다. AI 활동에서 지시를 기다리고 있습니다.

# Paused: {client} waits until you let it go on.
t56154080 = 일시 중지됨: 계속하도록 허용할 때까지 { $client }은(는) 기다립니다.

# {client} is using this tab: {n} command so far. | {client} is using this tab: {n} commands so far.
ta805a0f4 =
    { $n ->
       *[other] { $client }이(가) 이 탭을 사용 중입니다: 지금까지 명령 { $n }개.
    }

# Let it go on
t6f36d148 = 계속

# Take access back
td619baa7 = 접근 회수

# No AI client is let in yet: Settings › AI adds one.
tdabeeb56 = 아직 AI 클라이언트가 없습니다: 설정 › AI에서 추가하세요.

# Let an AI client read this pane for {n} minutes?
t5bc3e821 = AI 클라이언트가 { $n }분 동안 이 창을 읽도록 허용할까요?

# It reads the pane's text: what programs printed, and what you typed at the prompt. It types nothing. You can stop it at any time.
tbabe0f81 = 창의 텍스트(프로그램 출력과 프롬프트에서 입력한 내용)를 읽습니다. 아무것도 입력하지 않습니다. 언제든지 중지할 수 있습니다.

# Config files · {category}
t59edc3e9 = 설정 파일 · { $category }

# placed: Enter places it again
taf8f6d41 = 배치됨: Enter를 누르면 다시 배치합니다

# {name} · {size} · permissions {mode}
ta22bb64e = { $name } · { $size } · 권한 { $mode }

# Where on {host}
t0f76d445 = { $host }의 위치

# Cannot place {name}: {e}
t1383f29b = { $name }을(를) 배치할 수 없습니다: { $e }

# Replace the one placed here until the tab closes
t5ca1c37e = 탭을 닫을 때까지 여기에 배치된 파일 교체

# What was there before still comes back when the tab closes.
t55130ddc = 이전에 있던 파일은 탭을 닫으면 돌아옵니다.

# Keep the one placed here
t840a8b5a = 여기에 배치된 파일 남기기

# It stays when the tab closes.
tb2bc8f3b = 탭을 닫아도 남습니다.

# {path} holds it already.
t3ec4172b = { $path }에 이미 있습니다.

# Place it to stay
t698a38cf = 계속 남도록 배치

# Place it until the tab closes
t19537c52 = 탭을 닫을 때까지 배치

# Then it is taken away.
t1302797a = 그다음 제거됩니다.

# Replace it, keeping the old one
tc95f7291 = 교체하고 기존 파일 보관

# As {path}
tfb10a76a = { $path }(으)로

# Replace it
t1e17fc0c = 교체

# The one there now is gone.
t7fa127b9 = 지금 있는 파일은 사라집니다.

# Replace the file there until the tab closes
t7e646019 = 탭을 닫을 때까지 그곳의 파일 교체

# The one there now is set aside, and comes back when the tab closes.
t8c121382 = 지금 있는 파일은 따로 옮겨 두었다가 탭을 닫으면 돌아옵니다.

# {path} is there already…
td716b366 = { $path }이(가) 이미 있습니다…

# Place at {path}…
tdcc97a76 = { $path }에 배치…

# Placed {name} at {path} until the tab closes.
t59328aae = { $name }을(를) 탭을 닫을 때까지 { $path }에 배치했습니다.

# Placed {name} at {path}.
tfce33e2b = { $name }을(를) { $path }에 배치했습니다.

# Took away {n} config file left here from before. | Took away {n} config files left here from before.
ta674430e =
    { $n ->
       *[other] 이전 세션에서 남은 설정 파일 { $n }개를 제거했습니다.
    }

# Left {path} as it is: it changed since it was placed.
tccbb9d92 = { $path }은(는) 그대로 두었습니다: 배치한 뒤 변경되었습니다.

# Kept encrypted as a config file, for this host, up to {max} KB.
tf7742770 = 이 호스트용 설정 파일로 암호화하여 보관합니다(최대 { $max }KB).

# A file on {host} to keep in the vault
t63904f7b = 보관함에 보관할 { $host }의 파일

# Kept {path} in the vault: see Settings › Config files.
t8589664d = { $path }을(를) 보관함에 보관했습니다: 설정 › 설정 파일을 확인하세요.

# Removing the config files placed…
tbd123099 = 배치된 설정 파일을 삭제하는 중…

# shellwing {plan} is yours on this device.
t747af1aa = 이제 이 기기에서 shellwing { $plan }을(를) 사용할 수 있습니다.

# The license key is removed from this device.
t30d0a5c0 = 이 기기에서 라이선스 키를 제거했습니다.

# The vault is not open: open it to keep a license key.
tf741233b = 보관함이 열려 있지 않습니다. 라이선스 키를 보관하려면 보관함을 여세요.

# Cannot keep the license key: {e}
t38dd3fb5 = 라이선스 키를 보관할 수 없습니다: { $e }

# Open a tab first
t6460fddf = 먼저 탭을 여세요

# Connect first
t0b55252f = 먼저 연결하세요

# Notes for {host}
ta77bd589 = { $host }용 노트

# Notes · {category}
tbb112cdf = 노트 · { $category }

# The window closed.
t26993482 = 창이 닫혔습니다.

# its collection's settings for {names} wait until you allow them, on a tab to it
t3306232b = 컬렉션의 { $names } 설정이 이 호스트로 연결된 탭에서 허용되기를 기다리고 있습니다

# Stop and close
tb789bdac = 중지하고 닫기

# Close the tab?
tc626ae98 = 탭을 닫으시겠습니까?

# It is still running: closing stops it on the hosts it has not ended on.
t853369a2 = 아직 실행 중입니다. 닫으면 아직 끝나지 않은 호스트에서 중지됩니다.

# the system's package manager
t11465c20 = 시스템 패키지 관리자

# the App Store
ta8cbd72e = App Store

# the Microsoft Store
t1df799a1 = Microsoft Store

# shellwing {version} is out: {by} updates it ({command}).
t270e30ba = shellwing { $version }이(가) 출시되었습니다: { $by }에서 업데이트합니다({ $command }).

# shellwing {version} is out: {by} updates it.
t34c8e3f2 = shellwing { $version }이(가) 출시되었습니다: { $by }에서 업데이트합니다.

# No folder to download to.
t2bfc1370 = 다운로드할 폴더가 없습니다.

# shellwing {version} is ready: it is installed when you quit, or now with Restart.
t4cc4357e = shellwing { $version } 준비 완료: 종료할 때 설치되며, 다시 시작을 누르면 지금 설치됩니다.

# Restart to update
tbbbbda26 = 다시 시작하여 업데이트

# Update available
t676409df = 업데이트 가능

# Downloading… {got} of {total}
taee668c2 = 다운로드 중… { $got } / { $total }

# Downloading… {got}
t4873b921 = 다운로드 중… { $got }

# New host…
t13806b73 = 새 호스트…

# Manage access…
t4003f650 = 접근 권한 관리…

# Give its key…
t5f2231e7 = 키 전달…

# Secrets to change…
tdba41f83 = 변경할 비밀 정보…

# shellwing reads your SSH config and keys from this folder, and adds the hosts you trust to known_hosts.
tca1caced = shellwing은 이 폴더에서 SSH 설정과 키를 읽고, 신뢰한 호스트를 known_hosts에 추가합니다.

# shellwing syncs your vault through this folder.
t43080182 = shellwing은 이 폴더를 통해 보관함을 동기화합니다.

# shellwing keeps session logs in this folder.
t376f3374 = shellwing은 세션 로그를 이 폴더에 보관합니다.

# shellwing copies your hosts, settings and vault from this folder, shellwing.app's. shellwing.app keeps them too.
tf6a02287 = shellwing이 이 폴더(shellwing.app의 폴더)에서 호스트, 설정, 보관함을 복사합니다. shellwing.app에도 그대로 남습니다.

# Copied. Quit shellwing and open it again: it opens with the vault from shellwing.app.
t3d64bce0 = 복사했습니다. shellwing을 종료했다가 다시 열면 shellwing.app의 보관함으로 열립니다.

# Copied, without its key: quit shellwing and open it again, then open the vault with its passphrase or recovery key.
tc0528c95 = 키 없이 복사했습니다. shellwing을 종료했다가 다시 연 다음, 암호 문구 또는 복구 키로 보관함을 여세요.

# Over SSH only
t14e43465 = SSH 전용

# Snippets · {category}
t85f58d76 = 스니펫 · { $category }

# Enter · Alt+Enter: {n} pane | Enter · Alt+Enter: {n} panes
t3bbceccc = Enter · Alt+Enter: 창 { $n }개

# Snippet library…
tff254ce3 = 스니펫 라이브러리…

# {n} ready command to add | {n} ready commands to add
t134e12f0 =
    { $n ->
       *[other] 추가할 수 있는 명령 { $n }개
    }

# Open a tab first · Alt+Enter: add…
tcd0bb8f7 = 먼저 탭을 여세요 · Alt+Enter: 추가…

# Enter types it · Alt+Enter: add…
t7556b445 = Enter로 입력 · Alt+Enter: 추가…

# Library · {tool}
t8f5c1ee7 = 라이브러리 · { $tool }

# Open a tab first: a snippet runs in the focused pane.
t45260fd2 = 먼저 탭을 여세요. 스니펫은 선택된 창에서 실행됩니다.

# in this pane
t57139bb8 = 이 창에서

# in {n} pane | in {n} panes
tca97c422 = 창 { $n }개에서

# {snippet} · {panes} · {name} ({at} of {total})
t6748f755 = { $snippet } · { $panes } · { $name } ({ $at }/{ $total })

# Will run
teaaf5750 = 실행할 명령

# An environment this needs was deleted: edit the snippet.
tb37e7456 = 이 스니펫이 필요로 하는 환경이 삭제되었습니다. 스니펫을 편집하세요.

# loaded: Enter loads it again
t1a97d76a = 불러옴: Enter를 누르면 다시 불러옵니다

# Split the tab first: there is one pane to type in.
t72699bd1 = 먼저 탭을 분할하세요. 입력할 창이 하나뿐입니다.

# Close the pane?
tf2b43783 = 창을 닫으시겠습니까?

# The connection to {one} is open; closing ends it.
t7958d376 = { $one }에 대한 연결이 열려 있습니다. 닫으면 연결이 종료됩니다.

# {n} connection is open; closing ends it. | {n} connections are open; closing ends them.
tbac763bb = 연결 { $n }개가 열려 있습니다. 닫으면 연결이 종료됩니다.

# Not allowed: {e}
t839d4e8b = 허용하지 못했습니다: { $e }

# Cannot open a terminal: {e}
t3ffc1c98 = 터미널을 열 수 없습니다: { $e }

# shellwing cannot lock here: this system has no way to ask that it is you.
t222eeef4 = 여기서는 shellwing을 잠글 수 없습니다. 이 시스템에는 본인임을 확인할 방법이 없습니다.

# A connection is open; quitting closes it.
tf3732b18 = 연결이 열려 있습니다. 종료하면 연결이 닫힙니다.

# {n} connection is open; quitting closes it. | {n} connections are open; quitting closes them.
td41065cb = 연결 { $n }개가 열려 있습니다. 종료하면 연결이 닫힙니다.

# Restart
t2f44ed8c = 다시 시작

# Restart to install the update?
tdab4b0cf = 다시 시작하여 업데이트를 설치하시겠습니까?

# Quit shellwing?
tfa31f588 = shellwing을 종료하시겠습니까?

# Syncing the notes before quitting…
tb66945de = 종료하기 전에 노트를 동기화하는 중…

# Choose a host on the left to connect.
tf7759ebb = 연결하려면 왼쪽에서 호스트를 선택하세요.

# Unlock the vault…
tdf659182 = 보관함 잠금 해제…

# Snippets, environments and config files are in it.
t1646a763 = 스니펫, 환경, 설정 파일이 그 안에 있습니다.

# Another tab to {title}
ta46c00f0 = { $title }에 새 탭으로 연결

# Split right, to {title}
tef0930dc = 오른쪽으로 분할하여 { $title }에 연결

# Split down, to {title}
tfe6ae2e4 = 아래로 분할하여 { $title }에 연결

# Close the tab
t1c6c1637 = 탭 닫기

# Stop typing in every pane
tfa86f71a = 모든 창에 입력 중지

# Type in every pane of this tab
t047bdf97 = 이 탭의 모든 창에 입력

# All {count} tabs, by host…
t4780291e = 호스트별 전체 탭 { $count }개…

# Find in {title}…
t9f86553f = { $title }에서 찾기…

# Save the output of {title} as text…
t8947128e = { $title }의 출력을 텍스트로 저장…

# Save the output of {title} as HTML, with colors…
t1c2d8b8c = { $title }의 출력을 색상 포함 HTML로 저장…

# Stop logging {title}
t87730020 = { $title } 로그 기록 중지

# Log {title} to a file
t2f1b2b25 = { $title } 로그를 파일에 기록

# Hide the files
td567c539 = 파일 숨기기

# Files on {title}
t13c5bc91 = { $title }의 파일

# Forward a port through {title}…
t9f033387 = { $title }을(를) 통해 포트 포워딩…

# Unload environment: {names}
tbe80f7b5 = 환경 해제: { $names }

# Run on hosts…
t8ceaeff0 = 호스트에서 실행…

# Change theme…
t85a401b4 = 테마 변경…

# Hide the host list
td7560c88 = 호스트 목록 숨기기

# Show the host list
t4754a8f9 = 호스트 목록 표시

# Saved passwords and passphrases…
tdfc17c92 = 저장된 비밀번호 및 암호 문구…

# Lock the vault
tc05449a1 = 보관함 잠그기

# Lock shellwing
ta4580143 = shellwing 잠그기

# Sync now with {place}
t8aad97ad = 지금 { $place }과(와) 동기화

# Secrets to change in {name}…
t6dbdbc5f = { $name }에서 변경할 비밀 정보…

# Somebody who lost access could read them
t19bcc0de = 접근 권한을 잃은 사용자가 읽을 수 있었음

# Manage access to {name}…
t56bf0afe = { $name } 접근 권한 관리…

# Who may connect, edit or manage it
t63fb49f5 = 연결, 편집 또는 관리할 수 있는 사용자

# Give the key of {name}…
t57ffca8e = { $name } 키 전달…

# To the people granted it who wait for it
tee158d1d = 권한을 받고 키를 기다리는 사용자에게

# Sync passwords with a folder…
t74de6b57 = 폴더와 비밀번호 동기화…

# Sync passwords with a server…
tc73a9bf6 = 서버와 비밀번호 동기화…

# Restart to install shellwing {version}
taadea299 = 다시 시작하여 shellwing { $version } 설치

# shellwing {version} is out…
tab699ac8 = shellwing { $version } 출시…

# Check for updates
t70ad7706 = 업데이트 확인

# New group…
t2c0113fa = 새 그룹…

# Undo import from {app}
t971f8deb = { $app }에서 가져오기 취소

# Edit host {name}…
te6b404e6 = 호스트 { $name } 편집…

# Edit hosts.toml
tbfa1762c = hosts.toml 편집

# Edit config.toml
tf108a14d = config.toml 편집

# No snippet for this host: add one in Settings › Snippets.
tdd2847bb = 이 호스트용 스니펫이 없습니다: 설정 › 스니펫에서 추가하세요.

# No config file for this host: add one in Settings › Config files.
t4b38a37d = 이 호스트용 설정 파일이 없습니다: 설정 › 설정 파일에서 추가하세요.

# No environment for this host: add one in Settings › Environments.
t1b95315b = 이 호스트용 환경이 없습니다: 설정 › 환경에서 추가하세요.

# This host uses the theme `{t}` from hosts.toml; change it there.
td55512c8 = 이 호스트는 hosts.toml에 지정된 `{ $t }` 테마를 사용합니다. 그곳에서 변경하세요.

# Synced {n} change from other devices. | Synced {n} changes from other devices.
tffe9e6a0 = 다른 기기의 변경 사항 { $n }개를 동기화했습니다.

# A note was changed on two devices: the other version is kept as {title}.
t9024ea9c = 노트가 두 기기에서 변경되었습니다. 다른 버전은 { $title }(으)로 보관했습니다.

# {n} note was changed on two devices: the other version is kept beside it. | {n} notes were changed on two devices: the other versions are kept beside them.
tbe970732 = 노트 { $n }개가 두 기기에서 변경되었습니다. 다른 버전은 옆에 보관했습니다.

# Somebody lost access to {name}: its key is replaced. Change what they could read: Secrets to change in {name}, in the palette.
t6b22b8e8 = 누군가 { $name }에 대한 접근 권한을 잃음: 키가 교체되었습니다. 그 사용자가 읽을 수 있었던 항목을 변경하세요: 팔레트의 '{ $name }에서 변경할 비밀 정보'.

# Somebody lost access to {name}: its key is replaced.
t189f91dc = 누군가 { $name }에 대한 접근 권한을 잃음: 키가 교체되었습니다.

# Another device started over at {place}: this device stopped syncing there. Connect again in Settings › Sync to join the vault there.
tc6181798 = 다른 기기가 { $place }에서 처음부터 다시 시작했습니다. 이 기기는 그곳으로의 동기화를 멈췄습니다. 설정 › 동기화에서 다시 연결하면 그곳의 보관함에 참여할 수 있습니다.

# Sync: {e}
t8cb8c8c3 = 동기화: { $e }

# The other device refused to let this one in.
t1d4ed983 = 다른 기기에서 이 기기의 참여를 거부했습니다.

# No device let this one in within 10 minutes. Ask again, or use the recovery key.
t410f845d = 10분 안에 이 기기의 참여를 승인한 기기가 없습니다. 다시 요청하거나 복구 키를 사용하세요.

# Pairing: {e}
te7df26f8 = 페어링: { $e }

# Let {device} into this vault?
tfab743ab = { $device }이(가) 이 보관함에 참여하도록 허용하시겠습니까?

# It gets everything the vault holds: passwords, keys, snippets and hosts. Approve only if {device} shows the code {code}.
tc6029096 = 이 기기는 보관함의 모든 항목(비밀번호, 키, 스니펫, 호스트)을 받게 됩니다. { $device }에 표시된 코드가 { $code }인 경우에만 승인하세요.

# Approve
te6edf55a = 승인

# The vault is locked
t78b7a6ee = 보관함이 잠겨 있습니다

# Its passphrase opens it, or its recovery key (13 groups of four). Esc leaves it locked: Unlock the vault, in the palette, asks again.
t5eb207c8 = 암호 문구 또는 복구 키(4자씩 13묶음)로 열 수 있습니다. Esc를 누르면 잠긴 상태로 유지되며, 팔레트의 '보관함 잠금 해제'로 다시 열 수 있습니다.

# The system keychain lost the vault's key
t444b9525 = 시스템 키체인에서 보관함 키가 사라졌습니다

# Its recovery key (13 groups of four) opens it, and puts the key back in the keychain.
ta628efeb = 복구 키(4자씩 13묶음)로 열면 키가 키체인에 다시 저장됩니다.

# {name} is asking
ta753cd6b = { $name } 요청 중

# Or type the passphrase here.
tb78be92d = 또는 여기에 암호 문구를 입력하세요.

# The vault's passphrase, or its recovery key
t81044cdb = 보관함 암호 문구 또는 복구 키

# The recovery key
tbaa8dc18 = 복구 키

# The vault is open.
t3773d56a = 보관함이 열렸습니다.

# Not opened that way: {e}
t7693053c = 이 방법으로 열지 못했습니다: { $e }

# Type it again
ta4c19926 = 다시 입력하세요

# To be sure of it.
te7d01782 = 확인을 위해 한 번 더 입력합니다.

# There is no system keychain to keep the vault's key
t04970b55 = 보관함 키를 보관할 시스템 키체인이 없습니다

# A passphrase keeps it instead: you type it when shellwing starts. At least {min} characters. Esc: no saved passwords, keys or sync this time.
t2fd0f1b3 = 대신 암호 문구로 보호하며, shellwing을 시작할 때 입력합니다. 최소 { $min }자. Esc: 이번에는 저장된 비밀번호, 키, 동기화를 사용하지 않습니다.

# A passphrase for the vault
t25841dd8 = 보관함 암호 문구

# It opens the vault where the system keychain cannot. At least {min} characters.
tf7ebf632 = 시스템 키체인을 사용할 수 없을 때 보관함을 엽니다. 최소 { $min }자.

# Easy to guess: strength {strength} of 4
tfef8d16e = 추측하기 쉽습니다: 강도 { $strength }/4

# Someone with this computer's files could find it and open the vault. Type it again to keep it, or type a stronger one instead: several unrelated words work well.
t1c53c624 = 이 컴퓨터의 파일을 손에 넣은 사람이 알아내어 보관함을 열 수 있습니다. 그대로 쓰려면 다시 입력하고, 아니면 더 강한 것을 대신 입력하세요. 서로 관련 없는 단어 여러 개를 사용하면 좋습니다.

# For this computer only
t74f54351 = 이 컴퓨터 전용

# It keeps the vault's key here, and never leaves it. What syncs is sealed with other keys: the recovery key, and the sync passphrase if one is set.
t2b0ec831 = 보관함의 키를 이 컴퓨터에서 지키며, 이 컴퓨터 밖으로 나가지 않습니다. 동기화되는 데이터는 다른 키로 봉인됩니다: 복구 키, 그리고 설정된 경우 동기화 암호 문구입니다.

# A passphrase
tf2500b30 = 암호 문구

# That does not open it: {e}.
tdcd34ef8 = 열 수 없습니다: { $e }.

# The vault stays locked: {e}
t05ea3b39 = 보관함이 잠긴 상태로 유지됩니다: { $e }

# Too short: at least {min} characters.
tff7b3675 = 너무 짧습니다. 최소 { $min }자가 필요합니다.

# The two were not the same.
t60aece29 = 두 입력이 일치하지 않습니다.

# Recovery key
t02904a59 = 복구 키

# Enter copies
t4cc7b1ae = Enter 복사

# Write this key down and keep it safe.
t86925e9b = 이 키를 적어 안전한 곳에 보관하세요.

# It opens the vault if the passphrase is forgotten; Settings › Vault shows it again.
t1de04861 = 암호 문구를 잊었을 때 보관함을 열 수 있습니다. 설정 › 보관함에서 다시 볼 수 있습니다.

# The vault is ready; its passphrase keeps it.
t41eb3235 = 보관함이 준비되었습니다. 암호 문구로 보호됩니다.

# The passphrase opens the vault too now.
tb612b2c2 = 이제 암호 문구로도 보관함을 열 수 있습니다.

# No passphrase set: {e}
t41c038bf = 암호 문구를 설정하지 못함: { $e }

# A passphrase that joins new devices
tde75a705 = 새 기기 추가용 암호 문구

# Typed on a new device that syncs the same folder, instead of the recovery key. Anyone who can read the folder can try to guess it: four or more unrelated words, at least {min} characters.
t703339bb = 같은 폴더를 동기화하는 새 기기에서 복구 키 대신 입력합니다. 폴더를 읽을 수 있는 사람은 누구나 추측을 시도할 수 있으므로, 서로 관련 없는 단어 네 개 이상, 최소 { $min }자로 만드세요.

# A sync passphrase
ta0a73805 = 동기화 암호 문구

# {place} lets a passphrase join its vault
t2ac4c55f = { $place }에서는 암호 문구로 보관함에 참여할 수 있습니다

# The one set on a device that syncs (Settings › Sync). Secrets saved here are kept and merged.
t14a40721 = 동기화 중인 기기에서 설정한 암호 문구입니다(설정 › 동기화). 이 기기에 저장된 비밀 정보는 유지되고 병합됩니다.

# The sync passphrase
t9fb2f5f5 = 동기화 암호 문구

# Too easy to guess (strength {strength} of 4; 3 is needed). Several unrelated words work well.
tb51562c6 = 추측하기 너무 쉽습니다(강도 { $strength }/4, 3 이상 필요). 서로 관련 없는 단어 여러 개를 사용하면 좋습니다.

# Not set: this device does not sync.
t3aadb1e5 = 설정되지 않음: 이 기기는 동기화하지 않습니다.

# Setting the sync passphrase…
tbf6d3ccf = 동기화 암호 문구 설정하는 중…

# New devices can join with the sync passphrase now.
t2bd178bc = 이제 새 기기가 동기화 암호 문구로 참여할 수 있습니다.

# Not set: {e}
t8229a0e7 = 설정되지 않음: { $e }

# Joining…
taa884c51 = 참여하는 중…

# Cannot join: {e}
t6d9d6813 = 참여할 수 없습니다: { $e }

# Approve it on a device that syncs
t70c052c8 = 동기화 중인 기기에서 승인

# That device asks whether to let this one in; you check both show the same code.
tb533a5e4 = 해당 기기에서 이 기기의 참여를 허용할지 묻습니다. 두 기기에 같은 코드가 표시되는지 확인하세요.

# Type the recovery key
te9ca27fa = 복구 키 입력

# The 13 groups of four from when syncing started.
t23f96b77 = 동기화를 시작할 때 받은 4자씩 13묶음.

# Type the sync passphrase
t8cd53b17 = 동기화 암호 문구 입력

# The one a device that syncs set to let new devices join.
taf23bf2b = 동기화 중인 기기에서 새 기기 추가용으로 설정한 암호 문구.

# Start over here
taae11fcb = 여기서 처음부터 다시 시작

# Delete the vault there, for every device, and sync this one instead.
t2f052f15 = 그곳의 보관함을 모든 기기에서 삭제하고 대신 이 보관함을 동기화합니다.

# {folder} holds a vault from another device: join it
t3ef84906 = { $folder }에 다른 기기의 보관함이 있음: 참여

# It is deleted for every device. The devices that sync there stop syncing, and join the vault from here again. What each device holds stays on it.
t4724ef65 = 모든 기기에서 삭제됩니다. 그곳으로 동기화하는 기기들은 동기화를 멈추고, 여기서 보관함에 다시 참여합니다. 각 기기에 있는 것은 그대로 남습니다.

# Delete and start over
t09c44b27 = 삭제하고 다시 시작

# Delete the vault at {place}?
tf1213c1e = { $place }의 보관함을 삭제할까요?

# Starting over…
t977f653f = 처음부터 다시 시작하는 중…

# Cannot sync: {e}
td3aecb42 = 동기화할 수 없습니다: { $e }

# Code {code}
t0e7c074b = 코드 { $code }

# {device} asks whether to let this device in. Approve there if it shows this same code.
t24c15ff5 = { $device }에서 이 기기의 참여를 허용할지 묻습니다. 같은 코드가 표시되면 그 기기에서 승인하세요.

# Waiting for a device that syncs
t6e41520f = 동기화 중인 기기를 기다리는 중

# Open shellwing on a device that syncs this folder: it asks whether to let this one in. Esc cancels.
ted2b04ee = 이 폴더를 동기화하는 기기에서 shellwing을 여세요. 이 기기의 참여를 허용할지 묻습니다. Esc를 누르면 취소됩니다.

# Sync with this folder
t8eb0599a = 이 폴더와 동기화

# Cannot keep the password: {e}
tcf7fa2ce = 비밀번호를 보관할 수 없습니다: { $e }

# it is still opening
tdc19bf2a = 아직 여는 중

# Cannot sync: the vault: {why}.
tad5847da = 동기화할 수 없습니다. 보관함: { $why }.

# This vault synced with another Microsoft account here
t2a5f6a77 = 이 보관함은 여기서 다른 Microsoft 계정과 동기화되었습니다

# Your devices sync through one Microsoft account's OneDrive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t09c91085 = 기기들은 하나의 Microsoft 계정 OneDrive를 통해 동기화됩니다. 이전에 사용한 계정을 의도했다면 그 계정으로 로그인하세요. { $account }은(는) 다른 계정이며, 다른 기기들은 그곳에 없습니다.

# Not connected: another Microsoft account.
teaa1105d = 연결되지 않음: 다른 Microsoft 계정입니다.

# This vault synced with another Dropbox account here
t6eac4fcd = 이 보관함은 여기서 다른 Dropbox 계정과 동기화되었습니다

# Your devices sync through one Dropbox account. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t6eefe9fd = 기기들은 하나의 Dropbox 계정을 통해 동기화됩니다. 이전에 사용한 계정을 의도했다면 그 계정으로 로그인하세요. { $account }은(는) 다른 계정이며, 다른 기기들은 그곳에 없습니다.

# Not connected: another Dropbox account.
t50118333 = 연결되지 않음: 다른 Dropbox 계정입니다.

# This vault synced with another Google account here
t034ab2ca = 이 보관함은 여기서 다른 Google 계정과 동기화되었습니다

# Your devices sync through one Google account's Drive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t081948c0 = 기기들은 하나의 Google 계정 드라이브를 통해 동기화됩니다. 이전에 사용한 계정을 의도했다면 그 계정으로 로그인하세요. { $account }은(는) 다른 계정이며, 다른 기기들은 그곳에 없습니다.

# Not connected: another Google account.
t49ca10e8 = 연결되지 않음: 다른 Google 계정입니다.

# Use {account}
t6031bd93 = { $account } 사용

# Connecting to {place}…
tea99befd = { $place }에 연결하는 중…

# What the vault keeps there is encrypted, but anyone can see how many hosts it holds and when your devices sync. A private repository is safer.
t5376e59a = 보관함이 그곳에 저장하는 내용은 암호화되어 있지만, 호스트가 몇 개인지와 기기가 언제 동기화하는지는 누구나 볼 수 있습니다. 비공개 저장소가 더 안전합니다.

# Use another repository
tbbd1ade5 = 다른 저장소 사용

# Anyone can read this repository
t8df04abb = 이 저장소는 누구나 읽을 수 있습니다

# Not connected: anyone can read this repository.
t649a5b7d = 연결되지 않음: 이 저장소는 누구나 읽을 수 있습니다.

# Connecting…
t4d2cf951 = 연결하는 중…

# The vault: {why}.
t775cecf8 = 보관함: { $why }.

# Joined: this device syncs with {place}.
t8992145b = 참여했습니다. 이 기기는 { $place }과(와) 동기화합니다.

# Cannot save where the vault syncs: {e}
t7eec807c = 보관함 동기화 위치를 저장할 수 없습니다: { $e }

# {folder} holds a vault from another device.
tccddb8cb = { $folder }에 다른 기기의 보관함이 있습니다.

# Type its recovery key to share it. Secrets saved here are kept and merged.
t7915bff9 = 공유하려면 해당 보관함의 복구 키를 입력하세요. 이 기기에 저장된 비밀 정보는 유지되고 병합됩니다.

# That recovery key does not open it.
t2418fa69 = 이 복구 키로는 열 수 없습니다.

# Check each group of four; letters and case do not need to be exact.
t6a984230 = 4자 묶음을 하나씩 확인하세요. 비슷한 글자와 대소문자는 정확하지 않아도 됩니다.

# Recovery key: XXXX-XXXX-…
t931d6f73 = 복구 키: XXXX-XXXX-…

# Connected
t7bf69370 = 연결됨

# Other hosts · connected first
t63758b2c = 다른 호스트 · 연결된 호스트 먼저

# Install {key} on…
t80b2a794 = { $key } 설치 대상…

# {key} goes on here once connected.
t02f786c3 = 연결되면 여기에 { $key }이(가) 설치됩니다.

# no config directory
t33e2c7cb = 설정 디렉터리 없음

# {host} signs in with {key} from now on.
t054dfae0 = 이제부터 { $host }에 { $key }(으)로 로그인합니다.

# Cannot edit hosts.toml: {e}
t917924da = hosts.toml을 편집할 수 없습니다: { $e }

# Saved {name}.
t966c9f6d = { $name }을(를) 저장했습니다.

# Collections need syncing with a shellwing server.
t2c569ab8 = 컬렉션을 사용하려면 shellwing 서버와 동기화해야 합니다.

# Cannot list who waits: {e}
t27666c65 = 기다리는 사용자 목록을 가져올 수 없습니다: { $e }

# Fingerprint {fingerprint}: compare it with the one on their Profile page, then give.
te5720513 = 지문 { $fingerprint }: 상대방의 프로필 페이지에 있는 지문과 비교한 뒤 전달하세요.

# Suspended in the organization: they can have it once they are back.
t52d41370 = 조직에서 정지됨: 복귀하면 받을 수 있습니다.

# Has no encryption key yet: they sync the shellwing app with the server once.
t7c7319f3 = 아직 암호화 키가 없음: 상대방이 shellwing 앱을 서버와 한 번 동기화해야 합니다.

# Everybody with access holds the key.
td9e661ee = 접근 권한이 있는 모든 사용자가 키를 갖고 있습니다.

# Give the key of {name} to whom?
t2cdda213 = { $name } 키를 누구에게 전달할까요?

# Cannot read who has access: {e}
t5566362d = 접근 권한이 있는 사용자를 읽을 수 없습니다: { $e }

# {permission}, a group
t7a59c6dc = { $permission }, 그룹

# Grant somebody…
td007775d = 접근 권한 부여…

# A person or a group of the organization
tf1974207 = 조직의 사용자 또는 그룹

# Who has access to {name}
t7a73df49 = { $name }에 접근할 수 있는 사용자

# Owner: has Manage already
t430fba35 = 소유자: 이미 '관리' 권한 있음

# Suspended: has it once active again
td816223c = 정지됨: 다시 활성화되면 권한을 받음

# A group: everybody in it
t185fe798 = 그룹: 그룹의 모든 사용자

# Everybody of the organization has access already.
t65fbe8e5 = 조직의 모든 사용자가 이미 접근 권한을 갖고 있습니다.

# Grant {name} to whom?
tc1a460bb = { $name } 접근 권한을 누구에게 부여할까요?

# {detail} · now
t9ca9aebd = { $detail } · 현재

# Take access away
t095b309e = 접근 권한 회수

# The collection gets a new key, which they never have
tf16d52b6 = 컬렉션에 새 키가 생기며, 그 사용자는 이 키를 갖지 못합니다

# What may {who} do in {name}?
tcfce5912 = { $who }님은 { $name }에서 무엇을 할 수 있나요?

# {who} no longer has access to {name}.
tc39eb663 = { $who }님은 이제 { $name }에 접근할 수 없습니다.

# {who} has {permission} on {name} now.
tf84e42da = 이제 { $who }님은 { $name }에 대해 '{ $permission }' 권한을 갖습니다.

# {who} has {permission} on {name}. Give them its key once they wait for it: Give the key of {name}, in the palette.
t73393a50 = { $who }님은 { $name }에 대해 '{ $permission }' 권한을 갖습니다. 키를 기다리게 되면 전달하세요: 팔레트의 '{ $name } 키 전달'.

# Access was not changed: {e}
tdf3aeb2c = 접근 권한이 변경되지 않음: { $e }

# All changed: take this list away
tc0346301 = 모두 변경함: 이 목록 제거

# Change each where it is used, then here in the collection.
t4e94b74c = 각 항목을 사용하는 곳에서 변경한 다음, 여기 컬렉션에서 변경하세요.

# Somebody who lost access to {name} could read these: change them
t4bd96d3f = { $name }에 대한 접근 권한을 잃은 사용자가 이 항목을 읽을 수 있었습니다: 변경하세요

# {name} has the key of {collection} now.
t4dd83f7b = 이제 { $name }님이 { $collection } 키를 갖고 있습니다.

# The key was not given: {e}
t9260982f = 키를 전달하지 못함: { $e }

# Saved the group {name}.
t58507cbd = { $name } 그룹을 저장했습니다.

# Deleted the group {name}.
t2dbe70db = { $name } 그룹을 삭제했습니다.

# Imported {n} host from {app}. | Imported {n} hosts from {app}.
t57e0e370 = { $app }에서 호스트 { $n }개를 가져왔습니다.

# {n} left out. | {n} left out.
t96ae7881 = { $n }개는 제외했습니다.

# The palette can undo it.
t21bfdf84 = 팔레트에서 취소할 수 있습니다.

# The import from {app} is undone.
t5f37b9b7 = { $app }에서 가져온 것을 취소했습니다.

# Session logs need Plus.
t02e04eec = 세션 로그에는 Plus가 필요합니다.

# Port 8080 here reaches localhost:80 as the server sees it.
t51796bc3 = 이 컴퓨터의 포트 8080이 서버 기준 localhost:80으로 연결됩니다.

# Port 9000 on the server reaches localhost:3000 here.
t79226dc9 = 서버의 포트 9000이 이 컴퓨터의 localhost:3000으로 연결됩니다.

# A SOCKS proxy on port 1080 here; connections go out from the server.
t8be5905e = 이 컴퓨터의 포트 1080에서 SOCKS 프록시를 실행하며, 연결은 서버에서 나갑니다.

# For this tab, until it is closed
tfe049b9e = 이 탭을 닫을 때까지만

# To forward on every connection, add it to the host's forward list in hosts.toml.
te97c1f00 = 연결할 때마다 포워딩하려면 hosts.toml에서 호스트의 포워딩 목록에 추가하세요.

# Syncing. Write this key down and keep it safe.
t967ce868 = 동기화 중입니다. 이 키를 적어 안전한 곳에 보관하세요.

# The key of the synced vault.
te0a56fe7 = 동기화된 보관함의 키.

# Another device needs it to join; it also opens the vault if this device is lost.
ta32e11fd = 다른 기기를 추가할 때 필요하며, 이 기기를 잃어버렸을 때 보관함을 여는 데도 사용됩니다.

# the vault is still opening
t0cf7277a = 보관함을 아직 여는 중

# No saved passwords: {why}.
tf97d3647 = 저장된 비밀번호를 사용할 수 없음: { $why }.

# Password for {target}
t2cd4c302 = { $target }의 비밀번호

# Enter to forget
t7512451f = Enter: 삭제

# Passphrase of {key_path}
t328fcceb = { $key_path }의 암호 문구

# Cannot read the vault: {e}
taee646ba = 보관함을 읽을 수 없습니다: { $e }

# Nothing saved yet: after a password works, the pane offers to save it.
t586cd916 = 아직 저장된 항목이 없습니다. 비밀번호로 로그인에 성공하면 창에서 저장할지 묻습니다.

# Pairing cancelled.
t9bf01ace = 페어링이 취소되었습니다.

# Cannot take the list away: {e}
t65900621 = 목록을 제거할 수 없습니다: { $e }

# Forgotten.
te8ff7bb9 = 삭제했습니다.

# Theme: {name}
ted8446cd = 테마: { $name }

# Cannot read the key: {e}
t744465b3 = 키를 읽을 수 없습니다: { $e }

# the system keychain does not hold the vault's key: without a passphrase, only the recovery key would open it
td554dbfe = 시스템 키체인에 보관함 키가 없음: 암호 문구가 없으면 복구 키로만 열 수 있습니다

# The vault opens with the system keychain alone now.
t5426fdee = 이제 시스템 키체인만으로 보관함이 열립니다.

# Passphrase kept: {e}.
tcc4fe4d2 = 암호 문구가 유지됨: { $e }.

# Presence
t834965a4 = 본인 확인

# {name} opens the vault now, as its passphrase does.
t30f109d1 = 이제 암호 문구처럼 { $name }(으)로도 보관함을 열 수 있습니다.

# {name} no longer opens the vault.
t92f8fdac = 이제 { $name }(으)로 보관함을 열 수 없습니다.

# The vault is locked.
tc91b8040 = 보관함이 잠겼습니다.

# The vault cannot lock: the system keychain opens it, or it has no passphrase.
t2e6801fd = 보관함을 잠글 수 없습니다. 시스템 키체인으로 열리거나 암호 문구가 없습니다.

# The vault's key is out of the system keychain: each start asks for the passphrase.
tc8dd0fb9 = 시스템 키체인에서 보관함 키를 제거했습니다. 시작할 때마다 암호 문구를 묻습니다.

# The key stays in the keychain: {e}.
tdbb24cfc = 키가 키체인에 남아 있습니다: { $e }.

# New devices join with the recovery key, or by approving them.
t4b5eba19 = 새 기기는 복구 키 또는 승인을 통해 참여합니다.

# Not stopped: {e}
t3ea0b584 = 중지되지 않음: { $e }

# The system keychain keeps the vault's key now.
tbdfd4327 = 이제 시스템 키체인에 보관함 키가 보관됩니다.

# Stopped syncing. What is there and the secrets here are kept.
t4ba0ed42 = 동기화를 중지했습니다. 동기화 위치의 데이터와 이 기기의 비밀 정보는 그대로 유지됩니다.

# Cannot create the file: {e}
te92446ce = 파일을 만들 수 없습니다: { $e }

# No config directory.
t16df9b1f = 설정 디렉터리가 없습니다.

# The vault locked: {n} minute without use. | The vault locked: {n} minutes without use.
t9abc648a = 보관함이 잠겼습니다: { $n }분 동안 사용하지 않음.

# Passwords cannot be saved: {p}
t1ce3459e = 비밀번호를 저장할 수 없습니다: { $p }

# this computer
t7d16e2ca = 이 컴퓨터

# Local terminal
t50537e20 = 로컬 터미널

# Typing goes to {listening} of {n} pane. Click a pane's badge to leave it out or bring it back. | Typing goes to {listening} of {n} panes. Click a pane's badge to leave it out or bring it back.
t3023d2ae = 창 { $n }개 중 { $listening }개에 입력됩니다. 창의 배지를 클릭하면 제외하거나 다시 포함할 수 있습니다.

# Stop ({keys})
t6ae11828 = 중지 ({ $keys })

# This computer
tfa0d176a = 이 컴퓨터

# Favorites
t7c2c53ba = 즐겨찾기

# read only
t0d7ec241 = 읽기 전용

# waiting for its key
tb827ed42 = 키 대기 중

# Shared · {org}
t280d0e57 = 공유됨 · { $org }

# Shared
teb0bbef4 = 공유됨

# find a host, connect, run an action
t4b795631 = 호스트 찾기, 연결, 작업 실행

# a new tab
t8ed35e75 = 새 탭

# close the tab
teb891a97 = 탭 닫기

# next tab
ta7702de7 = 다음 탭

# go to a tab
tf70ede40 = 탭으로 이동

# show or hide the host list
t9489dcc2 = 호스트 목록 표시 또는 숨기기

# Choose a host on the left to connect
t8354c717 = 연결하려면 왼쪽에서 호스트를 선택하세요

# or press {keys} to find one, or to connect to user@host
t4f67c373 = 또는 { $keys }을(를) 눌러 호스트를 찾거나 user@host에 연결하세요

# Added by {client}, {date}
t54bde893 = { $client }이(가) 추가함, { $date }

# Connects to its hosts; cannot change them
t316bd4ec = 호스트에 연결할 수 있음, 변경은 불가

# Changes its hosts
t8d9014d3 = 호스트를 변경할 수 있음

# Manage
td7aff116 = 관리

# Edits, grants access and gives the key
t7c52884e = 편집, 접근 권한 부여, 키 전달 가능

# Shared in {org}: everybody granted it sees its hosts, end-to-end encrypted.
t2b0a441e = { $org }에서 공유됨: 접근 권한이 있는 모든 사용자가 호스트를 볼 수 있으며, 종단 간 암호화됩니다.

# Shared in an organization: everybody granted it sees its hosts, end-to-end encrypted.
tb7742f20 = 조직에서 공유됨: 접근 권한이 있는 모든 사용자가 호스트를 볼 수 있으며, 종단 간 암호화됩니다.

# Runs a command on this computer to connect: {command}
tb315c6bd = 연결하려고 이 컴퓨터에서 명령을 실행합니다: { $command }

# Goes through {hosts} first, as this computer knows them
t819b0018 = 먼저 { $hosts }을(를) 거칩니다(이 컴퓨터에 설정된 대로)

# Forwards ports: {forward}
tde2adb5a = 포트를 전달합니다: { $forward }

# Lets the host use your ssh-agent while connected
t848bef88 = 연결된 동안 호스트가 내 ssh-agent를 사용하게 합니다

# Lets its programs open windows here and read your keyboard (trusted X11)
ted3d4c0e = 그 프로그램이 여기에 창을 열고 키보드 입력을 읽게 합니다(신뢰된 X11)

# Lets its programs open windows here (X11)
t7d003faa = 그 프로그램이 여기에 창을 열게 합니다(X11)

# Takes the host's key the first time without asking you
tbda4f1d9 = 처음에는 묻지 않고 호스트 키를 받아들입니다

# Types a command into its shell once connected: {command}
t0a40f947 = 연결 후 셸에 명령을 입력합니다: { $command }

# Name: another host has this name.
tcf956656 = 이름: 다른 호스트가 이미 이 이름을 사용합니다.

# Alias: another host uses this.
t6d4194b8 = 별칭: 다른 호스트가 이미 사용합니다.

# The command is {size} KB; {max} KB at most.
ta78b9fbd = 명령이 { $size }KB입니다. 최대 { $max }KB입니다.

# {name}: a name takes {max} characters at most.
t190cce46 = { $name }: 이름은 최대 { $max }자입니다.

# {name} is {size} KB; a value takes {max} KB at most.
t8a0064ca = { $name }이(가) { $size }KB입니다. 값은 최대 { $max }KB입니다.

# {count} variables; {max} at most.
t1c9f770c = 변수가 { $count }개입니다. 최대 { $max }개입니다.

# The variables come to {size} KB; {max} KB at most.
tdbf76954 = 변수 합계가 { $size }KB입니다. 최대 { $max }KB입니다.

# The file is {size} KB; {max} KB at most.
tf2bc7ef2 = 파일이 { $size }KB입니다. 최대 { $max }KB입니다.

# The note is {size} KB; {max} KB at most.
td5e1ea7c = 노트가 { $size }KB입니다. 최대 { $max }KB입니다.

# The image is {size} KB; {max} KB at most.
t7bb41ed9 = 이미지가 { $size }KB입니다. 최대 { $max }KB입니다.

# The note's images come to {size} MB; {max} MB at most.
t085c57f3 = 노트의 이미지가 모두 { $size }MB입니다. 최대 { $max }MB입니다.

# Not an image that can be kept: a PNG or a JPEG.
tccae79a4 = 보관할 수 있는 이미지가 아닙니다: PNG 또는 JPEG만 됩니다.

# The shell did not take the variables: it is not at its prompt, or not a POSIX shell (sh, bash, zsh).
ta1a9b215 = 셸이 변수를 받지 않았습니다. 프롬프트 상태가 아니거나 POSIX 셸(sh, bash, zsh)이 아닙니다.

# It has no variables.
t0993a534 = 변수가 없습니다.

# With the ones loaded, that comes to {size} KB; a shell takes {max} KB at most: unload one first.
t3883bd87 = 불러온 것과 합치면 { $size }KB입니다. 셸은 최대 { $max }KB까지 받습니다. 먼저 하나를 해제하세요.

# Server
t6d7302f2 = 서버

# Database
tf09430d8 = 데이터베이스

# Web
t72645431 = 웹

# Container
tb23d4718 = 컨테이너

# Firewall
tce907b11 = 방화벽

# Router
t922ed124 = 라우터

# Storage
t34eddf06 = 스토리지

# Home network
t674f73a8 = 홈 네트워크

# Compute
t5bc0161a = 컴퓨팅

# Mail
t53707c4e = 메일

# Desktop
t64215c53 = 데스크톱

# Bastion
tad4e4b8f = 배스천

# Test
t2ffcbe05 = 테스트

# Sync through a folder, WebDAV, S3, Git or a shellwing server; up to {count} hosts given to AI.
tdb330614 = 폴더, WebDAV, S3, Git 또는 shellwing 서버로 동기화. AI에 허용하는 호스트는 최대 { $count }개.

# Sync through Google Drive, OneDrive, iCloud and Dropbox too, and AI and session logs without limits.
t6ac3c7f4 = Google Drive, OneDrive, iCloud, Dropbox로도 동기화하고, AI와 세션 로그는 무제한.

# Plus, with shellwing cloud.
tec960429 = Plus의 모든 기능에 shellwing cloud 추가.

# Pro for an organization, by the person.
td589724e = 조직용 Pro, 사용자당 요금.

# Trial, until {day}
te47bf0ad = 체험판, { $day }까지

# Until {day}
t78539927 = { $day }까지

# Ended {day}: it keeps working until {until}.
taa03ef53 = { $day }에 만료됨: { $until }까지는 계속 작동합니다.

# Ended {day}: Free since {since}.
t2339fb55 = { $day }에 만료됨: { $since }부터 Free.

# This is not a valid shellwing license key.
tb120175c = 유효한 shellwing 라이선스 키가 아닙니다.

# this device syncs with no shellwing server: connect one in Settings › Sync
t10561845 = 이 기기는 shellwing 서버와 동기화하지 않음: 설정 › 동기화에서 연결하세요

# this device is not signed in to the server: connect again in Settings › Sync
t0ce953a7 = 이 기기가 서버에 로그인되어 있지 않음: 설정 › 동기화에서 다시 연결하세요

# every host
t444612de = 모든 호스트

# changes arrive at once
tef9f1437 = 변경 사항이 바로 도착합니다

# connecting; checked every minute meanwhile
t58ac831c = 연결 중, 그동안 1분마다 확인합니다

# checked every 30 seconds while open
t2933ae50 = 열려 있는 동안 30초마다 확인합니다

# busy; checked again in {n} minute | busy; checked again in {n} minutes
tb198727a =
    { $n ->
       *[other] 혼잡함, { $n }분 후 다시 확인합니다
    }

# checked every minute
tb90fdfdb = 1분마다 확인합니다

# its password is not saved on this device: connect again in Settings › Sync
td2fdfc60 = 이 기기에 비밀번호가 저장되어 있지 않음: 설정 › 동기화에서 다시 연결하세요

# {title} (from {device})
t63a0d436 = { $title } ({ $device }에서)

# {title} (from another device)
t0e55da75 = { $title } (다른 기기에서)

# hosts not synced: {e}
te7d5212e = 호스트가 동기화되지 않음: { $e }

# settings not synced: {e}
tf8592ea2 = 설정이 동기화되지 않음: { $e }

# settings not written: {e}
t60f438b7 = 설정이 저장되지 않음: { $e }

# hosts not written: {e}
t00f3a4eb = 호스트가 저장되지 않음: { $e }

# Where it goes: a file's path from / or from ~/, such as ~/.kube/config.
t37ca034c = 놓을 위치: /로 시작하거나 ~/로 시작하는 파일 경로, 예: ~/.kube/config.

# Nothing is at {path}.
ta5cf42ea = { $path }에 아무것도 없습니다.

# This host is not one of yours to change.
t0f1f752a = 내가 변경할 수 있는 호스트가 아닙니다.

# This host runs a command after connecting: add tmux to it in the host's settings.
t0885207b = 이 호스트는 연결 후 명령을 실행합니다. 호스트 설정에서 그 명령에 tmux를 추가하세요.

# They do not wait for its key any more.
tf982de37 = 이 사용자는 더 이상 키를 기다리지 않습니다.

# Address: an address is needed.
t3f9c8dd7 = 주소: 주소가 필요합니다.

# Address: no spaces.
t1a9d2c69 = 주소: 공백을 넣을 수 없습니다.

# Alias: no spaces.
t240468fd = 별칭: 공백을 넣을 수 없습니다.

# Port: 1 to 65535.
t48e7bff2 = 포트: 1에서 65535 사이.

# User: no spaces.
t7b146164 = 사용자: 공백을 넣을 수 없습니다.

# Key: choose a key.
t96503d0f = 키: 키를 선택하세요.

# Keepalive: seconds, 0 to 3600 (0: none).
t868fa0cd = 연결 유지: 초 단위, 0에서 3600 사이 (0: 사용 안 함).

# Jump: a host cannot jump through itself.
tf5b576a7 = 경유: 호스트는 자기 자신을 경유할 수 없습니다.

# Forward {forward}: {e}
t575e8c34 = 포워딩 { $forward }: { $e }

# the password for {target}
t33a923dd = { $target }의 비밀번호

# the passphrase of {path}
t847f4536 = { $path }의 암호 문구

# A full-screen program is running: leave it, then try again.
t1dca493f = 전체 화면 프로그램이 실행 중입니다. 프로그램을 나간 뒤 다시 시도하세요.

# iCloud did not send a sign-in back: sign in again.
t74f14cc8 = iCloud에서 로그인을 돌려보내지 않았습니다. 다시 로그인하세요.

# Another device started over at {place}: this phone stopped syncing there. Connect again to join the vault there.
tcf615a6b = 다른 기기가 { $place }에서 처음부터 다시 시작했습니다. 이 휴대폰은 그곳으로의 동기화를 멈췄습니다. 다시 연결하면 그곳의 보관함에 참여할 수 있습니다.

# iCloud is not available here.
t7f6937e9 = 여기서는 iCloud를 사용할 수 없습니다.

# The vault is locked: open it in Settings, under Vault.
t7c6654d9 = 보관함이 잠겨 있습니다. 설정의 보관함에서 여세요.

# A native SSH client for iPhone, iPad, Android, Linux, macOS and Windows.
tbe5acf9e = iPhone, iPad, Android, Linux, macOS, Windows용 네이티브 SSH 클라이언트.

# Copied
t8dc21305 = 복사됨

# Unlock shellwing
t25d6e4bc = shellwing 잠금 해제

# {biometry} or your passcode unlocks it.
t22b7de26 = { $biometry } 또는 기기 암호로 잠금을 해제할 수 있습니다.

# Your passcode unlocks it.
t22c93782 = 기기 암호로 잠금을 해제할 수 있습니다.

# {n} session stays connected underneath. | {n} sessions stay connected underneath.
t8f2f0709 =
    { $n ->
       *[other] 세션 { $n }개는 뒤에서 연결된 상태로 유지됩니다.
    }

# iCloud is restricted on this device.
tbb1215bb = 이 기기에서는 iCloud가 제한되어 있습니다.

# iCloud is not available right now: check that you are signed in, in the Settings app.
t5bc6f50e = 지금은 iCloud를 사용할 수 없습니다. 설정 앱에서 로그인되어 있는지 확인하세요.

# This device is not signed in to iCloud: sign in in the Settings app, then try again.
t5e3a886e = 이 기기는 iCloud에 로그인되어 있지 않습니다. 설정 앱에서 로그인한 뒤 다시 시도하세요.

# No config files yet: files kept in the vault (a kubeconfig, an .npmrc), placed on a host from a session.
t773e80be = 아직 설정 파일이 없습니다. 보관함에 보관되는 파일(kubeconfig, .npmrc 등)로, 세션에서 호스트에 배치합니다.

# stays
t6210bca9 = 유지

# Placed to stay
t326d488a = 계속 남도록 배치됨

# Placed, it stays when the session ends.
t596dc3ba = 배치되었으며, 세션이 끝나도 남습니다.

# Placed, it is taken away when the session ends.
tcb169849 = 배치되었으며, 세션이 끝나면 삭제됩니다.

# Binary, {size}: kept as it is.
td3506722 = 바이너리, { $size }: 그대로 보관됩니다.

# Replace from Files…
t910b03ca = 파일 앱에서 바꾸기…

# Only a text file can be imported here.
t94955dee = 여기서는 텍스트 파일만 가져올 수 있습니다.

# Permissions: three digits from 0 to 7, such as 600.
tad710134 = 권한: 0에서 7 사이의 숫자 세 자리, 예: 600.

# No config files for this host. Keep them in Library › Files.
t31aa06de = 이 호스트용 설정 파일이 없습니다. 라이브러리 › 파일에 보관하세요.

# Place a config file
t2bd139bb = 설정 파일 배치

# Replace the one placed until the session ends
t72427900 = 배치된 파일을 세션이 끝날 때까지 바꾸기

# Place it until the session ends
tf442be28 = 세션이 끝날 때까지 배치

# Replace it until the session ends
t96406163 = 세션이 끝날 때까지 바꾸기

# Cannot place {name}: {error}
t816e11b0 = { $name }을(를) 배치할 수 없습니다: { $error }

# {name} is at {path} until the session ends.
t10182ed5 = 세션이 끝날 때까지 { $name }이(가) { $path }에 있습니다.

# {name} is at {path}.
t3b2e2230 = { $name }이(가) { $path }에 있습니다.

# If the vault syncs, it goes from your other devices too.
t3c800198 = 보관함을 동기화하고 있다면 다른 기기에서도 삭제됩니다.

# The folder and everything in it are deleted on {host}.
t200fdede = { $host }에서 폴더와 그 안의 모든 항목이 삭제됩니다.

# It is deleted on {host}.
td57ed776 = { $host }에서 삭제됩니다.

# Upload from Files…
t3efaa7bd = 파일 앱에서 업로드…

# Hidden files
t3f0de492 = 숨김 파일

# Add
t9dc3aa14 = 추가

# Make
t486bedcf = 만들기

# Download the folder
t1c6b8ca2 = 폴더 다운로드

# Keep in the vault
t08dcb490 = 보관함에 보관

# Copy the path
t095d064e = 경로 복사

# A name without /, please.
t7055c52a = /가 없는 이름을 입력하세요.

# Making {name}…
t431597d3 = { $name } 만드는 중…

# Renaming…
t87125000 = 이름 바꾸는 중…

# Deleting {name}…
ta17d02e6 = { $name } 삭제하는 중…

# {name} deleted.
tf36570a5 = { $name }을(를) 삭제했습니다.

# Downloading {name}…
t49917320 = { $name } 다운로드 중…

# Opening {name}…
t24b03450 = { $name } 여는 중…

# Uploading {name}…
t763593ef = { $name } 업로드 중…

# Uploading {n} item… | Uploading {n} items…
t4d21b20c =
    { $n ->
       *[other] 항목 { $n }개 업로드 중…
    }

# {name} uploaded.
t0b81da1e = { $name }을(를) 업로드했습니다.

# {n} item uploaded. | {n} items uploaded.
tbf7cc840 =
    { $n ->
       *[other] 항목 { $n }개를 업로드했습니다.
    }

# Keeping {name}…
tbb0f5ffb = { $name } 보관하는 중…

# {name} is in the vault: Library › Files.
t71be4d4c = { $name }이(가) 보관함에 있습니다: 라이브러리 › 파일.

# {path} changed on {host} since it was opened.
ta4924204 = 연 이후 { $host }에서 { $path }이(가) 변경되었습니다.

# Replace it with this
tf329d9b0 = 이 내용으로 바꾸기

# Not saved: {error}
t2fe29775 = 저장되지 않음: { $error }

# A host's own theme wins over its group's. Choose the group in a host's editor to put the host in it.
t3ff468c2 = 호스트 자체의 테마가 그룹의 테마보다 우선합니다. 호스트를 그룹에 넣으려면 호스트 편집기에서 그룹을 선택하세요.

# Delete {group}?
t6801beba = { $group }을(를) 삭제하시겠습니까?

# Delete {group}? Its {n} host stays, in no group. | Delete {group}? Its {n} hosts stay, in no group.
t8d5eff39 =
    { $n ->
       *[other] { $group }을(를) 삭제하시겠습니까? 소속 호스트 { $n }개는 그룹 없이 유지됩니다.
    }

# No color
te96206b1 = 색 없음

# as the server says
ta204abe7 = 서버가 정한 대로

# Alias
t22e1f2f7 = 별칭

# Make a key for this host
tfc47113a = 이 호스트용 키 생성

# Make a key for {host}
tc4091336 = { $host }용 키 생성

# {name} is new: the host does not have it yet. Connect once another way (a password), then install it from the session's menu.
t14c6a565 = { $name }은(는) 새 키입니다. 아직 호스트에 설치되지 않았습니다. 다른 방법(비밀번호)으로 한 번 접속한 뒤 세션 메뉴에서 설치하세요.

# Tries the keys in the vault, then asks for a password, like ssh.
t4c5dd8b2 = ssh와 마찬가지로 보관함의 키를 시도한 뒤 비밀번호를 묻습니다.

# A key file of another device: this phone signs in with the vault's keys.
t85abc601 = 다른 기기의 키 파일입니다. 이 휴대폰은 보관함의 키로 로그인합니다.

# Uses the keys in an ssh-agent: a desktop's; a phone has none.
t4b96b415 = ssh-agent의 키를 사용합니다. 데스크톱용이며 휴대폰에는 ssh-agent가 없습니다.

# Add a jump
t16c79e2d = 경유 호스트 추가

# Straight to the host. A jump goes through another host first (a bastion).
t31e98c98 = 호스트에 바로 연결합니다. 경유 호스트를 두면 먼저 다른 호스트(배스천)를 거칩니다.

# Favorite: listed first
t7bd2a9c8 = 즐겨찾기: 맨 위에 표시

# Keep the shell on the host (tmux)
ta3e2fb16 = 호스트에 셸 유지 (tmux)

# In tmux, a connection made again finds the same shell, its programs still running: the phone may lose it in the background. tmux has to be on the host; without it, the shell is as usual.
t6b4d9cba = tmux에서는 다시 연결해도 같은 셸로 돌아가며, 실행 중인 프로그램도 그대로입니다. 휴대폰은 백그라운드에서 연결을 잃을 수 있습니다. 호스트에 tmux가 있어야 하며, 없으면 셸은 평소와 같습니다.

# Host keys
t2f5a3205 = 호스트 키

# As in Settings
t46210079 = 설정과 같게

# Accept new ones
tc99d0b88 = 새 키 수락

# Known ones only
t2234971d = 알려진 키만

# Keepalive (s)
t13e524f5 = 연결 유지 (초)

# as in Settings
tf8e77e19 = 설정과 같게

# Another session
t4d6f66b8 = 다른 세션

# Edit {name}
t4688b082 = { $name } 편집

# Waiting for somebody who manages it to give you its key.
t42b71640 = 관리 권한이 있는 사용자가 키를 전달하기를 기다리는 중입니다.

# Add a host
t38d39c8f = 호스트 추가

# A collection has a new key
t0dc9c1a6 = 컬렉션에 새 키가 생겼습니다

# Somebody lost access to {name}: its key is replaced. Change what they could read: they are listed above your hosts.
t4672bd05 = 누군가 { $name }에 대한 접근 권한을 잃음: 키가 교체되었습니다. 그 사용자가 읽을 수 있었던 항목을 변경하세요: 호스트 위에 표시됩니다.

# Add one with +, or sync the hosts of your other devices.
tceb03600 = +로 추가하거나, 다른 기기의 호스트를 동기화하세요.

# Give
t1978793c = 전달

# Give the key to {name}?
t51bb693b = { $name }님에게 키를 전달할까요?

# Permission
t9bc44a22 = 권한

# Access saved. Anybody newly granted waits for the key: give it from the key button.
tffdfd275 = 접근 권한을 저장했습니다. 새로 권한을 받은 사용자는 키를 기다립니다: 키 버튼에서 전달하세요.

# Access saved.
t59c55f0a = 접근 권한을 저장했습니다.

# The connection was lost: the shell it opened again is a new one, and what ran in the old one has stopped.
tdd6ae665 = 연결이 끊겼습니다. 다시 연 셸은 새 셸이며, 이전 셸에서 실행되던 것은 멈췄습니다.

# Turn it on for this host
tc65b7761 = 이 호스트에서 켜기

# On {host}, with its package manager:
t835c083f = { $host }에서 패키지 관리자로:

# On the host, as its system installs it:
t8201e0c7 = 호스트에서, 그 시스템의 설치 방식대로:

# Type it into the shell
t6e43a7cd = 셸에 입력

# Type the first one into the shell
ta492c163 = 첫 번째 명령을 셸에 입력

# Typed into the shell: press Enter to run it.
td263f566 = 셸에 입력했습니다. 실행하려면 Enter를 누르세요.

# Install tmux
tb7e0554e = tmux 설치

# Or another program
tffd505cb = 또는 다른 프로그램

# Put its command in the host's Run after connecting.
t90547ea2 = 그 명령을 호스트의 '연결 후 실행'에 넣습니다.

# Don't suggest it for this host
t7fbbe969 = 이 호스트에는 제안하지 않기

# From the next connection, {host} opens in tmux.
t79539125 = 다음 연결부터 { $host }이(가) tmux에서 열립니다.

# the Keychain said {status}
tc1738579 = 키체인 응답: { $status }

# Envs
tf645a165 = 환경

# Part
te3596034 = 구분

# Library
ta8532270 = 라이브러리

# No snippets yet. Make one with +, or sync those of your other devices.
tf81b77f9 = 아직 스니펫이 없습니다. +로 만들거나, 다른 기기의 스니펫을 동기화하세요.

# No snippets for this host.
tbf3767c5 = 이 호스트용 스니펫이 없습니다.

# Browse the snippet library
t63787b2e = 스니펫 라이브러리 둘러보기

# Filter snippets
tbb9b10c7 = 스니펫 필터링

# Offered
t2bd643c4 = 사용 대상

# Everywhere
t327a596f = 모든 곳

# Group: {group}
t0d904ce9 = 그룹: { $group }

# Host: {host}
t3fb3f6b3 = 호스트: { $host }

# Press Enter after it
te4ce8331 = 입력 후 Enter 누르기

# Command
tc67c8f52 = 명령

# {{name}} asks for a value when it runs; {{host}}, {{user}} and {{address}} come from the session.
td02256f4 = {"{{"}name{"}}"}은 실행할 때 값을 묻고, {"{{"}host{"}}"}, {"{{"}user{"}}"}, {"{{"}address{"}}"}는 세션에서 가져옵니다.

# Runs with
te90c2175 = 함께 쓰는 환경

# Their variables are given to it alone, in a subshell, without showing their values.
t4ef64333 = 해당 변수는 값을 보여 주지 않고 서브셸에서 이 스니펫에만 전달됩니다.

# No environments yet: variables kept in the vault, loaded into a session's shell without showing their values.
tbcdba796 = 아직 환경이 없습니다. 보관함에 보관되는 변수로, 값을 보여 주지 않고 세션의 셸에 불러옵니다.

# Hide values
tab6d76ed = 값 숨기기

# Show values
t68f568ba = 값 보기

# NAME=value, a line. A name with nothing after = keeps the value it has.
tae47acf2 = 한 줄에 NAME=value 하나. = 뒤에 아무것도 없는 이름은 기존 값을 유지합니다.

# Values shown hide again after a minute, or when you leave the app.
t9608e14a = 표시된 값은 1분 후 또는 앱을 떠나면 다시 숨겨집니다.

# Not shown, of several lines: {names}. The desktop shows them.
tf0ef55de = 여러 줄이라 표시되지 않음: { $names }. 데스크톱 앱에서 볼 수 있습니다.

# Show the values of {name}
t02678451 = { $name }의 값 보기

# No notes yet.
t4be168d5 = 아직 노트가 없습니다.

# Untitled
t2e35a678 = 제목 없음

# this host
t4b4cbe3d = 이 호스트

# Delete this note?
t9d3e3253 = 이 노트를 삭제하시겠습니까?

# Filter notes
tde67183a = 노트 필터링

# Markdown
tf651116c = Markdown

# Show a sensitive note
t905684dd = 민감 정보 노트 보기

# For hosts…
t4d6ecc3d = 사용 호스트…

# Insert an image…
t2d3653b2 = 이미지 삽입…

# Note
t1440c15d = 노트

# That image cannot be read.
tc5fceb9b = 이미지를 읽을 수 없습니다.

# For hosts
t350fa483 = 사용 호스트

# Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your Mac counts here too.
t19519013 = Apple 계정으로 결제되며, App Store에서 취소할 때까지 갱신됩니다. Mac에서 구입한 Plus도 여기서 사용할 수 있습니다.

# Bold
t45768d96 = 굵게

# Italic
t8db0c08d = 기울임꼴

# Strikethrough
t2504f1e4 = 취소선

# Code
t795db914 = 코드

# Link
t8e08e589 = 링크

# Heading
tfc3003b5 = 제목

# Table
td70ceb7f = 표

# Outdent
ta6a77b16 = 내어쓰기

# Indent
t5f8d60db = 들여쓰기

# Undo
t71fd4acf = 실행 취소

# Redo
t7412e5e9 = 다시 실행

# Hide the keyboard
t5cadc433 = 키보드 숨기기

# Not done
t0f88a146 = 완료 안 됨

# Image
t590ca79a = 이미지

# Tip
t1d97162a = 팁

# Important
tc93c9dc5 = 중요

# Warning
t37c4fc8f = 경고

# Caution
tec06ed06 = 주의

# No sessions open
t483ac645 = 열린 세션 없음

# Open one from Hosts.
t7a72807e = 호스트에서 세션을 여세요.

# Sessions
tb69a8aec = 세션

# Connect again
t05dc6981 = 다시 연결

# {n} minute | {n} minutes
tf77c9aaa =
    { $n ->
       *[other] { $n }분
    }

# Lock
t71b42d62 = 잠금

# When shellwing starts, and after this long in the background, it hides until {biometry} or your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
taaa2c58c = shellwing을 시작할 때와 이 시간만큼 백그라운드에 있은 뒤에는, { $biometry } 또는 기기 암호로 본인임을 확인할 때까지 숨겨집니다. 잠그지 않고 둔 휴대폰을 위한 가벼운 보호이며, 세션은 뒤에서 계속 유지됩니다.

# When shellwing starts, and after this long in the background, it hides until your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
t5b7bea20 = shellwing을 시작할 때와 이 시간만큼 백그라운드에 있은 뒤에는, 기기 암호로 본인임을 확인할 때까지 숨겨집니다. 잠그지 않고 둔 휴대폰을 위한 가벼운 보호이며, 세션은 뒤에서 계속 유지됩니다.

# This phone has no passcode, so nothing could ask that it is you.
td366e372 = 이 휴대폰에 기기 암호가 없어 본인 확인을 요청할 수 없습니다.

# As the phone
t8ad2f046 = 휴대폰 설정과 같게

# Text size
t2c041143 = 텍스트 크기

# History
t7d96597f = 스크롤백

# Sessions opened after a change take it. A pinch on the terminal sizes its text too; the size is this phone's own.
tde3581cd = 변경 후 연 세션에 적용됩니다. 터미널을 핀치해도 텍스트 크기를 바꿀 수 있으며, 이 크기는 이 휴대폰에만 적용됩니다.

# New host keys
t48a98987 = 새 호스트 키

# Accept them
t2dd33559 = 수락

# Refuse them
t2483aa25 = 거부

# Every {n} second | Every {n} seconds
t0877f108 =
    { $n ->
       *[other] { $n }초마다
    }

# Connections
t25db363e = 연결

# A host's own, in its editor, wins. A key that changed is always refused: forget the host in Known hosts to accept its new one.
t25360db5 = 호스트 편집기에서 지정한 값이 우선합니다. 변경된 키는 항상 거부됩니다. 새 키를 수락하려면 알려진 호스트에서 해당 호스트를 삭제하세요.

# iOS stops an app soon after it leaves the screen, and its connections with it. Reconnect makes a lost one again by itself, waiting longer each time, and at once when you come back; a host's shell kept in tmux (in its editor) is found as it was.
t8012e2b7 = iOS는 앱이 화면에서 벗어나면 곧 멈추고, 연결도 함께 끊깁니다. 다시 연결을 선택하면 끊긴 연결을 스스로 다시 맺으며, 매번 조금 더 기다렸다가, 돌아오면 바로 연결합니다. tmux에 유지한 호스트의 셸(호스트 편집기에서 설정)은 그대로 남아 있습니다.

# SSH keys
t7e7cad2b = SSH 키

# Saved passwords
tcdae5fca = 저장된 비밀번호

# The vault is opening…
t12986dd4 = 보관함을 여는 중…

# Passwords and keys, encrypted on this phone; its key is in the iOS Keychain, on this phone only.
t8cae68cf = 비밀번호와 키는 이 휴대폰에 암호화되어 보관되며, 그 키는 이 휴대폰에만 있는 iOS 키체인에 있습니다.

# Configuration
t1a5ee459 = 구성

# hosts.toml, in the app's own folder
tcdaeae19 = hosts.toml, 앱 전용 폴더에 있음

# Problem
t448c5c7c = 문제

# No host keys known yet: a host's is kept the first time you connect.
ta5bda1d5 = 아직 알려진 호스트 키가 없습니다. 처음 접속할 때 호스트의 키가 보관됩니다.

# A hashed name
t97c138ac = 해시된 이름

# Forget the key of {host}?
t25034152 = { $host }의 키를 삭제할까요?

# It is shown to check again the next time you connect.
t51c13890 = 다음에 연결할 때 확인하도록 다시 표시됩니다.

# Filter by name
tbcb12ca7 = 이름으로 필터링

# {n} snippet added: run it from a session's Snippets key. | {n} snippets added: run them from a session's Snippets key.
tcc9793a7 =
    { $n ->
       *[other] 스니펫 { $n }개를 추가했습니다. 세션의 스니펫 키로 실행하세요.
    }

# Asked when it runs: {names}. Once added, it is yours to edit.
t2b67b8d3 = 실행할 때 묻기: { $names }. 추가하면 내 스니펫이 되어 편집할 수 있습니다.

# None yet: add one in Library › Envs.
te4d214e4 = 아직 없음: 라이브러리 › 환경에서 추가하세요.

# Picked
t71962a99 = 선택됨

# shellwing may not use that folder.
t39f14b58 = shellwing은 이 폴더를 사용할 수 없습니다.

# This phone syncs there now. The recovery key opens the vault on your other devices: write it down.
t237ca793 = 이제 이 휴대폰은 그 위치와 동기화합니다. 복구 키로 다른 기기에서 보관함을 열 수 있으니 적어 두세요.

# Place
t9ad2489c = 위치

# Last synced
t2d4f851d = 마지막 동기화

# not yet
t6d9d33dc = 아직 없음

# End-to-end encrypted: the place holds only what the vault's key opens. It syncs every minute while shellwing is open, and when something changes.
tac696b8b = 종단 간 암호화: 그 위치에는 보관함의 키로만 열 수 있는 내용만 저장됩니다. shellwing이 열려 있는 동안 1분마다, 그리고 변경 사항이 있을 때 동기화합니다.

# {device} asks to join
tf44b389c = { $device }에서 참여를 요청합니다

# Approve only if it shows {code}. It gets everything the vault holds: passwords, keys, snippets and hosts.
t329319cf = { $code }가 표시된 경우에만 승인하세요. 이 기기는 보관함의 모든 항목(비밀번호, 키, 스니펫, 호스트)을 받게 됩니다.

# Devices asking
t49658daf = 요청 중인 기기

# Stop syncing on this phone?
t7ca0b094 = 이 휴대폰에서 동기화를 중지하시겠습니까?

# The vault stays here, and the copy at the place stays for your other devices.
t7b47ff6d = 보관함은 이곳에 남고, 그 위치의 사본도 다른 기기를 위해 남습니다.

# Waiting for a device that syncs there…
tb119de8b = 그 위치를 동기화하는 기기를 기다리는 중…

# Open shellwing on it: it asks whether to let this phone in.
t5b4d0d2f = 그 기기에서 shellwing을 여세요. 이 휴대폰의 참여를 허용할지 묻습니다.

# {device} answered
t89d183da = { $device }에서 응답했습니다

# Approve on {device} if it shows the same code.
tbc9bc44d = 같은 코드가 표시되면 { $device }에서 승인하세요.

# Joined: this phone syncs there now.
tfb82a94e = 참여했습니다. 이제 이 휴대폰은 그 위치와 동기화합니다.

# Where
t91dad0f8 = 위치

# Password or app password
t9cc53273 = 비밀번호 또는 앱 비밀번호

# Endpoint: https://s3.eu-west-1.amazonaws.com
t9deef30d = 엔드포인트: https://s3.eu-west-1.amazonaws.com

# Region (empty: auto)
t6689bdf6 = 리전 (비워 두면 자동)

# Folder in the bucket (optional)
t7c04f452 = 버킷 내 폴더 (선택 사항)

# Choose another folder…
tcba15eff = 다른 폴더 선택…

# Sync the vault
tff5adbd9 = 보관함 동기화

# Another device's vault is there. Join it to get its hosts, keys, passwords and snippets on this phone.
tfd5abd9b = 다른 기기의 보관함이 있습니다. 참여하면 그 호스트, 키, 비밀번호, 스니펫을 이 휴대폰에서 쓸 수 있습니다.

# Pair with a device that syncs there
tb3c83579 = 그 위치를 동기화하는 기기와 페어링

# Join
t30025399 = 참여

# XXXX-XXXX-…, 13 groups of 4
t1d59283c = XXXX-XXXX-…, 4자씩 13묶음

# Join with the recovery key
t20a260d4 = 복구 키로 참여

# The passphrase set on the other device
t71d27652 = 다른 기기에서 설정한 암호 문구

# Join with the passphrase
t97bef16c = 암호 문구로 참여

# To start over instead
tbeb79b84 = 대신 처음부터 다시 시작하려면

# shellwing did not start.
td364ab30 = shellwing이 시작되지 않았습니다.

# shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. On Windows, Linux and Android, use Google Drive.
t0b506582 = iCloud 안의 shellwing 전용 저장 공간입니다. 같은 Apple 계정으로 로그인한 Mac, iPhone, iPad가 여기서 동기화됩니다. shellwing은 iCloud의 다른 내용은 보지 않으며, 그곳에 보관하는 것은 암호화됩니다. Windows, Linux, Android에서는 Google Drive를 사용하세요.

# A hidden folder of shellwing's own in your Google account's Drive: every device signs in with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t6ffb5a15 = Google 계정 드라이브에 있는 shellwing 전용 숨김 폴더입니다. 모든 기기가 같은 계정으로 로그인합니다. shellwing은 드라이브의 다른 내용을 보지 않으며, 그곳에 보관하는 것은 암호화되어 있습니다.

# A folder another device syncs in too, such as shellwing's in iCloud Drive.
t679b365b = 다른 기기도 동기화하는 폴더, 예: iCloud Drive의 shellwing 폴더.

# A private repository on GitHub, GitLab, Gitea or your own server, by its https:// address, with a token that may push there (on GitHub, a fine-grained token with Contents: read and write). Each change is a commit. The token is kept in this phone's vault.
t9526bd07 = GitHub, GitLab, Gitea 또는 자체 서버의 비공개 저장소를 https:// 주소와 그곳에 푸시할 수 있는 토큰으로 사용합니다 (GitHub에서는 Contents 읽기 및 쓰기 권한이 있는 세분화된 토큰). 변경 사항마다 커밋이 하나씩 생성됩니다. 토큰은 이 휴대폰의 보관함에 보관됩니다.

# The password is kept in this phone's vault, never in the place.
t76c422df = 비밀번호는 이 휴대폰의 보관함에 보관되며, 위치에는 절대 저장되지 않습니다.

# Column {n}
tb3578e13 = { $n }열

# Row {n}
tf0d5ffc7 = { $n }행

# Load an environment
tfd1fc961 = 환경 불러오기

# Keep it there
t3cd7dd37 = 그대로 두기

# Take it away now
te025e6eb = 지금 삭제

# {name}, placed until the session ends
t7fad2b94 = { $name }, 세션이 끝날 때까지 배치됨

# Unload {name}
t4f418d0b = { $name } 해제

# {path} stays when the session ends.
t3ef97d99 = 세션이 끝나도 { $path }은(는) 남습니다.

# {path} taken away.
tb65f4b23 = { $path }을(를) 삭제했습니다.

# Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this device: allow it only if you trust them.
t5e57676a = 조직 컬렉션의 이 호스트들이 요청한 설정 없이 연결했습니다. 컬렉션을 편집할 수 있는 사람이 설정하며, 이 기기에서 동작합니다. 그 사람들을 신뢰할 때만 허용하세요.

# Save {offer} in the vault? It is tried first next time.
t3fd5ca20 = { $offer }을(를) 보관함에 저장하시겠습니까? 다음에는 먼저 시도합니다.

# Files (SFTP)…
tf423ea3c = 파일 (SFTP)…

# Load an environment…
t8b267127 = 환경 불러오기…

# Notes…
te20662aa = 노트…

# Place a config file…
tdc9941e5 = 설정 파일 배치…

# Install a key on this host…
te5f3e2ad = 이 호스트에 키 설치…

# Left
t92773890 = 왼쪽

# Up
t42f35940 = 위

# Down
ta4995035 = 아래

# Right
t1e9e9f85 = 오른쪽

# Show the keyboard
t6884a1b4 = 키보드 보기

# Keys in the vault
t9c92000f = 보관함의 키

# Make an Ed25519 key and install it
t1913ae2f = Ed25519 키를 생성해 설치

# A new key
t93b96abd = 새 키

# Kept in the vault, encrypted; only its public line goes to {host}.
teb44b03c = 보관함에 암호화되어 보관되며, 공개 키 줄만 { $host }에 전달됩니다.

# Install a key
td8f1fd20 = 키 설치

# {name} is on {host}: it signs in from now on.
tcc1f38f4 = { $name }이(가) { $host }에 설치되었습니다. 이제부터 이 키로 로그인합니다.

# {name} was on {host} already.
t1b42e91e = { $name }은(는) 이미 { $host }에 있습니다.

# Its passphrase opens it, or its recovery key (13 groups of four).
td54cf94c = 암호 문구 또는 복구 키(4자씩 13묶음)로 열 수 있습니다.

# No keys yet. Make one, then install it on a host from a session's menu: it signs in from then on, without a password.
td823bccd = 아직 키가 없습니다. 키를 생성한 뒤 세션 메뉴에서 호스트에 설치하세요. 그때부터 비밀번호 없이 로그인합니다.

# Share
t4f856dd8 = 공유

# Hosts that sign in with it need another way in.
te6d5f68b = 이 키로 로그인하는 호스트에는 다른 로그인 방법이 필요합니다.

# Make a key
ta2572fcb = 키 생성

# A new Ed25519 key
t97812638 = 새 Ed25519 키

# Kept in the vault, encrypted, with your other secrets.
t698b5927 = 다른 비밀 정보와 함께 보관함에 암호화되어 보관됩니다.

# Nothing saved yet. When a password typed in a session works, shellwing offers to keep it.
t8e21fd8c = 아직 저장된 항목이 없습니다. 세션에서 입력한 비밀번호가 통하면 shellwing이 저장할지 묻습니다.

# A key's passphrase
tdf0a144f = 키의 암호 문구

# Forget {name}?
t5b101fa2 = { $name }을(를) 삭제할까요?

# It is asked for again next time.
t736fd9ad = 다음에 다시 물어봅니다.

# Write it down and keep it apart from this phone. It opens the vault where nothing else can.
t91c53986 = 적어서 이 휴대폰과 따로 보관하세요. 다른 방법이 통하지 않을 때 보관함을 열 수 있습니다.

# Show the vault's recovery key
t45dffa07 = 보관함 복구 키 보기

# Not confirmed: the key stays hidden.
t899a4de3 = 확인되지 않음: 키가 숨겨진 상태로 유지됩니다.

# shellwing was not allowed its folder in Google Drive: sign in again and leave its box ticked
t795937df = shellwing이 Google 드라이브의 전용 폴더를 사용하도록 허용되지 않았습니다. 다시 로그인하고 해당 상자를 선택된 상태로 두세요

# Google did not give a token: {e}
t3897e44e = Google이 토큰을 주지 않았습니다: { $e }

# Google wants you to sign in again: Settings › Sync
tdc03152b = Google에서 다시 로그인하라고 합니다: 설정 › 동기화

# {n} session open | {n} sessions open
t113905d0 =
    { $n ->
       *[other] 세션 { $n }개 열림
    }

# Close all
td20a2320 = 모두 닫기

# Your fingerprint, face or screen lock unlocks it.
t218f9703 = 지문, 얼굴 또는 화면 잠금으로 잠금을 해제합니다.

# Keep sessions connected
t0bc12e52 = 세션 연결 유지

# While a session is open, a notification shows it and Android keeps it connected.
t1bfce276 = 세션이 열려 있는 동안 알림에 표시되고 Android가 연결을 유지합니다.

# Battery use
taa2fc90d = 배터리 사용량

# Unrestricted: Android leaves the sessions alone.
tbc0972ef = 제한 없음: Android가 세션을 닫지 않습니다.

# Optimized: Android may close the sessions in the background. Tap to allow unrestricted use.
tfabc103e = 최적화됨: Android가 백그라운드에서 세션을 닫을 수 있습니다. 탭하여 제한 없음을 허용하세요.

# Choose the place your other devices sync with. Another place starts a vault of its own there, which they do not see.
te5bb2bfe = 다른 기기가 동기화하는 위치를 고르세요. 다른 위치를 고르면 그곳에 별도의 보관함이 만들어지고, 다른 기기에서는 보이지 않습니다.

# A folder another app keeps in step with your other devices, such as Syncthing or Nextcloud: shellwing keeps its files in a shellwing folder in it, encrypted.
tc61cfef5 = 다른 앱(Syncthing, Nextcloud 등)이 다른 기기와 맞춰 두는 폴더입니다. shellwing은 그 안의 shellwing 폴더에 파일을 암호화해 둡니다.

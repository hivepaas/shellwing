# shellwing in Turkish. Each message is found by its English, the
# comment above it; scripts/i18n.py keeps this file in step with the code.

# shellwing saves the files you download from your hosts in this folder.
te769830e = shellwing, host'larınızdan indirdiğiniz dosyaları bu klasöre kaydeder.

# Allow
t546d19d2 = İzin ver

# unknown client
t2b53b71c = bilinmeyen istemci

# over stdio
t33a24392 = stdio üzerinden

# over HTTP
tca59252d = HTTP üzerinden

# {n} call refused: no token, or one not known | {n} calls refused: no token, or one not known
t5601443e = { $n } çağrı reddedildi: token yok ya da bilinmeyen bir token

# token not known
tea390748 = token bilinmiyor

# waiting for you
t49268f5c = sizi bekliyor

# running
t147eb74c = çalışıyor

# exit 0
tf83c441d = çıkış kodu 0

# exit {code}
te0c7c2fc = çıkış kodu { $code }

# ended by a signal
t450a0cd5 = bir sinyalle sonlandı

# did not run
tf05d1c4a = çalışmadı

# stopped
t6ee2f34e = durduruldu

# may still run on its host
t7962a4e6 = host'ta hâlâ çalışıyor olabilir

# refused by you
t2fd484b3 = reddettiniz

# All
t75afe364 = Tümü

# Waiting for you
te8233afc = Sizi bekleyen

# Running
t452925ec = Çalışan

# Failed
t5579c3d4 = Başarısız

# No AI client has run a command yet.
td29d28d8 = Henüz hiçbir AI istemcisi komut çalıştırmadı.

# Nothing here.
ta7006e9a = Burada bir şey yok.

# Stop all AI
tddf9c9cc = Tüm AI'ı durdur

# {size} of {most} MB kept on this computer
te9de4c17 = Bu bilgisayarda { $most } MB içinden { $size } MB saklanıyor

# Show in folder
t63890d31 = Klasörde göster

# Clear…
t725be072 = Temizle…

# Clear activity
t80bab37b = Etkinliği temizle

# Cancel
t35afca3b = İptal

# Clear AI activity?
t1d96272a = AI etkinliği temizlensin mi?

# The commands AI ran and what they printed go, from this computer too. Those running or waiting for you stay.
t812504dc = AI’ın çalıştırdığı komutlar ve çıktıları bu bilgisayardan da silinir. Çalışanlar ve sizi bekleyenler kalır.

# {place} · from {from} to {to}
tc55cf2fb = { $place } · { $from } ile { $to } arası

# A client called shellwing with no token, or with one shellwing does not know: most often a client removed in Settings › AI whose config still has its old token, or a session started before its client was added again. Copy the client's config into it again and start it again, or take shellwing out of its config. Refused calls are kept here once a minute at most.
ta15d479a = Bir istemci shellwing'i token olmadan ya da shellwing'in tanımadığı bir token ile çağırdı: çoğunlukla Ayarlar › AI'da kaldırılmış ama yapılandırmasında hâlâ eski token'ı olan bir istemci ya da istemci yeniden eklenmeden önce başlatılmış bir oturum. İstemcinin yapılandırmasını yeniden içine kopyalayıp onu yeniden başlatın ya da shellwing'i yapılandırmasından çıkarın. Reddedilen çağrılar burada en fazla dakikada bir kaydedilir.

# {client} · {host} · started {when} · {job}
tafbed557 = { $client } · { $host } · başladı: { $when } · { $job }

# The snippet {name}
t6e8860fa = { $name } kod parçacığı

# {client} wants to reach {host}, and {shows} shows a host key not in known_hosts. Trust it only if it is that host's key, as its owner gave it to you: it is kept in known_hosts, and what waits for it goes on.
t8595135e = { $client }, { $host } ana makinesine ulaşmak istiyor ve { $shows } known_hosts içinde olmayan bir ana makine anahtarı gösteriyor. Yalnızca sahibinin size verdiği şekliyle o ana makinenin anahtarıysa güvenin: known_hosts içine kaydedilir ve onu bekleyen işlem devam eder.

# {client} wants to read your pane on {host}: the text programs printed, and what you typed at the prompt. Allowed, it may read it for {n} minutes; it types nothing.
taeedb0b4 = { $client }, { $host } üzerindeki bölmenizi okumak istiyor: programların yazdığı metni ve istemde yazdıklarınızı. İzin verilirse { $n } dakika okuyabilir; hiçbir şey yazmaz.

# {client} wants to run this on {host} with sudo's password. It waits for you every time: type the password, which {client} never sees.
tb61899bb = { $client }, bunu { $host } üzerinde sudo parolasıyla çalıştırmak istiyor. Her seferinde sizi bekler: parolayı yazın, { $client } onu asla görmez.

# {client} suggests this snippet for {host}. It waits for you: where risky ones wait, every snippet suggested does. Added, it is typed without Enter, for you to read before it runs.
tccc5ba87 = { $client }, { $host } için bu kod parçacığını öneriyor. Sizi bekliyor: "Riskli olanlar için sor" seçiliyken her öneri bekler. Eklendiğinde Enter olmadan yazılır, böylece çalışmadan önce okursunuz.

# {client} wants to add this to the notes about {host}. It waits for you: where risky ones wait, every addition to a note does.
tf83dfd33 = { $client }, bunu { $host } ile ilgili notlara eklemek istiyor. Sizi bekliyor: "Riskli olanlar için sor" seçiliyken notlara her ekleme bekler.

# {client} wants to run this snippet on {host}, with the environments {envs}. It waits for you every time: their values go in, though {client} never sees them, and what it prints goes back.
tc50e2e47 = { $client }, bu kod parçacığını { $host } üzerinde { $envs } ortamlarıyla çalıştırmak istiyor. Her seferinde sizi bekler: değerleri iletilir ama { $client } bunları asla görmez; çıktısı ise ona döner.

# {client} wants to run this snippet on {host}. It waits for you every time: it is typed without Enter, to be read first.
t67420739 = { $client }, bu kod parçacığını { $host } üzerinde çalıştırmak istiyor. Her seferinde sizi bekler: önce okunsun diye Enter olmadan yazılır.

# {client} wants to copy this between this computer and {host}. It waits for you: where risky ones wait, every copy does.
tadb87f1e = { $client }, bunu bu bilgisayar ile { $host } arasında kopyalamak istiyor. Sizi bekliyor: "Riskli olanlar için sor" seçiliyken her kopyalama bekler.

# {client} wants to write this on {host}. It waits for you: where risky ones wait, every write does.
t2b63bd77 = { $client }, bunu { $host } üzerine yazmak istiyor. Sizi bekliyor: "Riskli olanlar için sor" seçiliyken her yazma bekler.

# {client} wants to run this on {host}. It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t4a3d83a5 = { $client }, bunu { $host } üzerinde çalıştırmak istiyor. Sizi bekliyor: programı bir değişkenden, başka bir komuttan veya bir borudan geldiği için shellwing neyi çalıştırdığını anlayamıyor.

# {client} wants to run this on {host}. It waits for you: its grant asks for every command.
t2a306810 = { $client }, bunu { $host } üzerinde çalıştırmak istiyor. Sizi bekliyor: verilen erişim her komut için onay istiyor.

# {client} wants to run this on {host}. It waits for you: it has {words}, from the risky list.
t85e6d49e = { $client }, bunu { $host } üzerinde çalıştırmak istiyor. Sizi bekliyor: riskli listeden { $words } içeriyor.

# Trust and go on
tc457169b = Güven ve devam et

# Refuse it
tbea0b112 = Reddet

# Add it
t6cac0f01 = Ekle

# Remember it for {n} minute | Remember it for {n} minutes
t4f9d0788 =
    { $n ->
        [one] { $n } dakika hatırla
       *[other] { $n } dakika hatırla
    }

# Run it
t72430853 = Çalıştır

# Use the saved password
ta3f63985 = Kayıtlı parolayı kullan

# Allow for 15 minutes
t6bdfbaf4 = 15 dakika izin ver

# Run it, and this command again this session
t2efebee7 = Çalıştır ve bu oturumda bu komutu yeniden de çalıştır

# Stop
t4b7f7705 = Durdur

# Copy output
t64749f61 = Çıktıyı kopyala

# connected over stdio and HTTP
t97b6d512 = stdio ve HTTP üzerinden bağlı

# connected over HTTP
td155a9e6 = HTTP üzerinden bağlı

# connected over stdio
tbe5f3c4f = stdio üzerinden bağlı

# Not connected yet: Claude Code reads its MCP servers when a session starts. Start a new session, or run /mcp in an open one and reconnect shellwing.
tafc1b3da = Henüz bağlı değil: Claude Code MCP sunucularını bir oturum başlarken okur. Yeni bir oturum başlatın ya da açık bir oturumda /mcp çalıştırıp shellwing'i yeniden bağlayın.

# Not connected yet: a client reads its MCP servers when it starts. Start it again once this config is in.
t46c09cc3 = Henüz bağlı değil: bir istemci MCP sunucularını başlarken okur. Bu yapılandırmayı ekledikten sonra yeniden başlatın.

# Not connected yet: {client} reads its MCP servers when it starts. Start it again once this config is in.
t2551707a = Henüz bağlı değil: { $client } MCP sunucularını başlarken okur. Bu yapılandırmayı ekledikten sonra yeniden başlatın.

# Add this to {file}:
t314ece69 = Bunu { $file } dosyasına ekleyin:

# Add this to {file}, then press refresh in Customize › MCPs:
tca9c40e7 = Bunu { $file } dosyasına ekleyin, ardından Customize › MCPs içinde yenile'ye basın:

# Run this once in a terminal:
t2a18fdaf = Bunu bir terminalde bir kez çalıştırın:

# In Claude Desktop, Settings › Developer › Edit Config, add this to claude_desktop_config.json:
td57f67eb = Claude Desktop'ta, Settings › Developer › Edit Config içinde, bunu claude_desktop_config.json dosyasına ekleyin:

# In Cline, MCP Servers › Configure, add this to cline_mcp_settings.json:
t0ff991db = Cline'da, MCP Servers › Configure içinde, bunu cline_mcp_settings.json dosyasına ekleyin:

# A client that starts its MCP server itself, over stdio:
td4ff0be4 = MCP sunucusunu stdio üzerinden kendisi başlatan bir istemci:

# A client that takes an MCP server's address, over Streamable HTTP:
t5f0eb008 = Bir MCP sunucusunun adresini alan bir istemci, Streamable HTTP üzerinden:

# Port {port} is used by another shellwing (its config: {config}): AI clients cannot reach this one over HTTP.
tb0328ba4 = { $port } portunu başka bir shellwing kullanıyor (yapılandırması: { $config }): AI istemcileri bu shellwing'e HTTP üzerinden ulaşamaz.

# Port {port} is used by another program: AI clients cannot reach shellwing over HTTP.
t82d31e03 = { $port } portunu başka bir program kullanıyor: AI istemcileri shellwing'e HTTP üzerinden ulaşamaz.

# AI clients cannot reach shellwing over HTTP, on port {port}: {why}
t559ddcef = AI istemcileri { $port } portunda HTTP üzerinden shellwing'e ulaşamıyor: { $why }

# Run freely
t77cb7aab = Serbestçe çalıştır

# Commands run at once. Each is kept in AI activity, as it runs.
t1bfe0ae2 = Komutlar hemen çalışır. Her biri, çalışırken AI etkinliği içinde saklanır.

# Ask for risky ones
td43721d0 = Riskli olanlar için sor

# A command with words from the list below waits for you; the rest run.
t846e6005 = Aşağıdaki listeden sözcükler içeren bir komut sizi bekler; diğerleri çalışır.

# Ask every time
t26ab736e = Her seferinde sor

# Each command waits until you allow it, or allow it for the session.
tdcef213b = Her komut, siz izin verene kadar bekler: bir kez ya da oturum boyunca.

# Find a host
t5f515591 = Bir ana makine arayın

# A command with these words waits
t1678b953 = Bu sözcükleri içeren bir komut bekler

# Try a command: sudo rm -f -r /srv/old
teae21d5e = Bir komut deneyin: sudo rm -f -r /srv/old

# Local folders
t285839dd = Yerel klasörler

# none: it copies no file to or from this computer
tffc89e05 = yok: bu bilgisayara ya da buradan dosya kopyalamaz

# Add folder…
t85f0d8d4 = Klasör ekle…

# Let the AI client use this folder
tf5add2cf = AI istemcisinin bu klasörü kullanmasına izin ver

# AI clients
ta302119f = AI istemcileri

# Agents that reach your hosts through shellwing, over MCP. They never see a key, a password or a passphrase: shellwing signs in for them.
t6c56bef3 = Ana makinelerinize shellwing üzerinden, MCP ile ulaşan ajanlar. Hiçbir zaman bir anahtar, parola veya parola ifadesi görmezler: onlar adına shellwing giriş yapar.

# Add client
td53111fb = İstemci ekle

# Which client?
t278d359e = Hangi istemci?

# No client yet: Add client lets one in.
t6815a21c = Henüz istemci yok: İstemci ekle ile bir tane içeri alın.

# token …{end}
t4a145d1b = token …{ $end }

# its config changed: copy it again
t7717ce5b = yapılandırması değişti: yeniden kopyalayın

# paused
t0a1997cb = duraklatıldı

# last seen {when}
ta3577b28 = son görülme · { $when }

# not connected
tb83f675d = bağlı değil

# Resume
t454d1d8a = Sürdür

# Pause
t44f9bf2d = Duraklat

# Config
t6a12e0e7 = Yapılandırma

# Remove
t21a5901d = Kaldır

# Pause stops a client for now, and keeps its token and the hosts given it. Remove takes its token back.
t00a3399a = Duraklatmak bir istemciyi şimdilik durdurur; token'ını ve ona verilen ana makineleri korur. Kaldırmak token'ını geri alır.

# (the token shown when it was added)
t9375386f = (eklendiğinde gösterilen token)

# Connection
t09ea4ff9 = Bağlantı

# Started by the client (stdio)
t382762d3 = İstemci başlatır (stdio)

# Over HTTP, shellwing has to be open when the client starts: if it is not, the client has no shellwing tools until it reconnects. Started by the client (stdio), it always has them, and is told to open shellwing.
t18e68d3c = HTTP üzerinden, istemci başlarken shellwing açık olmalıdır: açık değilse istemci, yeniden bağlanana kadar shellwing araçlarına sahip olmaz. İstemci başlatırsa (stdio) araçlar her zaman vardır ve shellwing'i açması söylenir.

# The HTTP endpoint is off: no client reaches it until it is on.
t4fd418c8 = HTTP uç noktası kapalı: açılana kadar hiçbir istemci ona ulaşamaz.

# Turn it on
t931c2d84 = Aç

# Copy
t658f3664 = Kopyala

# The token shows this once: shellwing keeps only its hash. Remove takes it back.
t6ebf1609 = Token yalnızca bu kez gösterilir: shellwing yalnızca karmasını saklar. Kaldır ile geri alınır.

# The token is not kept, only its hash: to see one again, remove the client and add it again.
tf69e6847 = Token'ın kendisi saklanmaz, yalnızca karması: yeniden görmek için istemciyi kaldırıp tekrar ekleyin.

# Listening at {url}
td11f0ae6 = { $url } adresinde dinleniyor

# Off: AI clients reach shellwing over stdio only.
ta723113b = Kapalı: AI istemcileri shellwing'e yalnızca stdio üzerinden ulaşır.

# Starting…
t73727cef = Başlatılıyor…

# HTTP endpoint
t47bbeda2 = HTTP uç noktası

# For a client that takes a URL, or that runs where shellwing cannot be started (WSL, a container): MCP over HTTP, at this computer's 127.0.0.1. Each client still needs its token.
tedf80962 = URL alan ya da shellwing'in başlatılamadığı bir yerde (WSL, bir kapsayıcı) çalışan bir istemci için: bu bilgisayarın 127.0.0.1 adresinde HTTP üzerinden MCP. Her istemcinin yine de kendi token'ı gerekir.

# Off
t0dc6b4aa = Kapalı

# On
t60e47df0 = Açık

# Try again
t213e90fa = Tekrar dene

# Use another port
t2f3ad9d6 = Başka bir port kullan

# Port
te2c53cc6 = Port

# Use it
t1e77da81 = Kullan

# A port from 1024 to 65535.
tfd235465 = 1024 ile 65535 arasında bir port.

# On a computer shared with others, use stdio: any program here can reach a port, while only you can open stdio's socket.
t0658f1b7 = Başkalarıyla paylaşılan bir bilgisayarda stdio kullanın: buradaki her program bir porta ulaşabilir, stdio'nun soketini ise yalnızca siz açabilirsiniz.

# Port {port} is in use: it was not kept.
ta354086e = { $port } portu kullanımda: kaydedilmedi.

# {given} of {most} hosts on Free
t6f4267ba = Free: { $most } ana makineden { $given } tanesi verildi

# Hosts given
t1ef9da69 = Verilen ana makineler

# A client reaches only these. Its commands run in the background, on a connection of their own, and each is kept in AI activity.
t396f69c1 = Bir istemci yalnızca bunlara ulaşır. Komutları arka planda, kendine ait bir bağlantıda çalışır ve her biri AI etkinliği içinde saklanır.

# AI activity
t07e2f764 = AI etkinliği

# Take every one back
tb3911aec = Tüm erişimleri kaldır

# Give hosts…
t30b956e9 = Ana makineleri ver…

# No host is given to an AI client.
t654696aa = Hiçbir AI istemcisine ana makine verilmedi.

# {n} host | {n} hosts
t2489674e =
    { $n ->
        [one] { $n } ana makine
       *[other] { $n } ana makine
    }

# {n} paused | {n} paused
t7fb84985 =
    { $n ->
        [one] { $n } duraklatıldı
       *[other] { $n } duraklatıldı
    }

# Client paused
te9192f58 = İstemci duraklatıldı

# Take all back
t4a2d0a34 = Tüm erişimleri kaldır

# in the background
t04874b67 = arka planda

# through a tab
t6bca7a6e = bir sekme üzerinden

# reads files
te3f10929 = dosya okur

# writes files
t0a7257de = dosya yazar

# reads notes
tf5190423 = not okur

# adds to notes
tc82ac79b = notlara ekler

# uses snippets
ta3eb0945 = kod parçacıklarını kullanır

# while shellwing stays open
t938960ff = shellwing açıkken

# until taken back
tba10b16b = geri alınana kadar

# ended
t1a30bf3b = sona erdi

# for {n} min more
t955674cd = { $n } dk daha

# Paused
tde281feb = Duraklatıldı

# Take back
t0650c681 = Erişimi kaldır

# Clear group
tc2447199 = Grubun seçimini kaldır

# Select all
t6af21072 = Tümünü seç

# given already
t0912be5e = zaten verildi

# No host chosen yet.
t99637c8e = Henüz ana makine seçilmedi.

# {n} host chosen | {n} hosts chosen
tf9b0b9a0 =
    { $n ->
        [one] { $n } ana makine seçildi
       *[other] { $n } ana makine seçildi
    }

# Clear
t04a57fc2 = Temizle

# Keep the time left: {n} min
t3825b051 = Kalan süreyi koru: { $n } dk

# Until I take it back
taacfb8db = Ben geri alana kadar

# While shellwing stays open
tdb1d179f = shellwing açıkken

# 1 hour
t0c43fb4a = 1 saat

# 8 hours
t63affd14 = 8 saat

# Save
t4d2d5d68 = Kaydet

# Give access
te96c4c6e = Erişim ver

# Give access to {n} host | Give access to {n} hosts
t58ec7fe6 =
    { $n ->
        [one] { $n } ana makineye erişim ver
       *[other] { $n } ana makineye erişim ver
    }

# Hosts
tcf9aefb4 = Ana makineler

# To
t41f59644 = Kime

# For
t0f7e1b30 = Süre

# How
t644e442d = Yöntem

# In the background
t206da987 = Arka planda

# On a connection of its own, with no tab. Each command and its output are in AI activity.
t4353fb5e = Sekme olmadan, kendine ait bir bağlantıda. Her komut ve çıktısı AI etkinliği içinde saklanır.

# Through a tab
tfe61838e = Bir sekme üzerinden

# Typed into a tab to the host, in its shell, where you see it; a tab opens if none is. A password the host asks for there is yours to type.
ta797f7de = Ana makineye bağlı bir sekmeye, kabuğuna, sizin gördüğünüz yerde yazılır; böyle bir sekme yoksa bir tane açılır. Ana makine orada bir parola isterse onu siz yazarsınız.

# It may
t5c846351 = İzinler

# Run commands
t65b79874 = Komut çalıştırma

# and see what they print
tef4e221a = ve çıktılarını görme

# Read files
te1736866 = Dosya okuma

# list folders and read files, over SFTP
tf3b3e2e7 = SFTP üzerinden klasörleri listeleme ve dosyaları okuma

# Write files
tc9796e43 = Dosya yazma

# over SFTP; where risky ones wait, every write waits for you
t2d9c8c34 = SFTP üzerinden; "Riskli olanlar için sor" seçiliyken her yazma sizi bekler

# Read notes
t199095f4 = Not okuma

# the notes about the host, but never a sensitive one
t422cccaf = sunucuyla ilgili notlar, ama hassas olanlar asla

# Add to notes
tb80fd9c4 = Notlara ekleme

# a new note about the host, or more at the end of one; never changes what is there
tb972781e = sunucuyla ilgili yeni bir not ya da bir notun sonuna ekleme; var olanı asla değiştirmez

# Use snippets
t7dbb24e6 = Kod parçacıklarını kullanma

# list the snippets offered for the host, and run one where it may run commands
t7b7c08af = sunucu için sunulan kod parçacıklarını listeleme ve komut çalıştırabildiği yerde birini çalıştırma

# Commands
t971550f3 = Komutlar

# Given to {client} already: {hosts}. Giving them again replaces what they had; to change one alone, click it under Hosts given.
tbe5d1d91 = { $client } için zaten verildi: { $hosts }. Yeniden vermek öncekilerin yerini alır; yalnızca birini değiştirmek için Verilen ana makineler altında ona tıklayın.

# It never sees a key, a password or a passphrase: a host that would ask for one is refused, and one whose key is not known yet waits for you to trust it. A host's output can carry words meant to steer an agent: give hosts to one you trust with them.
t37801a34 = Hiçbir zaman bir anahtar, parola veya parola ifadesi görmez: bunlardan birini isteyecek bir ana makine reddedilir, anahtarı henüz bilinmeyen bir ana makine ise siz güvenene kadar bekler. Bir ana makinenin çıktısı, bir ajanı yönlendirmeye yönelik sözler içerebilir: ana makineleri yalnızca bu konuda güvendiğiniz bir istemciye verin.

# {given} of {most} hosts on Free: take one back, or get Plus to give AI as many as you like.
td4cda0c4 = Free: { $most } ana makineden { $given } tanesi verildi. Birinin erişimini kaldırın veya AI'a istediğiniz kadar ana makine vermek için Plus alın.

# Subscribe
t006ab0a3 = Abone ol

# Buy Plus
tafc5ca81 = Plus satın al

# When AI runs a command
tc94fc353 = AI bir komut çalıştırdığında

# For hosts given from now on; each can be set apart in the table above. Every command is kept in AI activity, whichever this is.
t608375b2 = Bundan sonra verilen ana makineler için; her biri yukarıdaki tabloda ayrıca ayarlanabilir. Hangisi seçilirse seçilsin, her komut AI etkinliği içinde saklanır.

# Risky: a command with any of these, a line each, waits for you
te371b0dd = Riskli: bu sözcüklerden birini içeren bir komut sizi bekler; her satıra bir tane

# The usual list
tcc58d242 = Olağan liste

# Lines of the usual list this one does not have: a click puts one in where the cursor is in the list, or at its end.
t99899f7d = Olağan listede olup bu listede olmayan satırlar: bir tıklama, satırı listedeki imlecin olduğu yere ya da listenin sonuna koyar.

# Add them
t2ad0d606 = Ekle

# It runs at once where risky ones wait: no line of the list is in it.
t3bec247c = Riskli komutların beklediği yerde hemen çalışır: listenin hiçbir satırını içermiyor.

# It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t8810b528 = Sizi bekliyor: programı bir değişkenden, başka bir komuttan veya bir borudan geldiği için shellwing neyi çalıştırdığını anlayamıyor.

# It waits for you: it has {words}, from the risky list.
tf2b709df = Sizi bekliyor: riskli listeden { $words } içeriyor.

# Kept on this computer, as plain text, in parts of {part} MB: what each command printed, its first 64 KB. When they are more than this, the oldest part goes. AI activity shows the last 1000, and clears them all.
tc60b799b = Bu bilgisayarda düz metin olarak, { $part } MB’lık parçalarla saklanır: her komutun çıktısının ilk 64 KB’ı. Bundan fazlası olunca en eski parça silinir. AI etkinliği son 1000 komutu gösterir ve hepsini temizler.

# At least {least} MB: {mb} MB is kept until then.
t4a3240e4 = En az { $least } MB: o zamana kadar { $mb } MB kalır.

# sudo's password
t056c2757 = sudo parolası

# An agent's command that needs sudo's password waits for you to type it, every time; it never sees it. Allowed, it may be kept for that agent on that host this long, at most {most} minutes; 0: never kept.
t1f477160 = sudo parolası gereken bir aracı komutu her seferinde parolayı yazmanızı bekler; aracı onu asla görmez. İzin verilirse o aracı için o sunucuda bu süre boyunca hatırlanabilir, en fazla { $most } dakika; 0: asla hatırlanmaz.

# minutes
tadbcc5ee = dakika

# unlock its windows
t7c69953e = pencerelerinin kilidini açmak

# Confirm it is you to unlock shellwing.
t31ace1f1 = shellwing'in kilidini açmak için siz olduğunuzu doğrulayın.

# Checking…
t87f62cb7 = Denetleniyor…

# Not confirmed: shellwing stays locked.
t1db04c44 = Doğrulanmadı: shellwing kilitli kalıyor.

# That is not the password.
t06b4bdb7 = Parola bu değil.

# Cannot confirm it is you: {e}
t0a90c137 = Siz olduğunuz doğrulanamıyor: { $e }

# Windows Hello or your Windows password unlocks it.
tfe68d2e0 = Windows Hello veya Windows parolanız kilidi açar.

# Touch ID or your Mac's password unlocks it.
tdd855245 = Touch ID veya Mac parolanız kilidi açar.

# Your login password unlocks it.
t8eeb5228 = Giriş parolanız kilidi açar.

# Unlock
t9c799975 = Kilidi aç

# Quit shellwing
t8857c967 = shellwing'den çık

# shellwing is locked
t665c7b6c = shellwing kilitli

# Your login password
t2348e42c = Giriş parolanız

# shellwing is locked: unlock it in its main window.
tf4ae07e3 = shellwing kilitli: ana penceresinden kilidini açın.

# {what} is not in the App Store's shellwing.
t26a3e825 = { $what }, App Store'daki shellwing'de yok.

# The local terminal
t3c0a6ff9 = Yerel terminal

# Daylight
t29cc3b47 = Gün ışığı

# Paper
tfea8bfd9 = Kâğıt

# Soft gray
t6d3b9d7c = Yumuşak gri

# High contrast
tdc2a9fd1 = Yüksek kontrast

# Mist
td071b28c = Sis

# Sage
t5152348d = Adaçayı

# Lavender
t40f6ad0e = Lavanta

# Sand
t3e40cd83 = Kum

# Dusk
t44655688 = Alacakaranlık

# Neutral
te9330778 = Nötr

# Graphite
tcc5f9dad = Grafit

# Midnight
tfc321421 = Gece yarısı

# Slate
t9637e38e = Arduvaz

# Dim
t35691dd9 = Loş

# Deep sea
t372a2e54 = Derin deniz

# Espresso
t77f4d515 = Espresso

# Forest
t953ca480 = Orman

# Plum
t1d8d478b = Erik

# An edit of {remote} was not written back to the server; the file is kept as {path}.
t62769e5b = { $remote } dosyasındaki bir düzenleme sunucuya geri yazılmadı; dosya { $path } olarak saklandı.

# {n} edited file was not written back to the server; it is kept in Downloads: {files}. | {n} edited files were not written back to the server; they are kept in Downloads: {files}.
td8a345bd =
    { $n ->
        [one] Düzenlenen { $n } dosya sunucuya geri yazılmadı; İndirilenler'de saklanıyor: { $files }.
       *[other] Düzenlenen { $n } dosya sunucuya geri yazılmadı; İndirilenler'de saklanıyor: { $files }.
    }

# no editor command
tbf2a5d3a = düzenleyici komutu yok

# no text editor found
t6256b3da = metin düzenleyici bulunamadı

# Name
t0fe07306 = Ad

# The connection ended.
tc85117e2 = Bağlantı sona erdi.

# The connection ended while writing back.
t424caf2a = Geri yazılırken bağlantı sona erdi.

# Not connected.
tc9ec8929 = Bağlı değil.

# Cannot make a folder to edit in: {err}
t4d82727e = Düzenleme için klasör oluşturulamıyor: { $err }

# the text editor
t91cdab0c = metin düzenleyici

# Cannot start {who}: {e}
tc39185d1 = { $who } başlatılamıyor: { $e }

# Not connected: written back once it is.
t8345869d = Bağlı değil: bağlanınca geri yazılacak.

# Not written back: {e}
t6b172035 = Geri yazılmadı: { $e }

# Cannot move it to Downloads: {e}
t33407575 = İndirilenler'e taşınamıyor: { $e }

# not written back to the server: discard your changes?
t1adcdad0 = sunucuya geri yazılmadı: değişiklikleriniz atılsın mı?

# opening…
t185c4e41 = açılıyor…

# in the editor; each save is written back
tcf8122af = düzenleyicide; her kayıtta geri yazılır

# written back at {t}
t4a0a44e2 = geri yazıldı: { $t }

# writing back…
ta2088cca = geri yazılıyor…

# changed on the server since you opened it
tf8056821 = siz açtığınızdan beri sunucuda değişti

# not on the server; moved to Downloads as {name}
tbc889b90 = sunucuda yok; İndirilenler'e { $name } olarak taşındı

# Open
t538b10e9 = Aç

# Discard
t1e706c21 = At

# Keep in Downloads
t3052af2e = İndirilenler'de tut

# Show
t29742e5c = Göster

# Overwrite
t78ff0e92 = Üzerine yaz

# Retry
t8036af59 = Yeniden dene

# Upload
t826f7f7c = Yükle

# Not deleted: {err}
t74196840 = Silinmedi: { $err }

# Edit in text editor
td8d39fb8 = Metin düzenleyicide düzenle

# Edit in {editor}
te44cd57b = { $editor } ile düzenle

# Open with default app
t5ef80ec5 = Varsayılan uygulamayla aç

# Download
t6964bb19 = İndir

# Download As…
t955e4fd1 = Farklı indir…

# New folder…
t4f4860f1 = Yeni klasör…

# Upload…
tb19d9b38 = Yükle…

# Refresh
t0815aad4 = Yenile

# Copy path
tf165cb2b = Yolu kopyala

# Rename…
t8628af0d = Yeniden adlandır…

# Delete…
t2fed07aa = Sil…

# link
t0ddb0669 = bağ

# {percent}% · {rate}/s
td8a3a0d4 = %{ $percent } · { $rate }/sn

# starting…
t1a0ebe8f = başlıyor…

# already there
te2f6c72d = zaten var

# Merge
t8b725bc7 = Birleştir

# Replace
te4d54f63 = Değiştir

# Skip
tc197c7e2 = Atla

# done · {size}
t38ca2d3b = bitti · { $size }

# Files
te71d1b30 = Dosyalar

# Home
t52f50eae = Ev dizini

# New folder
t1926d127 = Yeni klasör

# Rename {old}
t2a3708da = Yeniden adlandır: { $old }

# Enter to save · Esc to cancel
t9abaa44e = Kaydetmek için Enter · İptal için Esc

# Delete the folder {name} and everything in it?
t219d4be7 = { $name } klasörü ve içindeki her şey silinsin mi?

# Delete {name}?
t4397aaa4 = { $name } silinsin mi?

# Delete
t5797ea6a = Sil

# Opening SFTP…
t6c4d75a4 = SFTP açılıyor…

# Loading…
tc4e2f181 = Yükleniyor…

# Empty folder.
t56515154 = Boş klasör.

# Right-click a file or folder for its actions; drop files here to upload them.
t1377d961 = Eylemleri için bir dosyaya veya klasöre sağ tıklayın; yüklemek için dosyaları buraya bırakın.

# Production
t89cb4f3a = Canlı

# A name is needed.
tad1c356c = Bir ad gerekli.

# Another group has this name.
tc0f2f206 = Bu adı başka bir grup kullanıyor.

# There is no config directory to save in.
t24dff34a = Kaydedilecek bir yapılandırma dizini yok.

# This group cannot be found in hosts.toml.
tbc9872ca = Bu grup hosts.toml içinde bulunamıyor.

# New group
tb7b3f75a = Yeni grup

# Group in hosts.toml
tfc009326 = hosts.toml içindeki grup

# Not saved yet
t8662a2eb = Henüz kaydedilmedi

# Same as the app
tf3e994b9 = Uygulamayla aynı

# Theme for its hosts
t9d045818 = Ana makineleri için tema

# None
t304ff7fb = Yok

# Certificates from
te7ecc3f7 = Sertifikaları veren

# No hosts yet. Choose this group in a host's editor.
t73e08796 = Henüz ana makine yok. Bir ana makinenin düzenleyicisinde bu grubu seçin.

# Choose the group in a host's editor to put the host in it.
t880fbefc = Ana makineyi gruba koymak için ana makinenin düzenleyicisinde grubu seçin.

# {n} host: {names} | {n} hosts: {names}
t79084a5c =
    { $n ->
        [one] { $n } ana makine: { $names }
       *[other] { $n } ana makine: { $names }
    }

# Group
t0574902c = Grup

# Color
te5b43cf8 = Renk

# A host's own theme wins over its group's.
tad991bdd = Bir ana makinenin kendi teması, grubununkinden önce gelir.

# Its hosts sign in with a certificate from this organization on your shellwing server, good for a few hours. Its admins choose the accounts you may log in as.
t441237fe = Ana makineleri, shellwing sunucunuzdaki bu kuruluşun birkaç saat geçerli bir sertifikasıyla oturum açar. Hangi hesaplarla giriş yapabileceğinizi kuruluşun yöneticileri seçer.

# Delete {title}?
ta14ea5b3 = { $title } silinsin mi?

# Delete {title}? Its {n} host stay. | Delete {title}? Its {n} hosts stay.
t7eb2e426 =
    { $n ->
        [one] { $title } silinsin mi? İçindeki { $n } ana makine kalır.
       *[other] { $title } silinsin mi? İçindeki { $n } ana makine kalır.
    }

# Automatic
t616a6784 = Otomatik

# Key file
t6ed7c612 = Anahtar dosyası

# Password
t2cc30838 = Parola

# Agent only
t80e1a754 = Yalnızca ajan

# optional
t49c5d8f9 = isteğe bağlı

# 10.0.0.5 or host.example.com
t685963cf = 10.0.0.5 veya host.example.com

# your login name
t62d0236a = giriş adınız

# a host here, an ssh alias, or user@host
tdcf5544b = buradaki bir ana makine, bir ssh takma adı veya user@host

# Staging
tcb81d7c6 = Hazırlık

# Search icons
t024abc2b = Simge ara

# Another host has this name.
te27e50cd = Bu adı başka bir ana makine kullanıyor.

# No spaces.
t02933ecd = Boşluk olmamalı.

# Another host uses this.
t946bf8e8 = Bunu başka bir ana makine kullanıyor.

# An address is needed.
t140a0aeb = Bir adres gerekli.

# 1 to 65535.
t1bbc0d91 = 1 ile 65535 arası.

# Choose a key.
t6e8ece2a = Bir anahtar seçin.

# Seconds, 0 to 3600 (0: none).
tc0567af7 = Saniye, 0 ile 3600 arası (0: yok).

# A host cannot jump through itself.
t272071b9 = Bir ana makine kendi üzerinden atlayamaz.

# Jump hosts or a command: one of them, not both.
t1a129586 = Atlama ana makineleri veya bir komut: ikisinden biri, ikisi birden değil.

# new key
t2aaac45a = yeni anahtar

# the vault is not open
t97a4b927 = kasa açık değil

# No key made: {e}
t4e14e42b = Anahtar oluşturulmadı: { $e }

# A full path, such as /root/.ssh/id_ed25519.
ta80b048d = Tam bir yol, örneğin /root/.ssh/id_ed25519.

# Its passphrase
t279e8bbb = Parola ifadesi

# That passphrase does not open it.
t05c6a9c1 = Bu parola ifadesi onu açmıyor.

# {path} is not an OpenSSH private key.
te16bf944 = { $path } bir OpenSSH özel anahtarı değil.

# Not copied: {e}
t03370a6b = Kopyalanmadı: { $e }

# Waiting for the password…
tc4be2aeb = Parola bekleniyor…

# Add to the vault
t236cfbb2 = Kasaya ekle

# Read as administrator
t44c7c72e = Yönetici olarak oku

# Key file, read as administrator
t023daf07 = Yönetici olarak okunan anahtar dosyası

# The system asks for an administrator's password, once. The key then goes into the vault as one of your own: from then on your vault keeps it, not the file's owner, and it syncs to your other devices.
tfd88dc14 = Sistem bir kez yönetici parolası sorar. Ardından anahtar sizin anahtarlarınızdan biri olarak kasaya girer: o andan itibaren onu dosyanın sahibi değil kasanız saklar ve diğer cihazlarınızla eşitlenir.

# This host cannot be found in hosts.toml.
ta0e18527 = Bu ana makine hosts.toml içinde bulunamıyor.

# You may connect to the hosts of {name}, not change them.
t90a5554d = { $name } koleksiyonunun ana makinelerine bağlanabilirsiniz, ancak onları değiştiremezsiniz.

# This host's collection is no longer synced here.
tdd3d6aa3 = Bu ana makinenin koleksiyonu artık burada eşitlenmiyor.

# {name} copy
t0d616a81 = { $name } kopyası

# Choose
t73c66160 = Seç

# Chosen here: the host is not asked which system it runs.
tcef39ba0 = Burada seçildi: ana makineye hangi sistemi çalıştırdığı sorulmaz.

# Automatic: {system}
td31d5fc9 = Otomatik: { $system }

# Seen on the host, which is asked again at most once a day.
tfafb596b = Ana makineden öğrenildi; en fazla günde bir kez yeniden sorulur.

# The host would not say which system it runs. It is asked again at most once a day.
t65649443 = Ana makine hangi sistemi çalıştırdığını söylemedi. En fazla günde bir kez yeniden sorulur.

# Shows the system the host runs, once it has connected.
t1cc0e6ad = Bağlandıktan sonra ana makinenin çalıştırdığı sistemi gösterir.

# Icon
t68e6cb10 = Simge

# Change
ta1de2fdd = Değiştir

# Systems
t39f411dd = Sistemler

# Cloud
tc0821b1e = Bulut

# Themes
tbf419633 = Temalar

# No icon matches.
t23c804ac = Eşleşen simge yok.

# host name
t8465975e = ana makine adı

# Reaches
t9a71395c = Hedef

# Key
tcd1ac90c = Anahtar

# Through
t2e38a41a = Üzerinden

# Forwards
t5567756b = Yönlendirmeler

# It could not be read.
t54886f1b = Okunamadı.

# From ~/.ssh/config
t85f5968b = ~/.ssh/config dosyasından

# Host from ~/.ssh/config
t6a7dc843 = ~/.ssh/config dosyasındaki ana makine

# shellwing reads this file but never writes to it. Edit it in your editor, or make a copy here to add a group, a theme, forwards or a saved password.
t509e342f = shellwing bu dosyayı okur ama ona hiçbir zaman yazmaz. Düzenleyicinizde düzenleyin veya grup, tema, yönlendirme ya da kayıtlı parola eklemek için burada bir kopyasını oluşturun.

# Open config file
t54ea8995 = Yapılandırma dosyasını aç

# Copy to my hosts
t72c32fa6 = Ana makinelerime kopyala

# New host
t5c18d08d = Yeni ana makine

# Saved in hosts.toml
teae7befe = hosts.toml içinde kayıtlı

# Alias for the command line
ted5013c8 = Komut satırı için takma ad

# Address
t700560f3 = Adres

# User
te0a63e12 = Kullanıcı

# Sign in
t744be623 = Giriş

# {name} · in the vault · {kind}
tbf1c044e = { $name } · kasada · { $kind }

# Choose a key
t32d1fb40 = Bir anahtar seçin

# {name}   in the vault · {kind}
ta6d50f9b = { $name }   kasada · { $kind }

# Another key file…
t6f4497c1 = Başka bir anahtar dosyası…

# Key file as administrator…
t7c2b0195 = Yönetici olarak anahtar dosyası…

# + Generate a key for this host
ta1a39e38 = + Bu ana makine için anahtar oluştur

# + Generate a key for {host}
t2065d130 = + { $host } için anahtar oluştur

# the host
t39dac2c6 = ana makine

# {name} is new: {host} does not have it yet. Saving and installing signs in once another way (a password, say), then adds it.
t7ecf0d6d = { $name } yeni: { $host } üzerinde henüz yok. Kaydedip kurduğunuzda bir kez başka bir yolla (örneğin parolayla) giriş yapılır, ardından anahtar eklenir.

# Save and install on {host}
t1707b1d3 = Kaydet ve { $host } üzerine kur

# This key is in your own vault: the others with access to {name} cannot sign in with it. Choose a key file they have, a password, or the organization's certificates.
t123028f6 = Bu anahtar kendi kasanızda: { $name } koleksiyonuna erişimi olan diğerleri onunla oturum açamaz. Onlarda olan bir anahtar dosyası, bir parola ya da kuruluşun sertifikalarını seçin.

# Tries the agent, then your keys in ~/.ssh and the vault, then asks for a password, like ssh.
t786a9bff = ssh gibi önce ajanı, sonra ~/.ssh içindeki ve kasadaki anahtarlarınızı dener, ardından parola sorar.

# Kept in the vault: no passphrase to ask for.
t74ee0f69 = Kasada saklanıyor: sorulacak parola ifadesi yok.

# Passphrase: asked for when needed, and can be saved in the vault.
tbdfc0bf6 = Parola ifadesi: gerektiğinde sorulur ve kasaya kaydedilebilir.

# Asked for when connecting, and can be saved in the vault.
ta6140863 = Bağlanırken sorulur ve kasaya kaydedilebilir.

# Uses the keys in your ssh-agent.
t3a4ba988 = ssh-agent içindeki anahtarlarınızı kullanır.

# {name} (from the group)
t5d454f47 = { $name } (gruptan)

# Same as the group
t046bf19d = Grupla aynı

# A certificate from the organization is tried first, before the way above.
t07c38387 = Kuruluşun sertifikası, yukarıdaki yöntemden önce denenir.

# + Add jump
t3f09cb93 = + Atlama ekle

# Route
td7d630be = Rota

# Jump through, in order
tfc8a9b1f = Sırayla bunların üzerinden atla

# Enter adds what you typed · Esc stops adding
ta13c2c20 = Enter yazdığınızı ekler · Esc eklemeyi bırakır

# Or through a command
t7ba76a07 = Veya bir komut üzerinden

# Its input and output carry the connection, as ssh's ProxyCommand: %h, %p, %r and %n are the host, port, user and name. It runs on computers, not phones.
t011a46a2 = Girdisi ve çıktısı bağlantıyı taşır, ssh'nin ProxyCommand'ı gibi: %h, %p, %r ve %n ana makine, bağlantı noktası, kullanıcı ve addır. Bilgisayarlarda çalışır, telefonlarda çalışmaz.

# + Add forward
tcfdf6ef4 = + Yönlendirme ekle

# Port forwarding
tb033f949 = Port yönlendirme

# Set up every time this host connects.
t0d74aaf9 = Bu ana makine her bağlandığında kurulur.

# Sync
t89a71bba = Eşitleme

# Keep on this device only
t20b0191f = Yalnızca bu cihazda tut

# Not synced: other devices do not see this host.
t657130a6 = Eşitlenmiyor: diğer cihazlar bu ana makineyi görmez.

# Synced with your other devices when sync is on.
tb80f1c8f = Eşitleme açıkken diğer cihazlarınızla eşitlenir.

# {n} (this host only)
tb6562d26 = { $n } (yalnızca bu ana makine)

# Organize
t6ddb17ec = Gruplama

# My hosts
tcb6506f0 = Ana makinelerim

# Saved in
tf3fe99c3 = Kaydedileceği yer

# Everybody with access to the collection sees it, end-to-end encrypted.
t4152ce3a = Koleksiyona erişimi olan herkes görür, uçtan uca şifreli.

# Only you see it, on your devices.
t6f22a0a3 = Yalnızca siz görürsünüz, cihazlarınızda.

# Saving moves it from {from} to {to}: it is deleted for everybody with access to {from}.
t4c0827d7 = Kaydetmek onu { $from } konumundan { $to } konumuna taşır: { $from } erişimi olan herkes için silinir.

# Saving moves it from {from} to {to}.
taf4375c8 = Kaydetmek onu { $from } konumundan { $to } konumuna taşır.

# In the collection {name}: everybody with access to it sees it.
t98d877a2 = { $name } koleksiyonunda: erişimi olan herkes görür.

# Tags
t76bda0c0 = Etiketler

# + New group…
t9d11ac85 = + Yeni grup…

# New group's name
t2e4cb82f = Yeni grubun adı

# Made when you save this host.
taf695c2c = Bu ana makineyi kaydettiğinizde oluşturulur.

# Shown on the tab and the pane border
t090fc8f1 = Sekmede ve bölme kenarlığında gösterilir

# Favorite: listed first in the host list
t527b0c5e = Favori: ana makine listesinde ilk sırada

# Terminal
t93c562d1 = Terminal

# Theme
t4eaf7c92 = Tema

# Run after connecting
t2b3c50ce = Bağlandıktan sonra çalıştır

# Typed into the shell once it is ready, after every connect and reconnect.
t2ac048fc = Kabuk hazır olunca, her bağlanma ve yeniden bağlanmadan sonra yazılır.

# App setting
t4e528c40 = Uygulama ayarı

# Ask
t7cfd61b2 = Sor

# Accept new
ta6e1de9b = Yenileri kabul et

# Strict
t6d561894 = Katı

# Always
tad4bbd04 = Her zaman

# Never
tb2ff2b29 = Hiçbir zaman

# none
tada7afdb = yok

# {s} s
te78896af = { $s } sn

# Advanced
t60f3de7b = Gelişmiş

# Unknown host key
t57114866 = Bilinmeyen ana makine anahtarı

# The app's setting is {app_key} now. A changed key is always refused.
t6669805b = Uygulamanın ayarı şu an: { $app_key }. Değişmiş bir anahtar her zaman reddedilir.

# Session log
t54c8d181 = Oturum günlüğü

# Always: each session is logged to a file from its start. Never: not even when the app logs every session. The app logs {logs} now.
t9ccf92c6 = Her zaman: her oturum, başından itibaren bir dosyaya kaydedilir. Hiçbir zaman: uygulama her oturumu kaydetse bile kaydedilmez. Uygulamanın günlük kaydı şu an: { $logs }.

# every session
t4dbfb628 = her oturum

# Keepalive
t3d5b35a9 = Canlı tutma

# Seconds between checks; 0: none. Empty: the app's setting ({app_alive}).
t66f5835d = Denetimler arasındaki saniye; 0: yok. Boş: uygulamanın ayarı ({ $app_alive }).

# Forward my agent to this host
t80664148 = Ajanımı bu ana makineye yönlendir

# While you are connected, whoever is root on this host can sign in elsewhere with your keys too. Only for hosts you trust.
t741afb89 = Bağlıyken bu ana makinede root olan herkes, sizin anahtarlarınızla başka yerlere de giriş yapabilir. Yalnızca güvendiğiniz ana makineler için.

# From this host you could then git push or ssh further with the keys on this computer; they are never copied there.
t01f5f399 = Bu ana makineden, bu bilgisayardaki anahtarlarla git push yapabilir veya ssh ile daha ileri gidebilirsiniz; anahtarlar oraya asla kopyalanmaz.

# X11 windows
td33b1f40 = X11 pencereleri

# As ~/.ssh/config
tff363503 = ~/.ssh/config gibi

# Untrusted
tb69519d9 = Güvenilmeyen

# Trusted
t102c70dc = Güvenilen

# Lets programs on the host open windows here, on an X server. Untrusted ones are kept from your other windows and keyboard; trusted ones are not, so only for hosts you trust.
t07477a92 = Ana makinedeki programların burada, bir X sunucusunda pencere açmasını sağlar. Güvenilmeyenler diğer pencerelerinizden ve klavyeden uzak tutulur; güvenilenler tutulmaz, bu yüzden yalnızca güvendiğiniz ana makineler için.

# Some fields need a look.
teaa35f1a = Bazı alanların gözden geçirilmesi gerekiyor.

# Delete {title} for everybody with access to {collection}?
t29fd2554 = { $title }, { $collection } koleksiyonuna erişimi olan herkes için silinsin mi?

# Delete {title} from hosts.toml?
t596a83da = { $title } hosts.toml dosyasından silinsin mi?

# Duplicate
tfc330336 = Çoğalt

# Save and connect
t83731197 = Kaydet ve bağlan

# Command palette
td54729b1 = Komut paleti

# New tab
td3a5555a = Yeni sekme

# Close the pane
tc4b0686e = Bölmeyi kapat

# Split right
t7c661b21 = Sağa böl

# Split down
t8ebf2909 = Aşağı böl

# Pane to the left
tbf1cdf5c = Soldaki bölme

# Pane to the right
tddc060a9 = Sağdaki bölme

# Pane above
t842141d6 = Üstteki bölme

# Pane below
t46005f86 = Alttaki bölme

# Next tab
tb7610e87 = Sonraki sekme

# Previous tab
t2908a747 = Önceki sekme

# Go to tab 1–9
t412f3292 = 1–9. sekmeye git

# Every tab, by host
td3226d58 = Tüm sekmeler, ana makineye göre

# Host list
t2c78c1d9 = Ana makine listesi

# Find in the pane
t9dcfe91c = Bölmede bul

# Type in every pane
t5938c30b = Tüm bölmelere yaz

# Settings
t4b058728 = Ayarlar

# Next theme
t9f747e2d = Sonraki tema

# Previous theme
t4c4139ed = Önceki tema

# Quit
tc7b3d356 = Çık

# Paste
tb34a0288 = Yapıştır

# Larger text
t0acf4d25 = Metni büyüt

# Smaller text
t3c9ae792 = Metni küçült

# Text at its set size
tfd1aa132 = Metni ayarlı boyutuna getir

# Scroll up a page
t3904cd21 = Bir sayfa yukarı kaydır

# Scroll down a page
t6cd6ecda = Bir sayfa aşağı kaydır

# Back to the bottom
t8f497cc3 = En alta dön

# {key} alone is for typing: hold Cmd, Ctrl or Option with it.
ta81ce4ca = { $key } tek başına yazmak içindir: Cmd, Ctrl veya Option ile birlikte basın.

# {key} alone is for typing: hold Ctrl or Alt with it.
t834f7024 = { $key } tek başına yazmak içindir: Ctrl veya Alt ile birlikte basın.

# {key} belongs to the system: it never reaches Shellwing.
tcf75feb6 = { $key } sisteme aittir: Shellwing'e hiç ulaşmaz.

# {key} is {what}, which cannot be changed.
t01906ac3 = { $key } şuna ayrılmış: { $what }. Bu değiştirilemez.

# config.toml, [shortcuts]: no shortcut is named `{name}`.
t331b3467 = config.toml, [shortcuts]: `{ $name }` adında bir kısayol yok.

# config.toml, [shortcuts] {name}: `{key}`: {error}
tb915b010 = config.toml, [shortcuts] { $name }: `{ $key }`: { $error }

# config.toml, [shortcuts] {name}: {why}
t71adda1f = config.toml, [shortcuts] { $name }: { $why }

# config.toml, [shortcuts]: `{key}` is given to both {kept} and {lost}; {kept} keeps it.
te833da37 = config.toml, [shortcuts]: `{ $key }` hem { $kept } hem de { $lost } için atanmış; { $kept } için kalıyor.

# config.toml, [shortcuts] {name}: `{key}` does not fit; only go_to_tab takes `digit` (1 to 9), and it takes nothing else.
ta357f31b = config.toml, [shortcuts] { $name }: `{ $key }` uymuyor; `digit` (1 ile 9 arası) yalnızca go_to_tab alır ve go_to_tab başka bir şey almaz.

# Import
t573e0af4 = İçe aktar

# No hosts in it.
tbb05fee9 = İçinde ana makine yok.

# Looking for other SSH apps…
tb71f4415 = Diğer SSH uygulamaları aranıyor…

# No other SSH app with hosts was found here.
tecba4271 = Burada ana makinesi olan başka bir SSH uygulaması bulunamadı.

# Import hosts
t956d1e67 = Ana makineleri içe aktar

# Found on this computer
td811df9d = Bu bilgisayarda bulunanlar

# Or a file another app exported
t9e7f0266 = Ya da başka bir uygulamanın dışa aktardığı bir dosya

# Choose a file or folder…
t379a2c2c = Bir dosya veya klasör seçin…

# PuTTY or KiTTY .reg, MobaXterm .mxtsessions, SecureCRT's XML or Sessions folder, Xshell .xts or Sessions folder, Tabby's config.yaml, an ssh config, or CSV with a header.
tf846074b = PuTTY veya KiTTY .reg, MobaXterm .mxtsessions, SecureCRT XML dosyası veya Sessions klasörü, Xshell .xts veya Sessions klasörü, Tabby config.yaml dosyası, bir ssh config dosyası ya da başlık satırı olan bir CSV.

# Passwords are not imported: a host asks for its own the first time, and offers to keep it in the vault.
t1b7a0685 = Parolalar içe aktarılmaz: her ana makine ilk seferde kendi parolasını sorar ve kasada saklamayı önerir.

# Import from {app}
tb591e273 = { $app } uygulamasından içe aktar

# {n} host checked, of {total}. | {n} hosts checked, of {total}.
t18f6360c =
    { $n ->
        [one] { $total } ana makineden { $n } tanesi işaretli.
       *[other] { $total } ana makineden { $n } tanesi işaretli.
    }

# {was} here is another host: named apart.
t3dd0ab4e = Burada { $was } adında başka bir ana makine var: farklı adlandırıldı.

# Already here as {name}.
t536acaec = Burada zaten { $name } adıyla var.

# Added: other hosts go through it.
te8d2ba16 = Eklendi: diğer ana makineler bunun üzerinden geçiyor.

# No group
t2721e1c1 = Grup yok

# {n} left out | {n} left out
t1e072c4b =
    { $n ->
        [one] { $n } tanesi dışarıda bırakıldı
       *[other] { $n } tanesi dışarıda bırakıldı
    }

# This is not a file hosts can be imported from.
tad56c9e9 = Bu, ana makinelerin içe aktarılabileceği bir dosya değil.

# {app} keeps this file encrypted, so it cannot be read here.
t63a77bb5 = { $app } bu dosyayı şifreli tutuyor, bu yüzden burada okunamıyor.

# Cannot read it: {e}
t4fd94e68 = Okunamıyor: { $e }

# Its key is PuTTY's .ppk: convert it with puttygen (OpenSSH format) to sign in with it.
t484769a7 = Anahtarı PuTTY .ppk biçiminde: onunla giriş yapmak için puttygen ile (OpenSSH biçimine) dönüştürün.

# Its key {name} is in {app}'s own store: export it there, then add it under Keys.
t09682d64 = { $name } anahtarı { $app } uygulamasının kendi deposunda: orada dışa aktarın, sonra Anahtarlar altına ekleyin.

# Its jump host {name} is not among the hosts: left out.
t00d9e5b4 = Atlama ana makinesi { $name }, ana makineler arasında yok: dışarıda bırakıldı.

# {name}: not SSH ({protocol})
te0c47344 = { $name }: SSH değil ({ $protocol })

# {name}: no address
t9f701d25 = { $name }: adres yok

# Reading…
t6aad8485 = Okunuyor…

# Back
tc2954bc2 = Geri

# Import {n} host | Import {n} hosts
t040b2da6 =
    { $n ->
        [one] { $n } ana makineyi içe aktar
       *[other] { $n } ana makineyi içe aktar
    }

# Hide the password
te44ecfcb = Parolayı gizle

# Show the password
t6d746fd8 = Parolayı göster

# Not read: the password was not given.
tf6b727a9 = Okunmadı: parola girilmedi.

# Not read: the system did not allow it.
t0def7028 = Okunmadı: sistem izin vermedi.

# This system cannot ask for an administrator's password.
t8f851e9c = Bu sistem yönetici parolası soramıyor.

# Not read: {why}
t9133669c = Okunmadı: { $why }

# Ed25519 (recommended)
t7294b934 = Ed25519 (önerilen)

# A name, to tell your keys apart
t6c2bbece = Anahtarlarınızı ayırt etmek için bir ad

# Copied the public key.
t66ef7116 = Genel anahtar kopyalandı.

# Not renamed: {e}
t836adf69 = Yeniden adlandırılmadı: { $e }

# Servers that have its public key will not let it in from here any more, from any of your devices.
tf9cc53bc = Genel anahtarına sahip sunucular artık onu buradan, hiçbir cihazınızdan içeri almayacak.

# {hosts} sign in with it: they will try the other ways (the agent, ~/.ssh, a password) instead. Servers that have its public key keep it until you remove it there.
t20cb489a = { $hosts } bununla giriş yapıyor: bunun yerine diğer yolları (ajan, ~/.ssh, parola) deneyecekler. Genel anahtarına sahip sunucular, siz oradan kaldırana kadar onu tutar.

# Deleted {name}.
t0c7abd07 = { $name } silindi.

# Not deleted: {e}
t12e9b880 = Silinmedi: { $e }

# The two passphrases differ.
teb0402b1 = İki parola ifadesi farklı.

# the key is not in the vault
t7ab0b044 = anahtar kasada değil

# the key does not read
t25447ed3 = anahtar okunamıyor

# Written to {path} and its .pub.
td30d7d74 = { $path } dosyasına ve .pub dosyasına yazıldı.

# Not written: {e}
t3ccd278a = Yazılmadı: { $e }

# Cannot read {path}: {e}
t7b24cd24 = { $path } okunamıyor: { $e }

# Saved the passphrase of {file_name}: it is not asked for again.
t181d393f = { $file_name } için parola ifadesi kaydedildi: bir daha sorulmayacak.

# Not saved: {e}
ta9354472 = Kaydedilmedi: { $e }

# {name} is in the vault now, and syncs to your other devices.
td3d8b162 = { $name } artık kasada ve diğer cihazlarınızla eşitleniyor.

# {name} is in the ssh-agent now, until it stops.
tf6d081d4 = { $name } artık ssh-agent içinde, ajan durana kadar.

# Not added: {e}
t6ff07db9 = Eklenmedi: { $e }

# {name} is out of the ssh-agent.
t5ed55b5e = { $name } ssh-agent'tan çıkarıldı.

# Not removed: {e}
t7b4feb23 = Kaldırılmadı: { $e }

# The key is not in the vault.
t16ca2ffe = Anahtar kasada değil.

# Forgot the passphrase of {path}: it is asked for again.
t4b242af5 = { $path } için parola ifadesi unutuldu: yeniden sorulacak.

# Not forgotten: {e}
t0e3fb3a1 = Unutulmadı: { $e }

# not used by a host yet
t7a67a5ad = henüz hiçbir ana makine kullanmıyor

# used by {one}
tefe52e8f = kullanan: { $one }

# used by {a}, {b}
t72e17f0a = kullananlar: { $a }, { $b }

# used by {n} host | used by {n} hosts
tb629858a =
    { $n ->
        [one] { $n } ana makine kullanıyor
       *[other] { $n } ana makine kullanıyor
    }

# Copy public key
tccf653ee = Genel anahtarı kopyala

# Install on…
t0dfc84df = Şuraya kur…

# no passphrase
ta9025922 = parola ifadesi yok

# passphrase saved in the vault
t2c083e8e = parola ifadesi kasada kayıtlı

# passphrase
t643fc8a5 = parola ifadesi

# also in the vault
t867e5d66 = kasada da var

# the same key as {path}
t0e1c7d80 = { $path } ile aynı anahtar

# the same key as {name} in the vault
tdfa4ba60 = kasadaki { $name } ile aynı anahtar

# only in the agent
t3c2bc198 = yalnızca ajanda

# the agent's key
t7e7cc13c = ajanın anahtarı

# (no comment)
t786863d8 = (yorum yok)

# Export to file…
t7b929ace = Dosyaya aktar…

# A passphrase, or none
t79f95085 = Parola ifadesi (veya boş)

# The passphrase again
tc3b3d2cc = Parola ifadesi tekrar

# Remove from ssh-agent
td745f8e9 = ssh-agent'tan çıkar

# Add to ssh-agent
t44341cdb = ssh-agent'a ekle

# Copy to vault
t7ac5f049 = Kasaya kopyala

# Save its passphrase…
tf91e6d9a = Parola ifadesini kaydet…

# Forget its saved passphrase
tc70cfa3b = Kayıtlı parola ifadesini unut

# Generate a key
t1824e4f6 = Anahtar oluştur

# Only for you, to tell your keys apart.
te5c40fac = Yalnızca sizin için, anahtarlarınızı ayırt etmeniz için.

# Type
td155d06d = Tür

# Ed25519 is short, fast and taken by OpenSSH 6.5 and later. RSA for very old servers.
t4146388b = Ed25519 kısa ve hızlıdır, OpenSSH 6.5 ve sonrası tarafından kabul edilir. Çok eski sunucular için RSA.

# Comment
t984f9ffe = Yorum

# Written at the end of the public key: what a server's authorized_keys shows.
t2a1f71fd = Genel anahtarın sonuna yazılır: bir sunucunun authorized_keys dosyasında görünen budur.

# Kept in the vault, encrypted, and synced to your other devices, so it needs no passphrase. To use it with ssh or git too, export it to a file, with a passphrase if you like.
t504dc243 = Kasada şifreli olarak saklanır ve diğer cihazlarınızla eşitlenir, bu yüzden parola ifadesi gerekmez. ssh veya git ile de kullanmak için, isterseniz bir parola ifadesiyle, bir dosyaya aktarın.

# Generating…
t12235a6b = Oluşturuluyor…

# Generate
tc75562b2 = Oluştur

# {name} is ready
t17060a6b = { $name } hazır

# A server lets this key in once its public key is in the server's ~/.ssh/authorized_keys. Install it on a host from here, or copy it into a web console (GitHub, GitLab, a cloud provider).
tb989d6aa = Bir sunucu, bu anahtarın genel anahtarı sunucunun ~/.ssh/authorized_keys dosyasına eklenince onu içeri alır. Buradan bir ana makineye kurun veya bir web konsoluna (GitHub, GitLab, bir bulut sağlayıcısı) kopyalayın.

# Public key
t9981f45f = Genel anahtar

# Done
t8dd31791 = Tamam

# Install on a host…
ta8313af0 = Bir ana makineye kur…

# Import a key file as administrator
t74d1b96b = Yönetici olarak anahtar dosyası içe aktar

# Rename the key
t2c552c07 = Anahtarı yeniden adlandır

# Rename
tc80631f3 = Yeniden adlandır

# Export {name}
t78124df8 = Dışa aktar: { $name }

# Written as an OpenSSH key file, for ssh, git and other tools, with its .pub beside it. A passphrase locks the file; the key in the vault stays as it is.
teb4d5edb = ssh, git ve diğer araçlar için, yanında .pub dosyasıyla birlikte bir OpenSSH anahtar dosyası olarak yazılır. Parola ifadesi dosyayı kilitler; kasadaki anahtar olduğu gibi kalır.

# Passphrase
t191a2dc5 = Parola ifadesi

# Again
t58fb56ef = Tekrar

# Choose where…
t65990425 = Konum seçin…

# Unlock {path}
ta8940d72 = Kilidi aç: { $path }

# This key file has a passphrase. Type it to copy the key into the vault, where it needs none; the file stays as it is.
tc1aba63d = Bu anahtar dosyasının parola ifadesi var. Anahtarı, parola ifadesi gerekmeyen kasaya kopyalamak için yazın; dosya olduğu gibi kalır.

# This key file has a passphrase. Type it to hand the key to the ssh-agent; the file stays as it is.
td51093f3 = Bu anahtar dosyasının parola ifadesi var. Anahtarı ssh-agent'a vermek için yazın; dosya olduğu gibi kalır.

# Save the passphrase of {path}
ta6e38b23 = Parola ifadesini kaydet: { $path }

# Kept in the vault, encrypted, and synced: shellwing then signs in with this key without asking, here and on your other devices.
tf45d84f1 = Kasada şifreli olarak saklanır ve eşitlenir: shellwing bundan sonra bu anahtarla, burada ve diğer cihazlarınızda sormadan giriş yapar.

# Asking the agent…
tabb2eee4 = Ajana soruluyor…

# No agent, or it holds no keys.
tcad7e01e = Ajan yok veya hiç anahtar tutmuyor.

# Keys
t602b32ed = Anahtarlar

# Import key file…
t68acce01 = Anahtar dosyası içe aktar…

# As administrator…
t51b1ff28 = Yönetici olarak…

# Generate key…
t0d000853 = Anahtar oluştur…

# Keys for signing in to servers. Keys you generate or import here are kept in the vault, encrypted, and sync to your other devices.
t9da1da72 = Sunuculara giriş için anahtarlar. Burada oluşturduğunuz veya içe aktardığınız anahtarlar kasada şifreli olarak saklanır ve diğer cihazlarınızla eşitlenir.

# The vault cannot be read: {p}
t650c9448 = Kasa okunamıyor: { $p }

# In the vault
ta13ebcfd = Kasada

# synced · used only by shellwing
t0714e99d = eşitlenir · yalnızca shellwing kullanır

# None yet: generate one, or copy one of your key files here.
t95a0c0ba = Henüz yok: bir tane oluşturun veya anahtar dosyalarınızdan birini buraya kopyalayın.

# In ~/.ssh
t6420c141 = ~/.ssh içinde

# key files on this computer, shared with ssh and git
t77dbc96f = bu bilgisayardaki anahtar dosyaları, ssh ve git ile paylaşılır

# No key files.
t4c7991a8 = Anahtar dosyası yok.

# In ssh-agent
t98288f7c = ssh-agent içinde

# offered first when connecting
tc83ab408 = bağlanırken ilk önce sunulur

# Hosts set to Automatic try the agent, then ~/.ssh, then the vault, then ask for a password.
t0d28103e = Otomatik olarak ayarlanan ana makineler önce ajanı, sonra ~/.ssh dizinini, sonra kasayı dener, ardından parola sorar.

# Find a host, or type one to find hashed lines
te7877ac6 = Bir ana makine arayın veya karmalanmış satırları bulmak için adını yazın

# Cannot read known_hosts: {e}
t57b65f0a = known_hosts okunamıyor: { $e }

# Removed line {line}: the next connection to it asks about its key. The file as it was is known_hosts.old.
tcea0bcc6 = { $line }. satır kaldırıldı: ona yapılacak bir sonraki bağlantı anahtarını soracak. Dosyanın önceki hali known_hosts.old içinde.

# No hosts yet: each one you trust is added here.
t72b46d71 = Henüz ana makine yok: güvendiğiniz her biri buraya eklenir.

# None matches.
tc9b5b29c = Eşleşen yok.

# a hashed name
t87a3980c = karmalanmış bir ad

# {typed} (hashed)
t63339ce3 = { $typed } (karmalanmış)

# {names} and {hashed} hashed
ta6fa2480 = { $names } ve { $hashed } karmalanmış

# revoked
tb4e706f5 = iptal edildi

# certificate authority
t5299ff65 = sertifika yetkilisi

# {fingerprint} · line {line}
t25339948 = { $fingerprint } · { $line }. satır

# Known hosts
tc951355f = Bilinen ana makineler

# Open known_hosts
t61ed7186 = known_hosts dosyasını aç

# The servers you trust, and their keys, from {path}: the same file ssh reads. A server showing another key is refused, and its pane says what changed. Removing one makes the next connection ask about it again.
tfb280692 = Güvendiğiniz sunucular ve anahtarları, { $path } dosyasından: ssh'ın okuduğu dosyanın aynısı. Başka bir anahtar gösteren sunucu reddedilir ve bölmesi neyin değiştiğini söyler. Birini kaldırırsanız bir sonraki bağlantı onu yeniden sorar.

# {n} key | {n} keys
tc219ff12 =
    { $n ->
        [one] { $n } anahtar
       *[other] { $n } anahtar
    }

# Snippet library
t1212f75d = Kod parçacığı kitaplığı

# Its tool (PostgreSQL)
tff6e50ee = Araç (PostgreSQL)

# Its task (Backup)
t301e1817 = Görev (Yedekleme)

# Both (PostgreSQL · Backup)
t116d70a6 = İkisi (PostgreSQL · Yedekleme)

# Find a command: a tool, a task, a word…
tc13a8368 = Bir komut arayın: bir araç, bir görev, bir sözcük…

# The vault is locked: unlock it in the main window.
te327c98e = Kasa kilitli: ana pencereden kilidini açın.

# {n} snippet added: run it from the palette. | {n} snippets added: run them from the palette.
t10cc86d5 =
    { $n ->
        [one] { $n } kod parçacığı eklendi: paletten çalıştırın.
       *[other] { $n } kod parçacığı eklendi: paletten çalıştırın.
    }

# Every task
t27417099 = Tüm görevler

# Not added yet
t18e34a9e = Henüz eklenmedi

# Every tool
t72ff8f76 = Tüm araçlar

# Added
tb35c3185 = Eklendi

# Nothing here: try other words, or every task.
ta46c06a7 = Burada bir şey yok: başka sözcükler deneyin veya tüm görevlere bakın.

# Pick the {n} not added yet | Pick all {n} not added yet
tb7c21d1f =
    { $n ->
        [one] Henüz eklenmemiş { $n } komutu seç
       *[other] Henüz eklenmemiş { $n } komutun hepsini seç
    }

# Pick the {n} shown | Pick all {n} shown
tbaef77d7 =
    { $n ->
        [one] Gösterilen { $n } komutu seç
       *[other] Gösterilen { $n } komutun hepsini seç
    }

# Makes changes
te471188d = Değişiklik yapar

# Added ✓
t27d1ed36 = Eklendi ✓

# Added ×{n}
t9e411fdf = Eklendi ×{ $n }

# Click a command to see it, and adjust it before adding. Tick those to add.
t72e679a1 = Görmek için bir komuta tıklayın ve eklemeden önce düzenleyin. Eklemek istediklerinizi işaretleyin.

# Docs ↗
tffd1857b = Belgeler ↗

# Options
t353e0d45 = Seçenekler

# Run with sudo
tf1d67ebb = sudo ile çalıştır

# it needs root
t992a8383 = root gerektirir

# Runs
t9a5f395b = Çalıştığı yer

# On the host
t1842b6cb = Ana makinede

# In a Docker container: asks which
te04a8531 = Bir Docker kapsayıcısında: hangisi olduğunu sorar

# The files it reads or writes are the container's.
t33082a7c = Okuduğu veya yazdığı dosyalar kapsayıcıya aittir.

# None: it asks, or goes without
tfc99399b = Yok: sorar ya da onsuz çalışır

# It reads {var}: give it an environment that has it.
t1a1c7252 = { $var } değişkenini okur: ona bunu içeren bir ortam verin.

# has {var}
t4d81af7a = { $var } içerir

# None yet: add one in Settings › Environments.
t769ef9f6 = Henüz yok: Ayarlar › Ortamlar bölümünden ekleyin.

# Asked when it runs: {names}. Once added, it is yours: edit it in its window.
tfc64bf52 = Çalıştığında sorulur: { $names }. Eklendikten sonra sizindir: kendi penceresinde düzenleyin.

# It makes changes: added, it is typed and waits for you to press Enter.
t4d1e2e14 = Değişiklik yapar: eklendiğinde yazılır ve Enter'a basmanızı bekler.

# In your snippets once. | In your snippets {n} times.
t028f555a =
    { $n ->
        [one] Kod parçacıklarınızda bir kez var.
       *[other] Kod parçacıklarınızda { $n } kez var.
    }

# {n} picked | {n} picked
tf375b5ad =
    { $n ->
        [one] { $n } seçildi
       *[other] { $n } seçildi
    }

# Tick the commands to add; each becomes a snippet of your own.
t71ce4a51 = Eklenecek komutları işaretleyin; her biri size ait bir kod parçacığı olur.

# Add {n} to my snippets | Add {n} to my snippets
t9489b24d =
    { $n ->
        [one] { $n } tanesini kod parçacıklarıma ekle
       *[other] { $n } tanesini kod parçacıklarıma ekle
    }

# Add to my snippets
tacccc61d = Kod parçacıklarıma ekle

# File under
t7be2ad59 = Sınıflandırma

# No config directory to save to.
ta5f37ee4 = Kaydedilecek bir yapılandırma dizini yok.

# Theme `{want}` not found; using the default.
t1cda442a = `{ $want }` teması bulunamadı; varsayılan kullanılıyor.

# {host} sets its own theme in hosts.toml; change it there.
tec1b7d01 = { $host } kendi temasını hosts.toml içinde ayarlıyor; orada değiştirin.

# Theme `{id}` not found.
tbae3cb18 = `{ $id }` teması bulunamadı.

# Blue and slate
t35054fdd = Mavi ve arduvaz

# Purple and pink
t6bae17ce = Mor ve pembe

# Green and teal
tfc91f0a1 = Yeşil ve camgöbeği

# Warm
t04a11b58 = Sıcak

# Gradient
t993c73c5 = Gradyan

# Gradient, light
td685ec1b = Gradyan, açık

# Light, cool
tf5e42e16 = Açık, soğuk

# Light, warm
tdd571ace = Açık, sıcak

# Your themes
tb2e83d5c = Temalarınız

# About shellwing
t884dc61f = shellwing hakkında

# Settings…
t64d0d0b4 = Ayarlar…

# Services
t63b30055 = Servisler

# Hide shellwing
t0b646e04 = shellwing’i Gizle

# Hide Others
tb1ea29d0 = Diğerlerini Gizle

# Show All
ta23c130f = Tümünü Göster

# Edit
tc2c76cb1 = Düzenle

# Cut
t58e25863 = Kes

# Select All
tcd7e3b12 = Tümünü Seç

# Window
te78631fd = Pencere

# Minimize
tf0ffec5d = Küçült

# Zoom
t62399752 = Büyüt/Küçült

# Help
tb89df01a = Yardım

# shellwing Website
t2900a847 = shellwing web sitesi

# Image from {host}
t4b45629c = { $host } kaynaklı görsel

# Loading the image…
t457184d7 = Görsel yükleniyor…

# Image not synced yet
tf2f8e6ad = Görsel henüz eşitlenmedi

# The image cannot be shown
teac0ac18 = Görsel gösterilemiyor

# The pasted image
t10124f90 = Yapıştırılan görsel

# {name} is too large to be an image here.
t6bd6209b = { $name }, burada görsel olamayacak kadar büyük.

# {name} cannot be read: {e}
teff3eb8d = { $name } okunamıyor: { $e }

# {name} is not an image that can be read.
t53d0e31f = { $name } okunabilen bir görsel değil.

# {name} is too large an image ({width} × {height}).
tad4a609d = { $name } çok büyük bir görsel ({ $width } × { $height }).

# {host} is on a private network: its image was not downloaded.
tf2d8cf64 = { $host } özel bir ağda: görseli indirilmedi.

# {name} could not be downloaded: {e}
t66ad539b = { $name } indirilemedi: { $e }

# New note
t788c7123 = Yeni not

# Title
t24d471a9 = Başlık

# No category
t44662d06 = Kategori yok

# Write here; Markdown shows as you type.
t117b6c23 = Buraya yazın; Markdown siz yazarken biçimlenir.

# Copy Image
tf77eb889 = Görseli kopyala

# Save Image As…
t4504c6b5 = Görseli farklı kaydet…

# It is not in the vault any more.
td11af590 = Artık kasada değil.

# Images show in Markdown notes; this note is plain text.
tb31ba949 = Görseller Markdown notlarında görünür; bu not düz metin.

# Images go in while the note is edited.
t6f2c9191 = Görseller, not düzenlenirken eklenir.

# shellwing downloads them from {hosts}, which learn your address. They are then kept in the vault, encrypted, and the links in the note are replaced.
t4f35c5e2 = shellwing bunları şuradan indirir: { $hosts }; bu sunucular adresinizi öğrenir. Ardından kasada şifreli olarak saklanır ve nottaki bağlantılar değiştirilir.

# Some come over plain http: they could be altered on the way.
tfe0055bd = Bazıları düz http üzerinden geliyor: yolda değiştirilebilirler.

# Download the note's image from the web? | Download the note's {n} images from the web?
t81c8cf06 =
    { $n ->
        [one] Notun görseli web'den indirilsin mi?
       *[other] Notun { $n } görseli web'den indirilsin mi?
    }

# Export
te86349d3 = Dışa aktar

# Export the note?
t3fc8daf1 = Not dışa aktarılsın mı?

# The note and its images are written as files, not encrypted: anyone who can read the folder can read them.
t599b6331 = Not ve görselleri şifrelenmeden dosya olarak yazılır: klasörü okuyabilen herkes bunları okuyabilir.

# Exported without an image not synced yet. | Exported without {n} images not synced yet.
t9b7fcb65 =
    { $n ->
        [one] Henüz eşitlenmemiş bir görsel olmadan dışa aktarıldı.
       *[other] Henüz eşitlenmemiş { $n } görsel olmadan dışa aktarıldı.
    }

# Not exported: {e}
t9d93dffa = Dışa aktarılmadı: { $e }

# Insert
t0f317948 = Ekle

# this note
t4545c373 = bu not

# It goes from the vault, and from your other devices once they sync.
t3c6666da = Kasadan ve eşitlendiklerinde diğer cihazlarınızdan da silinir.

# The vault's passphrase
tb66334ea = Kasanın parola ifadesi

# Wrong passphrase.
t2ebec270 = Yanlış parola ifadesi.

# For a host ▾
tfa622581 = Bir ana makine için ▾

# No hosts yet.
t71734b03 = Henüz ana makine yok.

# Saving…
tbd79b37d = Kaydediliyor…

# Saved
t8a6979e4 = Kaydedildi

# Plain text
tb7fc0ade = Düz metin

# Preview
tfdda4cf7 = Önizleme

# Sensitive
tf603feef = Hassas

# Show to AI
t2c763301 = AI'a göster

# Download Image | Download {n} Images
t2594894c =
    { $n ->
        [one] Görseli indir
       *[other] { $n } görseli indir
    }

# Export…
tc8865b2d = Dışa aktar…

# Sensitive: its text shows once it is you.
tb81fab1b = Hassas: metni, siz olduğunuz doğrulanınca görünür.

# Show the text
t0ff690fe = Metni göster

# Confirm it is you in the system's prompt…
t3ab56316 = Sistemin isteminde siz olduğunuzu doğrulayın…

# No passphrase guards the vault, so anyone at this device can show it.
t41e36c52 = Kasayı hiçbir parola ifadesi korumuyor, bu yüzden bu cihazın başındaki herkes bunu gösterebilir.

# Insert into {pane}
t3d5eaffc = Şuraya ekle: { $pane }

# No shell to insert into
t825e7370 = Eklenecek kabuk yok

# Insert Image…
t012e861b = Görsel ekle…

# Copy as Markdown
t944799cd = Markdown olarak kopyala

# Turn into
t10726570 = Dönüştür

# Text
t3e142d5e = Metin

# Heading 1
ta590c41a = Başlık 1

# Heading 2
ta490c287 = Başlık 2

# Heading 3
ta390c0f4 = Başlık 3

# Bulleted list
t1721be78 = Madde işaretli liste

# Numbered list
t910847bb = Numaralı liste

# To-do
t082e6fd6 = Yapılacak

# Quote
t5abe5677 = Alıntı

# Callout
t10591ec3 = Bilgi kutusu

# Code block
t3026e515 = Kod bloğu

# Insert row above
t2f1931cd = Üste satır ekle

# Insert row below
t870e8f41 = Alta satır ekle

# Duplicate row
te898fcce = Satırı çoğalt

# Insert column left
tb49d3fc3 = Sola sütun ekle

# Insert column right
t60f12dcc = Sağa sütun ekle

# Align left
tbdd22217 = Sola hizala

# Align center
t76127b0f = Ortala

# Align right
t1a76ce88 = Sağa hizala

# Grid style
t531d1674 = Izgara stili

# Striped style
t10b52f0d = Şeritli stil

# Header style
te7eb6c45 = Başlık satırı stili

# Minimal style
t70f1e7d5 = Sade stil

# Delete row
t33de1b52 = Satırı sil

# Delete column
tea682d34 = Sütunu sil

# Delete table
t29ccb392 = Tabloyu sil

# Untitled note
t4ce277c4 = Adsız not

# Recent
t50e888fe = Son kullanılanlar

# Snippets
t648fcbf7 = Kod parçacıkları

# Environments
t273b1ccb = Ortamlar

# Config files
t16261310 = Yapılandırma dosyaları

# Notes
t0ff01b6a = Notlar

# Actions
te65fb504 = Eylemler

# Find a host, or type user@host
t18f005c7 = Bir ana makine arayın veya user@host yazın

# Find a saved password or passphrase
t8452d3bc = Kayıtlı bir parola veya parola ifadesi arayın

# Find a theme
ta5e61028 = Tema arayın

# Connect
tdb89a899 = Bağlan

# Connect to {typed}
t51c5c888 = Bağlan: { $typed }

# a new address; a Host block in ~/.ssh/config applies
t69b58e6c = yeni bir adres; ~/.ssh/config içindeki bir Host bloğu uygulanır

# {n} more in the snippet library… | {n} more in the snippet library…
t51d15edf =
    { $n ->
        [one] Kod parçacığı kitaplığında { $n } tane daha…
       *[other] Kod parçacığı kitaplığında { $n } tane daha…
    }

# Enter again to forget
t850e9777 = Unutmak için yeniden Enter

# Nothing matches.
tf8e003c3 = Eşleşen bir şey yok.

# ↑↓ move   Tab next group   Enter go to   {new_tab} new tab   Esc close   type > for actions only
tb494b680 = ↑↓ gezin   Tab sonraki grup   Enter git   { $new_tab } yeni sekme   Esc kapat   yalnızca eylemler için > yazın

# ↑↓ preview   Enter keep   Esc go back
t60259b3c = ↑↓ önizle   Enter koru   Esc geri dön

# ↑↓ move   Enter twice forget   Esc close   secrets are never shown
tbc202ae0 = ↑↓ gezin   Enter iki kez unut   Esc kapat   gizli bilgiler asla gösterilmez

# Enter copies   Esc close
t39061ccf = Enter kopyalar   Esc kapatır

# Enter answers   Esc cancels
tbfdc091c = Enter yanıtlar   Esc iptal eder

# ↑↓ move   Enter choose   Esc cancel
te39c67c2 = ↑↓ gezin   Enter seç   Esc iptal

# Find hosts
t1f19b271 = Ana makine arayın

# sudo password
t6f1147fd = sudo parolası

# Run on hosts
t20ee87e4 = Ana makinelerde çalıştır

# Choose at least one host.
t98a361a0 = En az bir ana makine seçin.

# Type a command or a script first.
tc08b2b46 = Önce bir komut veya betik yazın.

# The script is larger than {kb} KB.
t3c583c57 = Betik { $kb } KB sınırından büyük.

# none chosen
t23b63bc7 = hiçbiri seçilmedi

# {picked} of {all}
tb6c0f13d = { $picked }/{ $all }

# No hosts yet: add one in the host list.
tb1cb1380 = Henüz ana makine yok: ana makine listesinden bir tane ekleyin.

# chosen
t88efc3c3 = seçildi

# from #!
te59619bf = #! satırından

# default
t933b5bde = varsayılan

# Command or script
t9263b49e = Komut veya betik

# Open file…
teb1476db = Dosya aç…

# From a snippet…
t5b2e9f81 = Kod parçacığından…

# From the first line
t4eea1d86 = İlk satırdan

# No snippets yet.
ta1f34f58 = Henüz kod parçacığı yok.

# At most
tc4220f87 = Aynı anda en fazla

# at once
t73078e59 = ana makine

# Give up after
t72dfc173 = Vazgeç:

# seconds
t66b6cdea = saniye sonra

# One host first, the rest when you say
t2dc320ca = Önce bir ana makine, kalanlar siz deyince

# Cmd+Enter runs
tc5c50a00 = Cmd+Enter çalıştırır

# Ctrl+Enter runs
t1e0dc7f1 = Ctrl+Enter çalıştırır

# Run
t8d57e66a = Çalıştır

# Run on {n} host | Run on {n} hosts
t9f3562b2 =
    { $n ->
        [one] { $n } ana makinede çalıştır
       *[other] { $n } ana makinede çalıştır
    }

# Run it on {first} first, then the other {n}?
tdeeed76d = Önce { $first } üzerinde, sonra kalan { $n } ana makinede çalıştırılsın mı?

# Run it on {n} host? | Run it on {n} hosts?
t15434ee6 =
    { $n ->
        [one] { $n } ana makinede çalıştırılsın mı?
       *[other] { $n } ana makinede çalıştırılsın mı?
    }

# {interpreter}, {n} line | {interpreter}, {n} lines
t8077e5da =
    { $n ->
        [one] { $interpreter }, { $n } satır
       *[other] { $interpreter }, { $n } satır
    }

# signing in to {n} of {all}…
t6d7d8e5a = { $all } ana makineden { $n } tanesine giriş yapılıyor…

# {n} of {all} signed in
t11ab0d58 = { $all } ana makineden { $n } tanesine giriş yapıldı

# at most {n} at once
td03e9105 = aynı anda en fazla { $n }

# Signing in: asked now, once
t41418846 = Giriş: şimdi, bir kez sorulur

# {target}'s password, again: that one was refused
t39e81801 = { $target } parolası, tekrar: öncekisi reddedildi

# {target}'s password
t8989af6d = { $target } parolası

# The passphrase of {key}
tb9a076ee = { $key } için parola ifadesi

# A host key never seen before: {algorithm} {fingerprint}
t064ebede = Daha önce hiç görülmemiş bir ana makine anahtarı: { $algorithm } { $fingerprint }

# Leave it out
taaff8ec9 = Hariç tut

# Trust it
tf80adc72 = Güven

# OK
t85e4b82f = Tamam

# {host} is left out: {why}
ta0fb8060 = { $host } hariç tutuldu: { $why }

# sudo password, for every host
tf9f4ad8f = Tüm ana makineler için sudo parolası

# The same on every host
t09beea56 = Tüm ana makinelerde aynı

# The script uses sudo: the password goes to each host with it, for sudo there to read, never on a command line, in a file or in what is shown. It is forgotten once the run starts.
t893beb5f = Betik sudo kullanıyor: parola her ana makineye betikle birlikte, oradaki sudo okusun diye gider; asla bir komut satırında, bir dosyada ya da gösterilenlerde yer almaz. Çalıştırma başlar başlamaz unutulur.

# Run on {host}
t53629f2b = { $host } üzerinde çalıştır

# started {when}
t0addf546 = başladı: { $when }

# ran at {when}
tc1949fbd = çalıştı: { $when }

# Again on the {n} that failed | Again on the {n} that failed
t40c7552d =
    { $n ->
        [one] Başarısız olan { $n } ana makinede yeniden
       *[other] Başarısız olan { $n } ana makinede yeniden
    }

# Run again
t7e879b86 = Yeniden çalıştır

# {n} ok
t230daddb = { $n } başarılı

# {n} failed
t747c50a8 = { $n } başarısız

# {n} to go
t9b6bf176 = { $n } kaldı

# {n} stopped
td3275eca = { $n } durduruldu

# By output
t58a5f0b1 = Çıktıya göre

# By host
ta32dd06e = Ana makineye göre

# The first host is done. The other {n} wait for you.
tdc76953e = İlk ana makine bitti. Kalan { $n } ana makine sizi bekliyor.

# Run on the other {n} | Run on the other {n}
t4cc1f343 =
    { $n ->
        [one] Kalan { $n } ana makinede çalıştır
       *[other] Kalan { $n } ana makinede çalıştır
    }

# Still going
t1099eee7 = Hâlâ sürüyor

# Stopped before they ended
t0c0b45b9 = Bitmeden durduruldu

# It printed more than {mb} MB: the rest is not kept.
t3b5e54ea = Çıktı { $mb } MB sınırını aştı: gerisi saklanmaz.

# Open a tab
t85019429 = Sekme aç

# Given up on after {s} seconds.
tf245d128 = { $s } saniye sonra vazgeçildi.

# sudo did not take the password
tb2c3fb01 = sudo parolayı kabul etmedi

# sudo asked for a password
t31a388e9 = sudo parola istedi

# did not connect
t7efff279 = bağlanmadı

# given up on
t4eec5298 = vazgeçildi

# signing in
t727e0a33 = giriş yapılıyor

# asks something
tf96d1b57 = bir şey soruyor

# signed in
t1a42c214 = giriş yapıldı

# left out
t73aeedd4 = hariç

# waiting
teeda06a8 = bekliyor

# sudo refused
tdd8b1f54 = sudo reddetti

# sudo takes no askpass
teac38fc7 = sudo askpass kabul etmiyor

# An old sudo-rs: the password cannot reach it. The host's classic sudo takes it.
tb15d7c10 = Eski bir sudo-rs: parola ona ulaşamaz. Sunucunun klasik sudo’su kabul eder.

# What each host says shows here, grouped by output.
taede9a2c = Her ana makinenin söyledikleri burada, çıktıya göre gruplanmış olarak görünür.

# It runs as ssh host 'command' would, with no terminal, read whole before it starts, so nothing in it reads the rest of it. sudo's password is asked once, before it runs; anything else that asks (a y/n) gets no answer.
t82319ee2 = ssh host 'command' gibi çalışır: terminal olmadan, başlamadan önce tamamen okunur, bu yüzden içindeki hiçbir şey geri kalanını okumaz. sudo parolası çalışmadan önce bir kez sorulur; soru soran başka her şey (bir y/n) yanıt almaz.

# About
t58e096de = Hakkında

# © {year} HivePaaS. The shellwing name and logo are trademarks of HivePaaS.
ta956e96f = © { $year } HivePaaS. shellwing adı ve logosu HivePaaS'ın ticari markalarıdır.

# A native SSH client for Linux, macOS and Windows.
t182e3bec = Linux, macOS ve Windows için yerel bir SSH istemcisi.

# Version {version} · {os} {arch}
t6bead5ae = Sürüm { $version } · { $os } { $arch }

# Copy version info
t3d37483c = Sürüm bilgisini kopyala

# Copied: {info}
t183c7f9f = Kopyalandı: { $info }

# Updates
t483075a5 = Güncellemeler

# The App Store keeps shellwing up to date.
tdd0bcfd9 = App Store, shellwing’i güncel tutar.

# Rate shellwing
t6ed327fe = shellwing'i değerlendir

# This build has no release keys, so it cannot tell of updates.
t378182cb = Bu derlemede sürüm anahtarları yok, bu yüzden güncellemeleri bildiremez.

# shellwing {version} is ready
t3f4cfe3f = shellwing { $version } hazır

# It is installed when you quit, or now with Restart.
t6fecac86 = Çıktığınızda ya da hemen Yeniden başlat ile kurulur.

# Restart now
t54001a7c = Şimdi yeniden başlat

# shellwing {version}
tfc977e10 = shellwing { $version }

# Looking for a newer version…
tf1905fe9 = Daha yeni bir sürüm aranıyor…

# shellwing {version} is out
t5b33836c = shellwing { $version } çıktı

# Run these in a terminal. They check the download against the signed list of releases, and sudo asks for your password.
t98b9753c = Bu komutları bir terminalde çalıştırın. İndirilen dosyayı imzalı sürüm listesiyle karşılaştırırlar ve sudo parolanızı sorar.

# Copied.
t53842cb1 = Kopyalandı.

# Open in a local terminal
t556d080c = Yerel terminalde aç

# Skip this version
t2c33d756 = Bu sürümü atla

# How to update
t3603428f = Nasıl güncellenir

# Download and install
t1a99173f = İndir ve kur

# {by} updates it: {command}
tdf2cab9c = { $by } tarafından güncellenir: { $command }

# {by} updates it.
t84b27295 = { $by } tarafından güncellenir.

# It is downloaded and checked, then installed when you quit.
tb46c0678 = İndirilir ve doğrulanır, sonra çıktığınızda kurulur.

# Download the package for your system, and install it with {tool}.
tb4036d6e = Sisteminize uygun paketi indirin ve { $tool } ile kurun.

# Download it, and install it in place of this one.
t39312eae = İndirin ve bunun yerine kurun.

# The download failed: {why}
t5e96c075 = İndirme başarısız oldu: { $why }

# The last look failed: {why}
td122a092 = Son denetim başarısız oldu: { $why }

# Up to date (looked {when}).
t4665ef60 = Güncel (son denetim: { $when }).

# Not looked yet.
t5a3ba058 = Henüz denetlenmedi.

# This is a beta: you are told of newer betas, and of the release that follows them.
t1d6a96bc = Bu bir beta: daha yeni betalar ve onları izleyen kararlı sürüm size bildirilir.

# This is a release: you are told of newer releases, not of betas.
t9d2d8250 = Bu bir kararlı sürüm: daha yeni kararlı sürümler size bildirilir, betalar bildirilmez.

# Check now
t4f0e0677 = Şimdi denetle

# Look for updates once a day
tcc27ace1 = Günde bir kez güncelleme ara

# It reads the list of releases from GitHub, and believes it only when its signatures verify. Nothing is downloaded or installed without you.
t258cdfd9 = Sürüm listesini GitHub'dan okur ve ona yalnızca imzaları doğrulandığında güvenir. Siz istemeden hiçbir şey indirilmez veya kurulmaz.

# Visit shellwing.app
t1d2ed540 = shellwing.app sitesini ziyaret et

# Report a problem
t7b1728e7 = Sorun bildir

# Release notes
tc52ab62f = Sürüm notları

# Open source
ta04619ce = Açık kaynak

# shellwing is free and open source, under the GPL-3.0-or-later license. Read the code, build it yourself, report a problem or send a fix.
tcde8081b = shellwing, GPL-3.0-or-later lisansı altında ücretsiz ve açık kaynaktır. Kodu okuyun, kendiniz derleyin, bir sorun bildirin veya bir düzeltme gönderin.

# A native HTTP(S) debugging proxy that keeps up with big sessions.
t86e5ad3e = Büyük oturumlara ayak uyduran yerel bir HTTP(S) hata ayıklama vekili.

# See, pause and change every request your apps make: mobile and desktop apps, servers and AI agents.
tb382bdc2 = Uygulamalarınızın yaptığı her isteği görün, duraklatın ve değiştirin: mobil ve masaüstü uygulamalar, sunucular ve yapay zekâ ajanları.

# Visit tracewing.app
t4668641f = tracewing.app sitesini ziyaret et

# A file archiver that puts every core to work and opens archives safely.
t5d2a9fa0 = Her çekirdeği çalıştıran ve arşivleri güvenle açan bir dosya arşivleyici.

# ZIP, 7z, RAR, tar and more, on macOS, Windows and Linux.
tc05c7ec9 = ZIP, 7z, RAR, tar ve daha fazlası; macOS, Windows ve Linux’ta.

# Visit packwing.app
t11cbc28f = packwing.app sitesini ziyaret et

# From the same author
te0bcddcb = Aynı geliştiriciden

# Open source · Apache-2.0
tf33a768c = Açık kaynak · Apache-2.0

# A self-hosted platform for your apps, built on Docker Swarm
t92f3d8ce = Uygulamalarınız için Docker Swarm üzerine kurulu, kendi sunucunuzda barındırılan bir platform

# On your servers
te5da903f = Sunucularınızda

# Deploy from Git or a Docker image, with domains and automatic TLS, logs, metrics and scaling across a cluster.
t1671a837 = Git'ten veya bir Docker imajından dağıtın; alan adları ve otomatik TLS, günlükler, metrikler ve küme genelinde ölçekleme ile.

# On your own computer
t75086b1c = Kendi bilgisayarınızda

# Install it on your own computer in place of Docker Desktop or Portainer, and still get full app management on top.
te7416212 = Docker Desktop veya Portainer yerine kendi bilgisayarınıza kurun ve üstüne tam uygulama yönetimi de edinin.

# 300+ one-click apps
t6a770b0a = 300+ tek tıkla kurulan uygulama

# Deploy on push
tb0bfc3e9 = Push ile dağıtım

# Pull request previews
t4e4180fc = Pull request önizlemeleri

# Automatic TLS
t9e9776ed = Otomatik TLS

# Live logs and metrics
tebe3a172 = Canlı günlükler ve metrikler

# Functions
t69d796ee = Fonksiyonlar

# Visit hivepaas.com
t0632975a = hivepaas.com sitesini ziyaret et

# You might also like HivePaaS, from the same author: an open-source, self-hosted alternative to Heroku, Render and Coolify.
t1f5d9e97 = Aynı geliştiricinin HivePaaS'ını da beğenebilirsiniz: Heroku, Render ve Coolify'a açık kaynaklı, kendi sunucunuzda barındırılan bir alternatif.

# Press a digit from 1 to 9 with the keys to hold, such as {example}: the digit picks the tab.
t78f1fce3 = Basılı tutulacak tuşlarla birlikte 1'den 9'a kadar bir rakama basın, örneğin { $example }: rakam sekmeyi seçer.

# Reset
t0ac8a560 = Sıfırla

# Every shortcut back to its own keys?
t0990da9d = Tüm kısayollar kendi tuşlarına dönsün mü?

# Reset all
t3c3d9373 = Tümünü sıfırla

# Keyboard
t27d1a714 = Klavye

# Window shortcuts never reach the remote host. Click a key to change it and press the new one (Esc stops); + gives a shortcut one more key, × takes one away. They are kept in config.toml, under [shortcuts].
t1bbd6fbd = Pencere kısayolları uzak ana makineye asla ulaşmaz. Değiştirmek için bir tuşa tıklayın ve yenisine basın (Esc vazgeçer); + kısayola bir tuş daha ekler, × birini kaldırır. config.toml dosyasında [shortcuts] altında saklanır.

# In a pane, cannot be changed
t8cb028d3 = Bölmede, değiştirilemez

# Use it anyway
t52386b1a = Yine de kullan

# Swap
te519d36e = Takas et

# {key} is {what}'s. Swap: {what} gets {old}.
t6f1711d7 = { $key } zaten { $what } için kullanılıyor. Takas: { $what } için { $old } atanır.

# Move it here
t8c848ead = Buraya taşı

# {key} is {what}'s. Move it here: {what} loses it.
t010b909d = { $key } zaten { $what } için kullanılıyor. Buraya taşı: { $what } bu tuşu kaybeder.

# Programs in the terminal use {key} (as Ctrl+R searches the shell's history, Alt+B goes back a word): taken here, they never get it.
t13aa6dfa = Terminaldeki programlar { $key } tuşunu kullanır (Ctrl+R kabuk geçmişinde arar, Alt+B bir sözcük geri gider gibi): burada atanırsa onlara hiç ulaşmaz.

# Press keys…
t2b545ab4 = Tuşlara basın…

# License
t38e70ee4 = Lisans

# Plus, monthly, from the App Store
tbaef90af = Plus, aylık, App Store'dan

# Plus, yearly, from the App Store
t0c9b32d6 = Plus, yıllık, App Store'dan

# Renews {day}
t83e9c94f = { $day } tarihinde yenilenir

# Ends {day}
t34a7f3d3 = { $day } tarihinde biter

# Current
tb3d0c37a = Etkin

# Your subscription
t28aa1e33 = Aboneliğiniz

# Manage Subscription
t11820d57 = Aboneliği Yönet

# Your other devices
t347df3d7 = Diğer cihazlarınız

# Link the subscription to an account on the portal, in your browser: its key then works in shellwing on your other devices, and renews with the subscription. Only the App Store's record of the subscription is sent.
tde84d8f9 = Aboneliği tarayıcınızda portaldaki bir hesaba bağlayın: anahtarı diğer cihazlarınızdaki shellwing'de de çalışır ve abonelikle birlikte yenilenir. Yalnızca App Store'un abonelik kaydı gönderilir.

# Use Plus on your other devices
tecf0e2cd = Plus'ı diğer cihazlarınızda kullanın

# Not linked: {why}
taa104503 = Bağlanmadı: { $why }

# {yearly} a year, or {monthly} a month
t4341aaa0 = Yılda { $yearly } veya ayda { $monthly }

# Not sold in your country's App Store
t589a9b3c = Ülkenizin App Store'unda satılmıyor

# Subscribe for a year
tbd520104 = Bir yıllığına abone ol

# Subscribe for a month
tf3cf4d6d = Bir aylığına abone ol

# Waiting for approval: Plus is yours once it is given.
t1916aaf7 = Onay bekleniyor: onay verilince Plus sizin olur.

# The App Store found no subscription of yours to restore.
ta4460358 = App Store geri yüklenecek bir aboneliğinizi bulamadı.

# The App Store said: {why}
t63db2287 = App Store şunu söyledi: { $why }

# Plans
t88c56053 = Planlar

# Coming soon
t91ee7fb9 = Yakında

# Restore Purchases
t8ade61c5 = Satın Alımları Geri Yükle

# Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your iPhone counts here too.
t92e6e85d = Apple Hesabınızdan ödenir ve App Store'da iptal edene kadar yenilenir. iPhone'unuzda satın aldığınız Plus burada da geçerlidir.

# shellwing {plan}, a trial
tba91ceb2 = shellwing { $plan }, deneme

# shellwing {plan}
t1473b1a3 = shellwing { $plan }

# Your key
tef1ffe45 = Anahtarınız

# Issued to
t44ef5cad = Sahibi

# Valid
td2661011 = Geçerlilik

# Seats
t8f706321 = Kullanıcı sayısı

# Manage subscription
ta4d53e37 = Aboneliği yönet

# Asking for a newer key…
t4f3129ec = Daha yeni bir anahtar isteniyor…

# The last refresh failed: {why}
t983c8222 = Son yenileme başarısız oldu: { $why }

# Ask for a newer key once a day
te0f1a844 = Daha yeni anahtarı günde bir kez iste

# It sends the key alone to the portal it came from, so that a renewal, a change of plan or a cancel reaches this device within a day. Off, the key lasts to its end.
tea0c1e7d = Yalnızca anahtarı, geldiği portala gönderir; böylece bir yenileme, plan değişikliği veya iptal bir gün içinde bu cihaza ulaşır. Kapalıyken anahtar süresinin sonuna kadar geçerlidir.

# $1.99 a month, or $19.99 a year
t2b071dec = Aylık $1.99 veya yıllık $19.99

# Or try it free for 14 days, once, from the same page.
tc858f7b6 = Ya da aynı sayfadan bir kereliğine 14 gün ücretsiz deneyin.

# Enter a key
tcff591bd = Anahtar girin

# The key was emailed to you, and is on your account's page. Paste it whole: line breaks do not matter. It stays on this device: each of yours takes it once.
td0b781e2 = Anahtar size e-postayla gönderildi ve hesap sayfanızda da var. Tamamını yapıştırın: satır sonları önemli değil. Bu cihazda kalır: cihazlarınızın her birine bir kez girilir.

# Activate
t3b8f0190 = Etkinleştir

# Open the vault to keep a key on this device.
t72582353 = Bu cihazda bir anahtar saklamak için kasayı açın.

# Paste your license key first.
t3a7a91f5 = Önce lisans anahtarınızı yapıştırın.

# General
t5561fd0b = Genel

# Appearance
t31018b9f = Görünüm

# SSH and security
t699a801a = SSH ve güvenlik

# Vault
td432914f = Kasa

# AI
t23d5135f = AI

# Off Apple devices, iCloud asks more: you sign in to your Apple ID in the browser, with its password and code, and again whenever Apple ends the sign-in. It syncs slower than on a Mac or iPhone, and a first sync of a big vault takes minutes.
t607f81d5 = Apple aygıtları dışında iCloud daha fazlasını ister: tarayıcıda Apple Kimliğinizle, parolası ve koduyla oturum açarsınız; Apple oturumu her sonlandırdığında yeniden. Mac veya iPhone'dakinden daha yavaş eşitler ve büyük bir kasanın ilk eşitlemesi dakikalar sürer.

# Its password (an app password, where it has them)
t22e462e2 = Parolası (varsa bir uygulama parolası)

# none: the top of the bucket
t863402f7 = yok: bucket'ın en üstü

# Its secret
t5709e2db = Gizli anahtarı

# https://github.com/you/vault.git, or git@github.com:you/vault.git
t367f2cde = https://github.com/you/vault.git veya git@github.com:you/vault.git

# its default
t7a9ad2ec = varsayılanı

# one that may push there
t4399d721 = oraya push yapabilen bir token

# none: git signs in as it does for you
ta76cffea = yok: git, sizin için yaptığı gibi giriş yapar

# any (Gitea: yours)
t97f35ca8 = herhangi biri (Gitea: sizinki)

# The address the browser shows
te5cbb3fd = Tarayıcının gösterdiği adres

# choose a folder
tcaf5dc69 = bir klasör seçin

# Fill in the server's address.
tce72be65 = Sunucunun adresini girin.

# The address starts with https://.
t2ed84724 = Adres https:// ile başlamalı.

# Fill in the address, the user and the password.
t164fba4d = Adresi, kullanıcıyı ve parolayı doldurun.

# Fill in the endpoint, the bucket, the access key and its secret.
t03a28947 = Uç noktayı, bucket'ı, erişim anahtarını ve gizli anahtarını doldurun.

# The endpoint starts with https://.
t64b883b1 = Uç nokta https:// ile başlamalı.

# Fill in the repository's address.
t5a34e5a8 = Deponun adresini doldurun.

# The git built into shellwing reaches a repository over HTTPS: its https:// address.
tc591a707 = shellwing'e yerleşik git, bir depoya HTTPS üzerinden ulaşır: https:// adresiyle.

# Fill in a token: the git built into shellwing signs in with one.
tbeeaf8d8 = Bir token doldurun: shellwing'e yerleşik git onunla giriş yapar.

# {shell} (yours)
tb016dc00 = { $shell } (sizinki)

# e.g. code -n, or /path/to/editor --flag
t455dc834 = örn. code -n veya /path/to/editor --flag

# Paste your license key
t3c4da5cf = Lisans anahtarınızı yapıştırın

# Keep logs here
t18df5c77 = Günlükleri burada tut

# Cannot sign in: {e}
tf98212fb = Oturum açılamıyor: { $e }

# That is another Apple ID than the one this vault syncs with: sign in with that one.
t313429f3 = Bu, bu kasanın eşitlendiği Apple Kimliğinden farklı bir kimlik: o kimlikle oturum açın.

# No iCloud sign-in in that: paste the whole address the browser shows after signing in.
tbe35dd99 = Bunda bir iCloud oturumu yok: oturum açtıktan sonra tarayıcının gösterdiği adresin tamamını yapıştırın.

# If the browser did not come back to shellwing after you signed in, copy the address it shows and paste it here.
t7822a154 = Oturum açtıktan sonra tarayıcı shellwing'e dönmediyse, gösterdiği adresi kopyalayıp buraya yapıştırın.

# git {version} is installed: Connect again.
t92082827 = git { $version } kuruldu: tekrar Bağlan'a tıklayın.

# When Apple's installer is done, Connect again.
t2a710b03 = Apple'ın yükleyicisi bitince tekrar Bağlan'a tıklayın.

# git was not installed: {e}
t7a63a93e = git kurulmadı: { $e }

# Default ({font})
ta4f51a30 = Varsayılan ({ $font })

# Default (the system's)
te8f5418b = Varsayılan (sistemin)

# Font
ta77a5eb0 = Yazı tipi

# App text
t3b9aa6d3 = Uygulama metni

# Tabs, the host list, the palette, panels and this page.
t494aba4f = Sekmeler, ana makine listesi, palet, paneller ve bu sayfa.

# Size
ta6478e7c = Boyut

# Given
t6aa6fc16 = Verildi

# Not given
t36c438c3 = Verilmedi

# Forget
t6e3fab8c = Unut

# Forgotten: shellwing asks for it again at its next start.
t1e7b87f0 = Unutuldu: shellwing bir sonraki açılışta yeniden soracak.

# Give access…
t2944867e = Erişim ver…

# Folders
t542fed8a = Klasörler

# The App Store's shellwing reaches only the folders you give it, and keeps them from one start to the next.
t7b03139b = App Store'daki shellwing yalnızca ona verdiğiniz klasörlere ulaşır ve bunları bir açılıştan diğerine saklar.

# Downloads
t539307de = İndirilenler

# The system's
t520575b7 = Sistemin

# Custom…
ta391dade = Özel…

# The file's path is added at the end. Enter saves.
tdd20b80e = Dosyanın yolu sona eklenir. Enter kaydeder.

# As the system ({language})
t4956cc50 = Sistemle aynı ({ $language })

# Language
t9a73db9b = Dil

# shellwing's own words: menus, Settings, questions and notices. What the terminal shows is the server's. This device's own: it does not sync.
t74b71048 = shellwing'in kendi sözcükleri: menüler, Ayarlar, sorular ve bildirimler. Terminalde görünenler sunucuya aittir. Bu cihaza özgüdür: eşitlenmez.

# Text editor for remote files
tdc31a941 = Uzak dosyalar için metin düzenleyici

# Edit in text editor, in the Files panel, opens a copy with it and writes the file back each time you save. The system's is the desktop's app for plain text.
t3110b5e8 = Dosyalar panelindeki Metin düzenleyicide düzenle, dosyanın bir kopyasını bununla açar ve her kaydettiğinizde dosyayı geri yazar. Sistemin seçeneği, masaüstünün düz metin uygulamasıdır.

# Open the last tabs at start
tf7087aa7 = Başlangıçta son sekmeleri aç

# When shellwing starts without a host, it opens the tabs and splits it had.
t2b27326b = shellwing bir ana makine olmadan başladığında, önceki sekmeleri ve bölmeleri açar.

# Hosts from another app
tffafddac = Başka bir uygulamadaki ana makineler

# PuTTY, KiTTY, MobaXterm, SecureCRT, Xshell, Tabby, ~/.ssh/config or a CSV file: their hosts, groups, jump hosts and forwards, shown first to choose from. Passwords are not imported.
tdd2c4842 = PuTTY, KiTTY, MobaXterm, SecureCRT, Xshell, Tabby, ~/.ssh/config veya bir CSV dosyası: ana makineleri, grupları, atlama ana makineleri ve yönlendirmeleri, seçmeniz için önce gösterilir. Parolalar içe aktarılmaz.

# Import…
tecc08160 = İçe aktar…

# These settings, for this device. Edits in the file apply at once.
ta0344de9 = Bu cihaz için bu ayarlar. Dosyadaki düzenlemeler hemen uygulanır.

# Hosts and groups. Synced. No secrets.
t4f70346f = Ana makineler ve gruplar. Eşitlenir. Gizli bilgi içermez.

# Your own themes.
t69ba4c4a = Kendi temalarınız.

# Passwords and passphrases, encrypted.
te7f92b47 = Parolalar ve parola ifadeleri, şifreli.

# System keychain
t6e83d178 = Sistem anahtarlığı

# The vault's unlock key.
tdda85be9 = Kasanın kilit açma anahtarı.

# Where settings live
tf63ebef5 = Ayarların bulunduğu yer

# Open folder
t713a842f = Klasörü aç

# System
t8f3184bc = Sistem

# Dark
t45570065 = Koyu

# Light
t8ad2f8cf = Açık

# Block
tbd074002 = Blok

# Bar
tdbbc7dba = Çubuk

# Underline
t9a85011f = Alt çizgi

# When scrolling
t3d08a81e = Kaydırırken

# Terminal text
t77332e04 = Terminal metni

# Line height
t64697aa2 = Satır yüksekliği

# Cursor
t558a502f = İmleç

# Scrollbar
ta18bd919 = Kaydırma çubuğu

# Padding at the sides
tb8eb2bd4 = Yanlardaki boşluk

# Top and bottom
t56cbbc10 = Üst ve alt

# Mode
t534e7732 = Mod

# The system is light now.
t50316f27 = Sistem şu an açık modda.

# The system is dark now.
t03050ee1 = Sistem şu an koyu modda.

# App colors
tfb1bbe48 = Uygulama renkleri

# The app's own: the title bar, the host list, panels and menus. The terminal takes its theme's.
t04d02208 = Uygulamanın kendi renkleri: başlık çubuğu, ana makine listesi, paneller ve menüler. Terminal temasının renklerini kullanır.

# Terminal theme, light
t7d52a2a4 = Terminal teması, açık

# Terminal theme, dark
tf112a1cc = Terminal teması, koyu

# The terminal's, while the app is light; the dark mode keeps its own. A host can have its own in its editor.
t0b71dd99 = Uygulama açık moddayken terminalin teması; koyu mod kendi temasını korur. Bir ana makinenin düzenleyicisinde kendi teması olabilir.

# The terminal's, while the app is dark; the light mode keeps its own. A host can have its own in its editor.
te0303bcd = Uygulama koyu moddayken terminalin teması; açık mod kendi temasını korur. Bir ana makinenin düzenleyicisinde kendi teması olabilir.

# Open themes folder
t64678e0b = Temalar klasörünü aç

# A .toml file there is a theme of your own.
t39d886ba = Oradaki her .toml dosyası size ait bir temadır.

# The app's accent from the theme
t44bdb829 = Uygulamanın vurgu rengi temadan

# The logo, what is chosen and the main buttons take the theme's accent color, in place of the app's blue. One too close to the app's background is not taken.
tb5bd008b = Logo, seçili öğeler ve ana düğmeler, uygulamanın mavisi yerine temanın vurgu rengini alır. Uygulamanın arka planına çok yakın bir renk alınmaz.

# {k} k
t450902df = { $k } bin

# Reconnect
tcf289b06 = Yeniden bağlan

# Close
tcd86acc3 = Kapat

# Scrollback
tc94c2be7 = Geri kaydırma

# Lines kept per pane, now {lines}. More uses more memory; new tabs get it.
tc5513217 = Bölme başına tutulan satır sayısı, şu an { $lines }. Fazlası daha çok bellek kullanır; yeni sekmeler bunu alır.

# When a connection drops
ted68d834 = Bağlantı koptuğunda

# Reconnect tries again by itself, waiting longer each time. After exit, Enter connects again.
t0b750ede = Yeniden bağlan, her seferinde biraz daha uzun bekleyerek kendiliğinden yeniden dener. Çıkıştan sonra Enter yeniden bağlar.

# Local shell
tef7cec6a = Yerel kabuk

# The App Store's shellwing has no local terminal: macOS keeps it in a sandbox, where a shell would not see this Mac's files. The shellwing downloaded from shellwing.app has one.
tba8e7b20 = App Store'daki shellwing'de yerel terminal yok: macOS onu bir sanal alanda tutar, orada bir kabuk bu Mac'in dosyalarını göremez. shellwing.app'ten indirilen shellwing'de var.

# Not in the App Store's shellwing
tabc20fb7 = App Store'daki shellwing'de yok

# What a local terminal runs (This computer, in the host list), with its arguments. Empty: your own shell. Enter saves; new local tabs get it.
t235223ca = Yerel terminalin çalıştırdığı program (ana makine listesinde Bu bilgisayar), argümanlarıyla birlikte. Boş: kendi kabuğunuz. Enter kaydeder; yeni yerel sekmeler bunu alır.

# Raw
ta689aa91 = Ham

# Change…
t16f90b63 = Değiştir…

# Use the default
tb4d20336 = Varsayılanı kullan

# Session logs
t6a227ff6 = Oturum günlükleri

# Log every session
t31c190d6 = Her oturumu günlüğe kaydet

# From its start, to a file of its own. A host can say otherwise in its editor, and Start Logging in a pane's menu logs it from then on.
t8375a4d9 = Başından itibaren, kendine ait bir dosyaya. Bir ana makine kendi düzenleyicisinde farklısını belirtebilir; bir bölmenin menüsündeki Günlüğü başlat da o andan itibaren kaydeder.

# Format
tffb0ff72 = Biçim

# Text: the lines as they were left, colors gone; what full-screen programs (vim, htop) draw is left out. Raw: every byte as it came, which cat or less -R shows in color.
taebfec38 = Metin: satırlar son halleriyle, renkler olmadan; tam ekran programların (vim, htop) çizdikleri dışarıda kalır. Ham: her bayt geldiği gibi; cat veya less -R bunu renkli gösterir.

# The time on each line
t2324a143 = Her satırda zaman

# Each line of a text log starts with the date and time it was written.
taf5ab76c = Metin günlüğünün her satırı, yazıldığı tarih ve saatle başlar.

# Folder
t06357afd = Klasör

# Logs go to {folder}. Only you can read them: they hold whatever the sessions showed.
t6395d795 = Günlükler şuraya kaydedilir: { $folder }. Yalnızca siz okuyabilirsiniz: oturumların gösterdiği her şeyi içerirler.

# No folder for logs: choose one.
tc4affc27 = Günlükler için klasör yok: bir tane seçin.

# Found. Its keys are tried first.
tc1d15743 = Bulundu. Önce onun anahtarları denenir.

# Not found (SSH_AUTH_SOCK is not set).
tb9e9f472 = Bulunamadı (SSH_AUTH_SOCK ayarlı değil).

# Refuse
t9bcada35 = Reddet

# Unknown host keys
t2534790f = Bilinmeyen ana makine anahtarları

# Ask shows the fingerprint and sends nothing until you accept it. Accept new records it and goes on; Refuse turns it away. A changed key is always refused. A host can have its own in its editor.
t2abc37ff = Sor: parmak izini gösterir ve siz kabul edene kadar hiçbir şey göndermez. Yenileri kabul et: kaydeder ve devam eder; Reddet: geri çevirir. Değişmiş bir anahtar her zaman reddedilir. Bir ana makinenin düzenleyicisinde kendi ayarı olabilir.

# A check every so often, so idle connections are not dropped and dead ones are noticed after 3 misses. Now {now}. A host's own (or its ServerAliveInterval) wins.
t1b853e51 = Arada bir yapılan bir denetim; böylece boştaki bağlantılar düşmez, ölü olanlar da 3 yanıtsız denetimden sonra fark edilir. Şu an { $now }. Bir ana makinenin kendi ayarı (veya ServerAliveInterval değeri) önceliklidir.

# off
tab3a8a0a = kapalı

# known_hosts file
t2e38efc6 = known_hosts dosyası

# Shared with ssh. shellwing adds the keys you trust.
t43d70395 = ssh ile paylaşılır. shellwing güvendiğiniz anahtarları ekler.

# ssh config file
t70767f0d = ssh config dosyası

# Read only. Its hosts show in the host list.
tc5c7d789 = Salt okunur. Ana makineleri, ana makine listesinde görünür.

# Agent
tf5a4f646 = Ajan

# Keys in ssh-agent (Pageant or the OpenSSH agent on Windows).
t28b5b26a = ssh-agent içindeki anahtarlar (Windows'ta Pageant veya OpenSSH ajanı).

# Sync settings too
ta578f67d = Ayarları da eşitle

# The look (dark or light, themes, fonts), the terminal's and SSH's defaults, and logging. Each device keeps its own sync folder, log folder, local shell, editor and keyboard shortcuts.
t27d3016a = Görünüm (koyu veya açık, temalar, yazı tipleri), terminalin ve SSH'ın varsayılanları ve günlük kaydı. Her cihaz kendi eşitleme klasörünü, günlük klasörünü, yerel kabuğunu, düzenleyicisini ve klavye kısayollarını korur.

# Let a passphrase join new devices
t6906cf2c = Yeni cihazların bir parola ifadesiyle katılmasına izin ver

# A new device that syncs the same place types it instead of the recovery key or being approved here. It is kept there, sealed by the passphrase: anyone who can read the place can try to guess it, so it has to be hard to guess.
t637858c5 = Aynı yerle eşitlenen yeni bir cihaz, kurtarma anahtarı ya da buradan onay yerine bunu yazar. Parola ifadesiyle mühürlenmiş olarak orada saklanır: o yeri okuyabilen herkes tahmin etmeyi deneyebilir, bu yüzden tahmin edilmesi zor olmalıdır.

# Hosts kept on this device only (in their editor) stay out of it.
t06079f7b = Yalnızca bu cihazda tutulan ana makineler (düzenleyicilerinde) bunun dışında kalır.

# Where to sync
taa6d7944 = Nereye eşitlensin

# When it syncs
t4849994e = Ne zaman eşitlenir

# Or a place of your own
t7b88a644 = Ya da size ait bir yer

# Hosts, saved passwords, keys and snippets travel through a folder another app syncs (iCloud Drive, Syncthing, Dropbox), a WebDAV server, S3-compatible storage or Git. Everything there is encrypted with your recovery key; the server never sees a secret.
t99dee6c8 = Ana makineler, kayıtlı parolalar, anahtarlar ve kod parçacıkları; başka bir uygulamanın eşitlediği bir klasör (iCloud Drive, Syncthing, Dropbox), bir WebDAV sunucusu, S3 uyumlu depolama veya Git üzerinden taşınır. Oradaki her şey kurtarma anahtarınızla şifrelenir; sunucu hiçbir gizli bilgiyi görmez.

# With {shown}
tabf6bc68 = { $shown } ile

# Sign in to iCloud again
t1bb0a9e4 = iCloud'da yeniden oturum aç

# Show the recovery key
t16f62979 = Kurtarma anahtarını göster

# Stop syncing
t59fdbd70 = Eşitlemeyi durdur

# Your place
t63cb5f41 = Yeriniz

# A folder
te84ceb50 = Bir klasör

# S3-compatible
tdfb04144 = S3 uyumlu

# shellwing server
t5fee1d8d = shellwing sunucusu

# Sign in to iCloud
tdce120f8 = iCloud'da oturum aç

# Use iCloud
tffdd46ac = iCloud'u kullan

# Sign in with Google
t5f146018 = Google ile oturum aç

# Sign in with Microsoft
t6f1ccc7d = Microsoft ile oturum aç

# Sign in with Dropbox
t3d35f56b = Dropbox ile oturum aç

# iCloud Drive, Syncthing, a Dropbox or OneDrive folder, a network share.
tc7eed334 = iCloud Drive, Syncthing, bir Dropbox veya OneDrive klasörü, bir ağ paylaşımı.

# Choose a folder…
t6268d49f = Bir klasör seçin…

# Nextcloud, ownCloud, Synology, Koofr, Fastmail: the address of a folder there.
t5f763441 = Nextcloud, ownCloud, Synology, Koofr, Fastmail: oradaki bir klasörün adresi.

# AWS S3, Cloudflare R2, Backblaze B2, MinIO, Wasabi: a bucket, and a key that can read and write it.
t179167f5 = AWS S3, Cloudflare R2, Backblaze B2, MinIO, Wasabi: bir bucket ve onu okuyup yazabilen bir anahtar.

# Endpoint
t27e7d69c = Uç nokta

# Region (if it asks for one)
t23e4c7d3 = Bölge (isterse)

# Bucket
te34e3557 = Bucket

# Folder in the bucket
t4c3f6707 = Bucket içindeki klasör

# Access key
t837b43b8 = Erişim anahtarı

# Secret key
t47252d7a = Gizli anahtar

# A hidden folder of shellwing's own in your Google account's Drive: you sign in in the browser, on each device with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t1497df80 = Google hesabınızın Drive'ında yalnızca shellwing'e ait gizli bir klasör: tarayıcıda oturum açarsınız, her cihazda aynı hesapla. shellwing Drive'ınızdaki başka hiçbir şeyi görmez ve orada tuttukları şifrelidir.

# On the phones too: Android and iPhone.
t1edf3b7f = Telefonlarda da var: Android ve iPhone.

# A folder of shellwing's own in your OneDrive, Apps › shellwing: you sign in in the browser, on each device with the same Microsoft account. shellwing sees nothing else in your OneDrive, and what it keeps there is encrypted.
t0b6ce2b1 = OneDrive'ınızda yalnızca shellwing'e ait bir klasör, Apps › shellwing: tarayıcıda oturum açarsınız, her cihazda aynı Microsoft hesabıyla. shellwing OneDrive'ınızdaki başka hiçbir şeyi görmez ve orada tuttukları şifrelidir.

# A personal Microsoft account; work and school accounts are not supported yet.
t494d4ea3 = Kişisel bir Microsoft hesabı; iş ve okul hesapları henüz desteklenmiyor.

# A folder of shellwing's own in your Dropbox, Apps › shellwing: you sign in in the browser, on each device with the same Dropbox account. shellwing sees nothing else in your Dropbox, and what it keeps there is encrypted.
tb2cb90fd = Dropbox'ınızda yalnızca shellwing'e ait bir klasör, Apps › shellwing: tarayıcıda oturum açarsınız, her cihazda aynı Dropbox hesabıyla. shellwing Dropbox'ınızdaki başka hiçbir şeyi görmez ve orada tuttukları şifrelidir.

# shellwing's own storage in your iCloud, reached through Apple's web service: your Macs, iPhones and iPads signed in to the same Apple ID sync there too. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted.
t7bc8c95e = iCloud'unuzda shellwing'e ait bir alan, Apple'ın web hizmeti üzerinden erişilir: aynı Apple Kimliği ile oturum açmış Mac, iPhone ve iPad'leriniz de orada eşitlenir. shellwing iCloud'unuzda başka bir şey görmez ve orada tuttukları şifrelidir.

# shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. Windows and Linux reach it too, signing in in the browser.
t2589344a = iCloud'unuzda shellwing'e ait bir alan: aynı Apple Kimliği ile oturum açmış Mac, iPhone ve iPad'leriniz orada eşitlenir. shellwing iCloud'unuzda başka bir şey görmez ve orada tuttukları şifrelidir. Windows ve Linux da tarayıcıda oturum açarak ona erişebilir.

# A shellwing server your company or you run: you sign in in the browser. It keeps your data encrypted and never has your keys.
t16c496e4 = Sizin veya şirketinizin çalıştırdığı bir shellwing sunucusu: tarayıcıda oturum açarsınız. Verilerinizi şifreli tutar ve anahtarlarınıza asla sahip olmaz.

# This computer's git ({version})
t3d37179d = Bu bilgisayarın git'i ({ $version })

# This computer's git
t9fe8b3ac = Bu bilgisayarın git'i

# Built into shellwing
tf9b92fd6 = shellwing'e yerleşik

# A private repository on GitHub, GitLab, Gitea or your own server. Each change is a commit.
t71022442 = GitHub, GitLab, Gitea veya kendi sunucunuzdaki özel bir depo. Her değişiklik bir commit olur.

# Git keeps every version: images in notes stay in the repository's history, encrypted, even after they are removed, so it only grows.
t7d448954 = Git her sürümü saklar: notlardaki görseller silindikten sonra bile deponun geçmişinde şifreli olarak kalır, bu yüzden depo yalnızca büyür.

# Git
tb6b5540b = Git

# shellwing's own git: over HTTPS, signed in with a token. The system's git is not used, even where there is one, nor its sign-ins and SSH keys.
t1f77937d = shellwing'in kendi git'i: HTTPS üzerinden, bir token ile giriş yapar. Sistemin git'i, olsa bile kullanılmaz; girişleri ve SSH anahtarları da kullanılmaz.

# It signs in as it does for you: its credential manager, your SSH keys and agent.
tc7858704 = Sizin için yaptığı gibi giriş yapar: kimlik bilgisi yöneticisi, SSH anahtarlarınız ve ajanınız.

# Repository
te763c8b5 = Depo

# Branch
ta3e27665 = Dal

# Token
t3a355bd2 = Token

# Token (if git cannot sign in by itself)
t7919b94b = Token (git kendi başına giriş yapamazsa)

# The token's user
tb1ad1226 = Token'ın kullanıcısı

# The password, secret key or token stays on this device, in the vault; other devices sign in with their own.
t2527393b = Parola, gizli anahtar veya token bu cihazda, kasada kalır; diğer cihazlar kendi bilgileriyle giriş yapar.

# Installing git…
t77685894 = git kuruluyor…

# Sign in in your browser, then come back here.
t53007abd = Tarayıcıda oturum açın, sonra buraya dönün.

# Session logs need Plus: on Free, no session is logged, whatever is set here. Logs written before stay.
t0f6a434c = Oturum günlükleri için Plus gerekir: Free'de, burada ne ayarlanmış olursa olsun hiçbir oturum günlüğe kaydedilmez. Önceden yazılmış günlükler kalır.

# See the plans
td4a315e7 = Planları gör

# Syncing through {service} needs Plus. Free syncs through a folder, WebDAV, S3, Git or a shellwing server.
tc5d1e980 = { $service } üzerinden eşitleme için Plus gerekir. Free, bir klasör, WebDAV, S3, Git veya bir shellwing sunucusu üzerinden eşitler.

# macOS installs it with Apple's Command Line Tools, in a dialog of its own.
t4d2669ba = macOS, git'i kendi iletişim kutusunda Apple'ın Command Line Tools paketiyle kurar.

# Install git…
te826846c = git'i kur…

# Windows installs it with winget, and asks to allow it.
t1f4d87c1 = Windows, git'i winget ile kurar ve izin ister.

# Download git
te5143d09 = git'i indir

# Install it in a terminal, then Connect again:
t6e62c13a = Bir terminalde kurun, sonra tekrar Bağlan'a tıklayın:

# Install a newer git (git-scm.com), then Connect again.
t9a84a209 = Daha yeni bir git kurun (git-scm.com), sonra tekrar Bağlan'a tıklayın.

# None saved yet.
t0c60ecfc = Henüz kayıtlı bir şey yok.

# {n} saved. | {n} saved.
t2764bcb7 =
    { $n ->
        [one] { $n } kayıtlı.
       *[other] { $n } kayıtlı.
    }

# The vault is not open.
t3636924b = Kasa açık değil.

# Locked: its passphrase or recovery key opens it.
t351c2ed0 = Kilitli: parola ifadesi veya kurtarma anahtarı açar.

# Not open.
tcd6d61d0 = Açık değil.

# In the system keychain, and kept by a passphrase too.
tc986f88d = Sistem anahtarlığında ve ayrıca bir parola ifadesiyle korunuyor.

# Kept by its passphrase: typed when shellwing starts.
t31c62b2e = Parola ifadesiyle korunuyor: shellwing başlarken yazılır.

# In the system keychain.
te1cb09c0 = Sistem anahtarlığında.

# Open, but nothing keeps its key: set a passphrase.
teba6e9a1 = Açık, ama anahtarını hiçbir şey korumuyor: bir parola ifadesi belirleyin.

# Unlock…
tc671ed6b = Kilidi aç…

# Change the passphrase…
t9653b30a = Parola ifadesini değiştir…

# Set a passphrase…
tc40202f8 = Parola ifadesi belirle…

# Lock now
t1aa78686 = Şimdi kilitle

# Ask for it at every start
t1535bdfc = Her başlangıçta sor

# Remove the passphrase
tc153db4a = Parola ifadesini kaldır

# Keep it in the system keychain
tc01bbcf0 = Sistem anahtarlığında tut

# {m} min
t7eebb6a4 = { $m } dk

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until Touch ID or your Mac's password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
ta9231ed4 = shellwing başlarken ve bu süre boyunca hiçbir tuşa basılmadığında veya tıklanmadığında, Touch ID veya Mac parolanız siz olduğunuzu doğrulayana kadar pencereleri gizlenir. Kilitsiz bırakılan bir ekran için hafif bir koruma: oturumlar arka planda sürer.

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until Windows Hello or your Windows password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
t34186d03 = shellwing başlarken ve bu süre boyunca hiçbir tuşa basılmadığında veya tıklanmadığında, Windows Hello veya Windows parolanız siz olduğunuzu doğrulayana kadar pencereleri gizlenir. Kilitsiz bırakılan bir ekran için hafif bir koruma: oturumlar arka planda sürer.

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until your login password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
teb40e26b = shellwing başlarken ve bu süre boyunca hiçbir tuşa basılmadığında veya tıklanmadığında, giriş parolanız siz olduğunuzu doğrulayana kadar pencereleri gizlenir. Kilitsiz bırakılan bir ekran için hafif bir koruma: oturumlar arka planda sürer.

# Lock shellwing when away
t7ad7e7d1 = Uzaklaşınca shellwing'i kilitle

# Saved passwords and passphrases
t4b07c4a2 = Kayıtlı parolalar ve parola ifadeleri

# Offered for saving after you type one that works, and tried before asking next time. Kept in vault.db, encrypted.
ta9eeda13 = Çalışan bir parola yazdıktan sonra kaydetmeniz önerilir ve bir dahaki sefere sormadan önce denenir. vault.db içinde şifreli olarak saklanır.

# Manage…
t4f2e18b6 = Yönet…

# The vault's key
td09ac71d = Kasanın anahtarı

# What opens vault.db. A passphrase keeps it where there is no system keychain (or as well as one); the recovery key always opens it, if the passphrase is forgotten or the keychain loses it.
t6a54a5a7 = vault.db'yi açan şey. Parola ifadesi, sistem anahtarlığı olmayan yerlerde (veya ona ek olarak) anahtarı korur; parola ifadesi unutulursa ya da anahtarlık onu kaybederse kurtarma anahtarı her zaman açar.

# From shellwing.app
te789423d = shellwing.app'ten

# Copies the hosts, settings and vault of the shellwing downloaded from shellwing.app on this Mac: they take the place of what is here when shellwing starts again, and what is here is kept beside them. shellwing.app keeps its own.
t6052b22d = Bu Mac'te shellwing.app'ten indirilen shellwing'in host'larını, ayarlarını ve kasasını kopyalar: shellwing yeniden açıldığında buradakilerin yerini alırlar, buradakiler de yanlarında saklanır. shellwing.app kendininkileri korur.

# Use the vault from shellwing.app…
t070f28a3 = shellwing.app'in kasasını kullan…

# When the vault is locked, {name} opens it, as its passphrase does (which still works). The fingers enrolled now: adding one stops it, until it is turned on again. Needs a signed build of shellwing.
t056f7fb9 = Kasa kilitliyken, parola ifadesi gibi { $name } de onu açar (parola ifadesi çalışmaya devam eder). Yalnızca şu an kayıtlı parmaklar: yeni bir parmak eklemek, yeniden açılana kadar bunu durdurur. shellwing'in imzalı bir derlemesini gerektirir.

# When the vault is locked, {name} (a fingerprint, the face or this device's PIN) opens it, as its passphrase does (which still works). The key is kept by this device's security chip.
t0baa8f35 = Kasa kilitliyken, parola ifadesi gibi { $name } (parmak izi, yüz veya bu cihazın PIN'i) de onu açar (parola ifadesi çalışmaya devam eder). Anahtar, bu cihazın güvenlik yongasında tutulur.

# Unlock with {name}
t7c964cc4 = { $name } ile kilidi aç

# Lock when idle
ta18da274 = Boştayken kilitle

# After this long without a key pressed or a click, the vault locks until its passphrase is typed. Only while the system keychain does not hold its key: each start asks for the passphrase then.
tf6c5f76d = Bu süre boyunca hiçbir tuşa basılmadığında veya tıklanmadığında kasa, parola ifadesi yazılana kadar kilitlenir. Yalnızca sistem anahtarlığı anahtarını tutmuyorken: o durumda her başlangıçta parola ifadesi sorulur.

# Open config.toml
t07a52335 = config.toml dosyasını aç

# Filter by name, tag or address
t84bd523e = Ada, etikete veya adrese göre filtrele

# connected
t54eed4d0 = bağlı

# connecting
t5fb60aa7 = bağlanıyor

# connection lost
te76d62e9 = bağlantı koptu

# could not connect
t87553579 = bağlanılamadı

# closed
tebee50c5 = kapandı

# One command, many hosts
t05dcb762 = Tek komut, çok sayıda ana makine

# What AI clients run
t81fb801a = AI istemcilerinin çalıştırdıkları

# ACTIONS
t62d7de84 = EYLEMLER

# Cmd+click to add or take away
t36133970 = Eklemek veya çıkarmak için Cmd+click

# Ctrl+click to add or take away
t47785603 = Eklemek veya çıkarmak için Ctrl+click

# Give to AI…
ta74a1e27 = AI'ya ver…

# Run on the {n} host of {group} | Run on the {n} hosts of {group}
t4ecd858a =
    { $n ->
        [one] { $group } grubundaki { $n } ana makinede çalıştır
       *[other] { $group } grubundaki { $n } ana makinede çalıştır
    }

# No hosts yet
ta58f36ff = Henüz ana makine yok

# No host matches.
t2a8f8871 = Eşleşen ana makine yok.

# No hosts yet. Add one, or Host blocks to ~/.ssh/config.
tbbe50baa = Henüz ana makine yok. Bir tane ekleyin ya da ~/.ssh/config dosyasına Host blokları ekleyin.

# Import hosts from another app…
tb00d665f = Başka bir uygulamadan ana makineleri içe aktar…

# Give access to ~/.ssh…
te934cb9e = ~/.ssh'ye erişim ver…

# + Host
t0e963f08 = + Ana makine

# + Group
t9585c651 = + Grup

# HOSTS
t0d325d34 = ANA MAKİNELER

# New snippet
tff3f7838 = Yeni kod parçacığı

# What it does, to find it in the palette
td9b8e02f = Ne yaptığı; palette bulmak için

# A name and a command are needed.
t7f4c69bb = Bir ad ve bir komut gerekli.

# this snippet
t155d1e08 = bu kod parçacığı

# Every host
t77846bfe = Tüm ana makineler

# A group ▾
tcd864ec5 = Bir grup ▾

# One host ▾
t1864f915 = Tek ana makine ▾

# Offered for
tbafebe63 = Sunulduğu yer

# No groups yet: make one in the host list.
t31c54e54 = Henüz grup yok: ana makine listesinde bir tane oluşturun.

# The palette lists it in panes of those hosts only.
t66336218 = Palet bunu yalnızca bu ana makinelerin bölmelerinde listeler.

# (deleted)
tb7bba50b = (silindi)

# + Add
ta0ef59dd = + Ekle

# Environments it needs
tebd9fda9 = Gerektirdiği ortamlar

# {n} variable | {n} variables
te4598f62 =
    { $n ->
        [one] { $n } değişken
       *[other] { $n } değişken
    }

# It runs in a subshell that has their variables; they go when it ends.
td5ccd9da = Bu ortamların değişkenlerini içeren bir alt kabukta çalışır; o bitince değişkenler de gider.

# Values
t8d4d225b = Değerler

# from the pane's host
t0607dcd8 = bölmenin ana makinesinden

# asked when it runs
t8ee70b94 = çalışırken sorulur

# {{host}}, {{user}} and {{address}} are filled in; any other {{name}} is asked for when it runs.
t482910da = {"{{"}host{"}}"}, {"{{"}user{"}}"} ve {"{{"}address{"}}"} doldurulur; diğer her {"{{"}name{"}}"} çalışırken sorulur.

# Run it: press Enter after typing it
t32122ee4 = Çalıştır: yazıldıktan sonra Enter'a basılır

# Off: it is typed, and waits for you to read it.
t2ccc04b4 = Kapalı: yazılır ve okumanız için bekler.

# {n} line | {n} lines
t5c4bb67a =
    { $n ->
        [one] { $n } satır
       *[other] { $n } satır
    }

# Run in {pane}
t27e0e0f9 = Şurada çalıştır: { $pane }

# Connect a tab in the main window to run it there.
tc580324f = Orada çalıştırmak için ana penceredeki bir sekmeyi bağlayın.

# {n} byte | {n} bytes
te8f231ba =
    { $n ->
        [one] { $n } bayt
       *[other] { $n } bayt
    }

# {n} MB
t3258fa2a = { $n } MB

# {n} KB
te253ff0c = { $n } KB

# The file's text
t7fb1322b = Dosyanın metni

# What it is, such as kube prod
t2c4b7067 = Ne olduğu, örneğin kube prod

# It is not text, or longer than {max} KB: replace it from a file instead.
t70f95162 = Metin değil ya da { $max } KB sınırını aşıyor: bunun yerine bir dosyadan değiştirin.

# Where it goes: a path from / or from ~/, such as ~/.kube/config.
t2b706ff4 = Konumu: / veya ~/ ile başlayan bir yol, örneğin ~/.kube/config.

# Where it goes: a file's path, not a folder's.
t0038f509 = Konumu: bir klasörün değil, bir dosyanın yolu.

# Permissions: three octal digits, such as 600.
t5dde13fd = İzinler: üç sekizlik basamak, örneğin 600.

# {size}, not text
t5956f56a = { $size }, metin değil

# Edit…
t8e7efcd7 = Düzenle…

# It goes from the vault, and from your other devices once they sync. Where it was placed, it stays.
t9903435f = Kasadan ve eşitlemeden sonra diğer cihazlarınızdan da silinir. Yerleştirildiği yerlerde kalır.

# Choose a file…
t28a576c9 = Dosya seç…

# {file}: {size}, kept as it is
t9e564235 = { $file }: { $size }, olduğu gibi saklanır

# Content
tc1679f62 = İçerik

# Text up to {edited} is edited here; any file up to {max} can be taken from this computer.
t992520da = { $edited } boyutuna kadar metin burada düzenlenir; { $max } boyutuna kadar her dosya bu bilgisayardan alınabilir.

# Until the tab closes
t5ad5ff54 = Sekme kapanana kadar

# To stay
t89fb6375 = Kalıcı

# When placed
t82fcea82 = Yerleştirildiğinde

# What placing it offers first, for Enter: taken away when the tab closes, or left on the host.
t9867bbe6 = Yerleştirirken Enter için ilk sunulan: sekme kapanınca kaldırılır ya da ana makinede bırakılır.

# The palette offers to place it in panes of those hosts only.
tdc9acac2 = Palet bunu yalnızca bu ana makinelerin bölmelerinde yerleştirmeyi önerir.

# Where it goes on the host
taf38972d = Ana makinedeki konumu

# Permissions
t8700fd83 = İzinler

# New config file
td0fa9fed = Yeni yapılandırma dosyası

# Edit config file
t56c9aeed = Yapılandırma dosyasını düzenle

# Category
tafb3e591 = Kategori

# The vault's passphrase, to show the values
teecb1d4f = Değerleri göstermek için kasanın parola ifadesi

# No passphrase guards the vault, so anyone at this device can show them. Show the values?
tc7928fa4 = Kasayı koruyan bir parola ifadesi yok, bu yüzden bu cihazı kullanan herkes bunları görebilir. Değerler gösterilsin mi?

# value
t425ed3ca = değer

# What they are for, such as AWS production
tb620b1e5 = Ne için oldukları, örneğin AWS production

# {name} is not a variable's name.
tdd2c4c4b = { $name } geçerli bir değişken adı değil.

# {name} is there twice.
te1458d84 = { $name } iki kez var.

# {name} has no value.
t387a8908 = { $name } için değer yok.

# Add a variable: a name and its value.
t6150163b = Bir değişken ekleyin: bir ad ve değeri.

# The clipboard holds no NAME=value lines.
tbf497c49 = Panoda NAME=value satırı yok.

# Not NAME=value: {e}
t65a67e1e = NAME=value değil: { $e }

# needed by {n} snippet | needed by {n} snippets
t79d75da2 =
    { $n ->
        [one] { $n } kod parçacığı gerektiriyor
       *[other] { $n } kod parçacığı gerektiriyor
    }

# Its variables go from the vault, and from your other devices once they sync. Shells it is loaded in keep them until unloaded.
td2d90383 = Değişkenleri kasadan ve eşitlemeden sonra diğer cihazlarınızdan da silinir. Yüklendiği kabuklar onları boşaltılana kadar tutar.

# The palette offers to load it in panes of those hosts only.
t67715aad = Palet bunu yalnızca bu ana makinelerin bölmelerinde yüklemeyi önerir.

# Variables
t7996f062 = Değişkenler

# Add a variable
tf53dee25 = Değişken ekle

# Paste a .env file
tf0c57252 = .env dosyası yapıştır

# A value can take several lines: Enter starts another, {save} saves.
ta46f6540 = Bir değer birkaç satır olabilir: Enter yeni satır başlatır, { $save } kaydeder.

# New environment
tf3955dbc = Yeni ortam

# Edit environment
t79646cbc = Ortamı düzenle

# sensitive
ta2bd2f4f = hassas

# Start from the library
t401f9cb9 = Kitaplıktan başlayın

# {n} ready commands for {tools} and more: check a server, back it up, clean it, test it. Pick the ones you want; they become your own snippets, to edit as you like.
tffb7b170 = { $tools } ve daha fazlası için { $n } hazır komut: bir sunucuyu denetleyin, yedekleyin, temizleyin, test edin. İstediklerinizi seçin; dilediğiniz gibi düzenleyebileceğiniz kendi kod parçacıklarınız olurlar.

# Open the library
t79d7b3ad = Kitaplığı aç

# from the library
td908f0d1 = kitaplıktan

# from {client}
t541be172 = { $client } tarafından

# typed, not run
td4e41905 = yazılır, çalıştırılmaz

# with {envs}
tba31f3bb = { $envs } ile

# None yet.
t786bc275 = Henüz yok.

# Library…
t3d769c8c = Kitaplık…

# New snippet…
tec3111a4 = Yeni kod parçacığı…

# New environment…
t0c42d278 = Yeni ortam…

# New config file…
t58dfdc93 = Yeni yapılandırma dosyası…

# New note…
tdad71f9d = Yeni not…

# Variables for the shell, such as an API's keys, kept encrypted in the vault and synced with it. Load one into a pane from the palette ({chord}, under Environments) or the pane's menu, and unload it when done; or let a snippet that needs it have it for itself alone.
t7baa8160 = Kabuk için değişkenler (örneğin bir API'nin anahtarları); kasada şifreli tutulur ve onunla eşitlenir. Birini paletten ({ $chord }, Ortamlar altında) ya da bölmenin menüsünden bir bölmeye yükleyin ve işiniz bitince boşaltın; ya da onu gerektiren bir kod parçacığının yalnızca kendisi için kullanmasına izin verin.

# Commands you run often. Run one from the palette ({chord}, then type its name): Enter runs it in the pane, {alt} in every pane of the tab. Kept in the vault, so they sync with your hosts.
tb1ca142d = Sık çalıştırdığınız komutlar. Birini paletten çalıştırın ({ $chord }, ardından adını yazın): Enter onu bölmede, { $alt } sekmenin her bölmesinde çalıştırır. Kasada tutulur, böylece ana makinelerinizle birlikte eşitlenir.

# Free text, kept encrypted in the vault and synced with it: what a server is for, how to restart it, codes to keep. Each opens in a window of its own, from here or the palette ({chord}, under Notes); plain text or Markdown, saved as you type.
t5a3830ee = Kasada şifreli tutulan ve onunla eşitlenen serbest metin: bir sunucunun ne için olduğu, nasıl yeniden başlatılacağı, saklanacak kodlar. Her biri buradan ya da paletten ({ $chord }, Notlar altında) kendi penceresinde açılır; düz metin veya Markdown, yazdıkça kaydedilir.

# Files to place on hosts, such as ~/.kube/config or ~/.aws/credentials, kept encrypted in the vault and synced with it. Place one from the palette ({chord}, under Config files) or the pane's menu: until the tab closes, or to stay.
ta84c0f04 = Ana makinelere yerleştirilecek dosyalar (örneğin ~/.kube/config veya ~/.aws/credentials); kasada şifreli tutulur ve onunla eşitlenir. Birini paletten ({ $chord }, Yapılandırma dosyaları altında) ya da bölmenin menüsünden yerleştirin: sekme kapanana kadar ya da kalıcı olarak.

# More in the library: {n} not added yet › | More in the library: {n} not added yet ›
tf7e18b27 =
    { $n ->
        [one] Kitaplıkta daha fazlası: { $n } tanesi henüz eklenmedi ›
       *[other] Kitaplıkta daha fazlası: { $n } tanesi henüz eklenmedi ›
    }

# While loaded, the server can read them
te60c8275 = Yüklüyken sunucu bunları okuyabilir

# Values are sent with the echo off and kept out of the shell's history, but a shell that has them holds them in its memory: whoever has root on that server, or runs as your user there, can read them until they are unloaded or the shell ends.
t87b5db80 = Değerler yankı kapalıyken gönderilir ve kabuğun geçmişine yazılmaz, ancak onları alan kabuk bunları belleğinde tutar: o sunucuda root yetkisi olan ya da orada sizin kullanıcınızla çalışan herkes, değerler boşaltılana veya kabuk kapanana kadar onları okuyabilir.

# Load them on servers you trust, unload them when done, and prefer keys that expire or can do little, such as short-lived tokens or a role with only what the work needs.
t16991c40 = Bunları güvendiğiniz sunuculara yükleyin, işiniz bitince boşaltın ve süresi dolan ya da az yetkili anahtarları tercih edin; örneğin kısa ömürlü token'lar veya yalnızca işin gerektirdiği yetkilere sahip bir rol.

# A placed file is on the server's disk, with its permissions: whoever has root there can read it until it is removed. Place secrets on servers you trust, until the tab closes.
t1d5d16cc = Yerleştirilen dosya, izinleriyle birlikte sunucunun diskinde durur: orada root yetkisi olan herkes, dosya kaldırılana kadar onu okuyabilir. Gizli bilgileri güvendiğiniz sunuculara, sekme kapanana kadar yerleştirin.

# {{host}}, {{user}} and {{address}} are filled in for the pane's host; any other {{name}} is asked for when the snippet runs.
t95cfcc45 = {"{{"}host{"}}"}, {"{{"}user{"}}"} ve {"{{"}address{"}}"} bölmenin ana makinesine göre doldurulur; diğer her {"{{"}name{"}}"} kod parçacığı çalışırken sorulur.

# The App Store has no subscription of yours to link.
t9dee58ba = App Store'da bağlanacak bir aboneliğiniz yok.

# {n} password | {n} passwords
tf07ec59c =
    { $n ->
        [one] { $n } parola
       *[other] { $n } parola
    }

# {n} snippet | {n} snippets
t4a5f7c7a =
    { $n ->
        [one] { $n } kod parçacığı
       *[other] { $n } kod parçacığı
    }

# {n} environment | {n} environments
t97db2cda =
    { $n ->
        [one] { $n } ortam
       *[other] { $n } ortam
    }

# {n} config file | {n} config files
tc9aa46c2 =
    { $n ->
        [one] { $n } yapılandırma dosyası
       *[other] { $n } yapılandırma dosyası
    }

# {n} note | {n} notes
t9adc29da =
    { $n ->
        [one] { $n } not
       *[other] { $n } not
    }

# NOT SYNCING
t7c7f0ba3 = EŞİTLENMİYOR

# Your hosts on every device. Just sign in.
t88dd5f11 = Ana makineleriniz her cihazda. Yalnızca giriş yapın.

# Hosts, passwords, keys and snippets stay on this computer for now.
td2cff7db = Ana makineler, parolalar, anahtarlar ve kod parçacıkları şimdilik bu bilgisayarda kalır.

# See shellwing cloud
t88cbb4e0 = shellwing cloud'a göz atın

# A folder, WebDAV, S3 or Git of your own:
t42ad626a = Size ait bir klasör, WebDAV, S3 veya Git:

# Settings › Sync
t6790eaeb = Ayarlar › Eşitleme

# SYNC
t476c685a = EŞİTLEME

# Open Settings › Sync
tbef0fba1 = Ayarlar › Eşitleme'yi aç

# With {place} · {how}
t9b0b52b1 = { $place } ile · { $how }

# With {place}
t6c9fa51a = { $place } ile

# Synced · {when}
ta250b3ba = Eşitlendi · { $when }

# Set up
t43c06abc = Kur

# Syncing…
t8ad2ae06 = Eşitleniyor…

# Not synced
t4d1a6724 = Eşitlenmedi

# Paused: the vault is locked
tfff0fb2a = Duraklatıldı: kasa kilitli

# With {place}, once it is open
tf75bc464 = Açıldığında { $place } ile

# Sync through {service} needs Plus
t62388dc7 = { $service } üzerinden eşitleme için Plus gerekir

# Nothing syncs until a key is back. The vault and {place} are left as they are.
t5f79de7f = Bir anahtar geri gelene kadar hiçbir şey eşitlenmez. Kasa ve { $place } olduğu gibi bırakılır.

# Renew
t9a23808e = Yenile

# Sync now
ta34dd8fe = Şimdi eşitle

# Hosts, saved passwords, keys and snippets follow you to every computer.
t025d99af = Ana makineler, kayıtlı parolalar, anahtarlar ve kod parçacıkları her bilgisayarda sizinle.

# Nothing to set up: no folder, no server, no key to type on a new device.
tde7b1d58 = Kurulacak bir şey yok: yeni bir cihazda klasör, sunucu ya da yazılacak anahtar yok.

# Encrypted on your devices: shellwing never sees your secrets.
t35aecaf3 = Cihazlarınızda şifrelenir: shellwing gizli bilgilerinizi asla görmez.

# Create an account
td7f6c093 = Hesap oluştur

# or continue with
t2f60c9bf = ya da şununla devam et

# Your hosts on every device, through a place you choose.
t4c93dc54 = Ana makineleriniz her cihazda, seçtiğiniz bir yer aracılığıyla.

# Hosts, saved passwords, keys and snippets follow you to every device.
t692b2012 = Ana makineler, kayıtlı parolalar, anahtarlar ve kod parçacıkları her cihazda sizinle.

# End-to-end encrypted: everything is encrypted on your device, with your vault's key, before it leaves.
t8c0f4059 = Uçtan uca şifreli: her şey cihazınızdan çıkmadan önce, kasanın anahtarıyla cihazınızda şifrelenir.

# The place keeps only encrypted files: neither it nor whoever runs it sees a host, a password or a key.
tfb9f74c2 = O yer yalnızca şifreli dosyalar tutar: ne o yer ne de onu işleten kişi bir ana makineyi, parolayı ya da anahtarı görebilir.

# Rather not keep it yourself?
t616f184a = Kendiniz saklamak istemiyor musunuz?

# shellwing cloud keeps it for you: sign in on each device, and that is all. Still end-to-end encrypted.
t81dee99e = shellwing cloud onu sizin için saklar: her cihazda giriş yapın, o kadar. Yine de uçtan uca şifreli.

# shellwing cloud is coming: signing in opens with it.
t8de35792 = shellwing cloud yakında geliyor: giriş onunla birlikte açılacak.

# {n} host · coming soon | {n} hosts · coming soon
t08904d1a =
    { $n ->
        [one] { $n } ana makine · yakında
       *[other] { $n } ana makine · yakında
    }

# unlimited · coming soon
t7c4d88dd = sınırsız · yakında

# just now
ta715ef0f = az önce

# a minute ago
t85ac693d = bir dakika önce

# {n} minute ago | {n} minutes ago
t6c7302d6 =
    { $n ->
        [one] { $n } dakika önce
       *[other] { $n } dakika önce
    }

# an hour ago
t84377069 = bir saat önce

# {n} hour ago | {n} hours ago
t137b052e =
    { $n ->
        [one] { $n } saat önce
       *[other] { $n } saat önce
    }

# {n} day ago | {n} days ago
tb9fa7744 =
    { $n ->
        [one] { $n } gün önce
       *[other] { $n } gün önce
    }

# Find a tab: host, user, title
t187bd0b5 = Sekme bul: ana makine, kullanıcı, başlık

# {n} tab | {n} tabs
t09a24eca =
    { $n ->
        [one] { $n } sekme
       *[other] { $n } sekme
    }

# {n} pane | {n} panes
tb53e7b62 =
    { $n ->
        [one] { $n } bölme
       *[other] { $n } bölme
    }

# this tab
tfd01d10a = bu sekme

# Tab {number}
te154cf6f = Sekme { $number }

# No tab matches.
t9b01e94e = Eşleşen sekme yok.

# ↑↓ choose
t983339a6 = ↑↓ seç

# Enter go to it
td90b12ab = Enter ona git

# Cmd+W close it
t6246d272 = Cmd+W kapat

# Ctrl+W close it
t82a6adaf = Ctrl+W kapat

# Find
t3e1cd17a = Bul

# Invalid pattern
t5b9dcaca = Geçersiz desen

# No results
tdd4785bc = Sonuç yok

# {current} of {total}{more}
ta6206114 = { $current } / { $total }{ $more }

# {total} found{more}
t59fb4764 = { $total } bulundu{ $more }

# ↓ Back to bottom (Shift+End)
t5a2b7304 = ↓ En alta dön (Shift+End)

# A full-screen program is running in this pane: leave it, then try again.
t20301272 = Bu bölmede tam ekran bir program çalışıyor: ondan çıkın, sonra yeniden deneyin.

# Removed {n} file. | Removed {n} files.
t0f179fa4 =
    { $n ->
        [one] { $n } dosya kaldırıldı.
       *[other] { $n } dosya kaldırıldı.
    }

# Not kept: {e}
tc12e4203 = Kalıcı yapılamadı: { $e }

# {path} stays when the tab closes.
t4d349d57 = { $path }, sekme kapandığında kalır.

# {n} file stays when the tab closes. | {n} files stay when the tab closes.
t500558bd =
    { $n ->
        [one] { $n } dosya, sekme kapandığında kalır.
       *[other] { $n } dosya, sekme kapandığında kalır.
    }

# What was there before is {path}.
td07a4718 = Önceden orada olan şimdi şurada: { $path }.

# {name} is loaded into this shell.
t5bc879d1 = { $name } bu kabuğa yüklendi.

# Log saved: {path}
tcc43a8d9 = Günlük kaydedildi: { $path }

# Logging to {path}
td2342a94 = Günlük şuraya yazılıyor: { $path }

# Cannot log: {e}
tb673f869 = Günlük yazılamıyor: { $e }

# Saved as HTML: {path}
t21558f46 = HTML olarak kaydedildi: { $path }

# Saved as text: {path}
t17977298 = Metin olarak kaydedildi: { $path }

# Keep
t555cbe68 = Kalsın

# logging
t897ecb9e = günlük tutuluyor

# listening
t77104bea = dinliyor

# Installing {key} on {host}…
t9e6d8462 = { $key }, { $host } üzerine kuruluyor…

# the connection ended
t36d02558 = bağlantı sona erdi

# {key} is installed on {host}.
t4ae79143 = { $key }, { $host } üzerine kuruldu.

# {host} has {key} already.
t12a2b3c2 = { $host } üzerinde { $key } zaten var.

# {key} was not installed on {host}: {why}
t25610553 = { $key }, { $host } üzerine kurulmadı: { $why }

# Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this computer: allow it only if you trust them.
t108152c1 = Bir kuruluş koleksiyonundaki bu ana makinelerin istedikleri olmadan bağlanıldı. Bunu koleksiyonu düzenleyebilenler ayarlar ve bu bilgisayarda çalışır: yalnızca onlara güveniyorsanız izin verin.

# Not now
t2c3d6fce = Şimdi değil

# Allow and reconnect
t6f3784ee = İzin ver ve yeniden bağlan

# {key} is installed on {host}. Sign in to {host} with it from now on?
ta04e62fb = { $key }, { $host } üzerine kuruldu. Bundan sonra { $host } üzerinde bununla giriş yapılsın mı?

# Use it for {host}
t704df588 = { $host } için kullan

# Match case (Alt+C)
t692d685e = Büyük/küçük harf eşleştir (Alt+C)

# Regular expression (Alt+R)
tc1b10302 = Düzenli ifade (Alt+R)

# Drop to type their paths
t65840017 = Yollarını yazmak için bırakın

# Drop to upload to {dir}
ta7f589b0 = { $dir } klasörüne yüklemek için bırakın

# Drop to upload to the home folder
t1514f805 = Ev klasörüne yüklemek için bırakın

# The Files panel browses a server over SFTP; this pane is a shell on this computer.
t0e83f1c9 = Dosyalar paneli bir sunucuya SFTP üzerinden göz atar; bu bölme ise bu bilgisayardaki bir kabuktur.

# Saved in the vault.
t0d69c4e6 = Kasaya kaydedildi.

# Save the password for {target} in the vault?
tceb19137 = { $target } için parola kasaya kaydedilsin mi?

# Save the passphrase of {key_path} in the vault?
tc75d3456 = { $key_path } anahtarının parola ifadesi kasaya kaydedilsin mi?

# The host key for {host} has changed.
t1e510d66 = { $host } için ana makine anahtarı değişti.

# If the server was reinstalled or its key replaced, trust the new key. If you do not know why it changed, do not: someone may be between you and the server, reading what you send.
t26f8b8a1 = Sunucu yeniden kurulduysa ya da anahtarı değiştirildiyse yeni anahtara güvenin. Neden değiştiğini bilmiyorsanız güvenmeyin: biri sizinle sunucu arasına girip gönderdiklerinizi okuyor olabilir.

# Known
t3f42d62c = Bilinen

# {old}  (known_hosts line {line})
t8797a1b8 = { $old }  (known_hosts satırı { $line })

# Now
t8b3dc597 = Şimdi

# Trust the new key and connect
t48aebd90 = Yeni anahtara güven ve bağlan

# Not trusted: {e}
tdfcff622 = Güvenilmedi: { $e }

# Connection lost. Trying again in {seconds} s (attempt {attempt} of {attempts}).
t63f1b6c3 = Bağlantı koptu. { $seconds } sn içinde yeniden deneniyor (deneme { $attempt }/{ $attempts }).

# Gave up after {n} attempt. Enter tries again. | Gave up after {n} attempts. Enter tries again.
t446dfb2c =
    { $n ->
        [one] { $n } denemeden sonra vazgeçildi. Enter yeniden dener.
       *[other] { $n } denemeden sonra vazgeçildi. Enter yeniden dener.
    }

# Connection lost. Enter tries again.
t1ca41f48 = Bağlantı koptu. Enter yeniden dener.

# {why}. Enter starts it again.
tcad1f44f = { $why }. Enter yeniden başlatır.

# {why}. Enter reconnects.
t9788f089 = { $why }. Enter yeniden bağlanır.

# Could not connect. Enter tries again.
tfbba91f8 = Bağlanılamadı. Enter yeniden dener.

# Stop (Esc)
t47aaed65 = Durdur (Esc)

# Start again (Enter)
tbfd489be = Yeniden başlat (Enter)

# Reconnect (Enter)
t06029ac3 = Yeniden bağlan (Enter)

# Font size {size}
t3fc7bcbc = Yazı tipi boyutu { $size }

# The pasted text could run commands. Paste again within 5 s to send it anyway.
t6e9aeddb = Yapıştırılan metin komut çalıştırabilir. Yine de göndermek için 5 sn içinde yeniden yapıştırın.

# Logging stopped: {e}
t435e7ac0 = Günlük durdu: { $e }

# Command Palette…
t14aa6ff7 = Komut paleti…

# Snippets…
t2b3c5b61 = Kod parçacıkları…

# Load Environment…
td34b2cc0 = Ortam yükle…

# Place Config File…
t49f82f0c = Yapılandırma dosyası yerleştir…

# Keep a File in the Vault…
t25c07703 = Kasada dosya sakla…

# Keep {names} on the host
t80142336 = Ana makinede kalsın: { $names }

# Remove {names}
t4efeb00b = Kaldır: { $names }

# Unload {names}
t362b9a48 = Boşalt: { $names }

# Find…
t1ecb565a = Bul…

# Hide Files
t55bc30ae = Dosyaları gizle

# Browse Files (SFTP)
tf41b1da0 = Dosyalara göz at (SFTP)

# Forward a Port…
te7550adc = Port yönlendir…

# Save Output as Text…
tffbf1682 = Çıktıyı metin olarak kaydet…

# Save Output as HTML…
t30c151b0 = Çıktıyı HTML olarak kaydet…

# with colors
te0d866bb = renkli

# Stop Logging
td281e470 = Günlüğü durdur

# Start Logging
t72c41b76 = Günlüğü başlat

# Stop AI Reading This Pane
t9880e65f = AI'ın bu bölmeyi okumasını durdur

# Let AI Read This Pane…
ta9b9606a = AI'ın bu bölmeyi okumasına izin ver…

# Split Right
t50db06c1 = Sağa böl

# Split Down
t1165de29 = Aşağı böl

# Close Pane
t21a947cf = Bölmeyi kapat

# {client} may read this pane · {n} min left
ta9958111 = { $client } bu bölmeyi okuyabilir · { $n } dk kaldı

# {client} wants to reach {host}, whose host key is not in known_hosts: AI activity has it, waiting for you.
tb7c4470c = { $client }, ana makine anahtarı known_hosts içinde olmayan { $host } ana makinesine ulaşmak istiyor: AI etkinliği içinde sizi bekliyor.

# {client} wants to run a command on {host}: AI activity has it, waiting for you.
tc4369c9f = { $client }, { $host } üzerinde bir komut çalıştırmak istiyor: komut AI etkinliği içinde sizi bekliyor.

# Paused: {client} waits until you let it go on.
t56154080 = Duraklatıldı: { $client }, siz devam etmesine izin verene kadar bekler.

# {client} is using this tab: {n} command so far. | {client} is using this tab: {n} commands so far.
ta805a0f4 =
    { $n ->
        [one] { $client } bu sekmeyi kullanıyor: şu ana kadar { $n } komut.
       *[other] { $client } bu sekmeyi kullanıyor: şu ana kadar { $n } komut.
    }

# Let it go on
t6f36d148 = Devam ettir

# Take access back
td619baa7 = Erişimi kaldır

# No AI client is let in yet: Settings › AI adds one.
tdabeeb56 = Henüz AI istemcisi yok: Ayarlar › AI ekler.

# Let an AI client read this pane for {n} minutes?
t5bc3e821 = Bir AI istemcisinin bu bölmeyi { $n } dakika okumasına izin verilsin mi?

# It reads the pane's text: what programs printed, and what you typed at the prompt. It types nothing. You can stop it at any time.
tbabe0f81 = Bölmenin metnini okur: programların yazdıklarını ve istemde yazdıklarınızı. Hiçbir şey yazmaz. İstediğiniz an durdurabilirsiniz.

# Config files · {category}
t59edc3e9 = Yapılandırma dosyaları · { $category }

# placed: Enter places it again
taf8f6d41 = yerleştirildi: Enter yeniden yerleştirir

# {name} · {size} · permissions {mode}
ta22bb64e = { $name } · { $size } · izinler { $mode }

# Where on {host}
t0f76d445 = { $host } üzerinde nereye

# Cannot place {name}: {e}
t1383f29b = { $name } yerleştirilemiyor: { $e }

# Replace the one placed here until the tab closes
t5ca1c37e = Buraya yerleştirileni sekme kapanana kadar değiştir

# What was there before still comes back when the tab closes.
t55130ddc = Önceden orada olan, sekme kapandığında yine geri gelir.

# Keep the one placed here
t840a8b5a = Buraya yerleştirileni koru

# It stays when the tab closes.
tb2bc8f3b = Sekme kapandığında kalır.

# {path} holds it already.
t3ec4172b = { $path } zaten bunu içeriyor.

# Place it to stay
t698a38cf = Kalıcı olarak yerleştir

# Place it until the tab closes
t19537c52 = Sekme kapanana kadar yerleştir

# Then it is taken away.
t1302797a = Sonra kaldırılır.

# Replace it, keeping the old one
tc95f7291 = Eskisini saklayarak değiştir

# As {path}
tfb10a76a = { $path } olarak

# Replace it
t1e17fc0c = Değiştir

# The one there now is gone.
t7fa127b9 = Şu an orada olan silinir.

# Replace the file there until the tab closes
t7e646019 = Oradaki dosyayı sekme kapanana kadar değiştir

# The one there now is set aside, and comes back when the tab closes.
t8c121382 = Şu an orada olan bir kenara alınır ve sekme kapandığında geri gelir.

# {path} is there already…
td716b366 = { $path } zaten var…

# Place at {path}…
tdcc97a76 = { $path } konumuna yerleştir…

# Placed {name} at {path} until the tab closes.
t59328aae = { $name }, sekme kapanana kadar { $path } konumuna yerleştirildi.

# Placed {name} at {path}.
tfce33e2b = { $name }, { $path } konumuna yerleştirildi.

# Took away {n} config file left here from before. | Took away {n} config files left here from before.
ta674430e =
    { $n ->
        [one] Önceden burada kalan { $n } yapılandırma dosyası kaldırıldı.
       *[other] Önceden burada kalan { $n } yapılandırma dosyası kaldırıldı.
    }

# Left {path} as it is: it changed since it was placed.
tccbb9d92 = { $path } olduğu gibi bırakıldı: yerleştirildikten sonra değişmiş.

# Kept encrypted as a config file, for this host, up to {max} KB.
tf7742770 = Bu ana makine için yapılandırma dosyası olarak şifreli saklanır, en fazla { $max } KB.

# A file on {host} to keep in the vault
t63904f7b = { $host } üzerinde, kasada saklanacak bir dosya

# Kept {path} in the vault: see Settings › Config files.
t8589664d = { $path } kasada saklandı: bkz. Ayarlar › Yapılandırma dosyaları.

# Removing the config files placed…
tbd123099 = Yerleştirilen yapılandırma dosyaları kaldırılıyor…

# shellwing {plan} is yours on this device.
t747af1aa = shellwing { $plan } artık bu cihazda sizin.

# The license key is removed from this device.
t30d0a5c0 = Lisans anahtarı bu cihazdan kaldırıldı.

# The vault is not open: open it to keep a license key.
tf741233b = Kasa açık değil: bir lisans anahtarı saklamak için kasayı açın.

# Cannot keep the license key: {e}
t38dd3fb5 = Lisans anahtarı saklanamıyor: { $e }

# Open a tab first
t6460fddf = Önce bir sekme açın

# Connect first
t0b55252f = Önce bağlanın

# Notes for {host}
ta77bd589 = { $host } için notlar

# Notes · {category}
tbb112cdf = Notlar · { $category }

# The window closed.
t26993482 = Pencere kapandı.

# its collection's settings for {names} wait until you allow them, on a tab to it
t3306232b = koleksiyonunun { $names } ayarları, ona açılan bir sekmede siz izin verene kadar bekliyor

# Stop and close
tb789bdac = Durdur ve kapat

# Close the tab?
tc626ae98 = Sekme kapatılsın mı?

# It is still running: closing stops it on the hosts it has not ended on.
t853369a2 = Hâlâ çalışıyor: kapatmak, bitmediği ana makinelerde onu durdurur.

# the system's package manager
t11465c20 = sistemin paket yöneticisi

# the App Store
ta8cbd72e = App Store

# the Microsoft Store
t1df799a1 = Microsoft Store

# shellwing {version} is out: {by} updates it ({command}).
t270e30ba = shellwing { $version } çıktı: { $by } ile güncellenir ({ $command }).

# shellwing {version} is out: {by} updates it.
t34c8e3f2 = shellwing { $version } çıktı: { $by } ile güncellenir.

# No folder to download to.
t2bfc1370 = İndirme için klasör yok.

# shellwing {version} is ready: it is installed when you quit, or now with Restart.
t4cc4357e = shellwing { $version } hazır: çıktığınızda ya da şimdi Yeniden başlat ile kurulur.

# Restart to update
tbbbbda26 = Güncellemek için yeniden başlat

# Update available
t676409df = Güncelleme var

# Downloading… {got} of {total}
taee668c2 = İndiriliyor… { $got } / { $total }

# Downloading… {got}
t4873b921 = İndiriliyor… { $got }

# New host…
t13806b73 = Yeni ana makine…

# Manage access…
t4003f650 = Erişimi yönet…

# Give its key…
t5f2231e7 = Anahtarını ver…

# Secrets to change…
tdba41f83 = Değiştirilecek gizli bilgiler…

# shellwing reads your SSH config and keys from this folder, and adds the hosts you trust to known_hosts.
tca1caced = shellwing SSH yapılandırmanızı ve anahtarlarınızı bu klasörden okur, güvendiğiniz host'ları known_hosts'a ekler.

# shellwing syncs your vault through this folder.
t43080182 = shellwing kasanızı bu klasör üzerinden eşitler.

# shellwing keeps session logs in this folder.
t376f3374 = shellwing oturum günlüklerini bu klasörde tutar.

# shellwing copies your hosts, settings and vault from this folder, shellwing.app's. shellwing.app keeps them too.
tf6a02287 = shellwing host'larınızı, ayarlarınızı ve kasanızı bu klasörden, shellwing.app'inkinden kopyalar. shellwing.app de onları korur.

# Copied. Quit shellwing and open it again: it opens with the vault from shellwing.app.
t3d64bce0 = Kopyalandı. shellwing'den çıkıp yeniden açın: shellwing.app'in kasasıyla açılacak.

# Copied, without its key: quit shellwing and open it again, then open the vault with its passphrase or recovery key.
tc0528c95 = Anahtarı olmadan kopyalandı: shellwing'den çıkıp yeniden açın, ardından kasayı parola ifadesi veya kurtarma anahtarıyla açın.

# Over SSH only
t14e43465 = Yalnızca SSH üzerinden

# Snippets · {category}
t85f58d76 = Kod parçacıkları · { $category }

# Enter · Alt+Enter: {n} pane | Enter · Alt+Enter: {n} panes
t3bbceccc =
    { $n ->
        [one] Enter · Alt+Enter: { $n } bölme
       *[other] Enter · Alt+Enter: { $n } bölme
    }

# Snippet library…
tff254ce3 = Kod parçacığı kitaplığı…

# {n} ready command to add | {n} ready commands to add
t134e12f0 =
    { $n ->
        [one] Eklenecek { $n } hazır komut
       *[other] Eklenecek { $n } hazır komut
    }

# Open a tab first · Alt+Enter: add…
tcd0bb8f7 = Önce bir sekme açın · Alt+Enter: ekle…

# Enter types it · Alt+Enter: add…
t7556b445 = Enter yazar · Alt+Enter: ekle…

# Library · {tool}
t8f5c1ee7 = Kitaplık · { $tool }

# Open a tab first: a snippet runs in the focused pane.
t45260fd2 = Önce bir sekme açın: kod parçacığı odaktaki bölmede çalışır.

# in this pane
t57139bb8 = bu bölmede

# in {n} pane | in {n} panes
tca97c422 =
    { $n ->
        [one] { $n } bölmede
       *[other] { $n } bölmede
    }

# {snippet} · {panes} · {name} ({at} of {total})
t6748f755 = { $snippet } · { $panes } · { $name } ({ $at }/{ $total })

# Will run
teaaf5750 = Çalışacak

# An environment this needs was deleted: edit the snippet.
tb37e7456 = Bunun gerektirdiği bir ortam silindi: kod parçacığını düzenleyin.

# loaded: Enter loads it again
t1a97d76a = yüklendi: Enter yeniden yükler

# Split the tab first: there is one pane to type in.
t72699bd1 = Önce sekmeyi bölün: yazılacak yalnızca bir bölme var.

# Close the pane?
tf2b43783 = Bölme kapatılsın mı?

# The connection to {one} is open; closing ends it.
t7958d376 = { $one } ile bağlantı açık; kapatınca sona erer.

# {n} connection is open; closing ends it. | {n} connections are open; closing ends them.
tbac763bb =
    { $n ->
        [one] { $n } bağlantı açık; kapatınca sona erer.
       *[other] { $n } bağlantı açık; kapatınca hepsi sona erer.
    }

# Not allowed: {e}
t839d4e8b = İzin verilemedi: { $e }

# Cannot open a terminal: {e}
t3ffc1c98 = Terminal açılamıyor: { $e }

# shellwing cannot lock here: this system has no way to ask that it is you.
t222eeef4 = shellwing burada kilitlenemez: bu sistemde sizin olduğunuzu doğrulamanın bir yolu yok.

# A connection is open; quitting closes it.
tf3732b18 = Bir bağlantı açık; çıkınca kapanır.

# {n} connection is open; quitting closes it. | {n} connections are open; quitting closes them.
td41065cb =
    { $n ->
        [one] { $n } bağlantı açık; çıkınca kapanır.
       *[other] { $n } bağlantı açık; çıkınca hepsi kapanır.
    }

# Restart
t2f44ed8c = Yeniden başlat

# Restart to install the update?
tdab4b0cf = Güncellemeyi kurmak için yeniden başlatılsın mı?

# Quit shellwing?
tfa31f588 = shellwing'den çıkılsın mı?

# Syncing the notes before quitting…
tb66945de = Çıkmadan önce notlar eşitleniyor…

# Choose a host on the left to connect.
tf7759ebb = Bağlanmak için soldan bir ana makine seçin.

# Unlock the vault…
tdf659182 = Kasanın kilidini aç…

# Snippets, environments and config files are in it.
t1646a763 = Kod parçacıkları, ortamlar ve yapılandırma dosyaları onun içinde.

# Another tab to {title}
ta46c00f0 = { $title } için başka bir sekme

# Split right, to {title}
tef0930dc = Sağa böl: { $title }

# Split down, to {title}
tfe6ae2e4 = Aşağı böl: { $title }

# Close the tab
t1c6c1637 = Sekmeyi kapat

# Stop typing in every pane
tfa86f71a = Her bölmeye yazmayı durdur

# Type in every pane of this tab
t047bdf97 = Bu sekmenin her bölmesine yaz

# All {count} tabs, by host…
t4780291e = Tüm { $count } sekme, ana makineye göre…

# Find in {title}…
t9f86553f = { $title } içinde bul…

# Save the output of {title} as text…
t8947128e = { $title } çıktısını metin olarak kaydet…

# Save the output of {title} as HTML, with colors…
t1c2d8b8c = { $title } çıktısını renkli HTML olarak kaydet…

# Stop logging {title}
t87730020 = { $title } günlüğünü durdur

# Log {title} to a file
t2f1b2b25 = { $title } günlüğünü dosyaya yaz

# Hide the files
td567c539 = Dosyaları gizle

# Files on {title}
t13c5bc91 = { $title } üzerindeki dosyalar

# Forward a port through {title}…
t9f033387 = { $title } üzerinden port yönlendir…

# Unload environment: {names}
tbe80f7b5 = Ortamı boşalt: { $names }

# Run on hosts…
t8ceaeff0 = Ana makinelerde çalıştır…

# Change theme…
t85a401b4 = Temayı değiştir…

# Hide the host list
td7560c88 = Ana makine listesini gizle

# Show the host list
t4754a8f9 = Ana makine listesini göster

# Saved passwords and passphrases…
tdfc17c92 = Kayıtlı parolalar ve parola ifadeleri…

# Lock the vault
tc05449a1 = Kasayı kilitle

# Lock shellwing
ta4580143 = shellwing'i kilitle

# Sync now with {place}
t8aad97ad = { $place } ile şimdi eşitle

# Secrets to change in {name}…
t6dbdbc5f = { $name } koleksiyonunda değiştirilecek gizli bilgiler…

# Somebody who lost access could read them
t19bcc0de = Erişimini kaybeden biri bunları okuyabiliyordu

# Manage access to {name}…
t56bf0afe = { $name } koleksiyonuna erişimi yönet…

# Who may connect, edit or manage it
t63fb49f5 = Kimlerin bağlanabileceği, düzenleyebileceği veya yönetebileceği

# Give the key of {name}…
t57ffca8e = { $name } koleksiyonunun anahtarını ver…

# To the people granted it who wait for it
tee158d1d = Erişim verilmiş ve anahtarı bekleyen kişilere

# Sync passwords with a folder…
t74de6b57 = Parolaları bir klasörle eşitle…

# Sync passwords with a server…
tc73a9bf6 = Parolaları bir sunucuyla eşitle…

# Restart to install shellwing {version}
taadea299 = shellwing { $version } sürümünü kurmak için yeniden başlat

# shellwing {version} is out…
tab699ac8 = shellwing { $version } çıktı…

# Check for updates
t70ad7706 = Güncellemeleri denetle

# New group…
t2c0113fa = Yeni grup…

# Undo import from {app}
t971f8deb = { $app } uygulamasından içe aktarmayı geri al

# Edit host {name}…
te6b404e6 = { $name } ana makinesini düzenle…

# Edit hosts.toml
tbfa1762c = hosts.toml dosyasını düzenle

# Edit config.toml
tf108a14d = config.toml dosyasını düzenle

# No snippet for this host: add one in Settings › Snippets.
tdd2847bb = Bu ana makine için kod parçacığı yok: Ayarlar › Kod parçacıkları bölümünden bir tane ekleyin.

# No config file for this host: add one in Settings › Config files.
t4b38a37d = Bu ana makine için yapılandırma dosyası yok: Ayarlar › Yapılandırma dosyaları bölümünden bir tane ekleyin.

# No environment for this host: add one in Settings › Environments.
t1b95315b = Bu ana makine için ortam yok: Ayarlar › Ortamlar bölümünden bir tane ekleyin.

# This host uses the theme `{t}` from hosts.toml; change it there.
td55512c8 = Bu ana makine hosts.toml dosyasındaki `{ $t }` temasını kullanıyor; orada değiştirin.

# Synced {n} change from other devices. | Synced {n} changes from other devices.
tffe9e6a0 =
    { $n ->
        [one] Diğer cihazlardan { $n } değişiklik eşitlendi.
       *[other] Diğer cihazlardan { $n } değişiklik eşitlendi.
    }

# A note was changed on two devices: the other version is kept as {title}.
t9024ea9c = Bir not iki cihazda değiştirildi: diğer sürüm { $title } adıyla saklandı.

# {n} note was changed on two devices: the other version is kept beside it. | {n} notes were changed on two devices: the other versions are kept beside them.
tbe970732 =
    { $n ->
        [one] { $n } not iki cihazda değiştirildi: diğer sürüm yanında saklandı.
       *[other] { $n } not iki cihazda değiştirildi: diğer sürümler yanlarında saklandı.
    }

# Somebody lost access to {name}: its key is replaced. Change what they could read: Secrets to change in {name}, in the palette.
t6b22b8e8 = Biri { $name } koleksiyonuna erişimini kaybetti: anahtarı değiştirildi. Okuyabildiklerini değiştirin: { $name } koleksiyonunda değiştirilecek gizli bilgiler, palette.

# Somebody lost access to {name}: its key is replaced.
t189f91dc = Biri { $name } koleksiyonuna erişimini kaybetti: anahtarı değiştirildi.

# Another device started over at {place}: this device stopped syncing there. Connect again in Settings › Sync to join the vault there.
tc6181798 = Başka bir cihaz { $place } konumunda baştan başladı: bu cihaz oraya eşitlemeyi bıraktı. Oradaki kasaya katılmak için Ayarlar › Eşitleme bölümünden yeniden bağlanın.

# Sync: {e}
t8cb8c8c3 = Eşitleme: { $e }

# The other device refused to let this one in.
t1d4ed983 = Diğer cihaz bu cihazın katılmasını reddetti.

# No device let this one in within 10 minutes. Ask again, or use the recovery key.
t410f845d = 10 dakika içinde hiçbir cihaz bu cihazı kabul etmedi. Yeniden isteyin ya da kurtarma anahtarını kullanın.

# Pairing: {e}
te7df26f8 = Eşleştirme: { $e }

# Let {device} into this vault?
tfab743ab = { $device } bu kasaya alınsın mı?

# It gets everything the vault holds: passwords, keys, snippets and hosts. Approve only if {device} shows the code {code}.
tc6029096 = Kasadaki her şeyi alır: parolalar, anahtarlar, kod parçacıkları ve ana makineler. Yalnızca { $device } üzerinde { $code } kodu görünüyorsa onaylayın.

# Approve
te6edf55a = Onayla

# The vault is locked
t78b7a6ee = Kasa kilitli

# Its passphrase opens it, or its recovery key (13 groups of four). Esc leaves it locked: Unlock the vault, in the palette, asks again.
t5eb207c8 = Parola ifadesi ya da kurtarma anahtarı (dörderli 13 grup) onu açar. Esc kilitli bırakır: paletteki Kasanın kilidini aç komutu yeniden sorar.

# The system keychain lost the vault's key
t444b9525 = Sistem anahtar zinciri kasanın anahtarını kaybetti

# Its recovery key (13 groups of four) opens it, and puts the key back in the keychain.
ta628efeb = Kurtarma anahtarı (dörderli 13 grup) onu açar ve anahtarı anahtar zincirine geri koyar.

# {name} is asking
ta753cd6b = { $name } soruyor

# Or type the passphrase here.
tb78be92d = Ya da parola ifadesini buraya yazın.

# The vault's passphrase, or its recovery key
t81044cdb = Kasanın parola ifadesi ya da kurtarma anahtarı

# The recovery key
tbaa8dc18 = Kurtarma anahtarı

# The vault is open.
t3773d56a = Kasa açık.

# Not opened that way: {e}
t7693053c = Bu yolla açılmadı: { $e }

# Type it again
ta4c19926 = Yeniden yazın

# To be sure of it.
te7d01782 = Emin olmak için.

# There is no system keychain to keep the vault's key
t04970b55 = Kasanın anahtarını saklayacak bir sistem anahtar zinciri yok

# A passphrase keeps it instead: you type it when shellwing starts. At least {min} characters. Esc: no saved passwords, keys or sync this time.
t2fd0f1b3 = Onun yerine bir parola ifadesi korur: shellwing başlarken onu yazarsınız. En az { $min } karakter. Esc: bu sefer kayıtlı parola, anahtar ya da eşitleme olmaz.

# A passphrase for the vault
t25841dd8 = Kasa için bir parola ifadesi

# It opens the vault where the system keychain cannot. At least {min} characters.
tf7ebf632 = Sistem anahtar zincirinin açamadığı yerde kasayı açar. En az { $min } karakter.

# Easy to guess: strength {strength} of 4
tfef8d16e = Tahmin etmesi kolay: güç { $strength }/4

# Someone with this computer's files could find it and open the vault. Type it again to keep it, or type a stronger one instead: several unrelated words work well.
t1c53c624 = Bu bilgisayarın dosyalarını ele geçiren biri onu bulup kasayı açabilir. Korumak için yeniden yazın ya da yerine daha güçlü birini yazın: birbiriyle ilgisiz birkaç sözcük iyi sonuç verir.

# For this computer only
t74f54351 = Yalnızca bu bilgisayar için

# It keeps the vault's key here, and never leaves it. What syncs is sealed with other keys: the recovery key, and the sync passphrase if one is set.
t2b0ec831 = Kasanın anahtarını burada korur ve bu bilgisayardan hiç çıkmaz. Eşitlenenler başka anahtarlarla mühürlenir: kurtarma anahtarı ve ayarlandıysa eşitleme parola ifadesi.

# A passphrase
tf2500b30 = Bir parola ifadesi

# That does not open it: {e}.
tdcd34ef8 = Bu onu açmıyor: { $e }.

# The vault stays locked: {e}
t05ea3b39 = Kasa kilitli kalıyor: { $e }

# Too short: at least {min} characters.
tff7b3675 = Çok kısa: en az { $min } karakter.

# The two were not the same.
t60aece29 = İkisi aynı değildi.

# Recovery key
t02904a59 = Kurtarma anahtarı

# Enter copies
t4cc7b1ae = Enter kopyalar

# Write this key down and keep it safe.
t86925e9b = Bu anahtarı bir yere yazın ve güvende tutun.

# It opens the vault if the passphrase is forgotten; Settings › Vault shows it again.
t1de04861 = Parola ifadesi unutulursa kasayı açar; Ayarlar › Kasa onu yeniden gösterir.

# The vault is ready; its passphrase keeps it.
t41eb3235 = Kasa hazır; parola ifadesi onu korur.

# The passphrase opens the vault too now.
tb612b2c2 = Artık parola ifadesi de kasayı açar.

# No passphrase set: {e}
t41c038bf = Parola ifadesi ayarlanmadı: { $e }

# A passphrase that joins new devices
tde75a705 = Yeni cihazların katılması için bir parola ifadesi

# Typed on a new device that syncs the same folder, instead of the recovery key. Anyone who can read the folder can try to guess it: four or more unrelated words, at least {min} characters.
t703339bb = Aynı klasörü eşitleyen yeni bir cihazda, kurtarma anahtarı yerine yazılır. Klasörü okuyabilen herkes onu tahmin etmeye çalışabilir: birbiriyle ilgisiz dört veya daha fazla sözcük, en az { $min } karakter.

# A sync passphrase
ta0a73805 = Bir eşitleme parola ifadesi

# {place} lets a passphrase join its vault
t2ac4c55f = { $place }, kasasına parola ifadesiyle katılmaya izin veriyor

# The one set on a device that syncs (Settings › Sync). Secrets saved here are kept and merged.
t14a40721 = Eşitleme yapan bir cihazda ayarlanan (Ayarlar › Eşitleme). Burada kayıtlı gizli bilgiler korunur ve birleştirilir.

# The sync passphrase
t9fb2f5f5 = Eşitleme parola ifadesi

# Too easy to guess (strength {strength} of 4; 3 is needed). Several unrelated words work well.
tb51562c6 = Tahmin etmesi çok kolay (güç { $strength }/4; 3 gerekli). Birbiriyle ilgisiz birkaç sözcük iyi sonuç verir.

# Not set: this device does not sync.
t3aadb1e5 = Ayarlanmadı: bu cihaz eşitlenmiyor.

# Setting the sync passphrase…
tbf6d3ccf = Eşitleme parola ifadesi ayarlanıyor…

# New devices can join with the sync passphrase now.
t2bd178bc = Yeni cihazlar artık eşitleme parola ifadesiyle katılabilir.

# Not set: {e}
t8229a0e7 = Ayarlanmadı: { $e }

# Joining…
taa884c51 = Katılınıyor…

# Cannot join: {e}
t6d9d6813 = Katılınamıyor: { $e }

# Approve it on a device that syncs
t70c052c8 = Eşitleme yapan bir cihazda onaylayın

# That device asks whether to let this one in; you check both show the same code.
tb533a5e4 = O cihaz, bu cihazın alınıp alınmayacağını sorar; ikisinin de aynı kodu gösterdiğini siz denetlersiniz.

# Type the recovery key
te9ca27fa = Kurtarma anahtarını yazın

# The 13 groups of four from when syncing started.
t23f96b77 = Eşitleme başladığında verilen dörderli 13 grup.

# Type the sync passphrase
t8cd53b17 = Eşitleme parola ifadesini yazın

# The one a device that syncs set to let new devices join.
taf23bf2b = Eşitleme yapan bir cihazın, yeni cihazların katılması için ayarladığı.

# Start over here
taae11fcb = Burada baştan başla

# Delete the vault there, for every device, and sync this one instead.
t2f052f15 = Oradaki kasayı her cihaz için sil ve onun yerine bunu eşitle.

# {folder} holds a vault from another device: join it
t3ef84906 = { $folder } başka bir cihazın kasasını içeriyor: ona katılın

# It is deleted for every device. The devices that sync there stop syncing, and join the vault from here again. What each device holds stays on it.
t4724ef65 = Her cihaz için silinir. Oraya eşitleyen cihazlar eşitlemeyi bırakır ve kasaya buradan yeniden katılır. Her cihazdakiler o cihazda kalır.

# Delete and start over
t09c44b27 = Sil ve baştan başla

# Delete the vault at {place}?
tf1213c1e = { $place } konumundaki kasa silinsin mi?

# Starting over…
t977f653f = Baştan başlanıyor…

# Cannot sync: {e}
td3aecb42 = Eşitlenemiyor: { $e }

# Code {code}
t0e7c074b = Kod { $code }

# {device} asks whether to let this device in. Approve there if it shows this same code.
t24c15ff5 = { $device }, bu cihazın alınıp alınmayacağını soruyor. Aynı kodu gösteriyorsa orada onaylayın.

# Waiting for a device that syncs
t6e41520f = Eşitleme yapan bir cihaz bekleniyor

# Open shellwing on a device that syncs this folder: it asks whether to let this one in. Esc cancels.
ted2b04ee = Bu klasörü eşitleyen bir cihazda shellwing'i açın: bu cihazın alınıp alınmayacağını sorar. Esc iptal eder.

# Sync with this folder
t8eb0599a = Bu klasörle eşitle

# Cannot keep the password: {e}
tcf7fa2ce = Parola saklanamıyor: { $e }

# it is still opening
tdc19bf2a = hâlâ açılıyor

# Cannot sync: the vault: {why}.
tad5847da = Eşitlenemiyor: kasa: { $why }.

# This vault synced with another Microsoft account here
t2a5f6a77 = Bu kasa burada başka bir Microsoft hesabıyla eşitleniyordu

# Your devices sync through one Microsoft account's OneDrive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t09c91085 = Cihazlarınız tek bir Microsoft hesabının OneDrive'ı üzerinden eşitlenir. Daha önce kullandığınız hesabı kastettiyseniz onunla oturum açın; { $account } başka bir hesap ve diğer cihazlarınız orada değil.

# Not connected: another Microsoft account.
teaa1105d = Bağlanılmadı: başka bir Microsoft hesabı.

# This vault synced with another Dropbox account here
t6eac4fcd = Bu kasa burada başka bir Dropbox hesabıyla eşitleniyordu

# Your devices sync through one Dropbox account. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t6eefe9fd = Cihazlarınız tek bir Dropbox hesabı üzerinden eşitlenir. Daha önce kullandığınız hesabı kastettiyseniz onunla oturum açın; { $account } başka bir hesap ve diğer cihazlarınız orada değil.

# Not connected: another Dropbox account.
t50118333 = Bağlanılmadı: başka bir Dropbox hesabı.

# This vault synced with another Google account here
t034ab2ca = Bu kasa burada başka bir Google hesabıyla eşitleniyordu

# Your devices sync through one Google account's Drive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t081948c0 = Cihazlarınız tek bir Google hesabının Drive'ı üzerinden eşitlenir. Daha önce kullandığınız hesabı kastettiyseniz onunla oturum açın; { $account } başka bir hesap ve diğer cihazlarınız orada değil.

# Not connected: another Google account.
t49ca10e8 = Bağlanılmadı: başka bir Google hesabı.

# Use {account}
t6031bd93 = { $account } kullan

# Connecting to {place}…
tea99befd = { $place } ile bağlantı kuruluyor…

# What the vault keeps there is encrypted, but anyone can see how many hosts it holds and when your devices sync. A private repository is safer.
t5376e59a = Kasanın orada tuttukları şifrelidir, ancak kaç ana makine içerdiğini ve cihazlarınızın ne zaman eşitlendiğini herkes görebilir. Özel bir depo daha güvenlidir.

# Use another repository
tbbd1ade5 = Başka bir depo kullan

# Anyone can read this repository
t8df04abb = Bu depoyu herkes okuyabilir

# Not connected: anyone can read this repository.
t649a5b7d = Bağlanılmadı: bu depoyu herkes okuyabilir.

# Connecting…
t4d2cf951 = Bağlanılıyor…

# The vault: {why}.
t775cecf8 = Kasa: { $why }.

# Joined: this device syncs with {place}.
t8992145b = Katılındı: bu cihaz { $place } ile eşitleniyor.

# Cannot save where the vault syncs: {e}
t7eec807c = Kasanın eşitlendiği yer kaydedilemiyor: { $e }

# {folder} holds a vault from another device.
tccddb8cb = { $folder } başka bir cihazın kasasını içeriyor.

# Type its recovery key to share it. Secrets saved here are kept and merged.
t7915bff9 = Paylaşmak için kurtarma anahtarını yazın. Burada kayıtlı gizli bilgiler korunur ve birleştirilir.

# That recovery key does not open it.
t2418fa69 = Bu kurtarma anahtarı onu açmıyor.

# Check each group of four; letters and case do not need to be exact.
t6a984230 = Dörtlü grupların her birini denetleyin; harflerin ve büyük/küçük harflerin tam tutması gerekmez.

# Recovery key: XXXX-XXXX-…
t931d6f73 = Kurtarma anahtarı: XXXX-XXXX-…

# Connected
t7bf69370 = Bağlı

# Other hosts · connected first
t63758b2c = Diğer ana makineler · önce bağlı olanlar

# Install {key} on…
t80b2a794 = { $key } anahtarını şuraya kur…

# {key} goes on here once connected.
t02f786c3 = { $key }, bağlanınca buraya kurulur.

# no config directory
t33e2c7cb = yapılandırma dizini yok

# {host} signs in with {key} from now on.
t054dfae0 = { $host } üzerinde bundan sonra { $key } ile giriş yapılır.

# Cannot edit hosts.toml: {e}
t917924da = hosts.toml düzenlenemiyor: { $e }

# Saved {name}.
t966c9f6d = { $name } kaydedildi.

# Collections need syncing with a shellwing server.
t2c569ab8 = Koleksiyonların bir shellwing sunucusuyla eşitlenmesi gerekir.

# Cannot list who waits: {e}
t27666c65 = Bekleyenler listelenemiyor: { $e }

# Fingerprint {fingerprint}: compare it with the one on their Profile page, then give.
te5720513 = Parmak izi { $fingerprint }: Profil sayfalarındakiyle karşılaştırın, sonra anahtarı verin.

# Suspended in the organization: they can have it once they are back.
t52d41370 = Kuruluşta askıya alınmış: geri döndüğünde alabilir.

# Has no encryption key yet: they sync the shellwing app with the server once.
t7c7319f3 = Henüz şifreleme anahtarı yok: shellwing uygulamasını sunucuyla bir kez eşitlemesi gerekir.

# Everybody with access holds the key.
td9e661ee = Erişimi olan herkeste anahtar var.

# Give the key of {name} to whom?
t2cdda213 = { $name } koleksiyonunun anahtarı kime verilsin?

# Cannot read who has access: {e}
t5566362d = Kimin erişimi olduğu okunamıyor: { $e }

# {permission}, a group
t7a59c6dc = { $permission }, bir grup

# Grant somebody…
td007775d = Birine erişim ver…

# A person or a group of the organization
tf1974207 = Kuruluştan bir kişi veya grup

# Who has access to {name}
t7a73df49 = { $name } koleksiyonuna erişimi olanlar

# Owner: has Manage already
t430fba35 = Sahip: zaten Yönet izni var

# Suspended: has it once active again
td816223c = Askıya alınmış: yeniden etkin olduğunda erişim alır

# A group: everybody in it
t185fe798 = Bir grup: içindeki herkes

# Everybody of the organization has access already.
t65fbe8e5 = Kuruluştaki herkesin zaten erişimi var.

# Grant {name} to whom?
tc1a460bb = { $name } koleksiyonuna erişim kime verilsin?

# {detail} · now
t9ca9aebd = { $detail } · şu anki

# Take access away
t095b309e = Erişimi kaldır

# The collection gets a new key, which they never have
tf16d52b6 = Koleksiyon, onun asla sahip olmayacağı yeni bir anahtar alır

# What may {who} do in {name}?
tcfce5912 = { $who }, { $name } koleksiyonunda ne yapabilir?

# {who} no longer has access to {name}.
tc39eb663 = { $who } artık { $name } koleksiyonuna erişemiyor.

# {who} has {permission} on {name} now.
tf84e42da = { $who } artık { $name } koleksiyonunda { $permission } iznine sahip.

# {who} has {permission} on {name}. Give them its key once they wait for it: Give the key of {name}, in the palette.
t73393a50 = { $who }, { $name } koleksiyonunda { $permission } iznine sahip. Anahtarı beklediğinde verin: { $name } koleksiyonunun anahtarını ver, palette.

# Access was not changed: {e}
tdf3aeb2c = Erişim değiştirilemedi: { $e }

# All changed: take this list away
tc0346301 = Hepsi değiştirildi: bu listeyi kaldır

# Change each where it is used, then here in the collection.
t4e94b74c = Her birini kullanıldığı yerde, sonra burada, koleksiyonda değiştirin.

# Somebody who lost access to {name} could read these: change them
t4bd96d3f = { $name } koleksiyonuna erişimini kaybeden biri bunları okuyabiliyordu: değiştirin

# {name} has the key of {collection} now.
t4dd83f7b = { $name } artık { $collection } koleksiyonunun anahtarına sahip.

# The key was not given: {e}
t9260982f = Anahtar verilemedi: { $e }

# Saved the group {name}.
t58507cbd = { $name } grubu kaydedildi.

# Deleted the group {name}.
t2dbe70db = { $name } grubu silindi.

# Imported {n} host from {app}. | Imported {n} hosts from {app}.
t57e0e370 =
    { $n ->
        [one] { $app } uygulamasından { $n } ana makine içe aktarıldı.
       *[other] { $app } uygulamasından { $n } ana makine içe aktarıldı.
    }

# {n} left out. | {n} left out.
t96ae7881 =
    { $n ->
        [one] { $n } tanesi atlandı.
       *[other] { $n } tanesi atlandı.
    }

# The palette can undo it.
t21bfdf84 = Palet bunu geri alabilir.

# The import from {app} is undone.
t5f37b9b7 = { $app } uygulamasından içe aktarma geri alındı.

# Session logs need Plus.
t02e04eec = Oturum günlükleri için Plus gerekir.

# Port 8080 here reaches localhost:80 as the server sees it.
t51796bc3 = Buradaki 8080 portu, sunucunun gördüğü localhost:80 adresine ulaşır.

# Port 9000 on the server reaches localhost:3000 here.
t79226dc9 = Sunucudaki 9000 portu, buradaki localhost:3000 adresine ulaşır.

# A SOCKS proxy on port 1080 here; connections go out from the server.
t8be5905e = Burada 1080 portunda bir SOCKS proxy; bağlantılar sunucudan çıkar.

# For this tab, until it is closed
tfe049b9e = Bu sekme için, kapatılana kadar

# To forward on every connection, add it to the host's forward list in hosts.toml.
te97c1f00 = Her bağlantıda yönlendirmek için hosts.toml içinde ana makinenin forward listesine ekleyin.

# Syncing. Write this key down and keep it safe.
t967ce868 = Eşitleniyor. Bu anahtarı bir yere yazın ve güvende tutun.

# The key of the synced vault.
te0a56fe7 = Eşitlenen kasanın anahtarı.

# Another device needs it to join; it also opens the vault if this device is lost.
ta32e11fd = Başka bir cihazın katılması için gerekir; bu cihaz kaybolursa kasayı da açar.

# the vault is still opening
t0cf7277a = kasa hâlâ açılıyor

# No saved passwords: {why}.
tf97d3647 = Kayıtlı parola yok: { $why }.

# Password for {target}
t2cd4c302 = { $target } için parola

# Enter to forget
t7512451f = Unutmak için Enter

# Passphrase of {key_path}
t328fcceb = { $key_path } anahtarının parola ifadesi

# Cannot read the vault: {e}
taee646ba = Kasa okunamıyor: { $e }

# Nothing saved yet: after a password works, the pane offers to save it.
t586cd916 = Henüz kayıtlı bir şey yok: bir parola işe yaradıktan sonra bölme onu kaydetmeyi önerir.

# Pairing cancelled.
t9bf01ace = Eşleştirme iptal edildi.

# Cannot take the list away: {e}
t65900621 = Liste kaldırılamıyor: { $e }

# Forgotten.
te8ff7bb9 = Unutuldu.

# Theme: {name}
ted8446cd = Tema: { $name }

# Cannot read the key: {e}
t744465b3 = Anahtar okunamıyor: { $e }

# the system keychain does not hold the vault's key: without a passphrase, only the recovery key would open it
td554dbfe = sistem anahtar zinciri kasanın anahtarını tutmuyor: parola ifadesi olmadan onu yalnızca kurtarma anahtarı açabilir

# The vault opens with the system keychain alone now.
t5426fdee = Kasa artık yalnızca sistem anahtar zinciriyle açılır.

# Passphrase kept: {e}.
tcc4fe4d2 = Parola ifadesi korundu: { $e }.

# Presence
t834965a4 = Kimlik doğrulama

# {name} opens the vault now, as its passphrase does.
t30f109d1 = Artık { $name }, parola ifadesi gibi kasayı açar.

# {name} no longer opens the vault.
t92f8fdac = { $name } artık kasayı açmıyor.

# The vault is locked.
tc91b8040 = Kasa kilitlendi.

# The vault cannot lock: the system keychain opens it, or it has no passphrase.
t2e6801fd = Kasa kilitlenemez: sistem anahtar zinciri onu açıyor ya da parola ifadesi yok.

# The vault's key is out of the system keychain: each start asks for the passphrase.
tc8dd0fb9 = Kasanın anahtarı sistem anahtar zincirinden çıkarıldı: her başlangıçta parola ifadesi sorulur.

# The key stays in the keychain: {e}.
tdbb24cfc = Anahtar, anahtar zincirinde kalıyor: { $e }.

# New devices join with the recovery key, or by approving them.
t4b5eba19 = Yeni cihazlar kurtarma anahtarıyla ya da onaylanarak katılır.

# Not stopped: {e}
t3ea0b584 = Durdurulmadı: { $e }

# The system keychain keeps the vault's key now.
tbdfd4327 = Kasanın anahtarı artık sistem anahtar zincirinde.

# Stopped syncing. What is there and the secrets here are kept.
t4ba0ed42 = Eşitleme durduruldu. Oradakiler ve buradaki gizli bilgiler korunur.

# Cannot create the file: {e}
te92446ce = Dosya oluşturulamıyor: { $e }

# No config directory.
t16df9b1f = Yapılandırma dizini yok.

# The vault locked: {n} minute without use. | The vault locked: {n} minutes without use.
t9abc648a =
    { $n ->
        [one] Kasa kilitlendi: { $n } dakika kullanılmadı.
       *[other] Kasa kilitlendi: { $n } dakika kullanılmadı.
    }

# Passwords cannot be saved: {p}
t1ce3459e = Parolalar kaydedilemiyor: { $p }

# this computer
t7d16e2ca = bu bilgisayar

# Local terminal
t50537e20 = Yerel terminal

# Typing goes to {listening} of {n} pane. Click a pane's badge to leave it out or bring it back. | Typing goes to {listening} of {n} panes. Click a pane's badge to leave it out or bring it back.
t3023d2ae =
    { $n ->
        [one] Yazılanlar { $n } bölmeden { $listening } tanesine gider. Bir bölmeyi hariç tutmak ya da geri almak için rozetine tıklayın.
       *[other] Yazılanlar { $n } bölmeden { $listening } tanesine gider. Bir bölmeyi hariç tutmak ya da geri almak için rozetine tıklayın.
    }

# Stop ({keys})
t6ae11828 = Durdur ({ $keys })

# This computer
tfa0d176a = Bu bilgisayar

# Favorites
t7c2c53ba = Sık kullanılanlar

# read only
t0d7ec241 = salt okunur

# waiting for its key
tb827ed42 = anahtarını bekliyor

# Shared · {org}
t280d0e57 = Paylaşılan · { $org }

# Shared
teb0bbef4 = Paylaşılan

# find a host, connect, run an action
t4b795631 = ana makine bul, bağlan, eylem çalıştır

# a new tab
t8ed35e75 = yeni sekme

# close the tab
teb891a97 = sekmeyi kapat

# next tab
ta7702de7 = sonraki sekme

# go to a tab
tf70ede40 = sekmeye git

# show or hide the host list
t9489dcc2 = ana makine listesini göster/gizle

# Choose a host on the left to connect
t8354c717 = Bağlanmak için soldan bir ana makine seçin

# or press {keys} to find one, or to connect to user@host
t4f67c373 = ya da birini bulmak veya user@host adresine bağlanmak için { $keys } tuşlarına basın

# Added by {client}, {date}
t54bde893 = { $client } ekledi, { $date }

# Connects to its hosts; cannot change them
t316bd4ec = Ana makinelerine bağlanır; onları değiştiremez

# Changes its hosts
t8d9014d3 = Ana makinelerini değiştirir

# Manage
td7aff116 = Yönet

# Edits, grants access and gives the key
t7c52884e = Düzenler, erişim verir ve anahtarı verir

# Shared in {org}: everybody granted it sees its hosts, end-to-end encrypted.
t2b0a441e = { $org } içinde paylaşılıyor: erişim verilen herkes ana makinelerini görür, uçtan uca şifreli.

# Shared in an organization: everybody granted it sees its hosts, end-to-end encrypted.
tb7742f20 = Bir kuruluşta paylaşılıyor: erişim verilen herkes ana makinelerini görür, uçtan uca şifreli.

# Runs a command on this computer to connect: {command}
tb315c6bd = Bağlanmak için bu bilgisayarda bir komut çalıştırır: { $command }

# Goes through {hosts} first, as this computer knows them
t819b0018 = Önce { $hosts } üzerinden geçer, bu bilgisayarın bildiği şekliyle

# Forwards ports: {forward}
tde2adb5a = Bağlantı noktalarını yönlendirir: { $forward }

# Lets the host use your ssh-agent while connected
t848bef88 = Bağlıyken ana makinenin ssh-agent'ınızı kullanmasına izin verir

# Lets its programs open windows here and read your keyboard (trusted X11)
ted3d4c0e = Programlarının burada pencere açmasına ve klavyenizi okumasına izin verir (güvenilir X11)

# Lets its programs open windows here (X11)
t7d003faa = Programlarının burada pencere açmasına izin verir (X11)

# Takes the host's key the first time without asking you
tbda4f1d9 = Ana makinenin anahtarını ilk seferde size sormadan kabul eder

# Types a command into its shell once connected: {command}
t0a40f947 = Bağlandıktan sonra kabuğuna bir komut yazar: { $command }

# Name: another host has this name.
tcf956656 = Ad: başka bir ana makine bu adı kullanıyor.

# Alias: another host uses this.
t6d4194b8 = Takma ad: başka bir ana makine bunu kullanıyor.

# The command is {size} KB; {max} KB at most.
ta78b9fbd = Komut { $size } KB; en fazla { $max } KB olabilir.

# {name}: a name takes {max} characters at most.
t190cce46 = { $name }: bir ad en fazla { $max } karakter olabilir.

# {name} is {size} KB; a value takes {max} KB at most.
t8a0064ca = { $name }: { $size } KB; bir değer en fazla { $max } KB olabilir.

# {count} variables; {max} at most.
t1c9f770c = { $count } değişken; en fazla { $max } olabilir.

# The variables come to {size} KB; {max} KB at most.
tdbf76954 = Değişkenler toplam { $size } KB; en fazla { $max } KB olabilir.

# The file is {size} KB; {max} KB at most.
tf2bc7ef2 = Dosya { $size } KB; en fazla { $max } KB olabilir.

# The note is {size} KB; {max} KB at most.
td5e1ea7c = Not { $size } KB; en fazla { $max } KB olabilir.

# The image is {size} KB; {max} KB at most.
t7bb41ed9 = Görsel { $size } KB; en fazla { $max } KB olabilir.

# The note's images come to {size} MB; {max} MB at most.
t085c57f3 = Notun görselleri toplam { $size } MB; en fazla { $max } MB olabilir.

# Not an image that can be kept: a PNG or a JPEG.
tccae79a4 = Saklanabilecek bir görsel değil: PNG veya JPEG olmalı.

# The shell did not take the variables: it is not at its prompt, or not a POSIX shell (sh, bash, zsh).
ta1a9b215 = Kabuk değişkenleri almadı: istem satırında değil ya da bir POSIX kabuğu değil (sh, bash, zsh).

# It has no variables.
t0993a534 = Hiç değişkeni yok.

# With the ones loaded, that comes to {size} KB; a shell takes {max} KB at most: unload one first.
t3883bd87 = Yüklü olanlarla birlikte toplam { $size } KB; bir kabuk en fazla { $max } KB alır: önce birini boşaltın.

# Server
t6d7302f2 = Sunucu

# Database
tf09430d8 = Veritabanı

# Web
t72645431 = Web

# Container
tb23d4718 = Konteyner

# Firewall
tce907b11 = Güvenlik duvarı

# Router
t922ed124 = Yönlendirici

# Storage
t34eddf06 = Depolama

# Home network
t674f73a8 = Ev ağı

# Compute
t5bc0161a = Hesaplama

# Mail
t53707c4e = E-posta

# Desktop
t64215c53 = Masaüstü

# Bastion
tad4e4b8f = Bastion

# Test
t2ffcbe05 = Test

# Sync through a folder, WebDAV, S3, Git or a shellwing server; up to {count} hosts given to AI.
tdb330614 = Bir klasör, WebDAV, S3, Git veya bir shellwing sunucusu üzerinden eşitleme; AI için en fazla { $count } ana makine.

# Sync through Google Drive, OneDrive, iCloud and Dropbox too, and AI and session logs without limits.
t6ac3c7f4 = Google Drive, OneDrive, iCloud ve Dropbox üzerinden de eşitleme; AI ve oturum günlükleri sınırsız.

# Plus, with shellwing cloud.
tec960429 = Plus'taki her şey, artı shellwing cloud.

# Pro for an organization, by the person.
td589724e = Kuruluşlar için Pro, kişi başına.

# Trial, until {day}
te47bf0ad = Deneme, { $day } tarihine kadar

# Until {day}
t78539927 = { $day } tarihine kadar

# Ended {day}: it keeps working until {until}.
taa03ef53 = { $day } tarihinde sona erdi: { $until } tarihine kadar çalışmaya devam eder.

# Ended {day}: Free since {since}.
t2339fb55 = { $day } tarihinde sona erdi: { $since } tarihinden beri Free.

# This is not a valid shellwing license key.
tb120175c = Bu geçerli bir shellwing lisans anahtarı değil.

# this device syncs with no shellwing server: connect one in Settings › Sync
t10561845 = bu cihaz hiçbir shellwing sunucusuyla eşitlenmiyor: Ayarlar › Eşitleme bölümünden birini bağlayın

# this device is not signed in to the server: connect again in Settings › Sync
t0ce953a7 = bu cihaz sunucuda oturum açmamış: Ayarlar › Eşitleme bölümünden yeniden bağlanın

# every host
t444612de = tüm ana makineler

# changes arrive at once
tef9f1437 = değişiklikler hemen gelir

# connecting; checked every minute meanwhile
t58ac831c = bağlanıyor; bu arada her dakika denetleniyor

# checked every 30 seconds while open
t2933ae50 = açıkken her 30 saniyede bir denetlenir

# busy; checked again in {n} minute | busy; checked again in {n} minutes
tb198727a =
    { $n ->
        [one] meşgul; { $n } dakika sonra yeniden denetlenecek
       *[other] meşgul; { $n } dakika sonra yeniden denetlenecek
    }

# checked every minute
tb90fdfdb = her dakika denetlenir

# its password is not saved on this device: connect again in Settings › Sync
td2fdfc60 = parolası bu cihazda kayıtlı değil: Ayarlar › Eşitleme bölümünden yeniden bağlanın

# {title} (from {device})
t63a0d436 = { $title } ({ $device } cihazından)

# {title} (from another device)
t0e55da75 = { $title } (başka bir cihazdan)

# hosts not synced: {e}
te7d5212e = ana makineler eşitlenmedi: { $e }

# settings not synced: {e}
tf8592ea2 = ayarlar eşitlenmedi: { $e }

# settings not written: {e}
t60f438b7 = ayarlar yazılmadı: { $e }

# hosts not written: {e}
t00f3a4eb = ana makineler yazılmadı: { $e }

# Where it goes: a file's path from / or from ~/, such as ~/.kube/config.
t37ca034c = Konumu: / veya ~/ ile başlayan bir dosya yolu, örneğin ~/.kube/config.

# Nothing is at {path}.
ta5cf42ea = { $path } konumunda bir şey yok.

# This host is not one of yours to change.
t0f1f752a = Bu ana makine sizin değil; değiştiremezsiniz.

# This host runs a command after connecting: add tmux to it in the host's settings.
t0885207b = Bu ana makine bağlandıktan sonra bir komut çalıştırıyor: ana makinenin ayarlarında bu komuta tmux ekleyin.

# They do not wait for its key any more.
tf982de37 = Artık anahtarı beklemiyor.

# Address: an address is needed.
t3f9c8dd7 = Adres: bir adres gerekli.

# Address: no spaces.
t1a9d2c69 = Adres: boşluk olmamalı.

# Alias: no spaces.
t240468fd = Takma ad: boşluk olmamalı.

# Port: 1 to 65535.
t48e7bff2 = Port: 1 ile 65535 arası.

# User: no spaces.
t7b146164 = Kullanıcı: boşluk olmamalı.

# Key: choose a key.
t96503d0f = Anahtar: bir anahtar seçin.

# Keepalive: seconds, 0 to 3600 (0: none).
t868fa0cd = Keepalive: saniye, 0 ile 3600 arası (0: yok).

# Jump: a host cannot jump through itself.
tf5b576a7 = Atlama: bir ana makine kendi üzerinden atlayamaz.

# Forward {forward}: {e}
t575e8c34 = Yönlendirme { $forward }: { $e }

# the password for {target}
t33a923dd = { $target } için parola

# the passphrase of {path}
t847f4536 = { $path } anahtarının parola ifadesi

# A full-screen program is running: leave it, then try again.
t1dca493f = Tam ekran bir program çalışıyor: ondan çıkın, sonra yeniden deneyin.

# iCloud did not send a sign-in back: sign in again.
t74f14cc8 = iCloud oturum açmayı geri göndermedi: yeniden oturum açın.

# Another device started over at {place}: this phone stopped syncing there. Connect again to join the vault there.
tcf615a6b = Başka bir cihaz { $place } konumunda baştan başladı: bu telefon oraya eşitlemeyi bıraktı. Oradaki kasaya katılmak için yeniden bağlanın.

# iCloud is not available here.
t7f6937e9 = iCloud burada kullanılamıyor.

# The vault is locked: open it in Settings, under Vault.
t7c6654d9 = Kasa kilitli: Ayarlar'da, Kasa bölümünden açın.

# A native SSH client for iPhone, iPad, Android, Linux, macOS and Windows.
tbe5acf9e = iPhone, iPad, Android, Linux, macOS ve Windows için yerel bir SSH istemcisi.

# Copied
t8dc21305 = Kopyalandı

# Unlock shellwing
t25d6e4bc = shellwing'in kilidini aç

# {biometry} or your passcode unlocks it.
t22b7de26 = Kilidi { $biometry } ya da cihaz parolanız açar.

# Your passcode unlocks it.
t22c93782 = Kilidi cihaz parolanız açar.

# {n} session stays connected underneath. | {n} sessions stay connected underneath.
t8f2f0709 =
    { $n ->
        [one] { $n } oturum arka planda bağlı kalıyor.
       *[other] { $n } oturum arka planda bağlı kalıyor.
    }

# iCloud is restricted on this device.
tbb1215bb = iCloud bu aygıtta kısıtlı.

# iCloud is not available right now: check that you are signed in, in the Settings app.
t5bc6f50e = iCloud şu anda kullanılamıyor: Ayarlar uygulamasında oturum açık mı, bakın.

# This device is not signed in to iCloud: sign in in the Settings app, then try again.
t5e3a886e = Bu aygıt iCloud'da oturum açmamış: Ayarlar uygulamasında oturum açın, sonra yeniden deneyin.

# No config files yet: files kept in the vault (a kubeconfig, an .npmrc), placed on a host from a session.
t773e80be = Henüz yapılandırma dosyası yok: kasada saklanan (kubeconfig, .npmrc gibi) ve bir oturumdan ana makineye yerleştirilen dosyalar.

# stays
t6210bca9 = kalıcı

# Placed to stay
t326d488a = Kalıcı olarak yerleştirildi

# Placed, it stays when the session ends.
t596dc3ba = Yerleştirildikten sonra oturum bitince de kalır.

# Placed, it is taken away when the session ends.
tcb169849 = Yerleştirildikten sonra oturum bitince kaldırılır.

# Binary, {size}: kept as it is.
td3506722 = İkili, { $size }: olduğu gibi saklanır.

# Replace from Files…
t910b03ca = Dosyalar'dan değiştir…

# Only a text file can be imported here.
t94955dee = Buraya yalnızca metin dosyası aktarılabilir.

# Permissions: three digits from 0 to 7, such as 600.
tad710134 = İzinler: 0 ile 7 arası üç basamak, örneğin 600.

# No config files for this host. Keep them in Library › Files.
t31aa06de = Bu ana makine için yapılandırma dosyası yok. Onları Kitaplık › Dosyalar bölümünde saklayın.

# Place a config file
t2bd139bb = Yapılandırma dosyası yerleştir

# Replace the one placed until the session ends
t72427900 = Yerleştirileni oturum bitene kadar değiştir

# Place it until the session ends
tf442be28 = Oturum bitene kadar yerleştir

# Replace it until the session ends
t96406163 = Oturum bitene kadar değiştir

# Cannot place {name}: {error}
t816e11b0 = { $name } yerleştirilemiyor: { $error }

# {name} is at {path} until the session ends.
t10182ed5 = { $name }, oturum bitene kadar { $path } konumunda.

# {name} is at {path}.
t3b2e2230 = { $name }, { $path } konumunda.

# If the vault syncs, it goes from your other devices too.
t3c800198 = Kasa eşitleniyorsa diğer cihazlarınızdan da silinir.

# The folder and everything in it are deleted on {host}.
t200fdede = Klasör ve içindeki her şey { $host } üzerinde silinir.

# It is deleted on {host}.
td57ed776 = { $host } üzerinde silinir.

# Upload from Files…
t3efaa7bd = Dosyalar'dan yükle…

# Hidden files
t3f0de492 = Gizli dosyalar

# Add
t9dc3aa14 = Ekle

# Make
t486bedcf = Oluştur

# Download the folder
t1c6b8ca2 = Klasörü indir

# Keep in the vault
t08dcb490 = Kasada sakla

# Copy the path
t095d064e = Yolu kopyala

# A name without /, please.
t7055c52a = Lütfen / içermeyen bir ad girin.

# Making {name}…
t431597d3 = { $name } oluşturuluyor…

# Renaming…
t87125000 = Yeniden adlandırılıyor…

# Deleting {name}…
ta17d02e6 = { $name } siliniyor…

# {name} deleted.
tf36570a5 = { $name } silindi.

# Downloading {name}…
t49917320 = { $name } indiriliyor…

# Opening {name}…
t24b03450 = { $name } açılıyor…

# Uploading {name}…
t763593ef = { $name } yükleniyor…

# Uploading {n} item… | Uploading {n} items…
t4d21b20c =
    { $n ->
        [one] { $n } öğe yükleniyor…
       *[other] { $n } öğe yükleniyor…
    }

# {name} uploaded.
t0b81da1e = { $name } yüklendi.

# {n} item uploaded. | {n} items uploaded.
tbf7cc840 =
    { $n ->
        [one] { $n } öğe yüklendi.
       *[other] { $n } öğe yüklendi.
    }

# Keeping {name}…
tbb0f5ffb = { $name } saklanıyor…

# {name} is in the vault: Library › Files.
t71be4d4c = { $name } kasada: Kitaplık › Dosyalar.

# {path} changed on {host} since it was opened.
ta4924204 = { $path }, açıldıktan sonra { $host } üzerinde değişti.

# Replace it with this
tf329d9b0 = Bununla değiştir

# Not saved: {error}
t2fe29775 = Kaydedilmedi: { $error }

# A host's own theme wins over its group's. Choose the group in a host's editor to put the host in it.
t3ff468c2 = Bir ana makinenin kendi teması, grubunun temasından önceliklidir. Ana makineyi bir gruba koymak için ana makinenin düzenleyicisinde grubu seçin.

# Delete {group}?
t6801beba = { $group } silinsin mi?

# Delete {group}? Its {n} host stays, in no group. | Delete {group}? Its {n} hosts stay, in no group.
t8d5eff39 =
    { $n ->
        [one] { $group } silinsin mi? İçindeki { $n } ana makine grupsuz olarak kalır.
       *[other] { $group } silinsin mi? İçindeki { $n } ana makine grupsuz olarak kalır.
    }

# No color
te96206b1 = Renk yok

# as the server says
ta204abe7 = sunucunun dediği gibi

# Alias
t22e1f2f7 = Takma ad

# Make a key for this host
tfc47113a = Bu ana makine için anahtar oluştur

# Make a key for {host}
tc4091336 = { $host } için anahtar oluştur

# {name} is new: the host does not have it yet. Connect once another way (a password), then install it from the session's menu.
t14c6a565 = { $name } yeni: ana makinede henüz yok. Bir kez başka bir yolla (parola ile) bağlanın, ardından oturumun menüsünden kurun.

# Tries the keys in the vault, then asks for a password, like ssh.
t4c5dd8b2 = ssh gibi önce kasadaki anahtarları dener, sonra parola sorar.

# A key file of another device: this phone signs in with the vault's keys.
t85abc601 = Başka bir cihazın anahtar dosyası: bu telefon kasadaki anahtarlarla giriş yapar.

# Uses the keys in an ssh-agent: a desktop's; a phone has none.
t4b96b415 = Bir ssh-agent içindeki anahtarları kullanır: masaüstündekini; telefonda ssh-agent yoktur.

# Add a jump
t16c79e2d = Atlama ekle

# Straight to the host. A jump goes through another host first (a bastion).
t31e98c98 = Doğrudan ana makineye. Atlama önce başka bir ana makineden (bastion) geçer.

# Favorite: listed first
t7bd2a9c8 = Sık kullanılan: önce listelenir

# Keep the shell on the host (tmux)
ta3e2fb16 = Kabuğu ana makinede tut (tmux)

# In tmux, a connection made again finds the same shell, its programs still running: the phone may lose it in the background. tmux has to be on the host; without it, the shell is as usual.
t6b4d9cba = tmux içinde, yeniden kurulan bağlantı aynı kabuğu, programları hâlâ çalışır hâlde bulur: telefon arka planda bağlantıyı kaybedebilir. tmux ana makinede kurulu olmalıdır; yoksa kabuk her zamanki gibidir.

# Host keys
t2f5a3205 = Ana makine anahtarları

# As in Settings
t46210079 = Ayarlar'daki gibi

# Accept new ones
tc99d0b88 = Yenileri kabul et

# Known ones only
t2234971d = Yalnızca bilinenler

# Keepalive (s)
t13e524f5 = Keepalive (sn)

# as in Settings
tf8e77e19 = Ayarlar'daki gibi

# Another session
t4d6f66b8 = Başka bir oturum

# Edit {name}
t4688b082 = Düzenle: { $name }

# Waiting for somebody who manages it to give you its key.
t42b71640 = Koleksiyonu yöneten birinin anahtarını size vermesi bekleniyor.

# Add a host
t38d39c8f = Ana makine ekle

# A collection has a new key
t0dc9c1a6 = Bir koleksiyonun yeni anahtarı var

# Somebody lost access to {name}: its key is replaced. Change what they could read: they are listed above your hosts.
t4672bd05 = Biri { $name } koleksiyonuna erişimini kaybetti: anahtarı değiştirildi. Okuyabildiklerini değiştirin: ana makinelerinizin üstünde listelenir.

# Add one with +, or sync the hosts of your other devices.
tceb03600 = + ile bir tane ekleyin ya da diğer cihazlarınızın ana makinelerini eşitleyin.

# Give
t1978793c = Ver

# Give the key to {name}?
t51bb693b = Anahtar { $name } kişisine verilsin mi?

# Permission
t9bc44a22 = İzin

# Access saved. Anybody newly granted waits for the key: give it from the key button.
tffdfd275 = Erişim kaydedildi. Yeni erişim verilen herkes anahtarı bekler: anahtar düğmesinden verin.

# Access saved.
t59c55f0a = Erişim kaydedildi.

# The connection was lost: the shell it opened again is a new one, and what ran in the old one has stopped.
tdd6ae665 = Bağlantı koptu: yeniden açılan kabuk yeni bir kabuk ve eskisinde çalışanlar durdu.

# Turn it on for this host
tc65b7761 = Bu ana makine için aç

# On {host}, with its package manager:
t835c083f = { $host } üzerinde, paket yöneticisiyle:

# On the host, as its system installs it:
t8201e0c7 = Ana makinede, sisteminin kurduğu şekilde:

# Type it into the shell
t6e43a7cd = Kabuğa yaz

# Type the first one into the shell
ta492c163 = İlkini kabuğa yaz

# Typed into the shell: press Enter to run it.
td263f566 = Kabuğa yazıldı: çalıştırmak için Enter'a basın.

# Install tmux
tb7e0554e = tmux'u kur

# Or another program
tffd505cb = Ya da başka bir program

# Put its command in the host's Run after connecting.
t90547ea2 = Komutunu ana makinenin "Bağlandıktan sonra çalıştır" ayarına koyar.

# Don't suggest it for this host
t7fbbe969 = Bu ana makine için önerme

# From the next connection, {host} opens in tmux.
t79539125 = Sonraki bağlantıdan itibaren { $host } tmux içinde açılır.

# the Keychain said {status}
tc1738579 = Anahtar Zinciri yanıtı: { $status }

# Envs
tf645a165 = Ortamlar

# Part
te3596034 = Bölüm

# Library
ta8532270 = Kitaplık

# No snippets yet. Make one with +, or sync those of your other devices.
tf81b77f9 = Henüz kod parçacığı yok. + ile bir tane oluşturun ya da diğer cihazlarınızdakileri eşitleyin.

# No snippets for this host.
tbf3767c5 = Bu ana makine için kod parçacığı yok.

# Browse the snippet library
t63787b2e = Kod parçacığı kitaplığına göz at

# Filter snippets
tbb9b10c7 = Kod parçacıklarını filtrele

# Offered
t2bd643c4 = Sunulduğu yer

# Everywhere
t327a596f = Her yerde

# Group: {group}
t0d904ce9 = Grup: { $group }

# Host: {host}
t3fb3f6b3 = Ana makine: { $host }

# Press Enter after it
te4ce8331 = Ardından Enter'a bas

# Command
tc67c8f52 = Komut

# {{name}} asks for a value when it runs; {{host}}, {{user}} and {{address}} come from the session.
td02256f4 = {"{{"}name{"}}"} çalışırken bir değer sorar; {"{{"}host{"}}"}, {"{{"}user{"}}"} ve {"{{"}address{"}}"} oturumdan gelir.

# Runs with
te90c2175 = Şununla çalışır

# Their variables are given to it alone, in a subshell, without showing their values.
t4ef64333 = Değişkenleri yalnızca ona, bir alt kabukta, değerleri gösterilmeden verilir.

# No environments yet: variables kept in the vault, loaded into a session's shell without showing their values.
tbcdba796 = Henüz ortam yok: kasada saklanan ve değerleri gösterilmeden bir oturumun kabuğuna yüklenen değişkenler.

# Hide values
tab6d76ed = Değerleri gizle

# Show values
t68f568ba = Değerleri göster

# NAME=value, a line. A name with nothing after = keeps the value it has.
tae47acf2 = Satır başına bir NAME=value. = işaretinden sonra bir şey olmayan ad mevcut değerini korur.

# Values shown hide again after a minute, or when you leave the app.
t9608e14a = Gösterilen değerler bir dakika sonra ya da uygulamadan ayrıldığınızda yeniden gizlenir.

# Not shown, of several lines: {names}. The desktop shows them.
tf0ef55de = Birkaç satırlı olduğu için gösterilmeyenler: { $names }. Masaüstü sürümü bunları gösterir.

# Show the values of {name}
t02678451 = Değerleri göster: { $name }

# No notes yet.
t4be168d5 = Henüz not yok.

# Untitled
t2e35a678 = Adsız

# this host
t4b4cbe3d = bu ana makine

# Delete this note?
t9d3e3253 = Bu not silinsin mi?

# Filter notes
tde67183a = Notları filtrele

# Markdown
tf651116c = Markdown

# Show a sensitive note
t905684dd = Hassas notu göster

# For hosts…
t4d6ecc3d = Ana makineler için…

# Insert an image…
t2d3653b2 = Görsel ekle…

# Note
t1440c15d = Not

# That image cannot be read.
tc5fceb9b = Bu görsel okunamıyor.

# For hosts
t350fa483 = Ana makineler için

# Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your Mac counts here too.
t19519013 = Apple Hesabınızdan ödenir ve App Store'da iptal edene kadar yenilenir. Mac'inizde satın aldığınız Plus burada da geçerlidir.

# Bold
t45768d96 = Kalın

# Italic
t8db0c08d = İtalik

# Strikethrough
t2504f1e4 = Üstü çizili

# Code
t795db914 = Kod

# Link
t8e08e589 = Bağlantı

# Heading
tfc3003b5 = Başlık

# Table
td70ceb7f = Tablo

# Outdent
ta6a77b16 = Girintiyi azalt

# Indent
t5f8d60db = Girintiyi artır

# Undo
t71fd4acf = Geri al

# Redo
t7412e5e9 = Yinele

# Hide the keyboard
t5cadc433 = Klavyeyi gizle

# Not done
t0f88a146 = Yapılmadı

# Image
t590ca79a = Görsel

# Tip
t1d97162a = İpucu

# Important
tc93c9dc5 = Önemli

# Warning
t37c4fc8f = Uyarı

# Caution
tec06ed06 = Dikkat

# No sessions open
t483ac645 = Açık oturum yok

# Open one from Hosts.
t7a72807e = Ana makineler bölümünden bir tane açın.

# Sessions
tb69a8aec = Oturumlar

# Connect again
t05dc6981 = Yeniden bağlan

# {n} minute | {n} minutes
tf77c9aaa =
    { $n ->
        [one] { $n } dakika
       *[other] { $n } dakika
    }

# Lock
t71b42d62 = Kilit

# When shellwing starts, and after this long in the background, it hides until {biometry} or your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
taaa2c58c = shellwing başladığında ve bu kadar süre arka planda kaldıktan sonra, { $biometry } ya da cihaz parolanız sizin olduğunuzu doğrulayana kadar gizlenir. Kilidi açık bırakılan bir telefon için hafif bir koruma: oturumlar arka planda sürer.

# When shellwing starts, and after this long in the background, it hides until your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
t5b7bea20 = shellwing başladığında ve bu kadar süre arka planda kaldıktan sonra, cihaz parolanız sizin olduğunuzu doğrulayana kadar gizlenir. Kilidi açık bırakılan bir telefon için hafif bir koruma: oturumlar arka planda sürer.

# This phone has no passcode, so nothing could ask that it is you.
td366e372 = Bu telefonda cihaz parolası yok, bu yüzden sizin olduğunuzu doğrulayacak bir şey yok.

# As the phone
t8ad2f046 = Telefonla aynı

# Text size
t2c041143 = Metin boyutu

# History
t7d96597f = Geçmiş

# Sessions opened after a change take it. A pinch on the terminal sizes its text too; the size is this phone's own.
tde3581cd = Değişiklikten sonra açılan oturumlar bunu kullanır. Terminalde iki parmakla sıkıştırmak da metni boyutlandırır; bu boyut yalnızca bu telefona özeldir.

# New host keys
t48a98987 = Yeni ana makine anahtarları

# Accept them
t2dd33559 = Kabul et

# Refuse them
t2483aa25 = Reddet

# Every {n} second | Every {n} seconds
t0877f108 =
    { $n ->
        [one] { $n } saniyede bir
       *[other] { $n } saniyede bir
    }

# Connections
t25db363e = Bağlantılar

# A host's own, in its editor, wins. A key that changed is always refused: forget the host in Known hosts to accept its new one.
t25360db5 = Ana makinenin düzenleyicisindeki kendi ayarı önceliklidir. Değişen bir anahtar her zaman reddedilir: yenisini kabul etmek için ana makineyi Bilinen ana makineler bölümünde unutun.

# iOS stops an app soon after it leaves the screen, and its connections with it. Reconnect makes a lost one again by itself, waiting longer each time, and at once when you come back; a host's shell kept in tmux (in its editor) is found as it was.
t8012e2b7 = iOS bir uygulamayı ekrandan çıktıktan kısa süre sonra durdurur, bağlantılarını da onunla birlikte. Yeniden bağlan, kopan bir bağlantıyı her seferinde daha uzun bekleyerek kendiliğinden yeniden kurar, geri döndüğünüzde ise hemen kurar; tmux'ta tutulan (düzenleyicisinde) bir ana makine kabuğu olduğu gibi bulunur.

# SSH keys
t7e7cad2b = SSH anahtarları

# Saved passwords
tcdae5fca = Kayıtlı parolalar

# The vault is opening…
t12986dd4 = Kasa açılıyor…

# Passwords and keys, encrypted on this phone; its key is in the iOS Keychain, on this phone only.
t8cae68cf = Parolalar ve anahtarlar bu telefonda şifreli; kasanın anahtarı iOS Anahtar Zinciri'nde, yalnızca bu telefonda.

# Configuration
t1a5ee459 = Yapılandırma

# hosts.toml, in the app's own folder
tcdaeae19 = hosts.toml, uygulamanın kendi klasöründe

# Problem
t448c5c7c = Sorun

# No host keys known yet: a host's is kept the first time you connect.
ta5bda1d5 = Henüz bilinen ana makine anahtarı yok: bir ana makinenin anahtarı ilk bağlandığınızda saklanır.

# A hashed name
t97c138ac = Karmalanmış ad

# Forget the key of {host}?
t25034152 = { $host } için anahtar unutulsun mu?

# It is shown to check again the next time you connect.
t51c13890 = Bir sonraki bağlanışınızda yeniden denetlemeniz için gösterilir.

# Filter by name
tbcb12ca7 = Ada göre filtrele

# {n} snippet added: run it from a session's Snippets key. | {n} snippets added: run them from a session's Snippets key.
tcc9793a7 =
    { $n ->
        [one] { $n } kod parçacığı eklendi: bir oturumun Kod parçacıkları tuşundan çalıştırın.
       *[other] { $n } kod parçacığı eklendi: bir oturumun Kod parçacıkları tuşundan çalıştırın.
    }

# Asked when it runs: {names}. Once added, it is yours to edit.
t2b67b8d3 = Çalışırken sorulanlar: { $names }. Eklendikten sonra dilediğiniz gibi düzenleyebilirsiniz.

# None yet: add one in Library › Envs.
te4d214e4 = Henüz yok: Kitaplık › Ortamlar bölümünden bir tane ekleyin.

# Picked
t71962a99 = Seçili

# shellwing may not use that folder.
t39f14b58 = shellwing'in bu klasörü kullanma izni yok.

# This phone syncs there now. The recovery key opens the vault on your other devices: write it down.
t237ca793 = Bu telefon artık orada eşitleniyor. Kurtarma anahtarı kasayı diğer cihazlarınızda açar: bir yere yazın.

# Place
t9ad2489c = Konum

# Last synced
t2d4f851d = Son eşitleme

# not yet
t6d9d33dc = henüz değil

# End-to-end encrypted: the place holds only what the vault's key opens. It syncs every minute while shellwing is open, and when something changes.
tac696b8b = Uçtan uca şifreli: konumda yalnızca kasanın anahtarının açabildiği veriler bulunur. shellwing açıkken her dakika ve bir şey değiştiğinde eşitlenir.

# {device} asks to join
tf44b389c = { $device } katılmak istiyor

# Approve only if it shows {code}. It gets everything the vault holds: passwords, keys, snippets and hosts.
t329319cf = Yalnızca { $code } kodunu gösteriyorsa onaylayın. Kasadaki her şeyi alır: parolalar, anahtarlar, kod parçacıkları ve ana makineler.

# Devices asking
t49658daf = İstekte bulunan cihazlar

# Stop syncing on this phone?
t7ca0b094 = Bu telefonda eşitleme durdurulsun mu?

# The vault stays here, and the copy at the place stays for your other devices.
t7b47ff6d = Kasa burada kalır; konumdaki kopya da diğer cihazlarınız için kalır.

# Waiting for a device that syncs there…
tb119de8b = Orada eşitleme yapan bir cihaz bekleniyor…

# Open shellwing on it: it asks whether to let this phone in.
t5b4d0d2f = Onda shellwing'i açın: bu telefonun alınıp alınmayacağını sorar.

# {device} answered
t89d183da = { $device } yanıt verdi

# Approve on {device} if it shows the same code.
tbc9bc44d = Aynı kodu gösteriyorsa { $device } üzerinde onaylayın.

# Joined: this phone syncs there now.
tfb82a94e = Katılındı: bu telefon artık orada eşitleniyor.

# Where
t91dad0f8 = Nereye

# Password or app password
t9cc53273 = Parola veya uygulama parolası

# Endpoint: https://s3.eu-west-1.amazonaws.com
t9deef30d = Uç nokta: https://s3.eu-west-1.amazonaws.com

# Region (empty: auto)
t6689bdf6 = Bölge (boş: otomatik)

# Folder in the bucket (optional)
t7c04f452 = Bucket içindeki klasör (isteğe bağlı)

# Choose another folder…
tcba15eff = Başka bir klasör seç…

# Sync the vault
tff5adbd9 = Kasayı eşitle

# Another device's vault is there. Join it to get its hosts, keys, passwords and snippets on this phone.
tfd5abd9b = Orada başka bir cihazın kasası var. Ana makinelerini, anahtarlarını, parolalarını ve kod parçacıklarını bu telefona almak için ona katılın.

# Pair with a device that syncs there
tb3c83579 = Orada eşitleme yapan bir cihazla eşleştir

# Join
t30025399 = Katıl

# XXXX-XXXX-…, 13 groups of 4
t1d59283c = XXXX-XXXX-…, 4'lü 13 grup

# Join with the recovery key
t20a260d4 = Kurtarma anahtarıyla katıl

# The passphrase set on the other device
t71d27652 = Diğer cihazda ayarlanan parola ifadesi

# Join with the passphrase
t97bef16c = Parola ifadesiyle katıl

# To start over instead
tbeb79b84 = Bunun yerine baştan başlamak için

# shellwing did not start.
td364ab30 = shellwing başlamadı.

# shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. On Windows, Linux and Android, use Google Drive.
t0b506582 = iCloud'unuzda shellwing'e ait bir alan: aynı Apple Kimliği ile oturum açmış Mac, iPhone ve iPad'leriniz orada eşitlenir. shellwing iCloud'unuzda başka bir şey görmez ve orada tuttukları şifrelidir. Windows, Linux ve Android'de Google Drive kullanın.

# A hidden folder of shellwing's own in your Google account's Drive: every device signs in with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t6ffb5a15 = Google hesabınızın Drive'ında yalnızca shellwing'e ait gizli bir klasör: her cihaz aynı hesapla oturum açar. shellwing Drive'ınızdaki başka hiçbir şeyi görmez ve orada tuttukları şifrelidir.

# A folder another device syncs in too, such as shellwing's in iCloud Drive.
t679b365b = Başka bir cihazın da eşitleme yaptığı bir klasör, örneğin iCloud Drive'daki shellwing klasörü.

# A private repository on GitHub, GitLab, Gitea or your own server, by its https:// address, with a token that may push there (on GitHub, a fine-grained token with Contents: read and write). Each change is a commit. The token is kept in this phone's vault.
t9526bd07 = GitHub, GitLab, Gitea veya kendi sunucunuzdaki özel bir depo; https:// adresiyle ve oraya push yapabilen bir token ile (GitHub'da, Contents: read and write izinli bir fine-grained token). Her değişiklik bir commit olur. Token bu telefonun kasasında saklanır.

# The password is kept in this phone's vault, never in the place.
t76c422df = Parola bu telefonun kasasında saklanır, asla konumda değil.

# Column {n}
tb3578e13 = Sütun { $n }

# Row {n}
tf0d5ffc7 = Satır { $n }

# Load an environment
tfd1fc961 = Ortam yükle

# Keep it there
t3cd7dd37 = Orada kalsın

# Take it away now
te025e6eb = Şimdi kaldır

# {name}, placed until the session ends
t7fad2b94 = { $name }, oturum bitene kadar yerleştirildi

# Unload {name}
t4f418d0b = Boşalt: { $name }

# {path} stays when the session ends.
t3ef97d99 = { $path }, oturum bittiğinde kalır.

# {path} taken away.
tb65f4b23 = { $path } kaldırıldı.

# Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this device: allow it only if you trust them.
t5e57676a = Bir kuruluş koleksiyonundaki bu ana makinelerin istedikleri olmadan bağlanıldı. Bunu koleksiyonu düzenleyebilenler ayarlar ve bu cihazda çalışır: yalnızca onlara güveniyorsanız izin verin.

# Save {offer} in the vault? It is tried first next time.
t3fd5ca20 = { $offer } kasaya kaydedilsin mi? Bir dahaki sefere önce o denenir.

# Files (SFTP)…
tf423ea3c = Dosyalar (SFTP)…

# Load an environment…
t8b267127 = Ortam yükle…

# Notes…
te20662aa = Notlar…

# Place a config file…
tdc9941e5 = Yapılandırma dosyası yerleştir…

# Install a key on this host…
te5f3e2ad = Bu ana makineye anahtar kur…

# Left
t92773890 = Sol

# Up
t42f35940 = Yukarı

# Down
ta4995035 = Aşağı

# Right
t1e9e9f85 = Sağ

# Show the keyboard
t6884a1b4 = Klavyeyi göster

# Keys in the vault
t9c92000f = Kasadaki anahtarlar

# Make an Ed25519 key and install it
t1913ae2f = Ed25519 anahtarı oluştur ve kur

# A new key
t93b96abd = Yeni bir anahtar

# Kept in the vault, encrypted; only its public line goes to {host}.
teb44b03c = Kasada şifreli saklanır; { $host } üzerine yalnızca açık anahtar satırı gider.

# Install a key
td8f1fd20 = Anahtar kur

# {name} is on {host}: it signs in from now on.
tcc1f38f4 = { $name }, { $host } üzerinde: bundan sonra bununla giriş yapılır.

# {name} was on {host} already.
t1b42e91e = { $name } zaten { $host } üzerindeydi.

# Its passphrase opens it, or its recovery key (13 groups of four).
td54cf94c = Parola ifadesi ya da kurtarma anahtarı (dörderli 13 grup) onu açar.

# No keys yet. Make one, then install it on a host from a session's menu: it signs in from then on, without a password.
td823bccd = Henüz anahtar yok. Bir tane oluşturun, ardından bir oturumun menüsünden bir ana makineye kurun: o andan itibaren parolasız giriş yapılır.

# Share
t4f856dd8 = Paylaş

# Hosts that sign in with it need another way in.
te6d5f68b = Bununla giriş yapan ana makineler için başka bir giriş yolu gerekir.

# Make a key
ta2572fcb = Anahtar oluştur

# A new Ed25519 key
t97812638 = Yeni bir Ed25519 anahtarı

# Kept in the vault, encrypted, with your other secrets.
t698b5927 = Diğer gizli bilgilerinizle birlikte kasada şifreli saklanır.

# Nothing saved yet. When a password typed in a session works, shellwing offers to keep it.
t8e21fd8c = Henüz kayıtlı bir şey yok. Bir oturumda yazılan parola işe yaradığında shellwing onu saklamayı önerir.

# A key's passphrase
tdf0a144f = Bir anahtarın parola ifadesi

# Forget {name}?
t5b101fa2 = { $name } unutulsun mu?

# It is asked for again next time.
t736fd9ad = Bir dahaki sefere yeniden sorulur.

# Write it down and keep it apart from this phone. It opens the vault where nothing else can.
t91c53986 = Bir yere yazın ve bu telefondan ayrı saklayın. Başka hiçbir şeyin açamadığı durumda kasayı açar.

# Show the vault's recovery key
t45dffa07 = Kasanın kurtarma anahtarını göster

# Not confirmed: the key stays hidden.
t899a4de3 = Doğrulanmadı: anahtar gizli kalıyor.

# shellwing was not allowed its folder in Google Drive: sign in again and leave its box ticked
t795937df = shellwing'in Google Drive'daki klasörünü kullanmasına izin verilmedi: yeniden oturum açın ve kutusunu işaretli bırakın

# Google did not give a token: {e}
t3897e44e = Google bir token vermedi: { $e }

# Google wants you to sign in again: Settings › Sync
tdc03152b = Google yeniden oturum açmanızı istiyor: Ayarlar › Eşitleme

# {n} session open | {n} sessions open
t113905d0 =
    { $n ->
        [one] { $n } oturum açık
       *[other] { $n } oturum açık
    }

# Close all
td20a2320 = Tümünü kapat

# Your fingerprint, face or screen lock unlocks it.
t218f9703 = Kilidi parmak iziniz, yüzünüz ya da ekran kilidiniz açar.

# Keep sessions connected
t0bc12e52 = Oturumları bağlı tut

# While a session is open, a notification shows it and Android keeps it connected.
t1bfce276 = Bir oturum açıkken bir bildirim bunu gösterir ve Android oturumu bağlı tutar.

# Battery use
taa2fc90d = Pil kullanımı

# Unrestricted: Android leaves the sessions alone.
tbc0972ef = Kısıtlanmamış: Android oturumlara dokunmaz.

# Optimized: Android may close the sessions in the background. Tap to allow unrestricted use.
tfabc103e = Optimize edilmiş: Android arka plandaki oturumları kapatabilir. Kısıtlanmamış kullanıma izin vermek için dokunun.

# Choose the place your other devices sync with. Another place starts a vault of its own there, which they do not see.
te5bb2bfe = Diğer cihazlarınızın eşitlendiği konumu seçin. Başka bir konum orada ayrı bir kasa oluşturur ve diğer cihazlar onu görmez.

# A folder another app keeps in step with your other devices, such as Syncthing or Nextcloud: shellwing keeps its files in a shellwing folder in it, encrypted.
tc61cfef5 = Başka bir uygulamanın diğer cihazlarınızla eşit tuttuğu bir klasör, örneğin Syncthing veya Nextcloud: shellwing dosyalarını içindeki shellwing klasöründe şifreli olarak tutar.

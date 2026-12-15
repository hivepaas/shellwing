# shellwing in de. Each message is found by its English, the
# comment above it; scripts/i18n.py keeps this file in step with the code.

# shellwing saves the files you download from your hosts in this folder.
te769830e = shellwing speichert die Dateien, die du von deinen Hosts lädst, in diesem Ordner.

# Allow
t546d19d2 = Erlauben

# unknown client
t2b53b71c = unbekannter Client

# over stdio
t33a24392 = über stdio

# over HTTP
tca59252d = über HTTP

# {n} call refused: no token, or one not known | {n} calls refused: no token, or one not known
t5601443e =
    { $n ->
        [one] { $n } Aufruf abgelehnt: kein Token oder ein unbekanntes
       *[other] { $n } Aufrufe abgelehnt: kein Token oder ein unbekanntes
    }

# token not known
tea390748 = Token unbekannt

# waiting for you
t49268f5c = wartet auf dich

# running
t147eb74c = läuft

# exit 0
tf83c441d = Exit-Code 0

# exit {code}
te0c7c2fc = Exit-Code { $code }

# ended by a signal
t450a0cd5 = durch ein Signal beendet

# did not run
tf05d1c4a = nicht ausgeführt

# stopped
t6ee2f34e = gestoppt

# may still run on its host
t7962a4e6 = läuft evtl. noch auf dem Host

# refused by you
t2fd484b3 = von dir abgelehnt

# All
t75afe364 = Alle

# Waiting for you
te8233afc = Wartet auf dich

# Running
t452925ec = Läuft

# Failed
t5579c3d4 = Fehlgeschlagen

# No AI client has run a command yet.
td29d28d8 = Noch kein AI-Client hat einen Befehl ausgeführt.

# Nothing here.
ta7006e9a = Hier ist nichts.

# Stop all AI
tddf9c9cc = AI ganz stoppen

# {size} of {most} MB kept on this computer
te9de4c17 = { $size } von { $most } MB auf diesem Computer behalten

# Show in folder
t63890d31 = Im Ordner zeigen

# Clear…
t725be072 = Leeren…

# Clear activity
t80bab37b = Aktivität leeren

# Cancel
t35afca3b = Abbrechen

# Clear AI activity?
t1d96272a = AI-Aktivität leeren?

# The commands AI ran and what they printed go, from this computer too. Those running or waiting for you stay.
t812504dc = Die Befehle, die AI ausgeführt hat, und ihre Ausgaben verschwinden, auch von diesem Computer. Laufende und auf dich wartende bleiben.

# {place} · from {from} to {to}
tc55cf2fb = { $place } · von { $from } bis { $to }

# A client called shellwing with no token, or with one shellwing does not know: most often a client removed in Settings › AI whose config still has its old token, or a session started before its client was added again. Copy the client's config into it again and start it again, or take shellwing out of its config. Refused calls are kept here once a minute at most.
ta15d479a = Ein Client hat shellwing ohne Token aufgerufen oder mit einem, das shellwing nicht kennt: meist ein in Einstellungen › AI entfernter Client, dessen Konfiguration noch das alte Token enthält, oder eine Sitzung, die gestartet wurde, bevor der Client erneut hinzugefügt wurde. Kopiere die Konfiguration des Clients erneut hinein und starte ihn neu, oder nimm shellwing aus seiner Konfiguration. Abgelehnte Aufrufe werden hier höchstens einmal pro Minute festgehalten.

# {client} · {host} · started {when} · {job}
tafbed557 = { $client } · { $host } · gestartet um { $when } · { $job }

# The snippet {name}
t6e8860fa = Das Snippet { $name }

# {client} wants to reach {host}, and {shows} shows a host key not in known_hosts. Trust it only if it is that host's key, as its owner gave it to you: it is kept in known_hosts, and what waits for it goes on.
t8595135e = { $client } möchte { $host } erreichen, und { $shows } zeigt einen Host-Schlüssel, der nicht in known_hosts steht. Vertraue ihm nur, wenn es der Schlüssel dieses Hosts ist, wie ihn dir sein Betreiber gegeben hat: Er wird in known_hosts gespeichert, und was auf ihn wartet, geht weiter.

# {client} wants to read your pane on {host}: the text programs printed, and what you typed at the prompt. Allowed, it may read it for {n} minutes; it types nothing.
taeedb0b4 = { $client } möchte deinen Bereich auf { $host } lesen: den Text, den Programme ausgegeben haben, und was du an der Eingabeaufforderung getippt hast. Erlaubt, darf er ihn { $n } Minuten lang lesen; er tippt nichts.

# {client} wants to run this on {host} with sudo's password. It waits for you every time: type the password, which {client} never sees.
tb61899bb = { $client } möchte dies auf { $host } mit dem sudo-Passwort ausführen. Es wartet jedes Mal auf dich: Gib das Passwort ein, das { $client } nie sieht.

# {client} suggests this snippet for {host}. It waits for you: where risky ones wait, every snippet suggested does. Added, it is typed without Enter, for you to read before it runs.
tccc5ba87 = { $client } schlägt dieses Snippet für { $host } vor. Es wartet auf dich: Wo riskante Befehle warten, wartet jeder Vorschlag. Hinzugefügt wird es ohne Enter eingegeben, damit du es vor dem Ausführen liest.

# {client} wants to add this to the notes about {host}. It waits for you: where risky ones wait, every addition to a note does.
tf83dfd33 = { $client } möchte dies zu den Notizen über { $host } hinzufügen. Es wartet auf dich: Wo riskante Befehle warten, wartet jede Ergänzung einer Notiz.

# {client} wants to run this snippet on {host}, with the environments {envs}. It waits for you every time: their values go in, though {client} never sees them, and what it prints goes back.
tc50e2e47 = { $client } möchte dieses Snippet auf { $host } ausführen, mit den Umgebungen { $envs }. Es wartet jedes Mal auf dich: Ihre Werte gehen hinein, ohne dass { $client } sie je sieht, und was es ausgibt, geht zurück.

# {client} wants to run this snippet on {host}. It waits for you every time: it is typed without Enter, to be read first.
t67420739 = { $client } möchte dieses Snippet auf { $host } ausführen. Es wartet jedes Mal auf dich: Es wird ohne Enter eingegeben, um zuerst gelesen zu werden.

# {client} wants to copy this between this computer and {host}. It waits for you: where risky ones wait, every copy does.
tadb87f1e = { $client } möchte dies zwischen diesem Computer und { $host } kopieren. Es wartet auf dich: Wo riskante Befehle warten, wartet jede Kopie.

# {client} wants to write this on {host}. It waits for you: where risky ones wait, every write does.
t2b63bd77 = { $client } möchte dies auf { $host } schreiben. Es wartet auf dich: Wo riskante Befehle warten, wartet jeder Schreibvorgang.

# {client} wants to run this on {host}. It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t4a3d83a5 = { $client } möchte dies auf { $host } ausführen. Es wartet auf dich: shellwing kann nicht erkennen, was es ausführt, da sein Programm aus einer Variablen, einem anderen Befehl oder einer Pipe kommt.

# {client} wants to run this on {host}. It waits for you: its grant asks for every command.
t2a306810 = { $client } möchte dies auf { $host } ausführen. Es wartet auf dich: Seine Freigabe fragt bei jedem Befehl nach.

# {client} wants to run this on {host}. It waits for you: it has {words}, from the risky list.
t85e6d49e = { $client } möchte dies auf { $host } ausführen. Es wartet auf dich: Es enthält { $words }, aus der Liste riskanter Wörter.

# Trust and go on
tc457169b = Vertrauen und weiter

# Refuse it
tbea0b112 = Ablehnen

# Add it
t6cac0f01 = Hinzufügen

# Remember it for {n} minute | Remember it for {n} minutes
t4f9d0788 =
    { $n ->
        [one] { $n } Minute merken
       *[other] { $n } Minuten merken
    }

# Run it
t72430853 = Ausführen

# Use the saved password
ta3f63985 = Gespeichertes Passwort verwenden

# Allow for 15 minutes
t6bdfbaf4 = 15 Minuten erlauben

# Run it, and this command again this session
t2efebee7 = Ausführen, und diesen Befehl in dieser Sitzung auch künftig

# Stop
t4b7f7705 = Stoppen

# Copy output
t64749f61 = Ausgabe kopieren

# connected over stdio and HTTP
t97b6d512 = verbunden über stdio und HTTP

# connected over HTTP
td155a9e6 = verbunden über HTTP

# connected over stdio
tbe5f3c4f = verbunden über stdio

# Not connected yet: Claude Code reads its MCP servers when a session starts. Start a new session, or run /mcp in an open one and reconnect shellwing.
tafc1b3da = Noch nicht verbunden: Claude Code liest seine MCP-Server beim Start einer Sitzung. Starte eine neue Sitzung oder führe in einer offenen /mcp aus und verbinde shellwing neu.

# Not connected yet: a client reads its MCP servers when it starts. Start it again once this config is in.
t46c09cc3 = Noch nicht verbunden: Ein Client liest seine MCP-Server beim Start. Starte ihn neu, sobald diese Konfiguration eingetragen ist.

# Not connected yet: {client} reads its MCP servers when it starts. Start it again once this config is in.
t2551707a = Noch nicht verbunden: { $client } liest seine MCP-Server beim Start. Starte ihn neu, sobald diese Konfiguration eingetragen ist.

# Add this to {file}:
t314ece69 = Füge dies zu { $file } hinzu:

# Add this to {file}, then press refresh in Customize › MCPs:
tca9c40e7 = Füge dies zu { $file } hinzu und drücke dann Aktualisieren in Customize › MCPs:

# Run this once in a terminal:
t2a18fdaf = Führe dies einmal in einem Terminal aus:

# In Claude Desktop, Settings › Developer › Edit Config, add this to claude_desktop_config.json:
td57f67eb = Füge in Claude Desktop unter Settings › Developer › Edit Config dies zu claude_desktop_config.json hinzu:

# In Cline, MCP Servers › Configure, add this to cline_mcp_settings.json:
t0ff991db = Füge in Cline unter MCP Servers › Configure dies zu cline_mcp_settings.json hinzu:

# A client that starts its MCP server itself, over stdio:
td4ff0be4 = Ein Client, der seinen MCP-Server selbst startet, über stdio:

# A client that takes an MCP server's address, over Streamable HTTP:
t5f0eb008 = Ein Client, der die Adresse eines MCP-Servers annimmt, über Streamable HTTP:

# Port {port} is used by another shellwing (its config: {config}): AI clients cannot reach this one over HTTP.
tb0328ba4 = Port { $port } wird von einem anderen shellwing verwendet (seine Konfiguration: { $config }): AI-Clients erreichen dieses nicht über HTTP.

# Port {port} is used by another program: AI clients cannot reach shellwing over HTTP.
t82d31e03 = Port { $port } wird von einem anderen Programm verwendet: AI-Clients erreichen shellwing nicht über HTTP.

# AI clients cannot reach shellwing over HTTP, on port {port}: {why}
t559ddcef = AI-Clients erreichen shellwing nicht über HTTP, auf Port { $port }: { $why }

# Run freely
t77cb7aab = Frei ausführen

# Commands run at once. Each is kept in AI activity, as it runs.
t1bfe0ae2 = Befehle laufen sofort. Jeder wird in AI-Aktivität festgehalten, während er läuft.

# Ask for risky ones
td43721d0 = Bei riskanten fragen

# A command with words from the list below waits for you; the rest run.
t846e6005 = Ein Befehl mit Wörtern aus der Liste unten wartet auf dich; die übrigen laufen.

# Ask every time
t26ab736e = Jedes Mal fragen

# Each command waits until you allow it, or allow it for the session.
tdcef213b = Jeder Befehl wartet, bis du ihn erlaubst oder für die Sitzung erlaubst.

# Find a host
t5f515591 = Host suchen

# A command with these words waits
t1678b953 = Ein Befehl mit diesen Wörtern wartet

# Try a command: sudo rm -f -r /srv/old
teae21d5e = Befehl ausprobieren: sudo rm -f -r /srv/old

# Local folders
t285839dd = Lokale Ordner

# none: it copies no file to or from this computer
tffc89e05 = keine: es kopiert keine Datei auf diesen Computer oder von ihm

# Add folder…
t85f0d8d4 = Ordner hinzufügen…

# Let the AI client use this folder
tf5add2cf = Diesen Ordner dem AI-Client erlauben

# AI clients
ta302119f = AI-Clients

# Agents that reach your hosts through shellwing, over MCP. They never see a key, a password or a passphrase: shellwing signs in for them.
t6c56bef3 = Agents, die deine Hosts über shellwing erreichen, per MCP. Sie sehen nie einen Schlüssel, ein Passwort oder eine Passphrase: shellwing meldet sich für sie an.

# Add client
td53111fb = Client hinzufügen

# Which client?
t278d359e = Welcher Client?

# No client yet: Add client lets one in.
t6815a21c = Noch kein Client: Client hinzufügen lässt einen herein.

# token …{end}
t4a145d1b = Token …{ $end }

# its config changed: copy it again
t7717ce5b = seine Konfiguration hat sich geändert: kopiere sie erneut

# paused
t0a1997cb = pausiert

# last seen {when}
ta3577b28 = zuletzt gesehen · { $when }

# not connected
tb83f675d = nicht verbunden

# Resume
t454d1d8a = Fortsetzen

# Pause
t44f9bf2d = Pausieren

# Config
t6a12e0e7 = Konfiguration

# Remove
t21a5901d = Entfernen

# Pause stops a client for now, and keeps its token and the hosts given it. Remove takes its token back.
t00a3399a = Pausieren hält einen Client vorerst an und behält sein Token und die ihm freigegebenen Hosts. Entfernen entzieht ihm sein Token.

# (the token shown when it was added)
t9375386f = (das beim Hinzufügen gezeigte Token)

# Connection
t09ea4ff9 = Verbindung

# Started by the client (stdio)
t382762d3 = Vom Client gestartet (stdio)

# Over HTTP, shellwing has to be open when the client starts: if it is not, the client has no shellwing tools until it reconnects. Started by the client (stdio), it always has them, and is told to open shellwing.
t18e68d3c = Über HTTP muss shellwing offen sein, wenn der Client startet: Sonst hat der Client keine shellwing-Werkzeuge, bis er sich neu verbindet. Vom Client gestartet (stdio) hat er sie immer und wird gebeten, shellwing zu öffnen.

# The HTTP endpoint is off: no client reaches it until it is on.
t4fd418c8 = Der HTTP-Endpoint ist aus: Kein Client erreicht ihn, bis er an ist.

# Turn it on
t931c2d84 = Einschalten

# Copy
t658f3664 = Kopieren

# The token shows this once: shellwing keeps only its hash. Remove takes it back.
t6ebf1609 = Das Token wird nur dieses eine Mal gezeigt: shellwing behält nur seinen Hash. Entfernen widerruft es.

# The token is not kept, only its hash: to see one again, remove the client and add it again.
tf69e6847 = Das Token wird nicht gespeichert, nur sein Hash: Um wieder eines zu sehen, entferne den Client und füge ihn erneut hinzu.

# Listening at {url}
td11f0ae6 = Lauscht auf { $url }

# Off: AI clients reach shellwing over stdio only.
ta723113b = Aus: AI-Clients erreichen shellwing nur über stdio.

# Starting…
t73727cef = Wird gestartet…

# HTTP endpoint
t47bbeda2 = HTTP-Endpoint

# For a client that takes a URL, or that runs where shellwing cannot be started (WSL, a container): MCP over HTTP, at this computer's 127.0.0.1. Each client still needs its token.
tedf80962 = Für einen Client, der eine URL annimmt oder dort läuft, wo shellwing nicht gestartet werden kann (WSL, ein Container): MCP über HTTP, unter 127.0.0.1 dieses Computers. Jeder Client braucht weiterhin sein Token.

# Off
t0dc6b4aa = Aus

# On
t60e47df0 = An

# Try again
t213e90fa = Erneut versuchen

# Use another port
t2f3ad9d6 = Anderen Port verwenden

# Port
te2c53cc6 = Port

# Use it
t1e77da81 = Verwenden

# A port from 1024 to 65535.
tfd235465 = Ein Port von 1024 bis 65535.

# On a computer shared with others, use stdio: any program here can reach a port, while only you can open stdio's socket.
t0658f1b7 = Auf einem Computer, den du mit anderen teilst, verwende stdio: Jedes Programm hier kann einen Port erreichen, den Socket von stdio kannst dagegen nur du öffnen.

# Port {port} is in use: it was not kept.
ta354086e = Port { $port } ist belegt: Er wurde nicht übernommen.

# {given} of {most} hosts on Free
t6f4267ba = { $given } von { $most } Hosts mit Free

# Hosts given
t1ef9da69 = Freigegebene Hosts

# A client reaches only these. Its commands run in the background, on a connection of their own, and each is kept in AI activity.
t396f69c1 = Ein Client erreicht nur diese. Seine Befehle laufen im Hintergrund, über eine eigene Verbindung, und jeder wird in AI-Aktivität festgehalten.

# AI activity
t07e2f764 = AI-Aktivität

# Take every one back
tb3911aec = Alle entziehen

# Give hosts…
t30b956e9 = Hosts freigeben…

# No host is given to an AI client.
t654696aa = Kein Host ist für einen AI-Client freigegeben.

# {n} host | {n} hosts
t2489674e =
    { $n ->
        [one] { $n } Host
       *[other] { $n } Hosts
    }

# {n} paused | {n} paused
t7fb84985 =
    { $n ->
        [one] { $n } pausiert
       *[other] { $n } pausiert
    }

# Client paused
te9192f58 = Client pausiert

# Take all back
t4a2d0a34 = Alle entziehen

# in the background
t04874b67 = im Hintergrund

# through a tab
t6bca7a6e = über einen Tab

# reads files
te3f10929 = liest Dateien

# writes files
t0a7257de = schreibt Dateien

# reads notes
tf5190423 = liest Notizen

# adds to notes
tc82ac79b = ergänzt Notizen

# uses snippets
ta3eb0945 = nutzt Snippets

# while shellwing stays open
t938960ff = solange shellwing offen bleibt

# until taken back
tba10b16b = bis zum Entzug

# ended
t1a30bf3b = beendet

# for {n} min more
t955674cd = noch { $n } Min.

# Paused
tde281feb = Pausiert

# Take back
t0650c681 = Entziehen

# Clear group
tc2447199 = Gruppe abwählen

# Select all
t6af21072 = Alle auswählen

# given already
t0912be5e = bereits freigegeben

# No host chosen yet.
t99637c8e = Noch kein Host ausgewählt.

# {n} host chosen | {n} hosts chosen
tf9b0b9a0 =
    { $n ->
        [one] { $n } Host ausgewählt
       *[other] { $n } Hosts ausgewählt
    }

# Clear
t04a57fc2 = Abwählen

# Keep the time left: {n} min
t3825b051 = Verbleibende Zeit behalten: { $n } Min.

# Until I take it back
taacfb8db = Bis ich den Zugriff entziehe

# While shellwing stays open
tdb1d179f = Solange shellwing offen bleibt

# 1 hour
t0c43fb4a = 1 Stunde

# 8 hours
t63affd14 = 8 Stunden

# Save
t4d2d5d68 = Speichern

# Give access
te96c4c6e = Freigeben

# Give access to {n} host | Give access to {n} hosts
t58ec7fe6 =
    { $n ->
        [one] { $n } Host freigeben
       *[other] { $n } Hosts freigeben
    }

# Hosts
tcf9aefb4 = Hosts

# To
t41f59644 = An

# For
t0f7e1b30 = Dauer

# How
t644e442d = Ausführung

# In the background
t206da987 = Im Hintergrund

# On a connection of its own, with no tab. Each command and its output are in AI activity.
t4353fb5e = Über eine eigene Verbindung, ohne Tab. Jeder Befehl und seine Ausgabe stehen in AI-Aktivität.

# Through a tab
tfe61838e = Über einen Tab

# Typed into a tab to the host, in its shell, where you see it; a tab opens if none is. A password the host asks for there is yours to type.
ta797f7de = In einen Tab zum Host getippt, in dessen Shell, wo du es siehst; gibt es keinen, öffnet sich einer. Ein Passwort, nach dem der Host dort fragt, tippst du selbst.

# It may
t5c846351 = Er darf

# Run commands
t65b79874 = Befehle ausführen

# and see what they print
tef4e221a = und sehen, was sie ausgeben

# Read files
te1736866 = Dateien lesen

# list folders and read files, over SFTP
tf3b3e2e7 = Ordner auflisten und Dateien lesen, per SFTP

# Write files
tc9796e43 = Dateien schreiben

# over SFTP; where risky ones wait, every write waits for you
t2d9c8c34 = per SFTP; wo riskante Befehle warten, wartet jeder Schreibvorgang auf dich

# Read notes
t199095f4 = Notizen lesen

# the notes about the host, but never a sensitive one
t422cccaf = die Notizen zum Host, aber nie eine vertrauliche

# Add to notes
tb80fd9c4 = Notizen ergänzen

# a new note about the host, or more at the end of one; never changes what is there
tb972781e = eine neue Notiz zum Host oder mehr am Ende einer; ändert nie, was dort steht

# Use snippets
t7dbb24e6 = Snippets nutzen

# list the snippets offered for the host, and run one where it may run commands
t7b7c08af = die Snippets für den Host auflisten und eines ausführen, wo Befehle erlaubt sind

# Commands
t971550f3 = Befehle

# Given to {client} already: {hosts}. Giving them again replaces what they had; to change one alone, click it under Hosts given.
tbe5d1d91 = Bereits für { $client } freigegeben: { $hosts }. Erneutes Freigeben ersetzt die bisherige Freigabe; um einen allein zu ändern, klicke ihn unter Freigegebene Hosts an.

# It never sees a key, a password or a passphrase: a host that would ask for one is refused, and one whose key is not known yet waits for you to trust it. A host's output can carry words meant to steer an agent: give hosts to one you trust with them.
t37801a34 = Er sieht nie einen Schlüssel, ein Passwort oder eine Passphrase: Ein Host, der danach fragen würde, wird abgelehnt, und einer, dessen Schlüssel noch nicht bekannt ist, wartet, bis du ihm vertraust. Die Ausgabe eines Hosts kann Worte enthalten, die einen Agent lenken sollen: Gib Hosts nur einem, dem du sie anvertraust.

# {given} of {most} hosts on Free: take one back, or get Plus to give AI as many as you like.
td4cda0c4 = { $given } von { $most } Hosts mit Free: entziehe einem die Freigabe, oder hol dir Plus, um AI so viele freizugeben, wie du möchtest.

# Subscribe
t006ab0a3 = Abonnieren

# Buy Plus
tafc5ca81 = Plus kaufen

# When AI runs a command
tc94fc353 = Wenn AI einen Befehl ausführt

# For hosts given from now on; each can be set apart in the table above. Every command is kept in AI activity, whichever this is.
t608375b2 = Für ab jetzt freigegebene Hosts; jeder lässt sich in der Tabelle oben eigens einstellen. Jeder Befehl wird in AI-Aktivität festgehalten, wie auch immer dies eingestellt ist.

# Risky: a command with any of these, a line each, waits for you
te371b0dd = Riskant: Ein Befehl mit einem davon, eines pro Zeile, wartet auf dich

# The usual list
tcc58d242 = Die übliche Liste

# Lines of the usual list this one does not have: a click puts one in where the cursor is in the list, or at its end.
t99899f7d = Zeilen der üblichen Liste, die dieser fehlen: Ein Klick fügt eine dort ein, wo der Cursor in der Liste steht, oder an ihrem Ende.

# Add them
t2ad0d606 = Hinzufügen

# It runs at once where risky ones wait: no line of the list is in it.
t3bec247c = Wo riskante Befehle warten, läuft er sofort: Keine Zeile der Liste ist darin.

# It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t8810b528 = Er wartet auf dich: shellwing kann nicht erkennen, was er ausführt, da sein Programm aus einer Variablen, einem anderen Befehl oder einer Pipe kommt.

# It waits for you: it has {words}, from the risky list.
tf2b709df = Er wartet auf dich: Er enthält { $words }, aus der Liste riskanter Wörter.

# Kept on this computer, as plain text, in parts of {part} MB: what each command printed, its first 64 KB. When they are more than this, the oldest part goes. AI activity shows the last 1000, and clears them all.
tc60b799b = Auf diesem Computer als Klartext gespeichert, in Teilen zu { $part } MB: was jeder Befehl ausgegeben hat, die ersten 64 KB davon. Sind es mehr als das, geht der älteste Teil. Die AI-Aktivität zeigt die letzten 1000 und leert alle.

# At least {least} MB: {mb} MB is kept until then.
t4a3240e4 = Mindestens { $least } MB: bis dahin bleiben es { $mb } MB.

# sudo's password
t056c2757 = sudo-Passwort

# An agent's command that needs sudo's password waits for you to type it, every time; it never sees it. Allowed, it may be kept for that agent on that host this long, at most {most} minutes; 0: never kept.
t1f477160 = Ein Befehl eines Agenten, der das sudo-Passwort braucht, wartet jedes Mal, bis du es eingibst; der Agent sieht es nie. Erlaubt, kann es für diesen Agenten auf diesem Host so lange gemerkt werden, höchstens { $most } Minuten; 0: nie gemerkt.

# minutes
tadbcc5ee = Minuten

# unlock its windows
t7c69953e = seine Fenster zu entsperren

# Confirm it is you to unlock shellwing.
t31ace1f1 = Bestätige, dass du es bist, um shellwing zu entsperren.

# Checking…
t87f62cb7 = Wird geprüft…

# Not confirmed: shellwing stays locked.
t1db04c44 = Nicht bestätigt: shellwing bleibt gesperrt.

# That is not the password.
t06b4bdb7 = Das ist nicht das Passwort.

# Cannot confirm it is you: {e}
t0a90c137 = Es lässt sich nicht bestätigen, dass du es bist: { $e }

# Windows Hello or your Windows password unlocks it.
tfe68d2e0 = Windows Hello oder dein Windows-Passwort entsperrt es.

# Touch ID or your Mac's password unlocks it.
tdd855245 = Touch ID oder das Passwort deines Macs entsperrt es.

# Your login password unlocks it.
t8eeb5228 = Dein Anmeldepasswort entsperrt es.

# Unlock
t9c799975 = Entsperren

# Quit shellwing
t8857c967 = shellwing beenden

# shellwing is locked
t665c7b6c = shellwing ist gesperrt

# Your login password
t2348e42c = Dein Anmeldepasswort

# shellwing is locked: unlock it in its main window.
tf4ae07e3 = shellwing ist gesperrt: Entsperre es in seinem Hauptfenster.

# {what} is not in the App Store's shellwing.
t26a3e825 = { $what } gibt es im shellwing aus dem App Store nicht.

# The local terminal
t3c0a6ff9 = Das lokale Terminal

# Daylight
t29cc3b47 = Tageslicht

# Paper
tfea8bfd9 = Papier

# Soft gray
t6d3b9d7c = Sanftes Grau

# High contrast
tdc2a9fd1 = Hoher Kontrast

# Mist
td071b28c = Nebel

# Sage
t5152348d = Salbei

# Lavender
t40f6ad0e = Lavendel

# Sand
t3e40cd83 = Sand

# Dusk
t44655688 = Dämmerung

# Neutral
te9330778 = Neutral

# Graphite
tcc5f9dad = Graphit

# Midnight
tfc321421 = Mitternacht

# Slate
t9637e38e = Schiefer

# Dim
t35691dd9 = Gedämpft

# Deep sea
t372a2e54 = Tiefsee

# Espresso
t77f4d515 = Espresso

# Forest
t953ca480 = Wald

# Plum
t1d8d478b = Pflaume

# An edit of {remote} was not written back to the server; the file is kept as {path}.
t62769e5b = Eine Bearbeitung von { $remote } wurde nicht auf den Server zurückgeschrieben; die Datei liegt unter { $path }.

# {n} edited file was not written back to the server; it is kept in Downloads: {files}. | {n} edited files were not written back to the server; they are kept in Downloads: {files}.
td8a345bd =
    { $n ->
        [one] { $n } bearbeitete Datei wurde nicht auf den Server zurückgeschrieben; sie liegt in Downloads: { $files }.
       *[other] { $n } bearbeitete Dateien wurden nicht auf den Server zurückgeschrieben; sie liegen in Downloads: { $files }.
    }

# no editor command
tbf2a5d3a = kein Editor-Befehl

# no text editor found
t6256b3da = kein Texteditor gefunden

# Name
t0fe07306 = Name

# The connection ended.
tc85117e2 = Die Verbindung wurde beendet.

# The connection ended while writing back.
t424caf2a = Die Verbindung wurde beim Zurückschreiben beendet.

# Not connected.
tc9ec8929 = Nicht verbunden.

# Cannot make a folder to edit in: {err}
t4d82727e = Ordner zum Bearbeiten kann nicht angelegt werden: { $err }

# the text editor
t91cdab0c = den Texteditor

# Cannot start {who}: {e}
tc39185d1 = Kann { $who } nicht starten: { $e }

# Not connected: written back once it is.
t8345869d = Nicht verbunden: wird zurückgeschrieben, sobald die Verbindung steht.

# Not written back: {e}
t6b172035 = Nicht zurückgeschrieben: { $e }

# Cannot move it to Downloads: {e}
t33407575 = Kann nicht nach Downloads verschoben werden: { $e }

# not written back to the server: discard your changes?
t1adcdad0 = nicht auf den Server zurückgeschrieben: Änderungen verwerfen?

# opening…
t185c4e41 = wird geöffnet…

# in the editor; each save is written back
tcf8122af = im Editor; jedes Speichern wird zurückgeschrieben

# written back at {t}
t4a0a44e2 = zurückgeschrieben um { $t }

# writing back…
ta2088cca = wird zurückgeschrieben…

# changed on the server since you opened it
tf8056821 = seit dem Öffnen auf dem Server geändert

# not on the server; moved to Downloads as {name}
tbc889b90 = nicht auf dem Server; als { $name } nach Downloads verschoben

# Open
t538b10e9 = Öffnen

# Discard
t1e706c21 = Verwerfen

# Keep in Downloads
t3052af2e = In Downloads behalten

# Show
t29742e5c = Anzeigen

# Overwrite
t78ff0e92 = Überschreiben

# Retry
t8036af59 = Erneut versuchen

# Upload
t826f7f7c = Hochladen

# Not deleted: {err}
t74196840 = Nicht gelöscht: { $err }

# Edit in text editor
td8d39fb8 = Im Texteditor bearbeiten

# Edit in {editor}
te44cd57b = In { $editor } bearbeiten

# Open with default app
t5ef80ec5 = Mit Standard-App öffnen

# Download
t6964bb19 = Herunterladen

# Download As…
t955e4fd1 = Herunterladen als…

# New folder…
t4f4860f1 = Neuer Ordner…

# Upload…
tb19d9b38 = Hochladen…

# Refresh
t0815aad4 = Aktualisieren

# Copy path
tf165cb2b = Pfad kopieren

# Rename…
t8628af0d = Umbenennen…

# Delete…
t2fed07aa = Löschen…

# link
t0ddb0669 = Link

# {percent}% · {rate}/s
td8a3a0d4 = { $percent }% · { $rate }/s

# starting…
t1a0ebe8f = startet…

# already there
te2f6c72d = bereits vorhanden

# Merge
t8b725bc7 = Zusammenführen

# Replace
te4d54f63 = Ersetzen

# Skip
tc197c7e2 = Überspringen

# done · {size}
t38ca2d3b = fertig · { $size }

# Files
te71d1b30 = Dateien

# Home
t52f50eae = Home

# New folder
t1926d127 = Neuer Ordner

# Rename {old}
t2a3708da = { $old } umbenennen

# Enter to save · Esc to cancel
t9abaa44e = Enter zum Speichern · Esc zum Abbrechen

# Delete the folder {name} and everything in it?
t219d4be7 = Ordner { $name } mit allem Inhalt löschen?

# Delete {name}?
t4397aaa4 = { $name } löschen?

# Delete
t5797ea6a = Löschen

# Opening SFTP…
t6c4d75a4 = SFTP wird geöffnet…

# Loading…
tc4e2f181 = Lädt…

# Empty folder.
t56515154 = Leerer Ordner.

# Right-click a file or folder for its actions; drop files here to upload them.
t1377d961 = Rechtsklick auf eine Datei oder einen Ordner zeigt die Aktionen; zieh Dateien hierher, um sie hochzuladen.

# Production
t89cb4f3a = Produktion

# A name is needed.
tad1c356c = Ein Name ist erforderlich.

# Another group has this name.
tc0f2f206 = Eine andere Gruppe hat diesen Namen.

# There is no config directory to save in.
t24dff34a = Es gibt kein Konfigurationsverzeichnis zum Speichern.

# This group cannot be found in hosts.toml.
tbc9872ca = Diese Gruppe ist nicht in hosts.toml zu finden.

# New group
tb7b3f75a = Neue Gruppe

# Group in hosts.toml
tfc009326 = Gruppe in hosts.toml

# Not saved yet
t8662a2eb = Noch nicht gespeichert

# Same as the app
tf3e994b9 = Wie die App

# Theme for its hosts
t9d045818 = Design für ihre Hosts

# None
t304ff7fb = Keine

# Certificates from
te7ecc3f7 = Zertifikate von

# No hosts yet. Choose this group in a host's editor.
t73e08796 = Noch keine Hosts. Wähle diese Gruppe im Editor eines Hosts.

# Choose the group in a host's editor to put the host in it.
t880fbefc = Wähle die Gruppe im Editor eines Hosts, um den Host hinzuzufügen.

# {n} host: {names} | {n} hosts: {names}
t79084a5c =
    { $n ->
        [one] { $n } Host: { $names }
       *[other] { $n } Hosts: { $names }
    }

# Group
t0574902c = Gruppe

# Color
te5b43cf8 = Farbe

# A host's own theme wins over its group's.
tad991bdd = Das eigene Design eines Hosts hat Vorrang vor dem seiner Gruppe.

# Its hosts sign in with a certificate from this organization on your shellwing server, good for a few hours. Its admins choose the accounts you may log in as.
t441237fe = Seine Hosts melden sich mit einem Zertifikat dieser Organisation auf deinem shellwing-Server an, gültig für einige Stunden. Ihre Admins legen fest, als welche Konten du dich anmelden darfst.

# Delete {title}?
ta14ea5b3 = { $title } löschen?

# Delete {title}? Its {n} host stay. | Delete {title}? Its {n} hosts stay.
t7eb2e426 =
    { $n ->
        [one] { $title } löschen? Ihr { $n } Host bleibt erhalten.
       *[other] { $title } löschen? Ihre { $n } Hosts bleiben erhalten.
    }

# Automatic
t616a6784 = Automatisch

# Key file
t6ed7c612 = Schlüsseldatei

# Password
t2cc30838 = Passwort

# Agent only
t80e1a754 = Nur Agent

# optional
t49c5d8f9 = optional

# 10.0.0.5 or host.example.com
t685963cf = 10.0.0.5 oder host.example.com

# your login name
t62d0236a = dein Anmeldename

# a host here, an ssh alias, or user@host
tdcf5544b = ein Host hier, ein ssh-Alias oder user@host

# Staging
tcb81d7c6 = Staging

# Search icons
t024abc2b = Symbole suchen

# Another host has this name.
te27e50cd = Ein anderer Host hat diesen Namen.

# No spaces.
t02933ecd = Keine Leerzeichen.

# Another host uses this.
t946bf8e8 = Ein anderer Host nutzt dies.

# An address is needed.
t140a0aeb = Eine Adresse ist erforderlich.

# 1 to 65535.
t1bbc0d91 = 1 bis 65535.

# Choose a key.
t6e8ece2a = Wähle einen Schlüssel.

# Seconds, 0 to 3600 (0: none).
tc0567af7 = Sekunden, 0 bis 3600 (0: keiner).

# A host cannot jump through itself.
t272071b9 = Ein Host kann nicht über sich selbst springen.

# Jump hosts or a command: one of them, not both.
t1a129586 = Sprung-Hosts oder ein Befehl: eines von beiden, nicht beides.

# new key
t2aaac45a = neuer Schlüssel

# the vault is not open
t97a4b927 = der Tresor ist nicht geöffnet

# No key made: {e}
t4e14e42b = Kein Schlüssel erstellt: { $e }

# A full path, such as /root/.ssh/id_ed25519.
ta80b048d = Ein vollständiger Pfad, etwa /root/.ssh/id_ed25519.

# Its passphrase
t279e8bbb = Zugehörige Passphrase

# That passphrase does not open it.
t05c6a9c1 = Diese Passphrase öffnet ihn nicht.

# {path} is not an OpenSSH private key.
te16bf944 = { $path } ist kein privater OpenSSH-Schlüssel.

# Not copied: {e}
t03370a6b = Nicht kopiert: { $e }

# Waiting for the password…
tc4be2aeb = Warte auf das Passwort…

# Add to the vault
t236cfbb2 = In den Tresor

# Read as administrator
t44c7c72e = Als Administrator lesen

# Key file, read as administrator
t023daf07 = Schlüsseldatei, als Administrator gelesen

# The system asks for an administrator's password, once. The key then goes into the vault as one of your own: from then on your vault keeps it, not the file's owner, and it syncs to your other devices.
tfd88dc14 = Das System fragt einmal nach dem Passwort eines Administrators. Danach kommt der Schlüssel als einer Ihrer eigenen in den Tresor: von da an bewahrt ihn Ihr Tresor auf, nicht der Besitzer der Datei, und er wird mit Ihren anderen Geräten synchronisiert.

# This host cannot be found in hosts.toml.
ta0e18527 = Dieser Host ist nicht in hosts.toml zu finden.

# You may connect to the hosts of {name}, not change them.
t90a5554d = Du darfst dich mit den Hosts von { $name } verbinden, sie aber nicht ändern.

# This host's collection is no longer synced here.
tdd3d6aa3 = Die Sammlung dieses Hosts wird hier nicht mehr synchronisiert.

# {name} copy
t0d616a81 = { $name } Kopie

# Choose
t73c66160 = Auswählen

# Chosen here: the host is not asked which system it runs.
tcef39ba0 = Hier gewählt: Der Host wird nicht gefragt, welches System er ausführt.

# Automatic: {system}
td31d5fc9 = Automatisch: { $system }

# Seen on the host, which is asked again at most once a day.
tfafb596b = Vom Host gemeldet; er wird höchstens einmal am Tag erneut gefragt.

# The host would not say which system it runs. It is asked again at most once a day.
t65649443 = Der Host hat nicht verraten, welches System er ausführt. Er wird höchstens einmal am Tag erneut gefragt.

# Shows the system the host runs, once it has connected.
t1cc0e6ad = Zeigt das System des Hosts, sobald er verbunden war.

# Icon
t68e6cb10 = Symbol

# Change
ta1de2fdd = Ändern

# Systems
t39f411dd = Systeme

# Cloud
tc0821b1e = Cloud

# Themes
tbf419633 = Themen

# No icon matches.
t23c804ac = Kein Symbol passt.

# host name
t8465975e = Hostname

# Reaches
t9a71395c = Erreicht

# Key
tcd1ac90c = Schlüssel

# Through
t2e38a41a = Über

# Forwards
t5567756b = Weiterleitungen

# It could not be read.
t54886f1b = Konnte nicht gelesen werden.

# From ~/.ssh/config
t85f5968b = Aus ~/.ssh/config

# Host from ~/.ssh/config
t6a7dc843 = Host aus ~/.ssh/config

# shellwing reads this file but never writes to it. Edit it in your editor, or make a copy here to add a group, a theme, forwards or a saved password.
t509e342f = shellwing liest diese Datei, schreibt aber nie hinein. Bearbeite sie in deinem Editor oder erstelle hier eine Kopie, um eine Gruppe, ein Design, Weiterleitungen oder ein gespeichertes Passwort hinzuzufügen.

# Open config file
t54ea8995 = Konfigurationsdatei öffnen

# Copy to my hosts
t72c32fa6 = Zu meinen Hosts kopieren

# New host
t5c18d08d = Neuer Host

# Saved in hosts.toml
teae7befe = In hosts.toml gespeichert

# Alias for the command line
ted5013c8 = Alias für die Befehlszeile

# Address
t700560f3 = Adresse

# User
te0a63e12 = Benutzer

# Sign in
t744be623 = Anmeldung

# {name} · in the vault · {kind}
tbf1c044e = { $name } · im Tresor · { $kind }

# Choose a key
t32d1fb40 = Schlüssel wählen

# {name}   in the vault · {kind}
ta6d50f9b = { $name }   im Tresor · { $kind }

# Another key file…
t6f4497c1 = Andere Schlüsseldatei…

# Key file as administrator…
t7c2b0195 = Schlüsseldatei als Administrator…

# + Generate a key for this host
ta1a39e38 = + Schlüssel für diesen Host erzeugen

# + Generate a key for {host}
t2065d130 = + Schlüssel für { $host } erzeugen

# the host
t39dac2c6 = dem Host

# {name} is new: {host} does not have it yet. Saving and installing signs in once another way (a password, say), then adds it.
t7ecf0d6d = { $name } ist neu: Auf { $host } fehlt er noch. Speichern und Installieren meldet sich einmal auf anderem Weg an (etwa per Passwort) und fügt ihn dann hinzu.

# Save and install on {host}
t1707b1d3 = Speichern und auf { $host } installieren

# This key is in your own vault: the others with access to {name} cannot sign in with it. Choose a key file they have, a password, or the organization's certificates.
t123028f6 = Dieser Schlüssel liegt in deinem eigenen Tresor: Die anderen mit Zugriff auf { $name } können sich damit nicht anmelden. Wähle eine Schlüsseldatei, die sie haben, ein Passwort oder die Zertifikate der Organisation.

# Tries the agent, then your keys in ~/.ssh and the vault, then asks for a password, like ssh.
t786a9bff = Versucht den Agent, dann deine Schlüssel in ~/.ssh und im Tresor, dann fragt es nach einem Passwort, wie ssh.

# Kept in the vault: no passphrase to ask for.
t74ee0f69 = Im Tresor gespeichert: keine Passphrase nötig.

# Passphrase: asked for when needed, and can be saved in the vault.
tbdfc0bf6 = Passphrase: wird bei Bedarf abgefragt und kann im Tresor gespeichert werden.

# Asked for when connecting, and can be saved in the vault.
ta6140863 = Wird beim Verbinden abgefragt und kann im Tresor gespeichert werden.

# Uses the keys in your ssh-agent.
t3a4ba988 = Nutzt die Schlüssel in deinem ssh-agent.

# {name} (from the group)
t5d454f47 = { $name } (von der Gruppe)

# Same as the group
t046bf19d = Wie die Gruppe

# A certificate from the organization is tried first, before the way above.
t07c38387 = Ein Zertifikat der Organisation wird zuerst versucht, vor der Methode oben.

# + Add jump
t3f09cb93 = + Jump-Host hinzufügen

# Route
td7d630be = Route

# Jump through, in order
tfc8a9b1f = Über diese Hosts, der Reihe nach

# Enter adds what you typed · Esc stops adding
ta13c2c20 = Enter fügt das Eingegebene hinzu · Esc beendet das Hinzufügen

# Or through a command
t7ba76a07 = Oder über einen Befehl

# Its input and output carry the connection, as ssh's ProxyCommand: %h, %p, %r and %n are the host, port, user and name. It runs on computers, not phones.
t011a46a2 = Seine Ein- und Ausgabe tragen die Verbindung, wie bei ProxyCommand von ssh: %h, %p, %r und %n sind Host, Port, Benutzer und Name. Er läuft auf Computern, nicht auf Telefonen.

# + Add forward
tcfdf6ef4 = + Weiterleitung hinzufügen

# Port forwarding
tb033f949 = Portweiterleitung

# Set up every time this host connects.
t0d74aaf9 = Wird bei jeder Verbindung dieses Hosts eingerichtet.

# Sync
t89a71bba = Sync

# Keep on this device only
t20b0191f = Nur auf diesem Gerät behalten

# Not synced: other devices do not see this host.
t657130a6 = Nicht synchronisiert: andere Geräte sehen diesen Host nicht.

# Synced with your other devices when sync is on.
tb80f1c8f = Wird mit deinen anderen Geräten synchronisiert, wenn Sync aktiv ist.

# {n} (this host only)
tb6562d26 = { $n } (nur dieser Host)

# Organize
t6ddb17ec = Ordnen

# My hosts
tcb6506f0 = Meine Hosts

# Saved in
tf3fe99c3 = Gespeichert in

# Everybody with access to the collection sees it, end-to-end encrypted.
t4152ce3a = Alle mit Zugriff auf die Sammlung sehen ihn, Ende-zu-Ende-verschlüsselt.

# Only you see it, on your devices.
t6f22a0a3 = Nur du siehst ihn, auf deinen Geräten.

# Saving moves it from {from} to {to}: it is deleted for everybody with access to {from}.
t4c0827d7 = Beim Speichern wird er von { $from } nach { $to } verschoben: Für alle mit Zugriff auf { $from } wird er gelöscht.

# Saving moves it from {from} to {to}.
taf4375c8 = Beim Speichern wird er von { $from } nach { $to } verschoben.

# In the collection {name}: everybody with access to it sees it.
t98d877a2 = In der Sammlung { $name }: Alle mit Zugriff darauf sehen ihn.

# Tags
t76bda0c0 = Tags

# + New group…
t9d11ac85 = + Neue Gruppe…

# New group's name
t2e4cb82f = Name der neuen Gruppe

# Made when you save this host.
taf695c2c = Wird beim Speichern dieses Hosts erstellt.

# Shown on the tab and the pane border
t090fc8f1 = Wird im Tab und am Rand des Bereichs angezeigt

# Favorite: listed first in the host list
t527b0c5e = Favorit: steht in der Hostliste oben

# Terminal
t93c562d1 = Terminal

# Theme
t4eaf7c92 = Design

# Run after connecting
t2b3c50ce = Nach dem Verbinden ausführen

# Typed into the shell once it is ready, after every connect and reconnect.
t2ac048fc = Wird in die Shell eingegeben, sobald sie bereit ist, nach jedem Verbinden und Wiederverbinden.

# App setting
t4e528c40 = App-Einstellung

# Ask
t7cfd61b2 = Fragen

# Accept new
ta6e1de9b = Neue akzeptieren

# Strict
t6d561894 = Strikt

# Always
tad4bbd04 = Immer

# Never
tb2ff2b29 = Nie

# none
tada7afdb = keine

# {s} s
te78896af = { $s } s

# Advanced
t60f3de7b = Erweitert

# Unknown host key
t57114866 = Unbekannter Host-Schlüssel

# The app's setting is {app_key} now. A changed key is always refused.
t6669805b = Die App-Einstellung ist derzeit { $app_key }. Ein geänderter Schlüssel wird immer abgelehnt.

# Session log
t54c8d181 = Sitzungsprotokoll

# Always: each session is logged to a file from its start. Never: not even when the app logs every session. The app logs {logs} now.
t9ccf92c6 = Immer: jede Sitzung wird von Beginn an in eine Datei protokolliert. Nie: auch dann nicht, wenn die App jede Sitzung protokolliert. Die App protokolliert derzeit { $logs }.

# every session
t4dbfb628 = jede Sitzung

# Keepalive
t3d5b35a9 = Keepalive

# Seconds between checks; 0: none. Empty: the app's setting ({app_alive}).
t66f5835d = Sekunden zwischen Prüfungen; 0: keine. Leer: Einstellung der App ({ $app_alive }).

# Forward my agent to this host
t80664148 = Meinen Agent an diesen Host weiterleiten

# While you are connected, whoever is root on this host can sign in elsewhere with your keys too. Only for hosts you trust.
t741afb89 = Solange du verbunden bist, kann jeder mit Root-Rechten auf diesem Host sich auch anderswo mit deinen Schlüsseln anmelden. Nur für Hosts, denen du vertraust.

# From this host you could then git push or ssh further with the keys on this computer; they are never copied there.
t01f5f399 = Von diesem Host aus kannst du dann mit den Schlüsseln dieses Computers git push ausführen oder dich per ssh weiterverbinden; sie werden nie dorthin kopiert.

# X11 windows
td33b1f40 = X11-Fenster

# As ~/.ssh/config
tff363503 = Wie in ~/.ssh/config

# Untrusted
tb69519d9 = Nicht vertrauenswürdig

# Trusted
t102c70dc = Vertrauenswürdig

# Lets programs on the host open windows here, on an X server. Untrusted ones are kept from your other windows and keyboard; trusted ones are not, so only for hosts you trust.
t07477a92 = Lässt Programme auf dem Host hier Fenster öffnen, auf einem X-Server. Nicht vertrauenswürdige bleiben von deinen anderen Fenstern und der Tastatur getrennt; vertrauenswürdige nicht, also nur für Hosts, denen du vertraust.

# Some fields need a look.
teaa35f1a = Einige Felder sind zu prüfen.

# Delete {title} for everybody with access to {collection}?
t29fd2554 = { $title } für alle mit Zugriff auf { $collection } löschen?

# Delete {title} from hosts.toml?
t596a83da = { $title } aus hosts.toml löschen?

# Duplicate
tfc330336 = Duplizieren

# Save and connect
t83731197 = Speichern und verbinden

# Command palette
td54729b1 = Befehlspalette

# New tab
td3a5555a = Neuer Tab

# Close the pane
tc4b0686e = Bereich schließen

# Split right
t7c661b21 = Rechts teilen

# Split down
t8ebf2909 = Unten teilen

# Pane to the left
tbf1cdf5c = Bereich links

# Pane to the right
tddc060a9 = Bereich rechts

# Pane above
t842141d6 = Bereich oben

# Pane below
t46005f86 = Bereich unten

# Next tab
tb7610e87 = Nächster Tab

# Previous tab
t2908a747 = Vorheriger Tab

# Go to tab 1–9
t412f3292 = Zu Tab 1–9 wechseln

# Every tab, by host
td3226d58 = Alle Tabs, nach Host

# Host list
t2c78c1d9 = Hostliste

# Find in the pane
t9dcfe91c = Im Bereich suchen

# Type in every pane
t5938c30b = In alle Bereiche tippen

# Settings
t4b058728 = Einstellungen

# Next theme
t9f747e2d = Nächstes Design

# Previous theme
t4c4139ed = Vorheriges Design

# Quit
tc7b3d356 = Beenden

# Paste
tb34a0288 = Einfügen

# Larger text
t0acf4d25 = Größere Schrift

# Smaller text
t3c9ae792 = Kleinere Schrift

# Text at its set size
tfd1aa132 = Schrift in eingestellter Größe

# Scroll up a page
t3904cd21 = Eine Seite nach oben scrollen

# Scroll down a page
t6cd6ecda = Eine Seite nach unten scrollen

# Back to the bottom
t8f497cc3 = Zurück nach unten

# {key} alone is for typing: hold Cmd, Ctrl or Option with it.
ta81ce4ca = { $key } allein dient zum Tippen: Halte dazu Cmd, Ctrl oder Option gedrückt.

# {key} alone is for typing: hold Ctrl or Alt with it.
t834f7024 = { $key } allein dient zum Tippen: Halte dazu Ctrl oder Alt gedrückt.

# {key} belongs to the system: it never reaches Shellwing.
tcf75feb6 = { $key } gehört zum System: Die Taste kommt nie bei Shellwing an.

# {key} is {what}, which cannot be changed.
t01906ac3 = { $key } ist „{ $what }“ und lässt sich nicht ändern.

# config.toml, [shortcuts]: no shortcut is named `{name}`.
t331b3467 = config.toml, [shortcuts]: Es gibt kein Tastenkürzel namens `{ $name }`.

# config.toml, [shortcuts] {name}: `{key}`: {error}
tb915b010 = config.toml, [shortcuts] { $name }: `{ $key }`: { $error }

# config.toml, [shortcuts] {name}: {why}
t71adda1f = config.toml, [shortcuts] { $name }: { $why }

# config.toml, [shortcuts]: `{key}` is given to both {kept} and {lost}; {kept} keeps it.
te833da37 = config.toml, [shortcuts]: `{ $key }` ist sowohl { $kept } als auch { $lost } zugewiesen; { $kept } behält es.

# config.toml, [shortcuts] {name}: `{key}` does not fit; only go_to_tab takes `digit` (1 to 9), and it takes nothing else.
ta357f31b = config.toml, [shortcuts] { $name }: `{ $key }` passt nicht; nur go_to_tab nimmt `digit` (1 bis 9), und sonst nichts.

# Import
t573e0af4 = Importieren

# No hosts in it.
tbb05fee9 = Darin sind keine Hosts.

# Looking for other SSH apps…
tb71f4415 = Andere SSH-Apps werden gesucht…

# No other SSH app with hosts was found here.
tecba4271 = Hier wurde keine andere SSH-App mit Hosts gefunden.

# Import hosts
t956d1e67 = Hosts importieren

# Found on this computer
td811df9d = Auf diesem Computer gefunden

# Or a file another app exported
t9e7f0266 = Oder eine Datei, die eine andere App exportiert hat

# Choose a file or folder…
t379a2c2c = Datei oder Ordner wählen…

# PuTTY or KiTTY .reg, MobaXterm .mxtsessions, SecureCRT's XML or Sessions folder, Xshell .xts or Sessions folder, Tabby's config.yaml, an ssh config, or CSV with a header.
tf846074b = PuTTY- oder KiTTY-.reg, MobaXterm-.mxtsessions, das XML oder der Sessions-Ordner von SecureCRT, Xshell-.xts oder der Sessions-Ordner, Tabbys config.yaml, eine ssh-Konfiguration oder CSV mit Kopfzeile.

# Passwords are not imported: a host asks for its own the first time, and offers to keep it in the vault.
t1b7a0685 = Passwörter werden nicht importiert: Ein Host fragt beim ersten Mal nach seinem und bietet an, es im Tresor zu speichern.

# Import from {app}
tb591e273 = Aus { $app } importieren

# {n} host checked, of {total}. | {n} hosts checked, of {total}.
t18f6360c =
    { $n ->
        [one] { $n } von { $total } Hosts ausgewählt.
       *[other] { $n } von { $total } Hosts ausgewählt.
    }

# {was} here is another host: named apart.
t3dd0ab4e = Hier heißt schon ein anderer Host { $was }: anders benannt.

# Already here as {name}.
t536acaec = Schon hier als { $name }.

# Added: other hosts go through it.
te8d2ba16 = Hinzugefügt: Andere Hosts springen über ihn.

# No group
t2721e1c1 = Keine Gruppe

# {n} left out | {n} left out
t1e072c4b =
    { $n ->
        [one] { $n } ausgelassen
       *[other] { $n } ausgelassen
    }

# This is not a file hosts can be imported from.
tad56c9e9 = Aus dieser Datei lassen sich keine Hosts importieren.

# {app} keeps this file encrypted, so it cannot be read here.
t63a77bb5 = { $app } verschlüsselt diese Datei, daher kann sie hier nicht gelesen werden.

# Cannot read it: {e}
t4fd94e68 = Kann nicht gelesen werden: { $e }

# Its key is PuTTY's .ppk: convert it with puttygen (OpenSSH format) to sign in with it.
t484769a7 = Sein Schlüssel ist eine PuTTY-.ppk: Mit puttygen ins OpenSSH-Format umwandeln, um sich damit anzumelden.

# Its key {name} is in {app}'s own store: export it there, then add it under Keys.
t09682d64 = Sein Schlüssel { $name } liegt im eigenen Speicher von { $app }: Dort exportieren und dann unter Schlüssel hinzufügen.

# Its jump host {name} is not among the hosts: left out.
t00d9e5b4 = Sein Sprung-Host { $name } ist nicht unter den Hosts: ausgelassen.

# {name}: not SSH ({protocol})
te0c47344 = { $name }: kein SSH ({ $protocol })

# {name}: no address
t9f701d25 = { $name }: keine Adresse

# Reading…
t6aad8485 = Wird gelesen…

# Back
tc2954bc2 = Zurück

# Import {n} host | Import {n} hosts
t040b2da6 =
    { $n ->
        [one] { $n } Host importieren
       *[other] { $n } Hosts importieren
    }

# Hide the password
te44ecfcb = Passwort verbergen

# Show the password
t6d746fd8 = Passwort anzeigen

# Not read: the password was not given.
tf6b727a9 = Nicht gelesen: Das Passwort wurde nicht eingegeben.

# Not read: the system did not allow it.
t0def7028 = Nicht gelesen: Das System hat es nicht erlaubt.

# This system cannot ask for an administrator's password.
t8f851e9c = Dieses System kann nicht nach dem Passwort eines Administrators fragen.

# Not read: {why}
t9133669c = Nicht gelesen: { $why }

# Ed25519 (recommended)
t7294b934 = Ed25519 (empfohlen)

# A name, to tell your keys apart
t6c2bbece = Ein Name, um deine Schlüssel zu unterscheiden

# Copied the public key.
t66ef7116 = Öffentlicher Schlüssel kopiert.

# Not renamed: {e}
t836adf69 = Nicht umbenannt: { $e }

# Servers that have its public key will not let it in from here any more, from any of your devices.
tf9cc53bc = Server mit seinem öffentlichen Schlüssel lassen ihn von hier aus nicht mehr zu, von keinem deiner Geräte.

# {hosts} sign in with it: they will try the other ways (the agent, ~/.ssh, a password) instead. Servers that have its public key keep it until you remove it there.
t20cb489a = { $hosts } melden sich damit an: sie versuchen stattdessen die anderen Wege (Agent, ~/.ssh, Passwort). Server mit seinem öffentlichen Schlüssel behalten ihn, bis du ihn dort entfernst.

# Deleted {name}.
t0c7abd07 = { $name } gelöscht.

# Not deleted: {e}
t12e9b880 = Nicht gelöscht: { $e }

# The two passphrases differ.
teb0402b1 = Die beiden Passphrasen stimmen nicht überein.

# the key is not in the vault
t7ab0b044 = der Schlüssel ist nicht im Tresor

# the key does not read
t25447ed3 = der Schlüssel ist nicht lesbar

# Written to {path} and its .pub.
td30d7d74 = In { $path } und die zugehörige .pub geschrieben.

# Not written: {e}
t3ccd278a = Nicht geschrieben: { $e }

# Cannot read {path}: {e}
t7b24cd24 = { $path } nicht lesbar: { $e }

# Saved the passphrase of {file_name}: it is not asked for again.
t181d393f = Passphrase von { $file_name } gespeichert: sie wird nicht mehr abgefragt.

# Not saved: {e}
ta9354472 = Nicht gespeichert: { $e }

# {name} is in the vault now, and syncs to your other devices.
td3d8b162 = { $name } ist jetzt im Tresor und wird mit deinen anderen Geräten synchronisiert.

# {name} is in the ssh-agent now, until it stops.
tf6d081d4 = { $name } ist jetzt im ssh-agent, bis dieser beendet wird.

# Not added: {e}
t6ff07db9 = Nicht hinzugefügt: { $e }

# {name} is out of the ssh-agent.
t5ed55b5e = { $name } ist nicht mehr im ssh-agent.

# Not removed: {e}
t7b4feb23 = Nicht entfernt: { $e }

# The key is not in the vault.
t16ca2ffe = Der Schlüssel ist nicht im Tresor.

# Forgot the passphrase of {path}: it is asked for again.
t4b242af5 = Passphrase von { $path } vergessen: sie wird wieder abgefragt.

# Not forgotten: {e}
t0e3fb3a1 = Nicht vergessen: { $e }

# not used by a host yet
t7a67a5ad = noch von keinem Host genutzt

# used by {one}
tefe52e8f = genutzt von { $one }

# used by {a}, {b}
t72e17f0a = genutzt von { $a }, { $b }

# used by {n} host | used by {n} hosts
tb629858a =
    { $n ->
        [one] genutzt von { $n } Host
       *[other] genutzt von { $n } Hosts
    }

# Copy public key
tccf653ee = Öffentlichen Schlüssel kopieren

# Install on…
t0dfc84df = Installieren auf…

# no passphrase
ta9025922 = keine Passphrase

# passphrase saved in the vault
t2c083e8e = Passphrase im Tresor gespeichert

# passphrase
t643fc8a5 = Passphrase

# also in the vault
t867e5d66 = auch im Tresor

# the same key as {path}
t0e1c7d80 = derselbe Schlüssel wie { $path }

# the same key as {name} in the vault
tdfa4ba60 = derselbe Schlüssel wie { $name } im Tresor

# only in the agent
t3c2bc198 = nur im Agent

# the agent's key
t7e7cc13c = Schlüssel des Agents

# (no comment)
t786863d8 = (kein Kommentar)

# Export to file…
t7b929ace = In Datei exportieren…

# A passphrase, or none
t79f95085 = Eine Passphrase oder keine

# The passphrase again
tc3b3d2cc = Passphrase wiederholen

# Remove from ssh-agent
td745f8e9 = Aus ssh-agent entfernen

# Add to ssh-agent
t44341cdb = Zu ssh-agent hinzufügen

# Copy to vault
t7ac5f049 = In den Tresor kopieren

# Save its passphrase…
tf91e6d9a = Passphrase speichern…

# Forget its saved passphrase
tc70cfa3b = Gespeicherte Passphrase vergessen

# Generate a key
t1824e4f6 = Schlüssel erzeugen

# Only for you, to tell your keys apart.
te5c40fac = Nur für dich, um deine Schlüssel zu unterscheiden.

# Type
td155d06d = Typ

# Ed25519 is short, fast and taken by OpenSSH 6.5 and later. RSA for very old servers.
t4146388b = Ed25519 ist kurz, schnell und wird ab OpenSSH 6.5 akzeptiert. RSA für sehr alte Server.

# Comment
t984f9ffe = Kommentar

# Written at the end of the public key: what a server's authorized_keys shows.
t2a1f71fd = Steht am Ende des öffentlichen Schlüssels: das, was authorized_keys auf einem Server zeigt.

# Kept in the vault, encrypted, and synced to your other devices, so it needs no passphrase. To use it with ssh or git too, export it to a file, with a passphrase if you like.
t504dc243 = Wird verschlüsselt im Tresor gespeichert und mit deinen anderen Geräten synchronisiert, daher braucht er keine Passphrase. Um ihn auch mit ssh oder git zu nutzen, exportiere ihn in eine Datei, auf Wunsch mit Passphrase.

# Generating…
t12235a6b = Wird erzeugt…

# Generate
tc75562b2 = Erzeugen

# {name} is ready
t17060a6b = { $name } ist bereit

# A server lets this key in once its public key is in the server's ~/.ssh/authorized_keys. Install it on a host from here, or copy it into a web console (GitHub, GitLab, a cloud provider).
tb989d6aa = Ein Server lässt diesen Schlüssel zu, sobald sein öffentlicher Schlüssel in ~/.ssh/authorized_keys auf dem Server steht. Installiere ihn von hier aus auf einem Host oder kopiere ihn in eine Webkonsole (GitHub, GitLab, ein Cloud-Anbieter).

# Public key
t9981f45f = Öffentlicher Schlüssel

# Done
t8dd31791 = Fertig

# Install on a host…
ta8313af0 = Auf einem Host installieren…

# Import a key file as administrator
t74d1b96b = Schlüsseldatei als Administrator importieren

# Rename the key
t2c552c07 = Schlüssel umbenennen

# Rename
tc80631f3 = Umbenennen

# Export {name}
t78124df8 = { $name } exportieren

# Written as an OpenSSH key file, for ssh, git and other tools, with its .pub beside it. A passphrase locks the file; the key in the vault stays as it is.
teb4d5edb = Wird als OpenSSH-Schlüsseldatei für ssh, git und andere Tools geschrieben, mit der .pub daneben. Eine Passphrase sperrt die Datei; der Schlüssel im Tresor bleibt unverändert.

# Passphrase
t191a2dc5 = Passphrase

# Again
t58fb56ef = Wiederholen

# Choose where…
t65990425 = Speicherort wählen…

# Unlock {path}
ta8940d72 = { $path } entsperren

# This key file has a passphrase. Type it to copy the key into the vault, where it needs none; the file stays as it is.
tc1aba63d = Diese Schlüsseldatei hat eine Passphrase. Gib sie ein, um den Schlüssel in den Tresor zu kopieren, wo er keine braucht; die Datei bleibt unverändert.

# This key file has a passphrase. Type it to hand the key to the ssh-agent; the file stays as it is.
td51093f3 = Diese Schlüsseldatei hat eine Passphrase. Gib sie ein, um den Schlüssel an den ssh-agent zu übergeben; die Datei bleibt unverändert.

# Save the passphrase of {path}
ta6e38b23 = Passphrase von { $path } speichern

# Kept in the vault, encrypted, and synced: shellwing then signs in with this key without asking, here and on your other devices.
tf45d84f1 = Wird verschlüsselt im Tresor gespeichert und synchronisiert: shellwing meldet sich dann ohne Nachfrage mit diesem Schlüssel an, hier und auf deinen anderen Geräten.

# Asking the agent…
tabb2eee4 = Agent wird abgefragt…

# No agent, or it holds no keys.
tcad7e01e = Kein Agent, oder er hat keine Schlüssel.

# Keys
t602b32ed = Schlüssel

# Import key file…
t68acce01 = Schlüsseldatei importieren…

# As administrator…
t51b1ff28 = Als Administrator…

# Generate key…
t0d000853 = Schlüssel erzeugen…

# Keys for signing in to servers. Keys you generate or import here are kept in the vault, encrypted, and sync to your other devices.
t9da1da72 = Schlüssel zum Anmelden an Servern. Hier erzeugte oder importierte Schlüssel werden verschlüsselt im Tresor gespeichert und mit deinen anderen Geräten synchronisiert.

# The vault cannot be read: {p}
t650c9448 = Der Tresor ist nicht lesbar: { $p }

# In the vault
ta13ebcfd = Im Tresor

# synced · used only by shellwing
t0714e99d = synchronisiert · nur von shellwing genutzt

# None yet: generate one, or copy one of your key files here.
t95a0c0ba = Noch keine: erzeuge einen oder kopiere eine deiner Schlüsseldateien hierher.

# In ~/.ssh
t6420c141 = In ~/.ssh

# key files on this computer, shared with ssh and git
t77dbc96f = Schlüsseldateien auf diesem Computer, gemeinsam mit ssh und git genutzt

# No key files.
t4c7991a8 = Keine Schlüsseldateien.

# In ssh-agent
t98288f7c = Im ssh-agent

# offered first when connecting
tc83ab408 = wird beim Verbinden zuerst angeboten

# Hosts set to Automatic try the agent, then ~/.ssh, then the vault, then ask for a password.
t0d28103e = Hosts mit Automatisch versuchen den Agent, dann ~/.ssh, dann den Tresor und fragen dann nach einem Passwort.

# Find a host, or type one to find hashed lines
te7877ac6 = Host suchen oder eingeben, um gehashte Zeilen zu finden

# Cannot read known_hosts: {e}
t57b65f0a = known_hosts nicht lesbar: { $e }

# Removed line {line}: the next connection to it asks about its key. The file as it was is known_hosts.old.
tcea0bcc6 = Zeile { $line } entfernt: die nächste Verbindung dorthin fragt nach seinem Schlüssel. Die Datei im alten Zustand liegt in known_hosts.old.

# No hosts yet: each one you trust is added here.
t72b46d71 = Noch keine Hosts: jeder, dem du vertraust, wird hier hinzugefügt.

# None matches.
tc9b5b29c = Kein Treffer.

# a hashed name
t87a3980c = ein gehashter Name

# {typed} (hashed)
t63339ce3 = { $typed } (gehasht)

# {names} and {hashed} hashed
ta6fa2480 = { $names } und { $hashed } gehashte

# revoked
tb4e706f5 = widerrufen

# certificate authority
t5299ff65 = Zertifizierungsstelle

# {fingerprint} · line {line}
t25339948 = { $fingerprint } · Zeile { $line }

# Known hosts
tc951355f = Bekannte Hosts

# Open known_hosts
t61ed7186 = known_hosts öffnen

# The servers you trust, and their keys, from {path}: the same file ssh reads. A server showing another key is refused, and its pane says what changed. Removing one makes the next connection ask about it again.
tfb280692 = Die Server, denen du vertraust, und ihre Schlüssel, aus { $path }: dieselbe Datei, die ssh liest. Ein Server mit einem anderen Schlüssel wird abgelehnt, und sein Bereich zeigt, was sich geändert hat. Nach dem Entfernen fragt die nächste Verbindung erneut nach.

# {n} key | {n} keys
tc219ff12 =
    { $n ->
        [one] { $n } Schlüssel
       *[other] { $n } Schlüssel
    }

# Snippet library
t1212f75d = Snippet-Bibliothek

# Its tool (PostgreSQL)
tff6e50ee = Sein Tool (PostgreSQL)

# Its task (Backup)
t301e1817 = Seine Aufgabe (Backup)

# Both (PostgreSQL · Backup)
t116d70a6 = Beides (PostgreSQL · Backup)

# Find a command: a tool, a task, a word…
tc13a8368 = Befehl suchen: ein Tool, eine Aufgabe, ein Wort…

# The vault is locked: unlock it in the main window.
te327c98e = Der Tresor ist gesperrt: Entsperre ihn im Hauptfenster.

# {n} snippet added: run it from the palette. | {n} snippets added: run them from the palette.
t10cc86d5 =
    { $n ->
        [one] { $n } Snippet hinzugefügt: Führe es aus der Palette aus.
       *[other] { $n } Snippets hinzugefügt: Führe sie aus der Palette aus.
    }

# Every task
t27417099 = Alle Aufgaben

# Not added yet
t18e34a9e = Noch nicht hinzugefügt

# Every tool
t72ff8f76 = Alle Tools

# Added
tb35c3185 = Hinzugefügt

# Nothing here: try other words, or every task.
ta46c06a7 = Nichts gefunden: Versuche andere Wörter oder alle Aufgaben.

# Pick the {n} not added yet | Pick all {n} not added yet
tb7c21d1f =
    { $n ->
        [one] Den { $n } noch nicht hinzugefügten auswählen
       *[other] Alle { $n } noch nicht hinzugefügten auswählen
    }

# Pick the {n} shown | Pick all {n} shown
tbaef77d7 =
    { $n ->
        [one] Den { $n } angezeigten auswählen
       *[other] Alle { $n } angezeigten auswählen
    }

# Makes changes
te471188d = Ändert etwas

# Added ✓
t27d1ed36 = Hinzugefügt ✓

# Added ×{n}
t9e411fdf = Hinzugefügt ×{ $n }

# Click a command to see it, and adjust it before adding. Tick those to add.
t72e679a1 = Klicke auf einen Befehl, um ihn anzusehen und vor dem Hinzufügen anzupassen. Hake die an, die du hinzufügen willst.

# Docs ↗
tffd1857b = Doku ↗

# Options
t353e0d45 = Optionen

# Run with sudo
tf1d67ebb = Mit sudo ausführen

# it needs root
t992a8383 = braucht root

# Runs
t9a5f395b = Ausführung

# On the host
t1842b6cb = Auf dem Host

# In a Docker container: asks which
te04a8531 = In einem Docker-Container: fragt, in welchem

# The files it reads or writes are the container's.
t33082a7c = Die Dateien, die er liest oder schreibt, sind die des Containers.

# None: it asks, or goes without
tfc99399b = Keine: Es fragt selbst oder kommt ohne aus

# It reads {var}: give it an environment that has it.
t1a1c7252 = Er liest { $var }: Gib ihm eine Umgebung, die { $var } enthält.

# has {var}
t4d81af7a = enthält { $var }

# None yet: add one in Settings › Environments.
t769ef9f6 = Noch keine: Füge in Einstellungen › Umgebungen eine hinzu.

# Asked when it runs: {names}. Once added, it is yours: edit it in its window.
tfc64bf52 = Beim Ausführen gefragt: { $names }. Nach dem Hinzufügen gehört es dir: Bearbeite es in seinem Fenster.

# It makes changes: added, it is typed and waits for you to press Enter.
t4d1e2e14 = Er ändert etwas: Hinzugefügt wird er nur eingetippt und wartet, bis du Enter drückst.

# In your snippets once. | In your snippets {n} times.
t028f555a =
    { $n ->
        [one] { $n }-mal in deinen Snippets.
       *[other] { $n }-mal in deinen Snippets.
    }

# {n} picked | {n} picked
tf375b5ad =
    { $n ->
        [one] { $n } ausgewählt
       *[other] { $n } ausgewählt
    }

# Tick the commands to add; each becomes a snippet of your own.
t71ce4a51 = Hake die Befehle an, die du hinzufügen willst; jeder wird zu einem eigenen Snippet.

# Add {n} to my snippets | Add {n} to my snippets
t9489b24d =
    { $n ->
        [one] { $n } zu meinen Snippets hinzufügen
       *[other] { $n } zu meinen Snippets hinzufügen
    }

# Add to my snippets
tacccc61d = Zu meinen Snippets hinzufügen

# File under
t7be2ad59 = Einordnen unter

# No config directory to save to.
ta5f37ee4 = Kein Konfigurationsverzeichnis zum Speichern.

# Theme `{want}` not found; using the default.
t1cda442a = Design `{ $want }` nicht gefunden; Standard wird verwendet.

# {host} sets its own theme in hosts.toml; change it there.
tec1b7d01 = { $host } legt in hosts.toml ein eigenes Design fest; ändere es dort.

# Theme `{id}` not found.
tbae3cb18 = Design `{ $id }` nicht gefunden.

# Blue and slate
t35054fdd = Blau und Schiefer

# Purple and pink
t6bae17ce = Lila und Pink

# Green and teal
tfc91f0a1 = Grün und Petrol

# Warm
t04a11b58 = Warm

# Gradient
t993c73c5 = Verlauf

# Gradient, light
td685ec1b = Verlauf, hell

# Light, cool
tf5e42e16 = Hell, kühl

# Light, warm
tdd571ace = Hell, warm

# Your themes
tb2e83d5c = Deine Designs

# About shellwing
t884dc61f = Über shellwing

# Settings…
t64d0d0b4 = Einstellungen…

# Services
t63b30055 = Dienste

# Hide shellwing
t0b646e04 = shellwing ausblenden

# Hide Others
tb1ea29d0 = Andere ausblenden

# Show All
ta23c130f = Alle einblenden

# Edit
tc2c76cb1 = Bearbeiten

# Cut
t58e25863 = Ausschneiden

# Select All
tcd7e3b12 = Alles auswählen

# Window
te78631fd = Fenster

# Minimize
tf0ffec5d = Im Dock ablegen

# Zoom
t62399752 = Zoomen

# Help
tb89df01a = Hilfe

# shellwing Website
t2900a847 = shellwing-Website

# Image from {host}
t4b45629c = Bild von { $host }

# Loading the image…
t457184d7 = Bild wird geladen…

# Image not synced yet
tf2f8e6ad = Bild noch nicht synchronisiert

# The image cannot be shown
teac0ac18 = Das Bild lässt sich nicht anzeigen

# The pasted image
t10124f90 = Das eingefügte Bild

# {name} is too large to be an image here.
t6bd6209b = { $name } ist zu groß für ein Bild hier.

# {name} cannot be read: {e}
teff3eb8d = { $name } lässt sich nicht lesen: { $e }

# {name} is not an image that can be read.
t53d0e31f = { $name } ist kein lesbares Bild.

# {name} is too large an image ({width} × {height}).
tad4a609d = { $name } ist ein zu großes Bild ({ $width } × { $height }).

# {host} is on a private network: its image was not downloaded.
tf2d8cf64 = { $host } ist in einem privaten Netz: sein Bild wurde nicht heruntergeladen.

# {name} could not be downloaded: {e}
t66ad539b = { $name } ließ sich nicht herunterladen: { $e }

# New note
t788c7123 = Neue Notiz

# Title
t24d471a9 = Titel

# No category
t44662d06 = Keine Kategorie

# Write here; Markdown shows as you type.
t117b6c23 = Hier schreiben; Markdown erscheint beim Tippen.

# Copy Image
tf77eb889 = Bild kopieren

# Save Image As…
t4504c6b5 = Bild speichern unter…

# It is not in the vault any more.
td11af590 = Sie ist nicht mehr im Tresor.

# Images show in Markdown notes; this note is plain text.
tb31ba949 = Bilder zeigen sich in Markdown-Notizen; diese Notiz ist reiner Text.

# Images go in while the note is edited.
t6f2c9191 = Bilder kommen hinein, während die Notiz bearbeitet wird.

# shellwing downloads them from {hosts}, which learn your address. They are then kept in the vault, encrypted, and the links in the note are replaced.
t4f35c5e2 = shellwing lädt sie von { $hosts } herunter, die dabei deine Adresse erfahren. Danach liegen sie verschlüsselt im Tresor, und die Links in der Notiz werden ersetzt.

# Some come over plain http: they could be altered on the way.
tfe0055bd = Manche kommen über einfaches http: Sie könnten unterwegs verändert werden.

# Download the note's image from the web? | Download the note's {n} images from the web?
t81c8cf06 =
    { $n ->
        [one] Das Bild der Notiz aus dem Web herunterladen?
       *[other] Die { $n } Bilder der Notiz aus dem Web herunterladen?
    }

# Export
te86349d3 = Exportieren

# Export the note?
t3fc8daf1 = Notiz exportieren?

# The note and its images are written as files, not encrypted: anyone who can read the folder can read them.
t599b6331 = Die Notiz und ihre Bilder werden als Dateien geschrieben, nicht verschlüsselt: Wer den Ordner lesen kann, kann sie lesen.

# Exported without an image not synced yet. | Exported without {n} images not synced yet.
t9b7fcb65 =
    { $n ->
        [one] Exportiert, ohne ein noch nicht synchronisiertes Bild.
       *[other] Exportiert, ohne { $n } noch nicht synchronisierte Bilder.
    }

# Not exported: {e}
t9d93dffa = Nicht exportiert: { $e }

# Insert
t0f317948 = Einfügen

# this note
t4545c373 = diese Notiz

# It goes from the vault, and from your other devices once they sync.
t3c6666da = Es wird aus dem Tresor entfernt und von deinen anderen Geräten, sobald sie synchronisieren.

# The vault's passphrase
tb66334ea = Passphrase des Tresors

# Wrong passphrase.
t2ebec270 = Falsche Passphrase.

# For a host ▾
tfa622581 = Für einen Host ▾

# No hosts yet.
t71734b03 = Noch keine Hosts.

# Saving…
tbd79b37d = Wird gespeichert…

# Saved
t8a6979e4 = Gespeichert

# Plain text
tb7fc0ade = Reiner Text

# Preview
tfdda4cf7 = Vorschau

# Sensitive
tf603feef = Vertraulich

# Show to AI
t2c763301 = Für AI sichtbar

# Download Image | Download {n} Images
t2594894c =
    { $n ->
        [one] Bild herunterladen
       *[other] { $n } Bilder herunterladen
    }

# Export…
tc8865b2d = Exportieren…

# Sensitive: its text shows once it is you.
tb81fab1b = Vertraulich: Der Text erscheint, sobald bestätigt ist, dass du es bist.

# Show the text
t0ff690fe = Text anzeigen

# Confirm it is you in the system's prompt…
t3ab56316 = Bestätige im Dialog des Systems, dass du es bist…

# No passphrase guards the vault, so anyone at this device can show it.
t41e36c52 = Keine Passphrase schützt den Tresor, also kann jeder an diesem Gerät ihn anzeigen.

# Insert into {pane}
t3d5eaffc = In { $pane } einfügen

# No shell to insert into
t825e7370 = Keine Shell zum Einfügen

# Insert Image…
t012e861b = Bild einfügen…

# Copy as Markdown
t944799cd = Als Markdown kopieren

# Turn into
t10726570 = Umwandeln in

# Text
t3e142d5e = Text

# Heading 1
ta590c41a = Überschrift 1

# Heading 2
ta490c287 = Überschrift 2

# Heading 3
ta390c0f4 = Überschrift 3

# Bulleted list
t1721be78 = Aufzählung

# Numbered list
t910847bb = Nummerierte Liste

# To-do
t082e6fd6 = Aufgabe

# Quote
t5abe5677 = Zitat

# Callout
t10591ec3 = Hinweis

# Code block
t3026e515 = Codeblock

# Insert row above
t2f1931cd = Zeile darüber einfügen

# Insert row below
t870e8f41 = Zeile darunter einfügen

# Duplicate row
te898fcce = Zeile duplizieren

# Insert column left
tb49d3fc3 = Spalte links einfügen

# Insert column right
t60f12dcc = Spalte rechts einfügen

# Align left
tbdd22217 = Linksbündig

# Align center
t76127b0f = Zentriert

# Align right
t1a76ce88 = Rechtsbündig

# Grid style
t531d1674 = Gitter

# Striped style
t10b52f0d = Gestreift

# Header style
te7eb6c45 = Mit Kopfzeile

# Minimal style
t70f1e7d5 = Minimal

# Delete row
t33de1b52 = Zeile löschen

# Delete column
tea682d34 = Spalte löschen

# Delete table
t29ccb392 = Tabelle löschen

# Untitled note
t4ce277c4 = Notiz ohne Titel

# Recent
t50e888fe = Zuletzt

# Snippets
t648fcbf7 = Snippets

# Environments
t273b1ccb = Umgebungen

# Config files
t16261310 = Konfigurationsdateien

# Notes
t0ff01b6a = Notizen

# Actions
te65fb504 = Aktionen

# Find a host, or type user@host
t18f005c7 = Host suchen oder user@host eingeben

# Find a saved password or passphrase
t8452d3bc = Gespeichertes Passwort oder Passphrase suchen

# Find a theme
ta5e61028 = Design suchen

# Connect
tdb89a899 = Verbinden

# Connect to {typed}
t51c5c888 = Mit { $typed } verbinden

# a new address; a Host block in ~/.ssh/config applies
t69b58e6c = eine neue Adresse; ein Host-Block in ~/.ssh/config gilt

# {n} more in the snippet library… | {n} more in the snippet library…
t51d15edf =
    { $n ->
        [one] { $n } weiterer in der Snippet-Bibliothek…
       *[other] { $n } weitere in der Snippet-Bibliothek…
    }

# Enter again to forget
t850e9777 = Erneut Enter zum Vergessen

# Nothing matches.
tf8e003c3 = Keine Treffer.

# ↑↓ move   Tab next group   Enter go to   {new_tab} new tab   Esc close   type > for actions only
tb494b680 = ↑↓ bewegen   Tab nächste Gruppe   Enter hingehen   { $new_tab } neuer Tab   Esc schließen   > tippen nur für Aktionen

# ↑↓ preview   Enter keep   Esc go back
t60259b3c = ↑↓ Vorschau   Enter behalten   Esc zurück

# ↑↓ move   Enter twice forget   Esc close   secrets are never shown
tbc202ae0 = ↑↓ bewegen   zweimal Enter vergessen   Esc schließen   Geheimnisse werden nie angezeigt

# Enter copies   Esc close
t39061ccf = Enter kopieren   Esc schließen

# Enter answers   Esc cancels
tbfdc091c = Enter antworten   Esc abbrechen

# ↑↓ move   Enter choose   Esc cancel
te39c67c2 = ↑↓ bewegen   Enter wählen   Esc abbrechen

# Find hosts
t1f19b271 = Hosts suchen

# sudo password
t6f1147fd = sudo-Passwort

# Run on hosts
t20ee87e4 = Auf Hosts ausführen

# Choose at least one host.
t98a361a0 = Wähle mindestens einen Host.

# Type a command or a script first.
tc08b2b46 = Gib zuerst einen Befehl oder ein Skript ein.

# The script is larger than {kb} KB.
t3c583c57 = Das Skript ist größer als { $kb } KB.

# none chosen
t23b63bc7 = keiner ausgewählt

# {picked} of {all}
tb6c0f13d = { $picked } von { $all }

# No hosts yet: add one in the host list.
tb1cb1380 = Noch keine Hosts: Füge einen in der Hostliste hinzu.

# chosen
t88efc3c3 = gewählt

# from #!
te59619bf = aus #!

# default
t933b5bde = Standard

# Command or script
t9263b49e = Befehl oder Skript

# Open file…
teb1476db = Datei öffnen…

# From a snippet…
t5b2e9f81 = Aus einem Snippet…

# From the first line
t4eea1d86 = Aus der ersten Zeile

# No snippets yet.
ta1f34f58 = Noch keine Snippets.

# At most
tc4220f87 = Höchstens

# at once
t73078e59 = gleichzeitig

# Give up after
t72dfc173 = Aufgeben nach

# seconds
t66b6cdea = Sekunden

# One host first, the rest when you say
t2dc320ca = Erst ein Host, der Rest auf dein Zeichen

# Cmd+Enter runs
tc5c50a00 = Cmd+Enter ausführen

# Ctrl+Enter runs
t1e0dc7f1 = Ctrl+Enter ausführen

# Run
t8d57e66a = Ausführen

# Run on {n} host | Run on {n} hosts
t9f3562b2 =
    { $n ->
        [one] Auf { $n } Host ausführen
       *[other] Auf { $n } Hosts ausführen
    }

# Run it on {first} first, then the other {n}?
tdeeed76d = Zuerst auf { $first } ausführen, dann auf den { $n } übrigen?

# Run it on {n} host? | Run it on {n} hosts?
t15434ee6 =
    { $n ->
        [one] Auf { $n } Host ausführen?
       *[other] Auf { $n } Hosts ausführen?
    }

# {interpreter}, {n} line | {interpreter}, {n} lines
t8077e5da =
    { $n ->
        [one] { $interpreter }, { $n } Zeile
       *[other] { $interpreter }, { $n } Zeilen
    }

# signing in to {n} of {all}…
t6d7d8e5a = Anmeldung bei { $n } von { $all }…

# {n} of {all} signed in
t11ab0d58 = { $n } von { $all } angemeldet

# at most {n} at once
td03e9105 = höchstens { $n } gleichzeitig

# Signing in: asked now, once
t41418846 = Anmeldung: jetzt abgefragt, nur einmal

# {target}'s password, again: that one was refused
t39e81801 = Passwort von { $target }, noch einmal: dieses wurde abgelehnt

# {target}'s password
t8989af6d = Passwort von { $target }

# The passphrase of {key}
tb9a076ee = Passphrase von { $key }

# A host key never seen before: {algorithm} {fingerprint}
t064ebede = Ein noch nie gesehener Host-Schlüssel: { $algorithm } { $fingerprint }

# Leave it out
taaff8ec9 = Auslassen

# Trust it
tf80adc72 = Vertrauen

# OK
t85e4b82f = OK

# {host} is left out: {why}
ta0fb8060 = { $host } wird ausgelassen: { $why }

# sudo password, for every host
tf9f4ad8f = sudo-Passwort, für alle Hosts

# The same on every host
t09beea56 = Auf allen Hosts dasselbe

# The script uses sudo: the password goes to each host with it, for sudo there to read, never on a command line, in a file or in what is shown. It is forgotten once the run starts.
t893beb5f = Das Skript nutzt sudo: Das Passwort geht mit ihm an jeden Host, nur damit sudo es dort liest, nie in eine Befehlszeile, eine Datei oder in das, was angezeigt wird. Sobald der Lauf beginnt, wird es vergessen.

# Run on {host}
t53629f2b = Auf { $host } ausführen

# started {when}
t0addf546 = gestartet um { $when }

# ran at {when}
tc1949fbd = ausgeführt um { $when }

# Again on the {n} that failed | Again on the {n} that failed
t40c7552d =
    { $n ->
        [one] Erneut auf dem { $n } fehlgeschlagenen Host
       *[other] Erneut auf den { $n } fehlgeschlagenen Hosts
    }

# Run again
t7e879b86 = Erneut ausführen

# {n} ok
t230daddb = { $n } OK

# {n} failed
t747c50a8 = { $n } fehlgeschlagen

# {n} to go
t9b6bf176 = { $n } ausstehend

# {n} stopped
td3275eca = { $n } gestoppt

# By output
t58a5f0b1 = Nach Ausgabe

# By host
ta32dd06e = Nach Host

# The first host is done. The other {n} wait for you.
tdc76953e = Der erste Host ist fertig. Die anderen { $n } warten auf dich.

# Run on the other {n} | Run on the other {n}
t4cc1f343 =
    { $n ->
        [one] Auf dem { $n } übrigen Host ausführen
       *[other] Auf den { $n } übrigen Hosts ausführen
    }

# Still going
t1099eee7 = Läuft noch

# Stopped before they ended
t0c0b45b9 = Vor dem Ende gestoppt

# It printed more than {mb} MB: the rest is not kept.
t3b5e54ea = Mehr als { $mb } MB ausgegeben: Der Rest wird nicht behalten.

# Open a tab
t85019429 = Tab öffnen

# Given up on after {s} seconds.
tf245d128 = Nach { $s } Sekunden aufgegeben.

# sudo did not take the password
tb2c3fb01 = sudo hat das Passwort nicht angenommen

# sudo asked for a password
t31a388e9 = sudo hat nach einem Passwort gefragt

# did not connect
t7efff279 = keine Verbindung

# given up on
t4eec5298 = aufgegeben

# signing in
t727e0a33 = meldet sich an

# asks something
tf96d1b57 = fragt etwas

# signed in
t1a42c214 = angemeldet

# left out
t73aeedd4 = ausgelassen

# waiting
teeda06a8 = wartet

# sudo refused
tdd8b1f54 = sudo abgelehnt

# sudo takes no askpass
teac38fc7 = sudo nimmt kein Askpass

# An old sudo-rs: the password cannot reach it. The host's classic sudo takes it.
tb15d7c10 = Ein altes sudo-rs: das Passwort erreicht es nicht. Das klassische sudo des Hosts nimmt es.

# What each host says shows here, grouped by output.
taede9a2c = Was jeder Host ausgibt, erscheint hier, nach Ausgabe gruppiert.

# It runs as ssh host 'command' would, with no terminal, read whole before it starts, so nothing in it reads the rest of it. sudo's password is asked once, before it runs; anything else that asks (a y/n) gets no answer.
t82319ee2 = Es läuft wie ssh host 'command', ohne Terminal, vor dem Start ganz gelesen, sodass nichts darin den Rest davon liest. Das sudo-Passwort wird einmal abgefragt, bevor es läuft; alles andere, was fragt (ein y/n), bekommt keine Antwort.

# About
t58e096de = Über

# © {year} HivePaaS. The shellwing name and logo are trademarks of HivePaaS.
ta956e96f = © { $year } HivePaaS. Name und Logo von shellwing sind Marken von HivePaaS.

# A native SSH client for Linux, macOS and Windows.
t182e3bec = Ein nativer SSH-Client für Linux, macOS und Windows.

# Version {version} · {os} {arch}
t6bead5ae = Version { $version } · { $os } { $arch }

# Copy version info
t3d37483c = Versionsinfo kopieren

# Copied: {info}
t183c7f9f = Kopiert: { $info }

# Updates
t483075a5 = Updates

# The App Store keeps shellwing up to date.
tdd0bcfd9 = Der App Store hält shellwing auf dem neuesten Stand.

# Rate shellwing
t6ed327fe = shellwing bewerten

# This build has no release keys, so it cannot tell of updates.
t378182cb = Diesem Build fehlen die Release-Schlüssel, daher kann er nicht über Updates informieren.

# shellwing {version} is ready
t3f4cfe3f = shellwing { $version } ist bereit

# It is installed when you quit, or now with Restart.
t6fecac86 = Es wird beim Beenden installiert, oder jetzt mit Neu starten.

# Restart now
t54001a7c = Jetzt neu starten

# shellwing {version}
tfc977e10 = shellwing { $version }

# Looking for a newer version…
tf1905fe9 = Suche nach einer neueren Version…

# shellwing {version} is out
t5b33836c = shellwing { $version } ist verfügbar

# Run these in a terminal. They check the download against the signed list of releases, and sudo asks for your password.
t98b9753c = Führen Sie diese Befehle in einem Terminal aus. Sie prüfen den Download anhand der signierten Release-Liste, und sudo fragt nach Ihrem Passwort.

# Copied.
t53842cb1 = Kopiert.

# Open in a local terminal
t556d080c = In einem lokalen Terminal öffnen

# Skip this version
t2c33d756 = Diese Version überspringen

# How to update
t3603428f = So aktualisierst du

# Download and install
t1a99173f = Herunterladen und installieren

# {by} updates it: {command}
tdf2cab9c = Das Update übernimmt { $by }: { $command }

# {by} updates it.
t84b27295 = Das Update übernimmt { $by }.

# It is downloaded and checked, then installed when you quit.
tb46c0678 = Es wird heruntergeladen und geprüft, dann beim Beenden installiert.

# Download the package for your system, and install it with {tool}.
tb4036d6e = Laden Sie das Paket für Ihr System herunter und installieren Sie es mit { $tool }.

# Download it, and install it in place of this one.
t39312eae = Lade sie herunter und installiere sie anstelle dieser Version.

# The download failed: {why}
t5e96c075 = Der Download ist fehlgeschlagen: { $why }

# The last look failed: {why}
td122a092 = Die letzte Prüfung ist fehlgeschlagen: { $why }

# Up to date (looked {when}).
t4665ef60 = Auf dem neuesten Stand (geprüft { $when }).

# Not looked yet.
t5a3ba058 = Noch nicht geprüft.

# This is a beta: you are told of newer betas, and of the release that follows them.
t1d6a96bc = Dies ist eine Beta: Du erfährst von neueren Betas und von der stabilen Version, die auf sie folgt.

# This is a release: you are told of newer releases, not of betas.
t9d2d8250 = Dies ist eine stabile Version: Du erfährst von neueren stabilen Versionen, nicht von Betas.

# Check now
t4f0e0677 = Jetzt prüfen

# Look for updates once a day
tcc27ace1 = Einmal täglich nach Updates suchen

# It reads the list of releases from GitHub, and believes it only when its signatures verify. Nothing is downloaded or installed without you.
t258cdfd9 = Die Liste der Releases wird von GitHub gelesen und nur geglaubt, wenn ihre Signaturen gültig sind. Ohne Sie wird nichts heruntergeladen oder installiert.

# Visit shellwing.app
t1d2ed540 = shellwing.app besuchen

# Report a problem
t7b1728e7 = Problem melden

# Release notes
tc52ab62f = Versionshinweise

# Open source
ta04619ce = Open Source

# shellwing is free and open source, under the GPL-3.0-or-later license. Read the code, build it yourself, report a problem or send a fix.
tcde8081b = shellwing ist freie Open-Source-Software unter der Lizenz GPL-3.0-or-later. Lies den Code, baue ihn selbst, melde ein Problem oder schick eine Korrektur.

# A native HTTP(S) debugging proxy that keeps up with big sessions.
t86e5ad3e = Ein nativer HTTP(S)-Debugging-Proxy, der auch große Sitzungen flüssig bewältigt.

# See, pause and change every request your apps make: mobile and desktop apps, servers and AI agents.
tb382bdc2 = Sieh, pausiere und ändere jede Anfrage deiner Apps: Mobil- und Desktop-Apps, Server und KI-Agenten.

# Visit tracewing.app
t4668641f = tracewing.app besuchen

# A file archiver that puts every core to work and opens archives safely.
t5d2a9fa0 = Ein Dateiarchivierer, der jeden Prozessorkern nutzt und Archive sicher öffnet.

# ZIP, 7z, RAR, tar and more, on macOS, Windows and Linux.
tc05c7ec9 = ZIP, 7z, RAR, tar und mehr, unter macOS, Windows und Linux.

# Visit packwing.app
t11cbc28f = packwing.app besuchen

# From the same author
te0bcddcb = Vom selben Autor

# Open source · Apache-2.0
tf33a768c = Open Source · Apache-2.0

# A self-hosted platform for your apps, built on Docker Swarm
t92f3d8ce = Eine selbst gehostete Plattform für deine Apps, auf Basis von Docker Swarm

# On your servers
te5da903f = Auf deinen Servern

# Deploy from Git or a Docker image, with domains and automatic TLS, logs, metrics and scaling across a cluster.
t1671a837 = Deploye aus Git oder einem Docker-Image, mit Domains und automatischem TLS, Logs, Metriken und Skalierung über einen Cluster.

# On your own computer
t75086b1c = Auf deinem eigenen Computer

# Install it on your own computer in place of Docker Desktop or Portainer, and still get full app management on top.
te7416212 = Installiere es auf deinem Computer anstelle von Docker Desktop oder Portainer und bekomm trotzdem eine vollständige App-Verwaltung obendrauf.

# 300+ one-click apps
t6a770b0a = 300+ Apps mit einem Klick

# Deploy on push
tb0bfc3e9 = Deploy bei jedem Push

# Pull request previews
t4e4180fc = Vorschau für Pull Requests

# Automatic TLS
t9e9776ed = Automatisches TLS

# Live logs and metrics
tebe3a172 = Live-Logs und Metriken

# Functions
t69d796ee = Functions

# Visit hivepaas.com
t0632975a = hivepaas.com besuchen

# You might also like HivePaaS, from the same author: an open-source, self-hosted alternative to Heroku, Render and Coolify.
t1f5d9e97 = Das könnte dich auch interessieren: HivePaaS, vom selben Autor – eine quelloffene, selbst gehostete Alternative zu Heroku, Render und Coolify.

# Press a digit from 1 to 9 with the keys to hold, such as {example}: the digit picks the tab.
t78f1fce3 = Drücke eine Ziffer von 1 bis 9 zusammen mit den zu haltenden Tasten, etwa { $example }: Die Ziffer wählt den Tab.

# Reset
t0ac8a560 = Zurücksetzen

# Every shortcut back to its own keys?
t0990da9d = Alle Tastenkürzel auf ihre Standardtasten zurücksetzen?

# Reset all
t3c3d9373 = Alle zurücksetzen

# Keyboard
t27d1a714 = Tastatur

# Window shortcuts never reach the remote host. Click a key to change it and press the new one (Esc stops); + gives a shortcut one more key, × takes one away. They are kept in config.toml, under [shortcuts].
t1bbd6fbd = Fenster-Tastenkürzel erreichen nie den entfernten Host. Klicke auf eine Taste, um sie zu ändern, und drücke die neue (Esc bricht ab); + gibt einem Kürzel eine weitere Taste, × entfernt eine. Sie werden in config.toml unter [shortcuts] gespeichert.

# In a pane, cannot be changed
t8cb028d3 = In einem Bereich, nicht änderbar

# Use it anyway
t52386b1a = Trotzdem verwenden

# Swap
te519d36e = Tauschen

# {key} is {what}'s. Swap: {what} gets {old}.
t6f1711d7 = { $key } gehört zu „{ $what }“. Tauschen: „{ $what }“ bekommt { $old }.

# Move it here
t8c848ead = Hierher verschieben

# {key} is {what}'s. Move it here: {what} loses it.
t010b909d = { $key } gehört zu „{ $what }“. Hierher verschieben: „{ $what }“ verliert { $key }.

# Programs in the terminal use {key} (as Ctrl+R searches the shell's history, Alt+B goes back a word): taken here, they never get it.
t13aa6dfa = Programme im Terminal nutzen { $key } (so durchsucht Ctrl+R den Verlauf der Shell, Alt+B springt ein Wort zurück): Hier belegt, erhalten sie { $key } nie.

# Press keys…
t2b545ab4 = Tasten drücken…

# License
t38e70ee4 = Lizenz

# Plus, monthly, from the App Store
tbaef90af = Plus, monatlich, aus dem App Store

# Plus, yearly, from the App Store
t0c9b32d6 = Plus, jährlich, aus dem App Store

# Renews {day}
t83e9c94f = Verlängert sich am { $day }

# Ends {day}
t34a7f3d3 = Endet am { $day }

# Current
tb3d0c37a = Aktiv

# Your subscription
t28aa1e33 = Dein Abo

# Manage Subscription
t11820d57 = Abo verwalten

# Your other devices
t347df3d7 = Deine anderen Geräte

# Link the subscription to an account on the portal, in your browser: its key then works in shellwing on your other devices, and renews with the subscription. Only the App Store's record of the subscription is sent.
tde84d8f9 = Verknüpfe das Abo im Browser mit einem Konto im Portal: Sein Schlüssel funktioniert dann in shellwing auf deinen anderen Geräten und verlängert sich mit dem Abo. Gesendet wird nur der Beleg des App Store über das Abo.

# Use Plus on your other devices
tecf0e2cd = Plus auf deinen anderen Geräten nutzen

# Not linked: {why}
taa104503 = Nicht verknüpft: { $why }

# {yearly} a year, or {monthly} a month
t4341aaa0 = { $yearly } im Jahr oder { $monthly } im Monat

# Not sold in your country's App Store
t589a9b3c = Im App Store deines Landes nicht erhältlich

# Subscribe for a year
tbd520104 = Für ein Jahr abonnieren

# Subscribe for a month
tf3cf4d6d = Für einen Monat abonnieren

# Waiting for approval: Plus is yours once it is given.
t1916aaf7 = Wartet auf Zustimmung: Plus gehört dir, sobald sie erteilt ist.

# The App Store found no subscription of yours to restore.
ta4460358 = Der App Store hat kein Abo von dir zum Wiederherstellen gefunden.

# The App Store said: {why}
t63db2287 = Der App Store sagt: { $why }

# Plans
t88c56053 = Pläne

# Coming soon
t91ee7fb9 = Demnächst

# Restore Purchases
t8ade61c5 = Käufe wiederherstellen

# Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your iPhone counts here too.
t92e6e85d = Bezahlt über deinen Apple Account und verlängert, bis du es im App Store kündigst. Auf deinem iPhone gekauftes Plus gilt auch hier.

# shellwing {plan}, a trial
tba91ceb2 = shellwing { $plan } (Testphase)

# shellwing {plan}
t1473b1a3 = shellwing { $plan }

# Your key
tef1ffe45 = Dein Lizenzschlüssel

# Issued to
t44ef5cad = Ausgestellt für

# Valid
td2661011 = Gültig

# Seats
t8f706321 = Plätze

# Manage subscription
ta4d53e37 = Abo verwalten

# Asking for a newer key…
t4f3129ec = Neuerer Schlüssel wird angefragt…

# The last refresh failed: {why}
t983c8222 = Die letzte Aktualisierung ist fehlgeschlagen: { $why }

# Ask for a newer key once a day
te0f1a844 = Einmal täglich nach einem neueren Schlüssel fragen

# It sends the key alone to the portal it came from, so that a renewal, a change of plan or a cancel reaches this device within a day. Off, the key lasts to its end.
tea0c1e7d = Dabei geht nur der Schlüssel an das Portal, von dem er stammt, damit eine Verlängerung, ein Planwechsel oder eine Kündigung dieses Gerät innerhalb eines Tages erreicht. Ist es aus, gilt der Schlüssel bis zu seinem Ende.

# $1.99 a month, or $19.99 a year
t2b071dec = $1.99 im Monat oder $19.99 im Jahr

# Or try it free for 14 days, once, from the same page.
tc858f7b6 = Oder teste es einmalig 14 Tage kostenlos, auf derselben Seite.

# Enter a key
tcff591bd = Schlüssel eingeben

# The key was emailed to you, and is on your account's page. Paste it whole: line breaks do not matter. It stays on this device: each of yours takes it once.
td0b781e2 = Der Schlüssel wurde dir per E-Mail geschickt und steht auf der Seite deines Kontos. Füge ihn vollständig ein: Zeilenumbrüche spielen keine Rolle. Er bleibt auf diesem Gerät: Jedes deiner Geräte bekommt ihn einmal.

# Activate
t3b8f0190 = Aktivieren

# Open the vault to keep a key on this device.
t72582353 = Öffne den Tresor, um einen Schlüssel auf diesem Gerät zu speichern.

# Paste your license key first.
t3a7a91f5 = Füge zuerst deinen Lizenzschlüssel ein.

# General
t5561fd0b = Allgemein

# Appearance
t31018b9f = Darstellung

# SSH and security
t699a801a = SSH und Sicherheit

# Vault
td432914f = Tresor

# AI
t23d5135f = AI

# Off Apple devices, iCloud asks more: you sign in to your Apple ID in the browser, with its password and code, and again whenever Apple ends the sign-in. It syncs slower than on a Mac or iPhone, and a first sync of a big vault takes minutes.
t607f81d5 = Außerhalb von Apple-Geräten verlangt iCloud mehr: Du meldest dich im Browser bei deiner Apple-ID an, mit Passwort und Code, und erneut, wann immer Apple die Anmeldung beendet. Es synchronisiert langsamer als auf einem Mac oder iPhone, und die erste Synchronisierung eines großen Tresors dauert Minuten.

# Its password (an app password, where it has them)
t22e462e2 = Zugehöriges Passwort (ein App-Passwort, falls angeboten)

# none: the top of the bucket
t863402f7 = keins: oberste Ebene des Buckets

# Its secret
t5709e2db = Zugehöriges Secret

# https://github.com/you/vault.git, or git@github.com:you/vault.git
t367f2cde = https://github.com/you/vault.git, oder git@github.com:you/vault.git

# its default
t7a9ad2ec = Standardwert

# one that may push there
t4399d721 = eines, das dorthin pushen darf

# none: git signs in as it does for you
ta76cffea = keins: git meldet sich wie gewohnt an

# any (Gitea: yours)
t97f35ca8 = beliebig (Gitea: deiner)

# The address the browser shows
te5cbb3fd = Die Adresse, die der Browser zeigt

# choose a folder
tcaf5dc69 = Ordner wählen

# Fill in the server's address.
tce72be65 = Gib die Adresse des Servers ein.

# The address starts with https://.
t2ed84724 = Die Adresse beginnt mit https://.

# Fill in the address, the user and the password.
t164fba4d = Gib Adresse, Benutzer und Passwort ein.

# Fill in the endpoint, the bucket, the access key and its secret.
t03a28947 = Gib Endpoint, Bucket, Access Key und dessen Secret ein.

# The endpoint starts with https://.
t64b883b1 = Der Endpoint beginnt mit https://.

# Fill in the repository's address.
t5a34e5a8 = Gib die Adresse des Repositorys ein.

# The git built into shellwing reaches a repository over HTTPS: its https:// address.
tc591a707 = Das in shellwing eingebaute git erreicht ein Repository über HTTPS: über seine https://-Adresse.

# Fill in a token: the git built into shellwing signs in with one.
tbeeaf8d8 = Gib ein Token ein: Das in shellwing eingebaute git meldet sich damit an.

# {shell} (yours)
tb016dc00 = { $shell } (deine)

# e.g. code -n, or /path/to/editor --flag
t455dc834 = z. B. code -n oder /path/to/editor --flag

# Paste your license key
t3c4da5cf = Lizenzschlüssel einfügen

# Keep logs here
t18df5c77 = Protokolle hier ablegen

# Cannot sign in: {e}
tf98212fb = Anmelden nicht möglich: { $e }

# That is another Apple ID than the one this vault syncs with: sign in with that one.
t313429f3 = Das ist eine andere Apple-ID als die, mit der dieser Tresor synchronisiert: Melde dich mit jener an.

# No iCloud sign-in in that: paste the whole address the browser shows after signing in.
tbe35dd99 = Darin ist keine iCloud-Anmeldung: Füge die ganze Adresse ein, die der Browser nach der Anmeldung zeigt.

# If the browser did not come back to shellwing after you signed in, copy the address it shows and paste it here.
t7822a154 = Wenn der Browser nach der Anmeldung nicht zu shellwing zurückgekehrt ist, kopiere die Adresse, die er zeigt, und füge sie hier ein.

# git {version} is installed: Connect again.
t92082827 = git { $version } ist installiert: Klicke erneut auf Verbinden.

# When Apple's installer is done, Connect again.
t2a710b03 = Wenn Apples Installationsprogramm fertig ist, klicke erneut auf Verbinden.

# git was not installed: {e}
t7a63a93e = git wurde nicht installiert: { $e }

# Default ({font})
ta4f51a30 = Standard ({ $font })

# Default (the system's)
te8f5418b = Standard (System)

# Font
ta77a5eb0 = Schrift

# App text
t3b9aa6d3 = App-Text

# Tabs, the host list, the palette, panels and this page.
t494aba4f = Tabs, die Hostliste, die Palette, Panels und diese Seite.

# Size
ta6478e7c = Größe

# Given
t6aa6fc16 = Freigegeben

# Not given
t36c438c3 = Nicht freigegeben

# Forget
t6e3fab8c = Vergessen

# Forgotten: shellwing asks for it again at its next start.
t1e7b87f0 = Vergessen: shellwing fragt beim nächsten Start wieder danach.

# Give access…
t2944867e = Zugriff geben…

# Folders
t542fed8a = Ordner

# The App Store's shellwing reaches only the folders you give it, and keeps them from one start to the next.
t7b03139b = Das shellwing aus dem App Store erreicht nur die Ordner, die du ihm gibst, und behält sie von einem Start zum nächsten.

# Downloads
t539307de = Downloads

# The system's
t520575b7 = System

# Custom…
ta391dade = Benutzerdefiniert…

# The file's path is added at the end. Enter saves.
tdd20b80e = Der Pfad der Datei wird am Ende angehängt. Enter speichert.

# As the system ({language})
t4956cc50 = Wie das System ({ $language })

# Language
t9a73db9b = Sprache

# shellwing's own words: menus, Settings, questions and notices. What the terminal shows is the server's. This device's own: it does not sync.
t74b71048 = Die Texte von shellwing: Menüs, Einstellungen, Fragen und Hinweise. Was das Terminal zeigt, kommt vom Server. Gilt nur für dieses Gerät: wird nicht synchronisiert.

# Text editor for remote files
tdc31a941 = Texteditor für entfernte Dateien

# Edit in text editor, in the Files panel, opens a copy with it and writes the file back each time you save. The system's is the desktop's app for plain text.
t3110b5e8 = „Im Texteditor bearbeiten“ im Dateien-Panel öffnet damit eine Kopie und schreibt die Datei bei jedem Speichern zurück. Der des Systems ist die Desktop-App für reinen Text.

# Open the last tabs at start
tf7087aa7 = Beim Start die letzten Tabs öffnen

# When shellwing starts without a host, it opens the tabs and splits it had.
t2b27326b = Startet shellwing ohne Host, öffnet es die Tabs und Teilungen von zuvor.

# Hosts from another app
tffafddac = Hosts aus einer anderen App

# PuTTY, KiTTY, MobaXterm, SecureCRT, Xshell, Tabby, ~/.ssh/config or a CSV file: their hosts, groups, jump hosts and forwards, shown first to choose from. Passwords are not imported.
tdd2c4842 = PuTTY, KiTTY, MobaXterm, SecureCRT, Xshell, Tabby, ~/.ssh/config oder eine CSV-Datei: ihre Hosts, Gruppen, Sprung-Hosts und Weiterleitungen, zuerst zur Auswahl gezeigt. Passwörter werden nicht importiert.

# Import…
tecc08160 = Importieren…

# These settings, for this device. Edits in the file apply at once.
ta0344de9 = Diese Einstellungen, für dieses Gerät. Änderungen in der Datei gelten sofort.

# Hosts and groups. Synced. No secrets.
t4f70346f = Hosts und Gruppen. Synchronisiert. Keine Geheimnisse.

# Your own themes.
t69ba4c4a = Deine eigenen Designs.

# Passwords and passphrases, encrypted.
te7f92b47 = Passwörter und Passphrasen, verschlüsselt.

# System keychain
t6e83d178 = Schlüsselbund des Systems

# The vault's unlock key.
tdda85be9 = Der Entsperrschlüssel des Tresors.

# Where settings live
tf63ebef5 = Wo Einstellungen liegen

# Open folder
t713a842f = Ordner öffnen

# System
t8f3184bc = System

# Dark
t45570065 = Dunkel

# Light
t8ad2f8cf = Hell

# Block
tbd074002 = Block

# Bar
tdbbc7dba = Balken

# Underline
t9a85011f = Unterstrich

# When scrolling
t3d08a81e = Beim Scrollen

# Terminal text
t77332e04 = Terminaltext

# Line height
t64697aa2 = Zeilenhöhe

# Cursor
t558a502f = Cursor

# Scrollbar
ta18bd919 = Scrollleiste

# Padding at the sides
tb8eb2bd4 = Abstand an den Seiten

# Top and bottom
t56cbbc10 = Oben und unten

# Mode
t534e7732 = Modus

# The system is light now.
t50316f27 = Das System ist gerade hell.

# The system is dark now.
t03050ee1 = Das System ist gerade dunkel.

# App colors
tfb1bbe48 = App-Farben

# The app's own: the title bar, the host list, panels and menus. The terminal takes its theme's.
t04d02208 = Die eigenen der App: Titelleiste, Hostliste, Bereiche und Menüs. Das Terminal nimmt die seines Designs.

# Terminal theme, light
t7d52a2a4 = Terminal-Design, hell

# Terminal theme, dark
tf112a1cc = Terminal-Design, dunkel

# The terminal's, while the app is light; the dark mode keeps its own. A host can have its own in its editor.
t0b71dd99 = Das des Terminals, solange die App hell ist; der dunkle Modus behält sein eigenes. Ein Host kann in seinem Editor ein eigenes haben.

# The terminal's, while the app is dark; the light mode keeps its own. A host can have its own in its editor.
te0303bcd = Das des Terminals, solange die App dunkel ist; der helle Modus behält sein eigenes. Ein Host kann in seinem Editor ein eigenes haben.

# Open themes folder
t64678e0b = Designordner öffnen

# A .toml file there is a theme of your own.
t39d886ba = Eine .toml-Datei dort ist ein eigenes Design.

# The app's accent from the theme
t44bdb829 = Akzentfarbe der App aus dem Design

# The logo, what is chosen and the main buttons take the theme's accent color, in place of the app's blue. One too close to the app's background is not taken.
tb5bd008b = Das Logo, die Auswahl und die Hauptschaltflächen übernehmen die Akzentfarbe des Designs statt des App-Blaus. Eine Farbe zu nah am App-Hintergrund wird nicht übernommen.

# {k} k
t450902df = { $k } k

# Reconnect
tcf289b06 = Neu verbinden

# Close
tcd86acc3 = Schließen

# Scrollback
tc94c2be7 = Scrollback

# Lines kept per pane, now {lines}. More uses more memory; new tabs get it.
tc5513217 = Pro Bereich behaltene Zeilen, derzeit { $lines }. Mehr braucht mehr Speicher; gilt für neue Tabs.

# When a connection drops
ted68d834 = Wenn eine Verbindung abbricht

# Reconnect tries again by itself, waiting longer each time. After exit, Enter connects again.
t0b750ede = Neu verbinden versucht es selbst erneut und wartet jedes Mal länger. Nach dem Ende verbindet Enter erneut.

# Local shell
tef7cec6a = Lokale Shell

# The App Store's shellwing has no local terminal: macOS keeps it in a sandbox, where a shell would not see this Mac's files. The shellwing downloaded from shellwing.app has one.
tba8e7b20 = Das shellwing aus dem App Store hat kein lokales Terminal: macOS hält es in einer Sandbox, in der eine Shell die Dateien dieses Macs nicht sähe. Das von shellwing.app heruntergeladene shellwing hat eines.

# Not in the App Store's shellwing
tabc20fb7 = Nicht im shellwing aus dem App Store

# What a local terminal runs (This computer, in the host list), with its arguments. Empty: your own shell. Enter saves; new local tabs get it.
t235223ca = Was ein lokales Terminal (Dieser Computer, in der Hostliste) mit seinen Argumenten ausführt. Leer: deine eigene Shell. Enter speichert; gilt für neue lokale Tabs.

# Raw
ta689aa91 = Roh

# Change…
t16f90b63 = Ändern…

# Use the default
tb4d20336 = Standard verwenden

# Session logs
t6a227ff6 = Sitzungsprotokolle

# Log every session
t31c190d6 = Jede Sitzung protokollieren

# From its start, to a file of its own. A host can say otherwise in its editor, and Start Logging in a pane's menu logs it from then on.
t8375a4d9 = Von Beginn an, in eine eigene Datei. Ein Host kann das in seinem Editor anders festlegen, und „Protokoll starten“ im Menü eines Bereichs protokolliert ab dann.

# Format
tffb0ff72 = Format

# Text: the lines as they were left, colors gone; what full-screen programs (vim, htop) draw is left out. Raw: every byte as it came, which cat or less -R shows in color.
taebfec38 = Text: die Zeilen, wie sie stehen blieben, ohne Farben; was Vollbildprogramme (vim, htop) zeichnen, fehlt. Roh: jedes Byte wie empfangen, was cat oder less -R farbig anzeigen.

# The time on each line
t2324a143 = Uhrzeit in jeder Zeile

# Each line of a text log starts with the date and time it was written.
taf5ab76c = Jede Zeile eines Textprotokolls beginnt mit Datum und Uhrzeit ihres Schreibens.

# Folder
t06357afd = Ordner

# Logs go to {folder}. Only you can read them: they hold whatever the sessions showed.
t6395d795 = Protokolle landen in { $folder }. Nur du kannst sie lesen: sie enthalten alles, was die Sitzungen gezeigt haben.

# No folder for logs: choose one.
tc4affc27 = Kein Ordner für Protokolle: wähle einen.

# Found. Its keys are tried first.
tc1d15743 = Gefunden. Seine Schlüssel werden zuerst versucht.

# Not found (SSH_AUTH_SOCK is not set).
tb9e9f472 = Nicht gefunden (SSH_AUTH_SOCK ist nicht gesetzt).

# Refuse
t9bcada35 = Ablehnen

# Unknown host keys
t2534790f = Unbekannte Host-Schlüssel

# Ask shows the fingerprint and sends nothing until you accept it. Accept new records it and goes on; Refuse turns it away. A changed key is always refused. A host can have its own in its editor.
t2abc37ff = Fragen zeigt den Fingerabdruck und sendet nichts, bis du ihn akzeptierst. Neue akzeptieren speichert ihn und fährt fort; Ablehnen weist ihn ab. Ein geänderter Schlüssel wird immer abgelehnt. Ein Host kann in seinem Editor eine eigene Einstellung haben.

# A check every so often, so idle connections are not dropped and dead ones are noticed after 3 misses. Now {now}. A host's own (or its ServerAliveInterval) wins.
t1b853e51 = Eine regelmäßige Prüfung, damit ruhende Verbindungen nicht getrennt und tote nach 3 Fehlversuchen erkannt werden. Derzeit { $now }. Die Einstellung eines Hosts (oder sein ServerAliveInterval) hat Vorrang.

# off
tab3a8a0a = aus

# known_hosts file
t2e38efc6 = known_hosts-Datei

# Shared with ssh. shellwing adds the keys you trust.
t43d70395 = Gemeinsam mit ssh genutzt. shellwing fügt die Schlüssel hinzu, denen du vertraust.

# ssh config file
t70767f0d = ssh-Konfigurationsdatei

# Read only. Its hosts show in the host list.
tc5c7d789 = Nur lesend. Ihre Hosts erscheinen in der Hostliste.

# Agent
tf5a4f646 = Agent

# Keys in ssh-agent (Pageant or the OpenSSH agent on Windows).
t28b5b26a = Schlüssel im ssh-agent (Pageant oder der OpenSSH-Agent unter Windows).

# Sync settings too
ta578f67d = Auch Einstellungen synchronisieren

# The look (dark or light, themes, fonts), the terminal's and SSH's defaults, and logging. Each device keeps its own sync folder, log folder, local shell, editor and keyboard shortcuts.
t27d3016a = Das Aussehen (dunkel oder hell, Designs, Schriften), die Standards von Terminal und SSH sowie die Protokollierung. Jedes Gerät behält seinen eigenen Sync-Ordner, Protokollordner, seine lokale Shell, seinen Editor und seine Tastenkürzel.

# Let a passphrase join new devices
t6906cf2c = Neue Geräte per Passphrase hinzufügen

# A new device that syncs the same place types it instead of the recovery key or being approved here. It is kept there, sealed by the passphrase: anyone who can read the place can try to guess it, so it has to be hard to guess.
t637858c5 = Ein neues Gerät, das mit demselben Ort synchronisiert, gibt sie ein, statt des Wiederherstellungsschlüssels oder einer Bestätigung hier. Der Schlüssel liegt dort, mit der Passphrase versiegelt: wer den Ort lesen kann, kann versuchen, sie zu erraten, daher muss sie schwer zu erraten sein.

# Hosts kept on this device only (in their editor) stay out of it.
t06079f7b = Hosts, die nur auf diesem Gerät bleiben (in ihrem Editor), sind davon ausgenommen.

# Where to sync
taa6d7944 = Wohin synchronisieren

# When it syncs
t4849994e = Beim Synchronisieren

# Or a place of your own
t7b88a644 = Oder ein eigener Ort

# Hosts, saved passwords, keys and snippets travel through a folder another app syncs (iCloud Drive, Syncthing, Dropbox), a WebDAV server, S3-compatible storage or Git. Everything there is encrypted with your recovery key; the server never sees a secret.
t99dee6c8 = Hosts, gespeicherte Passwörter, Schlüssel und Snippets laufen über einen Ordner, den eine andere App synchronisiert (iCloud Drive, Syncthing, Dropbox), einen WebDAV-Server, S3-kompatiblen Speicher oder Git. Alles dort ist mit deinem Wiederherstellungsschlüssel verschlüsselt; der Server sieht nie ein Geheimnis.

# With {shown}
tabf6bc68 = Mit { $shown }

# Sign in to iCloud again
t1bb0a9e4 = Erneut bei iCloud anmelden

# Show the recovery key
t16f62979 = Wiederherstellungsschlüssel anzeigen

# Stop syncing
t59fdbd70 = Synchronisierung beenden

# Your place
t63cb5f41 = Dein Ort

# A folder
te84ceb50 = Ein Ordner

# S3-compatible
tdfb04144 = S3-kompatibel

# shellwing server
t5fee1d8d = shellwing-Server

# Sign in to iCloud
tdce120f8 = Bei iCloud anmelden

# Use iCloud
tffdd46ac = iCloud verwenden

# Sign in with Google
t5f146018 = Mit Google anmelden

# Sign in with Microsoft
t6f1ccc7d = Mit Microsoft anmelden

# Sign in with Dropbox
t3d35f56b = Mit Dropbox anmelden

# iCloud Drive, Syncthing, a Dropbox or OneDrive folder, a network share.
tc7eed334 = iCloud Drive, Syncthing, ein Dropbox- oder OneDrive-Ordner, eine Netzwerkfreigabe.

# Choose a folder…
t6268d49f = Ordner wählen…

# Nextcloud, ownCloud, Synology, Koofr, Fastmail: the address of a folder there.
t5f763441 = Nextcloud, ownCloud, Synology, Koofr, Fastmail: die Adresse eines Ordners dort.

# AWS S3, Cloudflare R2, Backblaze B2, MinIO, Wasabi: a bucket, and a key that can read and write it.
t179167f5 = AWS S3, Cloudflare R2, Backblaze B2, MinIO, Wasabi: ein Bucket und ein Access Key mit Lese- und Schreibrechten dafür.

# Endpoint
t27e7d69c = Endpoint

# Region (if it asks for one)
t23e4c7d3 = Region (falls verlangt)

# Bucket
te34e3557 = Bucket

# Folder in the bucket
t4c3f6707 = Ordner im Bucket

# Access key
t837b43b8 = Access Key

# Secret key
t47252d7a = Secret Key

# A hidden folder of shellwing's own in your Google account's Drive: you sign in in the browser, on each device with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t1497df80 = Ein versteckter Ordner nur für shellwing im Drive deines Google-Kontos: Du meldest dich im Browser an, auf jedem Gerät mit demselben Konto. shellwing sieht sonst nichts in deinem Drive, und was es dort speichert, ist verschlüsselt.

# On the phones too: Android and iPhone.
t1edf3b7f = Auch auf den Smartphones: Android und iPhone.

# A folder of shellwing's own in your OneDrive, Apps › shellwing: you sign in in the browser, on each device with the same Microsoft account. shellwing sees nothing else in your OneDrive, and what it keeps there is encrypted.
t0b6ce2b1 = Ein Ordner nur für shellwing in deinem OneDrive, Apps › shellwing: Du meldest dich im Browser an, auf jedem Gerät mit demselben Microsoft-Konto. shellwing sieht sonst nichts in deinem OneDrive, und was es dort speichert, ist verschlüsselt.

# A personal Microsoft account; work and school accounts are not supported yet.
t494d4ea3 = Ein privates Microsoft-Konto; Geschäfts- und Schulkonten werden noch nicht unterstützt.

# A folder of shellwing's own in your Dropbox, Apps › shellwing: you sign in in the browser, on each device with the same Dropbox account. shellwing sees nothing else in your Dropbox, and what it keeps there is encrypted.
tb2cb90fd = Ein Ordner nur für shellwing in deiner Dropbox, Apps › shellwing: Du meldest dich im Browser an, auf jedem Gerät mit demselben Dropbox-Konto. shellwing sieht sonst nichts in deiner Dropbox, und was es dort speichert, ist verschlüsselt.

# shellwing's own storage in your iCloud, reached through Apple's web service: your Macs, iPhones and iPads signed in to the same Apple ID sync there too. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted.
t7bc8c95e = Ein eigener Speicher für shellwing in deiner iCloud, erreicht über Apples Webdienst: Deine Macs, iPhones und iPads, angemeldet mit derselben Apple-ID, synchronisieren dort ebenfalls. shellwing sieht sonst nichts in deiner iCloud, und was es dort speichert, ist verschlüsselt.

# shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. Windows and Linux reach it too, signing in in the browser.
t2589344a = Ein eigener Speicher für shellwing in deiner iCloud: Deine Macs, iPhones und iPads, angemeldet mit derselben Apple-ID, synchronisieren dort. shellwing sieht sonst nichts in deiner iCloud, und was es dort speichert, ist verschlüsselt. Auch Windows und Linux erreichen ihn, mit Anmeldung im Browser.

# A shellwing server your company or you run: you sign in in the browser. It keeps your data encrypted and never has your keys.
t16c496e4 = Ein shellwing-Server, den du oder deine Firma betreibt: Du meldest dich im Browser an. Er speichert deine Daten verschlüsselt und hat nie deine Schlüssel.

# This computer's git ({version})
t3d37179d = Git dieses Computers ({ $version })

# This computer's git
t9fe8b3ac = Git dieses Computers

# Built into shellwing
tf9b92fd6 = In shellwing eingebaut

# A private repository on GitHub, GitLab, Gitea or your own server. Each change is a commit.
t71022442 = Ein privates Repository auf GitHub, GitLab, Gitea oder deinem eigenen Server. Jede Änderung ist ein Commit.

# Git keeps every version: images in notes stay in the repository's history, encrypted, even after they are removed, so it only grows.
t7d448954 = Git bewahrt jede Version auf: Bilder in Notizen bleiben verschlüsselt im Verlauf des Repositorys, auch nachdem sie entfernt wurden; es wächst also nur.

# Git
tb6b5540b = Git

# shellwing's own git: over HTTPS, signed in with a token. The system's git is not used, even where there is one, nor its sign-ins and SSH keys.
t1f77937d = Das eigene git von shellwing: über HTTPS, angemeldet mit einem Token. Das git des Systems wird nicht verwendet, auch wenn es eines gibt, ebenso wenig seine Anmeldungen und SSH-Schlüssel.

# It signs in as it does for you: its credential manager, your SSH keys and agent.
tc7858704 = Es meldet sich an wie bei dir: Credential Manager, deine SSH-Schlüssel und Agent.

# Repository
te763c8b5 = Repository

# Branch
ta3e27665 = Branch

# Token
t3a355bd2 = Token

# Token (if git cannot sign in by itself)
t7919b94b = Token (falls git sich nicht selbst anmelden kann)

# The token's user
tb1ad1226 = Benutzer des Tokens

# The password, secret key or token stays on this device, in the vault; other devices sign in with their own.
t2527393b = Passwort, Secret Key oder Token bleiben auf diesem Gerät, im Tresor; andere Geräte melden sich mit ihren eigenen an.

# Installing git…
t77685894 = git wird installiert…

# Sign in in your browser, then come back here.
t53007abd = Melde dich im Browser an und komm dann hierher zurück.

# Session logs need Plus: on Free, no session is logged, whatever is set here. Logs written before stay.
t0f6a434c = Sitzungsprotokolle brauchen Plus: mit Free wird keine Sitzung protokolliert, egal was hier eingestellt ist. Bereits geschriebene Protokolle bleiben erhalten.

# See the plans
td4a315e7 = Pläne ansehen

# Syncing through {service} needs Plus. Free syncs through a folder, WebDAV, S3, Git or a shellwing server.
tc5d1e980 = Synchronisierung über { $service } braucht Plus. Free synchronisiert über einen Ordner, WebDAV, S3, Git oder einen shellwing-Server.

# macOS installs it with Apple's Command Line Tools, in a dialog of its own.
t4d2669ba = macOS installiert es mit Apples Command Line Tools, in einem eigenen Dialog.

# Install git…
te826846c = git installieren…

# Windows installs it with winget, and asks to allow it.
t1f4d87c1 = Windows installiert es mit winget und bittet um Erlaubnis.

# Download git
te5143d09 = git herunterladen

# Install it in a terminal, then Connect again:
t6e62c13a = Installiere es in einem Terminal und klicke dann erneut auf Verbinden:

# Install a newer git (git-scm.com), then Connect again.
t9a84a209 = Installiere ein neueres git (git-scm.com) und klicke dann erneut auf Verbinden.

# None saved yet.
t0c60ecfc = Noch nichts gespeichert.

# {n} saved. | {n} saved.
t2764bcb7 =
    { $n ->
        [one] { $n } gespeichert.
       *[other] { $n } gespeichert.
    }

# The vault is not open.
t3636924b = Der Tresor ist nicht geöffnet.

# Locked: its passphrase or recovery key opens it.
t351c2ed0 = Gesperrt: seine Passphrase oder der Wiederherstellungsschlüssel öffnet ihn.

# Not open.
tcd6d61d0 = Nicht geöffnet.

# In the system keychain, and kept by a passphrase too.
tc986f88d = Im Schlüsselbund des Systems und zusätzlich durch eine Passphrase geschützt.

# Kept by its passphrase: typed when shellwing starts.
t31c62b2e = Durch seine Passphrase geschützt: wird beim Start von shellwing eingegeben.

# In the system keychain.
te1cb09c0 = Im Schlüsselbund des Systems.

# Open, but nothing keeps its key: set a passphrase.
teba6e9a1 = Geöffnet, aber nichts bewahrt seinen Schlüssel: lege eine Passphrase fest.

# Unlock…
tc671ed6b = Entsperren…

# Change the passphrase…
t9653b30a = Passphrase ändern…

# Set a passphrase…
tc40202f8 = Passphrase festlegen…

# Lock now
t1aa78686 = Jetzt sperren

# Ask for it at every start
t1535bdfc = Bei jedem Start abfragen

# Remove the passphrase
tc153db4a = Passphrase entfernen

# Keep it in the system keychain
tc01bbcf0 = Im Schlüsselbund des Systems behalten

# {m} min
t7eebb6a4 = { $m } Min.

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until Touch ID or your Mac's password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
ta9231ed4 = Beim Start von shellwing und nach dieser Zeit ohne Tastendruck oder Klick werden seine Fenster ausgeblendet, bis Touch ID oder das Passwort deines Macs bestätigt, dass du es bist. Ein leichter Schutz für einen Bildschirm, der nicht gesperrt wurde: Die Sitzungen laufen darunter weiter.

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until Windows Hello or your Windows password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
t34186d03 = Beim Start von shellwing und nach dieser Zeit ohne Tastendruck oder Klick werden seine Fenster ausgeblendet, bis Windows Hello oder dein Windows-Passwort bestätigt, dass du es bist. Ein leichter Schutz für einen Bildschirm, der nicht gesperrt wurde: Die Sitzungen laufen darunter weiter.

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until your login password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
teb40e26b = Beim Start von shellwing und nach dieser Zeit ohne Tastendruck oder Klick werden seine Fenster ausgeblendet, bis dein Anmeldepasswort bestätigt, dass du es bist. Ein leichter Schutz für einen Bildschirm, der nicht gesperrt wurde: Die Sitzungen laufen darunter weiter.

# Lock shellwing when away
t7ad7e7d1 = shellwing sperren, wenn du weg bist

# Saved passwords and passphrases
t4b07c4a2 = Gespeicherte Passwörter und Passphrasen

# Offered for saving after you type one that works, and tried before asking next time. Kept in vault.db, encrypted.
ta9eeda13 = Werden zum Speichern angeboten, nachdem du eines eingegeben hast, das funktioniert, und beim nächsten Mal vor der Abfrage versucht. Verschlüsselt in vault.db gespeichert.

# Manage…
t4f2e18b6 = Verwalten…

# The vault's key
td09ac71d = Schlüssel des Tresors

# What opens vault.db. A passphrase keeps it where there is no system keychain (or as well as one); the recovery key always opens it, if the passphrase is forgotten or the keychain loses it.
t6a54a5a7 = Was vault.db öffnet. Eine Passphrase bewahrt ihn, wo es keinen Schlüsselbund des Systems gibt (oder zusätzlich dazu); der Wiederherstellungsschlüssel öffnet ihn immer, falls die Passphrase vergessen ist oder der Schlüsselbund ihn verliert.

# From shellwing.app
te789423d = Aus shellwing.app

# Copies the hosts, settings and vault of the shellwing downloaded from shellwing.app on this Mac: they take the place of what is here when shellwing starts again, and what is here is kept beside them. shellwing.app keeps its own.
t6052b22d = Kopiert die Hosts, Einstellungen und den Tresor des shellwing, das auf diesem Mac von shellwing.app geladen wurde: Sie treten beim nächsten Start von shellwing an die Stelle dessen, was hier ist, und das Bisherige wird daneben aufbewahrt. shellwing.app behält seine eigenen.

# Use the vault from shellwing.app…
t070f28a3 = Tresor aus shellwing.app verwenden…

# When the vault is locked, {name} opens it, as its passphrase does (which still works). The fingers enrolled now: adding one stops it, until it is turned on again. Needs a signed build of shellwing.
t056f7fb9 = Ist der Tresor gesperrt, öffnet { $name } ihn wie seine Passphrase (die weiterhin funktioniert). Gilt für die jetzt registrierten Finger: Fügst du einen hinzu, wird es deaktiviert, bis du es wieder einschaltest. Erfordert einen signierten Build von shellwing.

# When the vault is locked, {name} (a fingerprint, the face or this device's PIN) opens it, as its passphrase does (which still works). The key is kept by this device's security chip.
t0baa8f35 = Ist der Tresor gesperrt, öffnet { $name } (Fingerabdruck, Gesicht oder die PIN dieses Geräts) ihn wie seine Passphrase (die weiterhin funktioniert). Der Schlüssel liegt im Sicherheitschip dieses Geräts.

# Unlock with {name}
t7c964cc4 = Mit { $name } entsperren

# Lock when idle
ta18da274 = Bei Inaktivität sperren

# After this long without a key pressed or a click, the vault locks until its passphrase is typed. Only while the system keychain does not hold its key: each start asks for the passphrase then.
tf6c5f76d = Nach dieser Zeit ohne Tastendruck oder Klick sperrt sich der Tresor, bis seine Passphrase eingegeben wird. Nur solange der Schlüsselbund des Systems seinen Schlüssel nicht enthält: dann fragt jeder Start nach der Passphrase.

# Open config.toml
t07a52335 = config.toml öffnen

# Filter by name, tag or address
t84bd523e = Nach Name, Tag oder Adresse filtern

# connected
t54eed4d0 = verbunden

# connecting
t5fb60aa7 = verbindet

# connection lost
te76d62e9 = Verbindung verloren

# could not connect
t87553579 = Verbindung fehlgeschlagen

# closed
tebee50c5 = geschlossen

# One command, many hosts
t05dcb762 = Ein Befehl, viele Hosts

# What AI clients run
t81fb801a = Was AI-Clients ausführen

# ACTIONS
t62d7de84 = AKTIONEN

# Cmd+click to add or take away
t36133970 = Cmd+click zum Hinzufügen oder Entfernen

# Ctrl+click to add or take away
t47785603 = Ctrl+click zum Hinzufügen oder Entfernen

# Give to AI…
ta74a1e27 = An AI freigeben…

# Run on the {n} host of {group} | Run on the {n} hosts of {group}
t4ecd858a =
    { $n ->
        [one] Auf dem { $n } Host von { $group } ausführen
       *[other] Auf den { $n } Hosts von { $group } ausführen
    }

# No hosts yet
ta58f36ff = Noch keine Hosts

# No host matches.
t2a8f8871 = Kein Host passt.

# No hosts yet. Add one, or Host blocks to ~/.ssh/config.
tbbe50baa = Noch keine Hosts. Füge einen hinzu oder Host-Blöcke in ~/.ssh/config.

# Import hosts from another app…
tb00d665f = Hosts aus einer anderen App importieren…

# Give access to ~/.ssh…
te934cb9e = Zugriff auf ~/.ssh geben…

# + Host
t0e963f08 = + Host

# + Group
t9585c651 = + Gruppe

# HOSTS
t0d325d34 = HOSTS

# New snippet
tff3f7838 = Neues Snippet

# What it does, to find it in the palette
td9b8e02f = Was es tut, um es in der Palette zu finden

# A name and a command are needed.
t7f4c69bb = Name und Befehl sind erforderlich.

# this snippet
t155d1e08 = dieses Snippet

# Every host
t77846bfe = Alle Hosts

# A group ▾
tcd864ec5 = Eine Gruppe ▾

# One host ▾
t1864f915 = Ein Host ▾

# Offered for
tbafebe63 = Angeboten für

# No groups yet: make one in the host list.
t31c54e54 = Noch keine Gruppen: erstelle eine in der Hostliste.

# The palette lists it in panes of those hosts only.
t66336218 = Die Palette zeigt es nur in Bereichen dieser Hosts.

# (deleted)
tb7bba50b = (gelöscht)

# + Add
ta0ef59dd = + Hinzufügen

# Environments it needs
tebd9fda9 = Benötigte Umgebungen

# {n} variable | {n} variables
te4598f62 =
    { $n ->
        [one] { $n } Variable
       *[other] { $n } Variablen
    }

# It runs in a subshell that has their variables; they go when it ends.
td5ccd9da = Es läuft in einer Subshell, die ihre Variablen hat; sie verschwinden, wenn sie endet.

# Values
t8d4d225b = Werte

# from the pane's host
t0607dcd8 = vom Host des Bereichs

# asked when it runs
t8ee70b94 = wird beim Ausführen gefragt

# {{host}}, {{user}} and {{address}} are filled in; any other {{name}} is asked for when it runs.
t482910da = {"{{"}host{"}}"}, {"{{"}user{"}}"} und {"{{"}address{"}}"} werden ausgefüllt; jedes andere {"{{"}name{"}}"} wird beim Ausführen abgefragt.

# Run it: press Enter after typing it
t32122ee4 = Ausführen: nach dem Eingeben Enter drücken

# Off: it is typed, and waits for you to read it.
t2ccc04b4 = Aus: Es wird nur eingetippt und wartet, bis du es gelesen hast.

# {n} line | {n} lines
t5c4bb67a =
    { $n ->
        [one] { $n } Zeile
       *[other] { $n } Zeilen
    }

# Run in {pane}
t27e0e0f9 = In { $pane } ausführen

# Connect a tab in the main window to run it there.
tc580324f = Verbinde einen Tab im Hauptfenster, um es dort auszuführen.

# {n} byte | {n} bytes
te8f231ba =
    { $n ->
        [one] { $n } Byte
       *[other] { $n } Bytes
    }

# {n} MB
t3258fa2a = { $n } MB

# {n} KB
te253ff0c = { $n } KB

# The file's text
t7fb1322b = Der Text der Datei

# What it is, such as kube prod
t2c4b7067 = Was es ist, z. B. kube prod

# It is not text, or longer than {max} KB: replace it from a file instead.
t70f95162 = Sie ist kein Text oder länger als { $max } KB: ersetze sie stattdessen durch eine Datei.

# Where it goes: a path from / or from ~/, such as ~/.kube/config.
t2b706ff4 = Wohin sie kommt: ein Pfad ab / oder ab ~/, z. B. ~/.kube/config.

# Where it goes: a file's path, not a folder's.
t0038f509 = Wohin sie kommt: der Pfad einer Datei, nicht eines Ordners.

# Permissions: three octal digits, such as 600.
t5dde13fd = Berechtigungen: drei Oktalziffern, z. B. 600.

# {size}, not text
t5956f56a = { $size }, kein Text

# Edit…
t8e7efcd7 = Bearbeiten…

# It goes from the vault, and from your other devices once they sync. Where it was placed, it stays.
t9903435f = Sie wird aus dem Tresor entfernt und von deinen anderen Geräten, sobald sie synchronisieren. Wo sie abgelegt wurde, bleibt sie.

# Choose a file…
t28a576c9 = Datei auswählen…

# {file}: {size}, kept as it is
t9e564235 = { $file }: { $size }, unverändert übernommen

# Content
tc1679f62 = Inhalt

# Text up to {edited} is edited here; any file up to {max} can be taken from this computer.
t992520da = Text bis { $edited } wird hier bearbeitet; jede Datei bis { $max } kann von diesem Computer übernommen werden.

# Until the tab closes
t5ad5ff54 = Bis der Tab geschlossen wird

# To stay
t89fb6375 = Dauerhaft

# When placed
t82fcea82 = Beim Ablegen

# What placing it offers first, for Enter: taken away when the tab closes, or left on the host.
t9867bbe6 = Was das Ablegen zuerst anbietet, für Enter: entfernt, wenn der Tab geschlossen wird, oder auf dem Host gelassen.

# The palette offers to place it in panes of those hosts only.
tdc9acac2 = Die Palette bietet sie nur in Panes dieser Hosts an.

# Where it goes on the host
taf38972d = Wohin sie auf dem Host kommt

# Permissions
t8700fd83 = Berechtigungen

# New config file
td0fa9fed = Neue Konfigurationsdatei

# Edit config file
t56c9aeed = Konfigurationsdatei bearbeiten

# Category
tafb3e591 = Kategorie

# The vault's passphrase, to show the values
teecb1d4f = Passphrase des Tresors, um die Werte anzuzeigen

# No passphrase guards the vault, so anyone at this device can show them. Show the values?
tc7928fa4 = Keine Passphrase schützt den Tresor, also kann jeder an diesem Gerät sie anzeigen. Werte anzeigen?

# value
t425ed3ca = Wert

# What they are for, such as AWS production
tb620b1e5 = Wofür sie gedacht sind, z. B. AWS Produktion

# {name} is not a variable's name.
tdd2c4c4b = { $name } ist kein gültiger Variablenname.

# {name} is there twice.
te1458d84 = { $name } kommt zweimal vor.

# {name} has no value.
t387a8908 = { $name } hat keinen Wert.

# Add a variable: a name and its value.
t6150163b = Füge eine Variable hinzu: einen Namen und seinen Wert.

# The clipboard holds no NAME=value lines.
tbf497c49 = In der Zwischenablage stehen keine NAME=value-Zeilen.

# Not NAME=value: {e}
t65a67e1e = Kein NAME=value: { $e }

# needed by {n} snippet | needed by {n} snippets
t79d75da2 =
    { $n ->
        [one] von { $n } Snippet benötigt
       *[other] von { $n } Snippets benötigt
    }

# Its variables go from the vault, and from your other devices once they sync. Shells it is loaded in keep them until unloaded.
td2d90383 = Seine Variablen werden aus dem Tresor entfernt und von deinen anderen Geräten, sobald sie synchronisieren. Shells, in die es geladen ist, behalten sie, bis es entladen wird.

# The palette offers to load it in panes of those hosts only.
t67715aad = Die Palette bietet an, sie nur in Panes dieser Hosts zu laden.

# Variables
t7996f062 = Variablen

# Add a variable
tf53dee25 = Variable hinzufügen

# Paste a .env file
tf0c57252 = Eine .env-Datei einfügen

# A value can take several lines: Enter starts another, {save} saves.
ta46f6540 = Ein Wert kann mehrere Zeilen haben: Enter beginnt eine neue, { $save } speichert.

# New environment
tf3955dbc = Neue Umgebung

# Edit environment
t79646cbc = Umgebung bearbeiten

# sensitive
ta2bd2f4f = vertraulich

# Start from the library
t401f9cb9 = Starte mit der Bibliothek

# {n} ready commands for {tools} and more: check a server, back it up, clean it, test it. Pick the ones you want; they become your own snippets, to edit as you like.
tffb7b170 = { $n } fertige Befehle für { $tools } und mehr: einen Server prüfen, sichern, aufräumen, testen. Wähle die aus, die du willst; sie werden zu deinen eigenen Snippets, die du nach Belieben bearbeiten kannst.

# Open the library
t79d7b3ad = Bibliothek öffnen

# from the library
td908f0d1 = aus der Bibliothek

# from {client}
t541be172 = von { $client }

# typed, not run
td4e41905 = eingegeben, nicht ausgeführt

# with {envs}
tba31f3bb = mit { $envs }

# None yet.
t786bc275 = Noch keine.

# Library…
t3d769c8c = Bibliothek…

# New snippet…
tec3111a4 = Neues Snippet…

# New environment…
t0c42d278 = Neue Umgebung…

# New config file…
t58dfdc93 = Neue Konfigurationsdatei…

# New note…
tdad71f9d = Neue Notiz…

# Variables for the shell, such as an API's keys, kept encrypted in the vault and synced with it. Load one into a pane from the palette ({chord}, under Environments) or the pane's menu, and unload it when done; or let a snippet that needs it have it for itself alone.
t7baa8160 = Variablen für die Shell, z. B. die Schlüssel einer API, verschlüsselt im Tresor gespeichert und mit ihm synchronisiert. Lade eine über die Palette ({ $chord }, unter Umgebungen) oder das Menü des Panes in ein Pane und entlade sie wieder, wenn du fertig bist; oder gib sie einem Snippet, das sie braucht, nur für sich allein.

# Commands you run often. Run one from the palette ({chord}, then type its name): Enter runs it in the pane, {alt} in every pane of the tab. Kept in the vault, so they sync with your hosts.
tb1ca142d = Befehle, die du oft ausführst. Führe eines aus der Palette aus ({ $chord }, dann seinen Namen eingeben): Enter führt es im Bereich aus, { $alt } in jedem Bereich des Tabs. Im Tresor gespeichert, daher mit deinen Hosts synchronisiert.

# Free text, kept encrypted in the vault and synced with it: what a server is for, how to restart it, codes to keep. Each opens in a window of its own, from here or the palette ({chord}, under Notes); plain text or Markdown, saved as you type.
t5a3830ee = Freier Text, verschlüsselt im Tresor und mit ihm synchronisiert: wofür ein Server da ist, wie man ihn neu startet, Codes zum Aufbewahren. Jede öffnet sich in einem eigenen Fenster, von hier oder aus der Palette ({ $chord }, unter Notizen); reiner Text oder Markdown, beim Tippen gespeichert.

# Files to place on hosts, such as ~/.kube/config or ~/.aws/credentials, kept encrypted in the vault and synced with it. Place one from the palette ({chord}, under Config files) or the pane's menu: until the tab closes, or to stay.
ta84c0f04 = Dateien, die auf Hosts abgelegt werden, z. B. ~/.kube/config oder ~/.aws/credentials, verschlüsselt im Tresor gespeichert und mit ihm synchronisiert. Lege eine über die Palette ({ $chord }, unter Konfigurationsdateien) oder das Menü des Panes ab: bis der Tab geschlossen wird oder dauerhaft.

# More in the library: {n} not added yet › | More in the library: {n} not added yet ›
tf7e18b27 =
    { $n ->
        [one] Mehr in der Bibliothek: { $n } noch nicht hinzugefügt ›
       *[other] Mehr in der Bibliothek: { $n } noch nicht hinzugefügt ›
    }

# While loaded, the server can read them
te60c8275 = Solange sie geladen sind, kann der Server sie lesen

# Values are sent with the echo off and kept out of the shell's history, but a shell that has them holds them in its memory: whoever has root on that server, or runs as your user there, can read them until they are unloaded or the shell ends.
t87b5db80 = Werte werden mit ausgeschaltetem Echo gesendet und nicht im Verlauf der Shell gespeichert, aber eine Shell, die sie hat, hält sie in ihrem Speicher: Wer auf diesem Server root ist oder dort als dein Benutzer läuft, kann sie lesen, bis sie entladen werden oder die Shell endet.

# Load them on servers you trust, unload them when done, and prefer keys that expire or can do little, such as short-lived tokens or a role with only what the work needs.
t16991c40 = Lade sie nur auf Servern, denen du vertraust, entlade sie, wenn du fertig bist, und bevorzuge Schlüssel, die ablaufen oder wenig können, z. B. kurzlebige Tokens oder eine Rolle mit nur dem, was die Arbeit braucht.

# A placed file is on the server's disk, with its permissions: whoever has root there can read it until it is removed. Place secrets on servers you trust, until the tab closes.
t1d5d16cc = Eine abgelegte Datei liegt auf der Festplatte des Servers, mit ihren Berechtigungen: Wer dort root ist, kann sie lesen, bis sie entfernt wird. Lege Geheimnisse nur auf vertrauenswürdigen Servern ab, und nur bis der Tab geschlossen wird.

# {{host}}, {{user}} and {{address}} are filled in for the pane's host; any other {{name}} is asked for when the snippet runs.
t95cfcc45 = {"{{"}host{"}}"}, {"{{"}user{"}}"} und {"{{"}address{"}}"} werden für den Host des Bereichs ausgefüllt; jedes andere {"{{"}name{"}}"} wird beim Ausführen des Snippets abgefragt.

# The App Store has no subscription of yours to link.
t9dee58ba = Der App Store hat kein Abo von dir, das sich verknüpfen ließe.

# {n} password | {n} passwords
tf07ec59c =
    { $n ->
        [one] { $n } Passwort
       *[other] { $n } Passwörter
    }

# {n} snippet | {n} snippets
t4a5f7c7a =
    { $n ->
        [one] { $n } Snippet
       *[other] { $n } Snippets
    }

# {n} environment | {n} environments
t97db2cda =
    { $n ->
        [one] { $n } Umgebung
       *[other] { $n } Umgebungen
    }

# {n} config file | {n} config files
tc9aa46c2 =
    { $n ->
        [one] { $n } Konfigurationsdatei
       *[other] { $n } Konfigurationsdateien
    }

# {n} note | {n} notes
t9adc29da =
    { $n ->
        [one] { $n } Notiz
       *[other] { $n } Notizen
    }

# NOT SYNCING
t7c7f0ba3 = KEINE SYNCHRONISIERUNG

# Your hosts on every device. Just sign in.
t88dd5f11 = Deine Hosts auf jedem Gerät. Einfach anmelden.

# Hosts, passwords, keys and snippets stay on this computer for now.
td2cff7db = Hosts, Passwörter, Schlüssel und Snippets bleiben vorerst auf diesem Computer.

# See shellwing cloud
t88cbb4e0 = shellwing cloud ansehen

# A folder, WebDAV, S3 or Git of your own:
t42ad626a = Ein eigener Ordner, WebDAV, S3 oder Git:

# Settings › Sync
t6790eaeb = Einstellungen › Sync

# SYNC
t476c685a = SYNC

# Open Settings › Sync
tbef0fba1 = Einstellungen › Sync öffnen

# With {place} · {how}
t9b0b52b1 = Mit { $place } · { $how }

# With {place}
t6c9fa51a = Mit { $place }

# Synced · {when}
ta250b3ba = Synchronisiert · { $when }

# Set up
t43c06abc = Einrichten

# Syncing…
t8ad2ae06 = Wird synchronisiert…

# Not synced
t4d1a6724 = Nicht synchronisiert

# Paused: the vault is locked
tfff0fb2a = Pausiert: der Tresor ist gesperrt

# With {place}, once it is open
tf75bc464 = Mit { $place }, sobald er geöffnet ist

# Sync through {service} needs Plus
t62388dc7 = Synchronisierung über { $service } braucht Plus

# Nothing syncs until a key is back. The vault and {place} are left as they are.
t5f79de7f = Nichts wird synchronisiert, bis wieder ein Schlüssel da ist. Der Tresor und { $place } bleiben, wie sie sind.

# Renew
t9a23808e = Verlängern

# Sync now
ta34dd8fe = Jetzt synchronisieren

# Hosts, saved passwords, keys and snippets follow you to every computer.
t025d99af = Hosts, gespeicherte Passwörter, Schlüssel und Snippets folgen dir auf jeden Computer.

# Nothing to set up: no folder, no server, no key to type on a new device.
tde7b1d58 = Nichts einzurichten: kein Ordner, kein Server, kein Schlüssel zum Eintippen auf einem neuen Gerät.

# Encrypted on your devices: shellwing never sees your secrets.
t35aecaf3 = Verschlüsselt auf deinen Geräten: shellwing sieht deine Geheimnisse nie.

# Create an account
td7f6c093 = Konto erstellen

# or continue with
t2f60c9bf = oder weiter mit

# Your hosts on every device, through a place you choose.
t4c93dc54 = Deine Hosts auf jedem Gerät, über einen Ort deiner Wahl.

# Hosts, saved passwords, keys and snippets follow you to every device.
t692b2012 = Hosts, gespeicherte Passwörter, Schlüssel und Snippets folgen dir auf jedes Gerät.

# End-to-end encrypted: everything is encrypted on your device, with your vault's key, before it leaves.
t8c0f4059 = Ende-zu-Ende-verschlüsselt: Alles wird auf deinem Gerät mit dem Schlüssel des Tresors verschlüsselt, bevor es es verlässt.

# The place keeps only encrypted files: neither it nor whoever runs it sees a host, a password or a key.
tfb9f74c2 = Der Ort bewahrt nur verschlüsselte Dateien auf: Weder er noch wer ihn betreibt sieht einen Host, ein Passwort oder einen Schlüssel.

# Rather not keep it yourself?
t616f184a = Lieber nicht selbst verwalten?

# shellwing cloud keeps it for you: sign in on each device, and that is all. Still end-to-end encrypted.
t81dee99e = shellwing cloud übernimmt das für dich: auf jedem Gerät anmelden, das ist alles. Weiterhin Ende-zu-Ende-verschlüsselt.

# shellwing cloud is coming: signing in opens with it.
t8de35792 = shellwing cloud kommt bald: die Anmeldung startet damit.

# {n} host · coming soon | {n} hosts · coming soon
t08904d1a =
    { $n ->
        [one] { $n } Host · demnächst
       *[other] { $n } Hosts · demnächst
    }

# unlimited · coming soon
t7c4d88dd = unbegrenzt · demnächst

# just now
ta715ef0f = gerade eben

# a minute ago
t85ac693d = vor einer Minute

# {n} minute ago | {n} minutes ago
t6c7302d6 =
    { $n ->
        [one] vor { $n } Minute
       *[other] vor { $n } Minuten
    }

# an hour ago
t84377069 = vor einer Stunde

# {n} hour ago | {n} hours ago
t137b052e =
    { $n ->
        [one] vor { $n } Stunde
       *[other] vor { $n } Stunden
    }

# {n} day ago | {n} days ago
tb9fa7744 =
    { $n ->
        [one] vor { $n } Tag
       *[other] vor { $n } Tagen
    }

# Find a tab: host, user, title
t187bd0b5 = Tab suchen: Host, Benutzer, Titel

# {n} tab | {n} tabs
t09a24eca =
    { $n ->
        [one] { $n } Tab
       *[other] { $n } Tabs
    }

# {n} pane | {n} panes
tb53e7b62 =
    { $n ->
        [one] { $n } Bereich
       *[other] { $n } Bereiche
    }

# this tab
tfd01d10a = dieser Tab

# Tab {number}
te154cf6f = Tab { $number }

# No tab matches.
t9b01e94e = Kein Tab passt.

# ↑↓ choose
t983339a6 = ↑↓ wählen

# Enter go to it
td90b12ab = Enter dorthin wechseln

# Cmd+W close it
t6246d272 = Cmd+W schließen

# Ctrl+W close it
t82a6adaf = Ctrl+W schließen

# Find
t3e1cd17a = Suchen

# Invalid pattern
t5b9dcaca = Ungültiges Muster

# No results
tdd4785bc = Keine Ergebnisse

# {current} of {total}{more}
ta6206114 = { $current } von { $total }{ $more }

# {total} found{more}
t59fb4764 = { $total } gefunden{ $more }

# ↓ Back to bottom (Shift+End)
t5a2b7304 = ↓ Zurück nach unten (Shift+End)

# A full-screen program is running in this pane: leave it, then try again.
t20301272 = In diesem Pane läuft ein Vollbildprogramm: Beende es und versuche es dann erneut.

# Removed {n} file. | Removed {n} files.
t0f179fa4 =
    { $n ->
        [one] { $n } Datei entfernt.
       *[other] { $n } Dateien entfernt.
    }

# Not kept: {e}
tc12e4203 = Nicht abgelegt: { $e }

# {path} stays when the tab closes.
t4d349d57 = { $path } bleibt, wenn der Tab geschlossen wird.

# {n} file stays when the tab closes. | {n} files stay when the tab closes.
t500558bd =
    { $n ->
        [one] { $n } Datei bleibt, wenn der Tab geschlossen wird.
       *[other] { $n } Dateien bleiben, wenn der Tab geschlossen wird.
    }

# What was there before is {path}.
td07a4718 = Was vorher dort war, ist jetzt { $path }.

# {name} is loaded into this shell.
t5bc879d1 = { $name } ist in diese Shell geladen.

# Log saved: {path}
tcc43a8d9 = Protokoll gespeichert: { $path }

# Logging to {path}
td2342a94 = Protokolliert in { $path }

# Cannot log: {e}
tb673f869 = Protokollieren nicht möglich: { $e }

# Saved as HTML: {path}
t21558f46 = Als HTML gespeichert: { $path }

# Saved as text: {path}
t17977298 = Als Text gespeichert: { $path }

# Keep
t555cbe68 = Behalten

# logging
t897ecb9e = protokolliert

# listening
t77104bea = lauscht

# Installing {key} on {host}…
t9e6d8462 = { $key } wird auf { $host } installiert…

# the connection ended
t36d02558 = die Verbindung wurde beendet

# {key} is installed on {host}.
t4ae79143 = { $key } ist auf { $host } installiert.

# {host} has {key} already.
t12a2b3c2 = { $host } hat { $key } bereits.

# {key} was not installed on {host}: {why}
t25610553 = { $key } wurde nicht auf { $host } installiert: { $why }

# Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this computer: allow it only if you trust them.
t108152c1 = Ohne das verbunden, was diese Hosts aus der Sammlung einer Organisation verlangen. Wer die Sammlung bearbeiten darf, legt es fest, und es wirkt auf diesem Computer: Erlaube es nur, wenn du diesen Personen vertraust.

# Not now
t2c3d6fce = Nicht jetzt

# Allow and reconnect
t6f3784ee = Erlauben und neu verbinden

# {key} is installed on {host}. Sign in to {host} with it from now on?
ta04e62fb = { $key } ist auf { $host } installiert. Ab jetzt damit bei { $host } anmelden?

# Use it for {host}
t704df588 = Für { $host } verwenden

# Match case (Alt+C)
t692d685e = Groß-/Kleinschreibung beachten (Alt+C)

# Regular expression (Alt+R)
tc1b10302 = Regulärer Ausdruck (Alt+R)

# Drop to type their paths
t65840017 = Ablegen, um ihre Pfade einzugeben

# Drop to upload to {dir}
ta7f589b0 = Ablegen, um nach { $dir } hochzuladen

# Drop to upload to the home folder
t1514f805 = Ablegen, um in den Home-Ordner hochzuladen

# The Files panel browses a server over SFTP; this pane is a shell on this computer.
t0e83f1c9 = Das Dateien-Panel durchsucht einen Server per SFTP; dieser Bereich ist eine Shell auf diesem Computer.

# Saved in the vault.
t0d69c4e6 = Im Tresor gespeichert.

# Save the password for {target} in the vault?
tceb19137 = Passwort für { $target } im Tresor speichern?

# Save the passphrase of {key_path} in the vault?
tc75d3456 = Passphrase von { $key_path } im Tresor speichern?

# The host key for {host} has changed.
t1e510d66 = Der Host-Schlüssel von { $host } hat sich geändert.

# If the server was reinstalled or its key replaced, trust the new key. If you do not know why it changed, do not: someone may be between you and the server, reading what you send.
t26f8b8a1 = Wenn der Server neu installiert oder sein Schlüssel ersetzt wurde, vertraue dem neuen Schlüssel. Wenn du nicht weißt, warum er sich geändert hat, tu es nicht: jemand könnte zwischen dir und dem Server sitzen und mitlesen, was du sendest.

# Known
t3f42d62c = Bekannt

# {old}  (known_hosts line {line})
t8797a1b8 = { $old }  (known_hosts Zeile { $line })

# Now
t8b3dc597 = Jetzt

# Trust the new key and connect
t48aebd90 = Neuem Schlüssel vertrauen und verbinden

# Not trusted: {e}
tdfcff622 = Nicht vertraut: { $e }

# Connection lost. Trying again in {seconds} s (attempt {attempt} of {attempts}).
t63f1b6c3 = Verbindung verloren. Neuer Versuch in { $seconds } s (Versuch { $attempt } von { $attempts }).

# Gave up after {n} attempt. Enter tries again. | Gave up after {n} attempts. Enter tries again.
t446dfb2c =
    { $n ->
        [one] Nach { $n } Versuch aufgegeben. Enter versucht es erneut.
       *[other] Nach { $n } Versuchen aufgegeben. Enter versucht es erneut.
    }

# Connection lost. Enter tries again.
t1ca41f48 = Verbindung verloren. Enter versucht es erneut.

# {why}. Enter starts it again.
tcad1f44f = { $why }. Enter startet es neu.

# {why}. Enter reconnects.
t9788f089 = { $why }. Enter verbindet neu.

# Could not connect. Enter tries again.
tfbba91f8 = Verbindung fehlgeschlagen. Enter versucht es erneut.

# Stop (Esc)
t47aaed65 = Stoppen (Esc)

# Start again (Enter)
tbfd489be = Neu starten (Enter)

# Reconnect (Enter)
t06029ac3 = Neu verbinden (Enter)

# Font size {size}
t3fc7bcbc = Schriftgröße { $size }

# The pasted text could run commands. Paste again within 5 s to send it anyway.
t6e9aeddb = Der eingefügte Text könnte Befehle ausführen. Füge innerhalb von 5 s erneut ein, um ihn trotzdem zu senden.

# Logging stopped: {e}
t435e7ac0 = Protokollierung gestoppt: { $e }

# Command Palette…
t14aa6ff7 = Befehlspalette…

# Snippets…
t2b3c5b61 = Snippets…

# Load Environment…
td34b2cc0 = Umgebung laden…

# Place Config File…
t49f82f0c = Konfigurationsdatei ablegen…

# Keep a File in the Vault…
t25c07703 = Datei im Tresor speichern…

# Keep {names} on the host
t80142336 = { $names } auf dem Host behalten

# Remove {names}
t4efeb00b = { $names } entfernen

# Unload {names}
t362b9a48 = { $names } entladen

# Find…
t1ecb565a = Suchen…

# Hide Files
t55bc30ae = Dateien ausblenden

# Browse Files (SFTP)
tf41b1da0 = Dateien durchsuchen (SFTP)

# Forward a Port…
te7550adc = Port weiterleiten…

# Save Output as Text…
tffbf1682 = Ausgabe als Text speichern…

# Save Output as HTML…
t30c151b0 = Ausgabe als HTML speichern…

# with colors
te0d866bb = mit Farben

# Stop Logging
td281e470 = Protokoll beenden

# Start Logging
t72c41b76 = Protokoll starten

# Stop AI Reading This Pane
t9880e65f = AI-Lesen dieses Bereichs beenden

# Let AI Read This Pane…
ta9b9606a = AI diesen Bereich lesen lassen…

# Split Right
t50db06c1 = Rechts teilen

# Split Down
t1165de29 = Unten teilen

# Close Pane
t21a947cf = Bereich schließen

# {client} may read this pane · {n} min left
ta9958111 = { $client } darf diesen Bereich lesen · noch { $n } Min.

# {client} wants to reach {host}, whose host key is not in known_hosts: AI activity has it, waiting for you.
tb7c4470c = { $client } möchte { $host } erreichen, dessen Host-Schlüssel nicht in known_hosts steht: Es wartet in AI-Aktivität auf dich.

# {client} wants to run a command on {host}: AI activity has it, waiting for you.
tc4369c9f = { $client } möchte einen Befehl auf { $host } ausführen: Er wartet in AI-Aktivität auf dich.

# Paused: {client} waits until you let it go on.
t56154080 = Pausiert: { $client } wartet, bis du ihn weitermachen lässt.

# {client} is using this tab: {n} command so far. | {client} is using this tab: {n} commands so far.
ta805a0f4 =
    { $n ->
        [one] { $client } nutzt diesen Tab: bisher { $n } Befehl.
       *[other] { $client } nutzt diesen Tab: bisher { $n } Befehle.
    }

# Let it go on
t6f36d148 = Weitermachen lassen

# Take access back
td619baa7 = Zugriff entziehen

# No AI client is let in yet: Settings › AI adds one.
tdabeeb56 = Noch kein AI-Client zugelassen: Einstellungen › AI fügt einen hinzu.

# Let an AI client read this pane for {n} minutes?
t5bc3e821 = Einen AI-Client diesen Bereich { $n } Minuten lang lesen lassen?

# It reads the pane's text: what programs printed, and what you typed at the prompt. It types nothing. You can stop it at any time.
tbabe0f81 = Er liest den Text des Bereichs: was Programme ausgegeben haben und was du an der Eingabeaufforderung getippt hast. Er tippt nichts. Du kannst es jederzeit beenden.

# Config files · {category}
t59edc3e9 = Konfigurationsdateien · { $category }

# placed: Enter places it again
taf8f6d41 = abgelegt: Enter legt sie erneut ab

# {name} · {size} · permissions {mode}
ta22bb64e = { $name } · { $size } · Berechtigungen { $mode }

# Where on {host}
t0f76d445 = Wohin auf { $host }

# Cannot place {name}: {e}
t1383f29b = { $name } kann nicht abgelegt werden: { $e }

# Replace the one placed here until the tab closes
t5ca1c37e = Die hier abgelegte ersetzen, bis der Tab geschlossen wird

# What was there before still comes back when the tab closes.
t55130ddc = Was vorher dort war, kommt beim Schließen des Tabs zurück.

# Keep the one placed here
t840a8b5a = Die hier abgelegte behalten

# It stays when the tab closes.
tb2bc8f3b = Sie bleibt, wenn der Tab geschlossen wird.

# {path} holds it already.
t3ec4172b = { $path } enthält sie bereits.

# Place it to stay
t698a38cf = Dauerhaft ablegen

# Place it until the tab closes
t19537c52 = Ablegen, bis der Tab geschlossen wird

# Then it is taken away.
t1302797a = Danach wird sie entfernt.

# Replace it, keeping the old one
tc95f7291 = Ersetzen und die alte behalten

# As {path}
tfb10a76a = Als { $path }

# Replace it
t1e17fc0c = Ersetzen

# The one there now is gone.
t7fa127b9 = Die jetzige ist dann weg.

# Replace the file there until the tab closes
t7e646019 = Die Datei dort ersetzen, bis der Tab geschlossen wird

# The one there now is set aside, and comes back when the tab closes.
t8c121382 = Die jetzige wird beiseitegelegt und kommt beim Schließen des Tabs zurück.

# {path} is there already…
td716b366 = { $path } existiert bereits…

# Place at {path}…
tdcc97a76 = Unter { $path } ablegen…

# Placed {name} at {path} until the tab closes.
t59328aae = { $name } unter { $path } abgelegt, bis der Tab geschlossen wird.

# Placed {name} at {path}.
tfce33e2b = { $name } unter { $path } abgelegt.

# Took away {n} config file left here from before. | Took away {n} config files left here from before.
ta674430e =
    { $n ->
        [one] { $n } Konfigurationsdatei entfernt, die von früher übrig war.
       *[other] { $n } Konfigurationsdateien entfernt, die von früher übrig waren.
    }

# Left {path} as it is: it changed since it was placed.
tccbb9d92 = { $path } unverändert gelassen: Sie wurde seit dem Ablegen geändert.

# Kept encrypted as a config file, for this host, up to {max} KB.
tf7742770 = Verschlüsselt als Konfigurationsdatei für diesen Host gespeichert, bis zu { $max } KB.

# A file on {host} to keep in the vault
t63904f7b = Eine Datei auf { $host }, die im Tresor gespeichert werden soll

# Kept {path} in the vault: see Settings › Config files.
t8589664d = { $path } im Tresor gespeichert: siehe Einstellungen › Konfigurationsdateien.

# Removing the config files placed…
tbd123099 = Die abgelegten Konfigurationsdateien werden entfernt…

# shellwing {plan} is yours on this device.
t747af1aa = Auf diesem Gerät hast du jetzt shellwing { $plan }.

# The license key is removed from this device.
t30d0a5c0 = Der Lizenzschlüssel wurde von diesem Gerät entfernt.

# The vault is not open: open it to keep a license key.
tf741233b = Der Tresor ist nicht geöffnet: Öffne ihn, um einen Lizenzschlüssel zu speichern.

# Cannot keep the license key: {e}
t38dd3fb5 = Lizenzschlüssel kann nicht gespeichert werden: { $e }

# Open a tab first
t6460fddf = Öffne zuerst einen Tab

# Connect first
t0b55252f = Verbinde dich zuerst

# Notes for {host}
ta77bd589 = Notizen für { $host }

# Notes · {category}
tbb112cdf = Notizen · { $category }

# The window closed.
t26993482 = Das Fenster wurde geschlossen.

# its collection's settings for {names} wait until you allow them, on a tab to it
t3306232b = die Einstellungen seiner Sammlung für { $names } warten, bis du sie erlaubst, in einem Tab zu ihm

# Stop and close
tb789bdac = Stoppen und schließen

# Close the tab?
tc626ae98 = Tab schließen?

# It is still running: closing stops it on the hosts it has not ended on.
t853369a2 = Es läuft noch: Schließen stoppt es auf den Hosts, auf denen es noch nicht beendet ist.

# the system's package manager
t11465c20 = der Paketmanager des Systems

# the App Store
ta8cbd72e = der App Store

# the Microsoft Store
t1df799a1 = der Microsoft Store

# shellwing {version} is out: {by} updates it ({command}).
t270e30ba = shellwing { $version } ist verfügbar: Das Update übernimmt { $by } ({ $command }).

# shellwing {version} is out: {by} updates it.
t34c8e3f2 = shellwing { $version } ist verfügbar: Das Update übernimmt { $by }.

# No folder to download to.
t2bfc1370 = Kein Ordner zum Herunterladen.

# shellwing {version} is ready: it is installed when you quit, or now with Restart.
t4cc4357e = shellwing { $version } ist bereit: Es wird beim Beenden installiert, oder jetzt mit Neu starten.

# Restart to update
tbbbbda26 = Zum Aktualisieren neu starten

# Update available
t676409df = Update verfügbar

# Downloading… {got} of {total}
taee668c2 = Wird heruntergeladen… { $got } von { $total }

# Downloading… {got}
t4873b921 = Wird heruntergeladen… { $got }

# New host…
t13806b73 = Neuer Host…

# Manage access…
t4003f650 = Zugriff verwalten…

# Give its key…
t5f2231e7 = Schlüssel weitergeben…

# Secrets to change…
tdba41f83 = Zu ändernde Geheimnisse…

# shellwing reads your SSH config and keys from this folder, and adds the hosts you trust to known_hosts.
tca1caced = shellwing liest deine SSH-Konfiguration und Schlüssel aus diesem Ordner und trägt die Hosts, denen du vertraust, in known_hosts ein.

# shellwing syncs your vault through this folder.
t43080182 = shellwing synchronisiert deinen Tresor über diesen Ordner.

# shellwing keeps session logs in this folder.
t376f3374 = shellwing speichert Sitzungsprotokolle in diesem Ordner.

# shellwing copies your hosts, settings and vault from this folder, shellwing.app's. shellwing.app keeps them too.
tf6a02287 = shellwing kopiert deine Hosts, Einstellungen und deinen Tresor aus diesem Ordner, dem von shellwing.app. shellwing.app behält sie auch.

# Copied. Quit shellwing and open it again: it opens with the vault from shellwing.app.
t3d64bce0 = Kopiert. Beende shellwing und öffne es wieder: Es startet mit dem Tresor aus shellwing.app.

# Copied, without its key: quit shellwing and open it again, then open the vault with its passphrase or recovery key.
tc0528c95 = Kopiert, ohne seinen Schlüssel: Beende shellwing, öffne es wieder und öffne dann den Tresor mit seiner Passphrase oder dem Wiederherstellungsschlüssel.

# Over SSH only
t14e43465 = Nur über SSH

# Snippets · {category}
t85f58d76 = Snippets · { $category }

# Enter · Alt+Enter: {n} pane | Enter · Alt+Enter: {n} panes
t3bbceccc =
    { $n ->
        [one] Enter · Alt+Enter: { $n } Bereich
       *[other] Enter · Alt+Enter: { $n } Bereiche
    }

# Snippet library…
tff254ce3 = Snippet-Bibliothek…

# {n} ready command to add | {n} ready commands to add
t134e12f0 =
    { $n ->
        [one] { $n } fertiger Befehl zum Hinzufügen
       *[other] { $n } fertige Befehle zum Hinzufügen
    }

# Open a tab first · Alt+Enter: add…
tcd0bb8f7 = Öffne zuerst einen Tab · Alt+Enter: hinzufügen…

# Enter types it · Alt+Enter: add…
t7556b445 = Enter tippt ihn ein · Alt+Enter: hinzufügen…

# Library · {tool}
t8f5c1ee7 = Bibliothek · { $tool }

# Open a tab first: a snippet runs in the focused pane.
t45260fd2 = Öffne zuerst einen Tab: Ein Snippet läuft im ausgewählten Bereich.

# in this pane
t57139bb8 = in diesem Bereich

# in {n} pane | in {n} panes
tca97c422 =
    { $n ->
        [one] in { $n } Bereich
       *[other] in { $n } Bereichen
    }

# {snippet} · {panes} · {name} ({at} of {total})
t6748f755 = { $snippet } · { $panes } · { $name } ({ $at } von { $total })

# Will run
teaaf5750 = Wird ausgeführt

# An environment this needs was deleted: edit the snippet.
tb37e7456 = Eine Umgebung, die dieses Snippet braucht, wurde gelöscht: Bearbeite das Snippet.

# loaded: Enter loads it again
t1a97d76a = geladen: Mit Enter wird sie erneut geladen

# Split the tab first: there is one pane to type in.
t72699bd1 = Teile zuerst den Tab: es gibt nur einen Bereich zum Tippen.

# Close the pane?
tf2b43783 = Bereich schließen?

# The connection to {one} is open; closing ends it.
t7958d376 = Die Verbindung zu { $one } ist offen; Schließen beendet sie.

# {n} connection is open; closing ends it. | {n} connections are open; closing ends them.
tbac763bb =
    { $n ->
        [one] { $n } Verbindung ist offen; Schließen beendet sie.
       *[other] { $n } Verbindungen sind offen; Schließen beendet sie.
    }

# Not allowed: {e}
t839d4e8b = Nicht erlaubt: { $e }

# Cannot open a terminal: {e}
t3ffc1c98 = Terminal kann nicht geöffnet werden: { $e }

# shellwing cannot lock here: this system has no way to ask that it is you.
t222eeef4 = shellwing kann sich hier nicht sperren: Dieses System kann nicht prüfen, ob du es bist.

# A connection is open; quitting closes it.
tf3732b18 = Eine Verbindung ist offen; Beenden schließt sie.

# {n} connection is open; quitting closes it. | {n} connections are open; quitting closes them.
td41065cb =
    { $n ->
        [one] { $n } Verbindung ist offen; Beenden schließt sie.
       *[other] { $n } Verbindungen sind offen; Beenden schließt sie.
    }

# Restart
t2f44ed8c = Neu starten

# Restart to install the update?
tdab4b0cf = Neu starten, um das Update zu installieren?

# Quit shellwing?
tfa31f588 = shellwing beenden?

# Syncing the notes before quitting…
tb66945de = Notizen werden vor dem Beenden synchronisiert…

# Choose a host on the left to connect.
tf7759ebb = Wähle links einen Host zum Verbinden.

# Unlock the vault…
tdf659182 = Tresor entsperren…

# Snippets, environments and config files are in it.
t1646a763 = Snippets, Umgebungen und Konfigurationsdateien sind darin.

# Another tab to {title}
ta46c00f0 = Weiterer Tab zu { $title }

# Split right, to {title}
tef0930dc = Rechts teilen, zu { $title }

# Split down, to {title}
tfe6ae2e4 = Unten teilen, zu { $title }

# Close the tab
t1c6c1637 = Tab schließen

# Stop typing in every pane
tfa86f71a = Nicht mehr in alle Bereiche tippen

# Type in every pane of this tab
t047bdf97 = In alle Bereiche dieses Tabs tippen

# All {count} tabs, by host…
t4780291e = Alle { $count } Tabs, nach Host…

# Find in {title}…
t9f86553f = In { $title } suchen…

# Save the output of {title} as text…
t8947128e = Ausgabe von { $title } als Text speichern…

# Save the output of {title} as HTML, with colors…
t1c2d8b8c = Ausgabe von { $title } als HTML mit Farben speichern…

# Stop logging {title}
t87730020 = Protokoll von { $title } beenden

# Log {title} to a file
t2f1b2b25 = { $title } in eine Datei protokollieren

# Hide the files
td567c539 = Dateien ausblenden

# Files on {title}
t13c5bc91 = Dateien auf { $title }

# Forward a port through {title}…
t9f033387 = Port über { $title } weiterleiten…

# Unload environment: {names}
tbe80f7b5 = Umgebung entladen: { $names }

# Run on hosts…
t8ceaeff0 = Auf Hosts ausführen…

# Change theme…
t85a401b4 = Design ändern…

# Hide the host list
td7560c88 = Hostliste ausblenden

# Show the host list
t4754a8f9 = Hostliste einblenden

# Saved passwords and passphrases…
tdfc17c92 = Gespeicherte Passwörter und Passphrasen…

# Lock the vault
tc05449a1 = Tresor sperren

# Lock shellwing
ta4580143 = shellwing sperren

# Sync now with {place}
t8aad97ad = Jetzt mit { $place } synchronisieren

# Secrets to change in {name}…
t6dbdbc5f = Zu ändernde Geheimnisse in { $name }…

# Somebody who lost access could read them
t19bcc0de = Jemand, der den Zugriff verloren hat, konnte sie lesen

# Manage access to {name}…
t56bf0afe = Zugriff auf { $name } verwalten…

# Who may connect, edit or manage it
t63fb49f5 = Wer sich verbinden, sie bearbeiten oder verwalten darf

# Give the key of {name}…
t57ffca8e = Schlüssel von { $name } weitergeben…

# To the people granted it who wait for it
tee158d1d = An die Berechtigten, die darauf warten

# Sync passwords with a folder…
t74de6b57 = Passwörter mit einem Ordner synchronisieren…

# Sync passwords with a server…
tc73a9bf6 = Passwörter mit einem Server synchronisieren…

# Restart to install shellwing {version}
taadea299 = Neu starten, um shellwing { $version } zu installieren

# shellwing {version} is out…
tab699ac8 = shellwing { $version } ist verfügbar…

# Check for updates
t70ad7706 = Nach Updates suchen

# New group…
t2c0113fa = Neue Gruppe…

# Undo import from {app}
t971f8deb = Import aus { $app } rückgängig machen

# Edit host {name}…
te6b404e6 = Host { $name } bearbeiten…

# Edit hosts.toml
tbfa1762c = hosts.toml bearbeiten

# Edit config.toml
tf108a14d = config.toml bearbeiten

# No snippet for this host: add one in Settings › Snippets.
tdd2847bb = Kein Snippet für diesen Host: Füge in Einstellungen › Snippets eines hinzu.

# No config file for this host: add one in Settings › Config files.
t4b38a37d = Keine Konfigurationsdatei für diesen Host: Füge in Einstellungen › Konfigurationsdateien eine hinzu.

# No environment for this host: add one in Settings › Environments.
t1b95315b = Keine Umgebung für diesen Host: Füge in Einstellungen › Umgebungen eine hinzu.

# This host uses the theme `{t}` from hosts.toml; change it there.
td55512c8 = Dieser Host nutzt das Design `{ $t }` aus hosts.toml; ändere es dort.

# Synced {n} change from other devices. | Synced {n} changes from other devices.
tffe9e6a0 =
    { $n ->
        [one] { $n } Änderung von anderen Geräten synchronisiert.
       *[other] { $n } Änderungen von anderen Geräten synchronisiert.
    }

# A note was changed on two devices: the other version is kept as {title}.
t9024ea9c = Eine Notiz wurde auf zwei Geräten geändert: Die andere Fassung bleibt als { $title } erhalten.

# {n} note was changed on two devices: the other version is kept beside it. | {n} notes were changed on two devices: the other versions are kept beside them.
tbe970732 =
    { $n ->
        [one] { $n } Notiz wurde auf zwei Geräten geändert: Die andere Fassung bleibt daneben erhalten.
       *[other] { $n } Notizen wurden auf zwei Geräten geändert: Die anderen Fassungen bleiben daneben erhalten.
    }

# Somebody lost access to {name}: its key is replaced. Change what they could read: Secrets to change in {name}, in the palette.
t6b22b8e8 = Jemand hat den Zugriff auf { $name } verloren: Der Schlüssel der Sammlung wurde ersetzt. Ändere, was die Person lesen konnte: Zu ändernde Geheimnisse in { $name }, in der Palette.

# Somebody lost access to {name}: its key is replaced.
t189f91dc = Jemand hat den Zugriff auf { $name } verloren: Der Schlüssel der Sammlung wurde ersetzt.

# Another device started over at {place}: this device stopped syncing there. Connect again in Settings › Sync to join the vault there.
tc6181798 = Ein anderes Gerät hat bei { $place } neu begonnen: Dieses Gerät synchronisiert dort nicht mehr. Verbinde dich unter Einstellungen › Sync erneut, um dem Tresor dort beizutreten.

# Sync: {e}
t8cb8c8c3 = Sync: { $e }

# The other device refused to let this one in.
t1d4ed983 = Das andere Gerät hat dieses abgelehnt.

# No device let this one in within 10 minutes. Ask again, or use the recovery key.
t410f845d = Kein Gerät hat dieses innerhalb von 10 Minuten zugelassen. Frage erneut oder nutze den Wiederherstellungsschlüssel.

# Pairing: {e}
te7df26f8 = Kopplung: { $e }

# Let {device} into this vault?
tfab743ab = { $device } in diesen Tresor lassen?

# It gets everything the vault holds: passwords, keys, snippets and hosts. Approve only if {device} shows the code {code}.
tc6029096 = Es erhält alles, was der Tresor enthält: Passwörter, Schlüssel, Snippets und Hosts. Bestätige nur, wenn { $device } den Code { $code } zeigt.

# Approve
te6edf55a = Bestätigen

# The vault is locked
t78b7a6ee = Der Tresor ist gesperrt

# Its passphrase opens it, or its recovery key (13 groups of four). Esc leaves it locked: Unlock the vault, in the palette, asks again.
t5eb207c8 = Seine Passphrase öffnet ihn, oder sein Wiederherstellungsschlüssel (13 Vierergruppen). Esc lässt ihn gesperrt: „Tresor entsperren…“ in der Palette fragt erneut.

# The system keychain lost the vault's key
t444b9525 = Der Schlüsselbund des Systems hat den Schlüssel des Tresors verloren

# Its recovery key (13 groups of four) opens it, and puts the key back in the keychain.
ta628efeb = Sein Wiederherstellungsschlüssel (13 Vierergruppen) öffnet ihn und legt den Schlüssel wieder in den Schlüsselbund.

# {name} is asking
ta753cd6b = { $name } fragt an

# Or type the passphrase here.
tb78be92d = Oder gib hier die Passphrase ein.

# The vault's passphrase, or its recovery key
t81044cdb = Passphrase des Tresors oder sein Wiederherstellungsschlüssel

# The recovery key
tbaa8dc18 = Der Wiederherstellungsschlüssel

# The vault is open.
t3773d56a = Der Tresor ist geöffnet.

# Not opened that way: {e}
t7693053c = Auf diese Weise nicht geöffnet: { $e }

# Type it again
ta4c19926 = Erneut eingeben

# To be sure of it.
te7d01782 = Zur Sicherheit.

# There is no system keychain to keep the vault's key
t04970b55 = Es gibt keinen Schlüsselbund des Systems für den Schlüssel des Tresors

# A passphrase keeps it instead: you type it when shellwing starts. At least {min} characters. Esc: no saved passwords, keys or sync this time.
t2fd0f1b3 = Stattdessen bewahrt ihn eine Passphrase: du gibst sie beim Start von shellwing ein. Mindestens { $min } Zeichen. Esc: diesmal keine gespeicherten Passwörter, Schlüssel oder Synchronisierung.

# A passphrase for the vault
t25841dd8 = Eine Passphrase für den Tresor

# It opens the vault where the system keychain cannot. At least {min} characters.
tf7ebf632 = Sie öffnet den Tresor, wo der Schlüsselbund des Systems es nicht kann. Mindestens { $min } Zeichen.

# Easy to guess: strength {strength} of 4
tfef8d16e = Leicht zu erraten: Stärke { $strength } von 4

# Someone with this computer's files could find it and open the vault. Type it again to keep it, or type a stronger one instead: several unrelated words work well.
t1c53c624 = Wer an die Dateien dieses Computers kommt, könnte sie herausfinden und den Tresor öffnen. Gib sie erneut ein, um sie zu behalten, oder gib stattdessen eine stärkere ein: Mehrere unzusammenhängende Wörter eignen sich gut.

# For this computer only
t74f54351 = Nur für diesen Computer

# It keeps the vault's key here, and never leaves it. What syncs is sealed with other keys: the recovery key, and the sync passphrase if one is set.
t2b0ec831 = Sie schützt den Schlüssel des Tresors hier und verlässt diesen Computer nie. Was synchronisiert wird, ist mit anderen Schlüsseln versiegelt: dem Wiederherstellungsschlüssel und, falls festgelegt, der Sync-Passphrase.

# A passphrase
tf2500b30 = Eine Passphrase

# That does not open it: {e}.
tdcd34ef8 = Das öffnet ihn nicht: { $e }.

# The vault stays locked: {e}
t05ea3b39 = Der Tresor bleibt gesperrt: { $e }

# Too short: at least {min} characters.
tff7b3675 = Zu kurz: mindestens { $min } Zeichen.

# The two were not the same.
t60aece29 = Die beiden stimmen nicht überein.

# Recovery key
t02904a59 = Wiederherstellungsschlüssel

# Enter copies
t4cc7b1ae = Enter kopiert

# Write this key down and keep it safe.
t86925e9b = Schreib diesen Schlüssel auf und bewahre ihn sicher auf.

# It opens the vault if the passphrase is forgotten; Settings › Vault shows it again.
t1de04861 = Er öffnet den Tresor, falls die Passphrase vergessen ist; Einstellungen › Tresor zeigt ihn erneut.

# The vault is ready; its passphrase keeps it.
t41eb3235 = Der Tresor ist bereit; seine Passphrase schützt ihn.

# The passphrase opens the vault too now.
tb612b2c2 = Die Passphrase öffnet jetzt auch den Tresor.

# No passphrase set: {e}
t41c038bf = Keine Passphrase festgelegt: { $e }

# A passphrase that joins new devices
tde75a705 = Eine Passphrase, mit der neue Geräte beitreten

# Typed on a new device that syncs the same folder, instead of the recovery key. Anyone who can read the folder can try to guess it: four or more unrelated words, at least {min} characters.
t703339bb = Wird auf einem neuen Gerät, das denselben Ordner synchronisiert, statt des Wiederherstellungsschlüssels eingegeben. Wer den Ordner lesen kann, kann versuchen, sie zu erraten: vier oder mehr unzusammenhängende Wörter, mindestens { $min } Zeichen.

# A sync passphrase
ta0a73805 = Eine Sync-Passphrase

# {place} lets a passphrase join its vault
t2ac4c55f = { $place } erlaubt den Beitritt zum Tresor per Passphrase

# The one set on a device that syncs (Settings › Sync). Secrets saved here are kept and merged.
t14a40721 = Die auf einem synchronisierenden Gerät festgelegte (Einstellungen › Sync). Hier gespeicherte Geheimnisse bleiben erhalten und werden zusammengeführt.

# The sync passphrase
t9fb2f5f5 = Die Sync-Passphrase

# Too easy to guess (strength {strength} of 4; 3 is needed). Several unrelated words work well.
tb51562c6 = Zu leicht zu erraten (Stärke { $strength } von 4; 3 nötig). Mehrere unzusammenhängende Wörter eignen sich gut.

# Not set: this device does not sync.
t3aadb1e5 = Nicht festgelegt: dieses Gerät synchronisiert nicht.

# Setting the sync passphrase…
tbf6d3ccf = Sync-Passphrase wird festgelegt…

# New devices can join with the sync passphrase now.
t2bd178bc = Neue Geräte können jetzt mit der Sync-Passphrase beitreten.

# Not set: {e}
t8229a0e7 = Nicht festgelegt: { $e }

# Joining…
taa884c51 = Tritt bei…

# Cannot join: {e}
t6d9d6813 = Beitritt nicht möglich: { $e }

# Approve it on a device that syncs
t70c052c8 = Auf einem synchronisierenden Gerät bestätigen

# That device asks whether to let this one in; you check both show the same code.
tb533a5e4 = Das andere Gerät fragt, ob es dieses zulassen soll; prüfe, ob beide denselben Code zeigen.

# Type the recovery key
te9ca27fa = Wiederherstellungsschlüssel eingeben

# The 13 groups of four from when syncing started.
t23f96b77 = Die 13 Vierergruppen vom Start der Synchronisierung.

# Type the sync passphrase
t8cd53b17 = Sync-Passphrase eingeben

# The one a device that syncs set to let new devices join.
taf23bf2b = Die von einem synchronisierenden Gerät festgelegte, damit neue Geräte beitreten können.

# Start over here
taae11fcb = Hier neu beginnen

# Delete the vault there, for every device, and sync this one instead.
t2f052f15 = Den Tresor dort löschen, für jedes Gerät, und stattdessen diesen synchronisieren.

# {folder} holds a vault from another device: join it
t3ef84906 = { $folder } enthält einen Tresor von einem anderen Gerät: beitreten

# It is deleted for every device. The devices that sync there stop syncing, and join the vault from here again. What each device holds stays on it.
t4724ef65 = Er wird für jedes Gerät gelöscht. Die Geräte, die dort synchronisieren, hören damit auf und treten dem Tresor von hier wieder bei. Was jedes Gerät hat, bleibt darauf.

# Delete and start over
t09c44b27 = Löschen und neu beginnen

# Delete the vault at {place}?
tf1213c1e = Den Tresor bei { $place } löschen?

# Starting over…
t977f653f = Wird neu begonnen…

# Cannot sync: {e}
td3aecb42 = Synchronisierung nicht möglich: { $e }

# Code {code}
t0e7c074b = Code { $code }

# {device} asks whether to let this device in. Approve there if it shows this same code.
t24c15ff5 = { $device } fragt, ob dieses Gerät zugelassen werden soll. Bestätige dort, wenn es denselben Code zeigt.

# Waiting for a device that syncs
t6e41520f = Warte auf ein synchronisierendes Gerät

# Open shellwing on a device that syncs this folder: it asks whether to let this one in. Esc cancels.
ted2b04ee = Öffne shellwing auf einem Gerät, das diesen Ordner synchronisiert: es fragt, ob es dieses zulassen soll. Esc bricht ab.

# Sync with this folder
t8eb0599a = Mit diesem Ordner synchronisieren

# Cannot keep the password: {e}
tcf7fa2ce = Passwort kann nicht gespeichert werden: { $e }

# it is still opening
tdc19bf2a = er wird noch geöffnet

# Cannot sync: the vault: {why}.
tad5847da = Synchronisierung nicht möglich: der Tresor: { $why }.

# This vault synced with another Microsoft account here
t2a5f6a77 = Dieser Tresor wurde hier mit einem anderen Microsoft-Konto synchronisiert

# Your devices sync through one Microsoft account's OneDrive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t09c91085 = Deine Geräte synchronisieren über das OneDrive eines Microsoft-Kontos. Wenn du das zuvor verwendete gemeint hast, melde dich stattdessen damit an; { $account } ist ein anderes, in dem deine anderen Geräte nicht sind.

# Not connected: another Microsoft account.
teaa1105d = Nicht verbunden: ein anderes Microsoft-Konto.

# This vault synced with another Dropbox account here
t6eac4fcd = Dieser Tresor wurde hier mit einem anderen Dropbox-Konto synchronisiert

# Your devices sync through one Dropbox account. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t6eefe9fd = Deine Geräte synchronisieren über ein Dropbox-Konto. Wenn du das zuvor verwendete gemeint hast, melde dich stattdessen damit an; { $account } ist ein anderes, in dem deine anderen Geräte nicht sind.

# Not connected: another Dropbox account.
t50118333 = Nicht verbunden: ein anderes Dropbox-Konto.

# This vault synced with another Google account here
t034ab2ca = Dieser Tresor wurde hier mit einem anderen Google-Konto synchronisiert

# Your devices sync through one Google account's Drive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t081948c0 = Deine Geräte synchronisieren über das Drive eines Google-Kontos. Wenn du das zuvor verwendete gemeint hast, melde dich stattdessen damit an; { $account } ist ein anderes, in dem deine anderen Geräte nicht sind.

# Not connected: another Google account.
t49ca10e8 = Nicht verbunden: ein anderes Google-Konto.

# Use {account}
t6031bd93 = { $account } verwenden

# Connecting to {place}…
tea99befd = Verbinde mit { $place }…

# What the vault keeps there is encrypted, but anyone can see how many hosts it holds and when your devices sync. A private repository is safer.
t5376e59a = Was der Tresor dort ablegt, ist verschlüsselt, aber jeder kann sehen, wie viele Hosts er enthält und wann deine Geräte synchronisieren. Ein privates Repository ist sicherer.

# Use another repository
tbbd1ade5 = Anderes Repository verwenden

# Anyone can read this repository
t8df04abb = Dieses Repository kann jeder lesen

# Not connected: anyone can read this repository.
t649a5b7d = Nicht verbunden: Dieses Repository kann jeder lesen.

# Connecting…
t4d2cf951 = Verbindung wird hergestellt…

# The vault: {why}.
t775cecf8 = Der Tresor: { $why }.

# Joined: this device syncs with {place}.
t8992145b = Beigetreten: dieses Gerät synchronisiert mit { $place }.

# Cannot save where the vault syncs: {e}
t7eec807c = Kann nicht dort speichern, wo der Tresor synchronisiert: { $e }

# {folder} holds a vault from another device.
tccddb8cb = { $folder } enthält einen Tresor von einem anderen Gerät.

# Type its recovery key to share it. Secrets saved here are kept and merged.
t7915bff9 = Gib seinen Wiederherstellungsschlüssel ein, um ihn zu teilen. Hier gespeicherte Geheimnisse bleiben erhalten und werden zusammengeführt.

# That recovery key does not open it.
t2418fa69 = Dieser Wiederherstellungsschlüssel öffnet ihn nicht.

# Check each group of four; letters and case do not need to be exact.
t6a984230 = Prüfe jede Vierergruppe; Buchstaben und Groß-/Kleinschreibung müssen nicht exakt sein.

# Recovery key: XXXX-XXXX-…
t931d6f73 = Wiederherstellungsschlüssel: XXXX-XXXX-…

# Connected
t7bf69370 = Verbunden

# Other hosts · connected first
t63758b2c = Andere Hosts · verbundene zuerst

# Install {key} on…
t80b2a794 = { $key } installieren auf…

# {key} goes on here once connected.
t02f786c3 = { $key } wird nach dem Verbinden hier installiert.

# no config directory
t33e2c7cb = kein Konfigurationsverzeichnis

# {host} signs in with {key} from now on.
t054dfae0 = { $host } meldet sich ab jetzt mit { $key } an.

# Cannot edit hosts.toml: {e}
t917924da = hosts.toml kann nicht bearbeitet werden: { $e }

# Saved {name}.
t966c9f6d = { $name } gespeichert.

# Collections need syncing with a shellwing server.
t2c569ab8 = Sammlungen brauchen die Synchronisierung mit einem shellwing-Server.

# Cannot list who waits: {e}
t27666c65 = Wartende können nicht aufgelistet werden: { $e }

# Fingerprint {fingerprint}: compare it with the one on their Profile page, then give.
te5720513 = Fingerabdruck { $fingerprint }: Vergleiche ihn mit dem auf der Profilseite der Person, dann gib den Schlüssel weiter.

# Suspended in the organization: they can have it once they are back.
t52d41370 = In der Organisation suspendiert: Die Person kann ihn bekommen, sobald sie zurück ist.

# Has no encryption key yet: they sync the shellwing app with the server once.
t7c7319f3 = Noch kein Verschlüsselungsschlüssel: Die Person muss die shellwing-App einmal mit dem Server synchronisieren.

# Everybody with access holds the key.
td9e661ee = Alle mit Zugriff haben den Schlüssel.

# Give the key of {name} to whom?
t2cdda213 = Schlüssel von { $name } an wen weitergeben?

# Cannot read who has access: {e}
t5566362d = Es lässt sich nicht lesen, wer Zugriff hat: { $e }

# {permission}, a group
t7a59c6dc = { $permission }, eine Gruppe

# Grant somebody…
td007775d = Jemandem Zugriff gewähren…

# A person or a group of the organization
tf1974207 = Eine Person oder Gruppe der Organisation

# Who has access to {name}
t7a73df49 = Wer Zugriff auf { $name } hat

# Owner: has Manage already
t430fba35 = Besitzer: hat „Verwalten“ bereits

# Suspended: has it once active again
td816223c = Suspendiert: bekommt ihn, sobald wieder aktiv

# A group: everybody in it
t185fe798 = Eine Gruppe: alle darin

# Everybody of the organization has access already.
t65fbe8e5 = Alle in der Organisation haben bereits Zugriff.

# Grant {name} to whom?
tc1a460bb = Wem Zugriff auf { $name } gewähren?

# {detail} · now
t9ca9aebd = { $detail } · aktuell

# Take access away
t095b309e = Zugriff entziehen

# The collection gets a new key, which they never have
tf16d52b6 = Die Sammlung bekommt einen neuen Schlüssel, den die Person nie hat

# What may {who} do in {name}?
tcfce5912 = Was darf { $who } in { $name }?

# {who} no longer has access to {name}.
tc39eb663 = { $who } hat keinen Zugriff mehr auf { $name }.

# {who} has {permission} on {name} now.
tf84e42da = { $who } hat jetzt „{ $permission }“ für { $name }.

# {who} has {permission} on {name}. Give them its key once they wait for it: Give the key of {name}, in the palette.
t73393a50 = { $who } hat „{ $permission }“ für { $name }. Gib den Schlüssel weiter, sobald die Person darauf wartet: Schlüssel von { $name } weitergeben, in der Palette.

# Access was not changed: {e}
tdf3aeb2c = Der Zugriff wurde nicht geändert: { $e }

# All changed: take this list away
tc0346301 = Alle geändert: Liste entfernen

# Change each where it is used, then here in the collection.
t4e94b74c = Ändere jedes dort, wo es verwendet wird, dann hier in der Sammlung.

# Somebody who lost access to {name} could read these: change them
t4bd96d3f = Jemand, der den Zugriff auf { $name } verloren hat, konnte diese lesen: Ändere sie

# {name} has the key of {collection} now.
t4dd83f7b = { $name } hat jetzt den Schlüssel von { $collection }.

# The key was not given: {e}
t9260982f = Der Schlüssel wurde nicht weitergegeben: { $e }

# Saved the group {name}.
t58507cbd = Gruppe { $name } gespeichert.

# Deleted the group {name}.
t2dbe70db = Gruppe { $name } gelöscht.

# Imported {n} host from {app}. | Imported {n} hosts from {app}.
t57e0e370 =
    { $n ->
        [one] { $n } Host aus { $app } importiert.
       *[other] { $n } Hosts aus { $app } importiert.
    }

# {n} left out. | {n} left out.
t96ae7881 =
    { $n ->
        [one] { $n } ausgelassen.
       *[other] { $n } ausgelassen.
    }

# The palette can undo it.
t21bfdf84 = Die Palette kann es rückgängig machen.

# The import from {app} is undone.
t5f37b9b7 = Der Import aus { $app } wurde rückgängig gemacht.

# Session logs need Plus.
t02e04eec = Sitzungsprotokolle brauchen Plus.

# Port 8080 here reaches localhost:80 as the server sees it.
t51796bc3 = Port 8080 hier erreicht localhost:80 aus Sicht des Servers.

# Port 9000 on the server reaches localhost:3000 here.
t79226dc9 = Port 9000 auf dem Server erreicht localhost:3000 hier.

# A SOCKS proxy on port 1080 here; connections go out from the server.
t8be5905e = Ein SOCKS-Proxy auf Port 1080 hier; Verbindungen gehen vom Server aus.

# For this tab, until it is closed
tfe049b9e = Für diesen Tab, bis er geschlossen wird

# To forward on every connection, add it to the host's forward list in hosts.toml.
te97c1f00 = Um bei jeder Verbindung weiterzuleiten, füge es der Weiterleitungsliste des Hosts in hosts.toml hinzu.

# Syncing. Write this key down and keep it safe.
t967ce868 = Synchronisierung läuft. Schreib diesen Schlüssel auf und bewahre ihn sicher auf.

# The key of the synced vault.
te0a56fe7 = Der Schlüssel des synchronisierten Tresors.

# Another device needs it to join; it also opens the vault if this device is lost.
ta32e11fd = Ein anderes Gerät braucht ihn zum Beitreten; er öffnet auch den Tresor, falls dieses Gerät verloren geht.

# the vault is still opening
t0cf7277a = der Tresor wird noch geöffnet

# No saved passwords: {why}.
tf97d3647 = Keine gespeicherten Passwörter: { $why }.

# Password for {target}
t2cd4c302 = Passwort für { $target }

# Enter to forget
t7512451f = Enter zum Vergessen

# Passphrase of {key_path}
t328fcceb = Passphrase von { $key_path }

# Cannot read the vault: {e}
taee646ba = Tresor nicht lesbar: { $e }

# Nothing saved yet: after a password works, the pane offers to save it.
t586cd916 = Noch nichts gespeichert: wenn ein Passwort funktioniert, bietet der Bereich an, es zu speichern.

# Pairing cancelled.
t9bf01ace = Kopplung abgebrochen.

# Cannot take the list away: {e}
t65900621 = Die Liste kann nicht entfernt werden: { $e }

# Forgotten.
te8ff7bb9 = Vergessen.

# Theme: {name}
ted8446cd = Design: { $name }

# Cannot read the key: {e}
t744465b3 = Schlüssel nicht lesbar: { $e }

# the system keychain does not hold the vault's key: without a passphrase, only the recovery key would open it
td554dbfe = der Schlüsselbund des Systems enthält den Schlüssel des Tresors nicht: ohne Passphrase würde nur der Wiederherstellungsschlüssel ihn öffnen

# The vault opens with the system keychain alone now.
t5426fdee = Der Tresor öffnet sich jetzt allein mit dem Schlüsselbund des Systems.

# Passphrase kept: {e}.
tcc4fe4d2 = Passphrase beibehalten: { $e }.

# Presence
t834965a4 = Anwesenheit

# {name} opens the vault now, as its passphrase does.
t30f109d1 = { $name } öffnet jetzt den Tresor, wie seine Passphrase.

# {name} no longer opens the vault.
t92f8fdac = { $name } öffnet den Tresor nicht mehr.

# The vault is locked.
tc91b8040 = Der Tresor ist gesperrt.

# The vault cannot lock: the system keychain opens it, or it has no passphrase.
t2e6801fd = Der Tresor kann nicht gesperrt werden: der Schlüsselbund des Systems öffnet ihn, oder er hat keine Passphrase.

# The vault's key is out of the system keychain: each start asks for the passphrase.
tc8dd0fb9 = Der Schlüssel des Tresors ist nicht mehr im Schlüsselbund des Systems: jeder Start fragt nach der Passphrase.

# The key stays in the keychain: {e}.
tdbb24cfc = Der Schlüssel bleibt im Schlüsselbund: { $e }.

# New devices join with the recovery key, or by approving them.
t4b5eba19 = Neue Geräte treten mit dem Wiederherstellungsschlüssel bei oder durch Bestätigung.

# Not stopped: {e}
t3ea0b584 = Nicht beendet: { $e }

# The system keychain keeps the vault's key now.
tbdfd4327 = Der Schlüsselbund des Systems bewahrt jetzt den Schlüssel des Tresors.

# Stopped syncing. What is there and the secrets here are kept.
t4ba0ed42 = Synchronisierung beendet. Was dort liegt und die Geheimnisse hier bleiben erhalten.

# Cannot create the file: {e}
te92446ce = Datei kann nicht erstellt werden: { $e }

# No config directory.
t16df9b1f = Kein Konfigurationsverzeichnis.

# The vault locked: {n} minute without use. | The vault locked: {n} minutes without use.
t9abc648a =
    { $n ->
        [one] Der Tresor wurde gesperrt: { $n } Minute ohne Nutzung.
       *[other] Der Tresor wurde gesperrt: { $n } Minuten ohne Nutzung.
    }

# Passwords cannot be saved: {p}
t1ce3459e = Passwörter können nicht gespeichert werden: { $p }

# this computer
t7d16e2ca = dieser Computer

# Local terminal
t50537e20 = Lokales Terminal

# Typing goes to {listening} of {n} pane. Click a pane's badge to leave it out or bring it back. | Typing goes to {listening} of {n} panes. Click a pane's badge to leave it out or bring it back.
t3023d2ae =
    { $n ->
        [one] Eingaben gehen an { $listening } von { $n } Bereich. Klicke auf das Badge eines Bereichs, um ihn auszulassen oder zurückzuholen.
       *[other] Eingaben gehen an { $listening } von { $n } Bereichen. Klicke auf das Badge eines Bereichs, um ihn auszulassen oder zurückzuholen.
    }

# Stop ({keys})
t6ae11828 = Stoppen ({ $keys })

# This computer
tfa0d176a = Dieser Computer

# Favorites
t7c2c53ba = Favoriten

# read only
t0d7ec241 = nur lesend

# waiting for its key
tb827ed42 = wartet auf ihren Schlüssel

# Shared · {org}
t280d0e57 = Geteilt · { $org }

# Shared
teb0bbef4 = Geteilt

# find a host, connect, run an action
t4b795631 = Host suchen, verbinden, Aktion ausführen

# a new tab
t8ed35e75 = neuer Tab

# close the tab
teb891a97 = Tab schließen

# next tab
ta7702de7 = nächster Tab

# go to a tab
tf70ede40 = zu einem Tab wechseln

# show or hide the host list
t9489dcc2 = Hostliste ein- oder ausblenden

# Choose a host on the left to connect
t8354c717 = Wähle links einen Host zum Verbinden

# or press {keys} to find one, or to connect to user@host
t4f67c373 = oder drücke { $keys }, um einen zu suchen oder mit user@host zu verbinden

# Added by {client}, {date}
t54bde893 = Hinzugefügt von { $client }, { $date }

# Connects to its hosts; cannot change them
t316bd4ec = Verbindet sich mit ihren Hosts; kann sie nicht ändern

# Changes its hosts
t8d9014d3 = Ändert ihre Hosts

# Manage
td7aff116 = Verwalten

# Edits, grants access and gives the key
t7c52884e = Bearbeitet, gewährt Zugriff und gibt den Schlüssel weiter

# Shared in {org}: everybody granted it sees its hosts, end-to-end encrypted.
t2b0a441e = Geteilt in { $org }: Alle, denen sie freigegeben ist, sehen ihre Hosts, Ende-zu-Ende-verschlüsselt.

# Shared in an organization: everybody granted it sees its hosts, end-to-end encrypted.
tb7742f20 = Geteilt in einer Organisation: Alle, denen sie freigegeben ist, sehen ihre Hosts, Ende-zu-Ende-verschlüsselt.

# Runs a command on this computer to connect: {command}
tb315c6bd = Führt zum Verbinden einen Befehl auf diesem Computer aus: { $command }

# Goes through {hosts} first, as this computer knows them
t819b0018 = Geht zuerst über { $hosts }, wie dieser Computer sie kennt

# Forwards ports: {forward}
tde2adb5a = Leitet Ports weiter: { $forward }

# Lets the host use your ssh-agent while connected
t848bef88 = Lässt den Host deinen ssh-agent nutzen, solange du verbunden bist

# Lets its programs open windows here and read your keyboard (trusted X11)
ted3d4c0e = Lässt seine Programme hier Fenster öffnen und deine Tastatur lesen (vertrauenswürdiges X11)

# Lets its programs open windows here (X11)
t7d003faa = Lässt seine Programme hier Fenster öffnen (X11)

# Takes the host's key the first time without asking you
tbda4f1d9 = Übernimmt den Schlüssel des Hosts beim ersten Mal, ohne dich zu fragen

# Types a command into its shell once connected: {command}
t0a40f947 = Tippt nach dem Verbinden einen Befehl in seine Shell: { $command }

# Name: another host has this name.
tcf956656 = Name: Ein anderer Host hat diesen Namen.

# Alias: another host uses this.
t6d4194b8 = Alias: Ein anderer Host nutzt ihn.

# The command is {size} KB; {max} KB at most.
ta78b9fbd = Der Befehl hat { $size } KB; höchstens { $max } KB.

# {name}: a name takes {max} characters at most.
t190cce46 = { $name }: Ein Name hat höchstens { $max } Zeichen.

# {name} is {size} KB; a value takes {max} KB at most.
t8a0064ca = { $name } hat { $size } KB; ein Wert hat höchstens { $max } KB.

# {count} variables; {max} at most.
t1c9f770c = { $count } Variablen; höchstens { $max }.

# The variables come to {size} KB; {max} KB at most.
tdbf76954 = Die Variablen ergeben { $size } KB; höchstens { $max } KB.

# The file is {size} KB; {max} KB at most.
tf2bc7ef2 = Die Datei hat { $size } KB; höchstens { $max } KB.

# The note is {size} KB; {max} KB at most.
td5e1ea7c = Die Notiz hat { $size } KB; höchstens { $max } KB.

# The image is {size} KB; {max} KB at most.
t7bb41ed9 = Das Bild hat { $size } KB; höchstens { $max } KB.

# The note's images come to {size} MB; {max} MB at most.
t085c57f3 = Die Bilder der Notiz haben { $size } MB; höchstens { $max } MB.

# Not an image that can be kept: a PNG or a JPEG.
tccae79a4 = Kein Bild, das sich aufbewahren lässt: ein PNG oder ein JPEG.

# The shell did not take the variables: it is not at its prompt, or not a POSIX shell (sh, bash, zsh).
ta1a9b215 = Die Shell hat die Variablen nicht übernommen: Sie ist nicht am Prompt oder keine POSIX-Shell (sh, bash, zsh).

# It has no variables.
t0993a534 = Sie hat keine Variablen.

# With the ones loaded, that comes to {size} KB; a shell takes {max} KB at most: unload one first.
t3883bd87 = Mit den geladenen sind das { $size } KB; eine Shell nimmt höchstens { $max } KB: Entlade zuerst eine.

# Server
t6d7302f2 = Server

# Database
tf09430d8 = Datenbank

# Web
t72645431 = Web

# Container
tb23d4718 = Container

# Firewall
tce907b11 = Firewall

# Router
t922ed124 = Router

# Storage
t34eddf06 = Speicher

# Home network
t674f73a8 = Heimnetz

# Compute
t5bc0161a = Rechenleistung

# Mail
t53707c4e = Mail

# Desktop
t64215c53 = Desktop

# Bastion
tad4e4b8f = Bastion

# Test
t2ffcbe05 = Test

# Sync through a folder, WebDAV, S3, Git or a shellwing server; up to {count} hosts given to AI.
tdb330614 = Synchronisierung über einen Ordner, WebDAV, S3, Git oder einen shellwing-Server; bis zu { $count } für AI freigegebene Hosts.

# Sync through Google Drive, OneDrive, iCloud and Dropbox too, and AI and session logs without limits.
t6ac3c7f4 = Synchronisierung auch über Google Drive, OneDrive, iCloud und Dropbox, dazu AI und Sitzungsprotokolle ohne Grenzen.

# Plus, with shellwing cloud.
tec960429 = Alles aus Plus, dazu shellwing cloud.

# Pro for an organization, by the person.
td589724e = Pro für Organisationen, pro Person.

# Trial, until {day}
te47bf0ad = Testphase, bis { $day }

# Until {day}
t78539927 = Bis { $day }

# Ended {day}: it keeps working until {until}.
taa03ef53 = Abgelaufen am { $day }: funktioniert noch bis { $until }.

# Ended {day}: Free since {since}.
t2339fb55 = Abgelaufen am { $day }: seit { $since } Free.

# This is not a valid shellwing license key.
tb120175c = Das ist kein gültiger shellwing-Lizenzschlüssel.

# this device syncs with no shellwing server: connect one in Settings › Sync
t10561845 = dieses Gerät synchronisiert mit keinem shellwing-Server: verbinde einen unter Einstellungen › Sync

# this device is not signed in to the server: connect again in Settings › Sync
t0ce953a7 = dieses Gerät ist nicht beim Server angemeldet: verbinde dich erneut unter Einstellungen › Sync

# every host
t444612de = alle Hosts

# changes arrive at once
tef9f1437 = Änderungen kommen sofort an

# connecting; checked every minute meanwhile
t58ac831c = verbinde; bis dahin jede Minute geprüft

# checked every 30 seconds while open
t2933ae50 = alle 30 Sekunden geprüft, solange geöffnet

# busy; checked again in {n} minute | busy; checked again in {n} minutes
tb198727a =
    { $n ->
        [one] ausgelastet; erneut geprüft in { $n } Minute
       *[other] ausgelastet; erneut geprüft in { $n } Minuten
    }

# checked every minute
tb90fdfdb = jede Minute geprüft

# its password is not saved on this device: connect again in Settings › Sync
td2fdfc60 = sein Passwort ist auf diesem Gerät nicht gespeichert: verbinde dich erneut unter Einstellungen › Sync

# {title} (from {device})
t63a0d436 = { $title } (von { $device })

# {title} (from another device)
t0e55da75 = { $title } (von einem anderen Gerät)

# hosts not synced: {e}
te7d5212e = Hosts nicht synchronisiert: { $e }

# settings not synced: {e}
tf8592ea2 = Einstellungen nicht synchronisiert: { $e }

# settings not written: {e}
t60f438b7 = Einstellungen nicht geschrieben: { $e }

# hosts not written: {e}
t00f3a4eb = Hosts nicht geschrieben: { $e }

# Where it goes: a file's path from / or from ~/, such as ~/.kube/config.
t37ca034c = Ziel: der Pfad einer Datei ab / oder ab ~/, z. B. ~/.kube/config.

# Nothing is at {path}.
ta5cf42ea = Unter { $path } liegt nichts.

# This host is not one of yours to change.
t0f1f752a = Dieser Host gehört nicht dir: Du kannst ihn nicht ändern.

# This host runs a command after connecting: add tmux to it in the host's settings.
t0885207b = Dieser Host führt nach dem Verbinden einen Befehl aus: Ergänze ihn in den Einstellungen des Hosts um tmux.

# They do not wait for its key any more.
tf982de37 = Die Person wartet nicht mehr auf den Schlüssel.

# Address: an address is needed.
t3f9c8dd7 = Adresse: Eine Adresse ist erforderlich.

# Address: no spaces.
t1a9d2c69 = Adresse: keine Leerzeichen.

# Alias: no spaces.
t240468fd = Alias: keine Leerzeichen.

# Port: 1 to 65535.
t48e7bff2 = Port: 1 bis 65535.

# User: no spaces.
t7b146164 = Benutzer: keine Leerzeichen.

# Key: choose a key.
t96503d0f = Schlüssel: Wähle einen Schlüssel.

# Keepalive: seconds, 0 to 3600 (0: none).
t868fa0cd = Keepalive: Sekunden, 0 bis 3600 (0: keiner).

# Jump: a host cannot jump through itself.
tf5b576a7 = Jump-Host: Ein Host kann nicht über sich selbst springen.

# Forward {forward}: {e}
t575e8c34 = Weiterleitung { $forward }: { $e }

# the password for {target}
t33a923dd = das Passwort für { $target }

# the passphrase of {path}
t847f4536 = die Passphrase von { $path }

# A full-screen program is running: leave it, then try again.
t1dca493f = Ein Vollbildprogramm läuft: Beende es und versuche es dann erneut.

# iCloud did not send a sign-in back: sign in again.
t74f14cc8 = iCloud hat keine Anmeldung zurückgeschickt: Melde dich erneut an.

# Another device started over at {place}: this phone stopped syncing there. Connect again to join the vault there.
tcf615a6b = Ein anderes Gerät hat bei { $place } neu begonnen: Dieses Smartphone synchronisiert dort nicht mehr. Verbinde dich erneut, um dem Tresor dort beizutreten.

# iCloud is not available here.
t7f6937e9 = iCloud ist hier nicht verfügbar.

# The vault is locked: open it in Settings, under Vault.
t7c6654d9 = Der Tresor ist gesperrt: Öffne ihn in den Einstellungen, unter Tresor.

# A native SSH client for iPhone, iPad, Android, Linux, macOS and Windows.
tbe5acf9e = Ein nativer SSH-Client für iPhone, iPad, Android, Linux, macOS und Windows.

# Copied
t8dc21305 = Kopiert

# Unlock shellwing
t25d6e4bc = shellwing entsperren

# {biometry} or your passcode unlocks it.
t22b7de26 = { $biometry } oder dein Code entsperrt es.

# Your passcode unlocks it.
t22c93782 = Dein Code entsperrt es.

# {n} session stays connected underneath. | {n} sessions stay connected underneath.
t8f2f0709 =
    { $n ->
        [one] { $n } Sitzung bleibt im Hintergrund verbunden.
       *[other] { $n } Sitzungen bleiben im Hintergrund verbunden.
    }

# iCloud is restricted on this device.
tbb1215bb = iCloud ist auf diesem Gerät eingeschränkt.

# iCloud is not available right now: check that you are signed in, in the Settings app.
t5bc6f50e = iCloud ist gerade nicht verfügbar: Prüfe in der Einstellungen-App, ob du angemeldet bist.

# This device is not signed in to iCloud: sign in in the Settings app, then try again.
t5e3a886e = Dieses Gerät ist nicht bei iCloud angemeldet: Melde dich in der Einstellungen-App an und versuche es erneut.

# No config files yet: files kept in the vault (a kubeconfig, an .npmrc), placed on a host from a session.
t773e80be = Noch keine Konfigurationsdateien: Dateien im Tresor (eine kubeconfig, eine .npmrc), die aus einer Sitzung auf einem Host abgelegt werden.

# stays
t6210bca9 = bleibt

# Placed to stay
t326d488a = Dauerhaft abgelegt

# Placed, it stays when the session ends.
t596dc3ba = Einmal abgelegt, bleibt sie, wenn die Sitzung endet.

# Placed, it is taken away when the session ends.
tcb169849 = Einmal abgelegt, wird sie entfernt, wenn die Sitzung endet.

# Binary, {size}: kept as it is.
td3506722 = Binär, { $size }: bleibt unverändert.

# Replace from Files…
t910b03ca = Aus Dateien ersetzen…

# Only a text file can be imported here.
t94955dee = Hier lässt sich nur eine Textdatei importieren.

# Permissions: three digits from 0 to 7, such as 600.
tad710134 = Berechtigungen: drei Ziffern von 0 bis 7, z. B. 600.

# No config files for this host. Keep them in Library › Files.
t31aa06de = Keine Konfigurationsdateien für diesen Host. Speichere sie unter Bibliothek › Dateien.

# Place a config file
t2bd139bb = Konfigurationsdatei ablegen

# Replace the one placed until the session ends
t72427900 = Die abgelegte ersetzen, bis die Sitzung endet

# Place it until the session ends
tf442be28 = Ablegen, bis die Sitzung endet

# Replace it until the session ends
t96406163 = Ersetzen, bis die Sitzung endet

# Cannot place {name}: {error}
t816e11b0 = { $name } kann nicht abgelegt werden: { $error }

# {name} is at {path} until the session ends.
t10182ed5 = { $name } liegt unter { $path }, bis die Sitzung endet.

# {name} is at {path}.
t3b2e2230 = { $name } liegt unter { $path }.

# If the vault syncs, it goes from your other devices too.
t3c800198 = Wenn der Tresor synchronisiert wird, verschwindet es auch von deinen anderen Geräten.

# The folder and everything in it are deleted on {host}.
t200fdede = Der Ordner und sein gesamter Inhalt werden auf { $host } gelöscht.

# It is deleted on {host}.
td57ed776 = Wird auf { $host } gelöscht.

# Upload from Files…
t3efaa7bd = Aus Dateien hochladen…

# Hidden files
t3f0de492 = Versteckte Dateien

# Add
t9dc3aa14 = Hinzufügen

# Make
t486bedcf = Erstellen

# Download the folder
t1c6b8ca2 = Ordner herunterladen

# Keep in the vault
t08dcb490 = Im Tresor speichern

# Copy the path
t095d064e = Pfad kopieren

# A name without /, please.
t7055c52a = Bitte einen Namen ohne /.

# Making {name}…
t431597d3 = { $name } wird erstellt…

# Renaming…
t87125000 = Wird umbenannt…

# Deleting {name}…
ta17d02e6 = { $name } wird gelöscht…

# {name} deleted.
tf36570a5 = { $name } gelöscht.

# Downloading {name}…
t49917320 = { $name } wird heruntergeladen…

# Opening {name}…
t24b03450 = { $name } wird geöffnet…

# Uploading {name}…
t763593ef = { $name } wird hochgeladen…

# Uploading {n} item… | Uploading {n} items…
t4d21b20c =
    { $n ->
        [one] { $n } Element wird hochgeladen…
       *[other] { $n } Elemente werden hochgeladen…
    }

# {name} uploaded.
t0b81da1e = { $name } hochgeladen.

# {n} item uploaded. | {n} items uploaded.
tbf7cc840 =
    { $n ->
        [one] { $n } Element hochgeladen.
       *[other] { $n } Elemente hochgeladen.
    }

# Keeping {name}…
tbb0f5ffb = { $name } wird im Tresor gespeichert…

# {name} is in the vault: Library › Files.
t71be4d4c = { $name } ist im Tresor: Bibliothek › Dateien.

# {path} changed on {host} since it was opened.
ta4924204 = { $path } wurde seit dem Öffnen auf { $host } geändert.

# Replace it with this
tf329d9b0 = Durch diese Fassung ersetzen

# Not saved: {error}
t2fe29775 = Nicht gespeichert: { $error }

# A host's own theme wins over its group's. Choose the group in a host's editor to put the host in it.
t3ff468c2 = Das eigene Design eines Hosts hat Vorrang vor dem seiner Gruppe. Wähle die Gruppe im Editor eines Hosts, um den Host hinzuzufügen.

# Delete {group}?
t6801beba = { $group } löschen?

# Delete {group}? Its {n} host stays, in no group. | Delete {group}? Its {n} hosts stay, in no group.
t8d5eff39 =
    { $n ->
        [one] { $group } löschen? Ihr { $n } Host bleibt erhalten, ohne Gruppe.
       *[other] { $group } löschen? Ihre { $n } Hosts bleiben erhalten, ohne Gruppe.
    }

# No color
te96206b1 = Keine Farbe

# as the server says
ta204abe7 = wie vom Server vorgegeben

# Alias
t22e1f2f7 = Alias

# Make a key for this host
tfc47113a = Schlüssel für diesen Host erzeugen

# Make a key for {host}
tc4091336 = Schlüssel für { $host } erzeugen

# {name} is new: the host does not have it yet. Connect once another way (a password), then install it from the session's menu.
t14c6a565 = { $name } ist neu: Auf dem Host fehlt er noch. Verbinde dich einmal auf anderem Weg (per Passwort) und installiere ihn dann über das Menü der Sitzung.

# Tries the keys in the vault, then asks for a password, like ssh.
t4c5dd8b2 = Versucht die Schlüssel im Tresor, dann fragt es nach einem Passwort, wie ssh.

# A key file of another device: this phone signs in with the vault's keys.
t85abc601 = Eine Schlüsseldatei eines anderen Geräts: Dieses iPhone meldet sich mit den Schlüsseln des Tresors an.

# Uses the keys in an ssh-agent: a desktop's; a phone has none.
t4b96b415 = Nutzt die Schlüssel eines ssh-agent: den eines Desktops; ein iPhone hat keinen.

# Add a jump
t16c79e2d = Jump-Host hinzufügen

# Straight to the host. A jump goes through another host first (a bastion).
t31e98c98 = Direkt zum Host. Über einen Jump-Host geht es zuerst über einen anderen Host (einen Bastion-Host).

# Favorite: listed first
t7bd2a9c8 = Favorit: steht oben

# Keep the shell on the host (tmux)
ta3e2fb16 = Shell auf dem Host behalten (tmux)

# In tmux, a connection made again finds the same shell, its programs still running: the phone may lose it in the background. tmux has to be on the host; without it, the shell is as usual.
t6b4d9cba = In tmux findet eine neue Verbindung dieselbe Shell wieder, ihre Programme laufen weiter: Im Hintergrund kann das Telefon die Verbindung verlieren. tmux muss auf dem Host sein; ohne tmux bleibt die Shell wie gewohnt.

# Host keys
t2f5a3205 = Host-Schlüssel

# As in Settings
t46210079 = Wie in den Einstellungen

# Accept new ones
tc99d0b88 = Neue akzeptieren

# Known ones only
t2234971d = Nur bekannte

# Keepalive (s)
t13e524f5 = Keepalive (s)

# as in Settings
tf8e77e19 = wie in den Einstellungen

# Another session
t4d6f66b8 = Weitere Sitzung

# Edit {name}
t4688b082 = { $name } bearbeiten

# Waiting for somebody who manages it to give you its key.
t42b71640 = Wartet darauf, dass jemand, der sie verwaltet, dir ihren Schlüssel weitergibt.

# Add a host
t38d39c8f = Host hinzufügen

# A collection has a new key
t0dc9c1a6 = Eine Sammlung hat einen neuen Schlüssel

# Somebody lost access to {name}: its key is replaced. Change what they could read: they are listed above your hosts.
t4672bd05 = Jemand hat den Zugriff auf { $name } verloren: Der Schlüssel der Sammlung wurde ersetzt. Ändere, was die Person lesen konnte: Die Liste steht über deinen Hosts.

# Add one with +, or sync the hosts of your other devices.
tceb03600 = Füge einen mit + hinzu oder synchronisiere die Hosts deiner anderen Geräte.

# Give
t1978793c = Weitergeben

# Give the key to {name}?
t51bb693b = Schlüssel an { $name } weitergeben?

# Permission
t9bc44a22 = Berechtigung

# Access saved. Anybody newly granted waits for the key: give it from the key button.
tffdfd275 = Zugriff gespeichert. Neu Berechtigte warten auf den Schlüssel: Gib ihn über die Schlüssel-Taste weiter.

# Access saved.
t59c55f0a = Zugriff gespeichert.

# The connection was lost: the shell it opened again is a new one, and what ran in the old one has stopped.
tdd6ae665 = Die Verbindung ging verloren: Die wieder geöffnete Shell ist eine neue, und was in der alten lief, ist beendet.

# Turn it on for this host
tc65b7761 = Für diesen Host einschalten

# On {host}, with its package manager:
t835c083f = Auf { $host }, mit seinem Paketmanager:

# On the host, as its system installs it:
t8201e0c7 = Auf dem Host, so wie sein System es installiert:

# Type it into the shell
t6e43a7cd = In die Shell eingeben

# Type the first one into the shell
ta492c163 = Den ersten in die Shell eingeben

# Typed into the shell: press Enter to run it.
td263f566 = In die Shell eingegeben: Drücke Enter, um ihn auszuführen.

# Install tmux
tb7e0554e = tmux installieren

# Or another program
tffd505cb = Oder ein anderes Programm

# Put its command in the host's Run after connecting.
t90547ea2 = Trägt seinen Befehl in „Nach dem Verbinden ausführen“ des Hosts ein.

# Don't suggest it for this host
t7fbbe969 = Für diesen Host nicht vorschlagen

# From the next connection, {host} opens in tmux.
t79539125 = Ab der nächsten Verbindung öffnet sich { $host } in tmux.

# the Keychain said {status}
tc1738579 = der Schlüsselbund meldete { $status }

# Envs
tf645a165 = Umgeb.

# Part
te3596034 = Bereich

# Library
ta8532270 = Bibliothek

# No snippets yet. Make one with +, or sync those of your other devices.
tf81b77f9 = Noch keine Snippets. Erstelle eines mit + oder synchronisiere die deiner anderen Geräte.

# No snippets for this host.
tbf3767c5 = Keine Snippets für diesen Host.

# Browse the snippet library
t63787b2e = Snippet-Bibliothek durchsuchen

# Filter snippets
tbb9b10c7 = Snippets filtern

# Offered
t2bd643c4 = Angeboten

# Everywhere
t327a596f = Überall

# Group: {group}
t0d904ce9 = Gruppe: { $group }

# Host: {host}
t3fb3f6b3 = Host: { $host }

# Press Enter after it
te4ce8331 = Danach Enter drücken

# Command
tc67c8f52 = Befehl

# {{name}} asks for a value when it runs; {{host}}, {{user}} and {{address}} come from the session.
td02256f4 = {"{{"}name{"}}"} fragt beim Ausführen nach einem Wert; {"{{"}host{"}}"}, {"{{"}user{"}}"} und {"{{"}address{"}}"} kommen aus der Sitzung.

# Runs with
te90c2175 = Läuft mit

# Their variables are given to it alone, in a subshell, without showing their values.
t4ef64333 = Nur es erhält ihre Variablen, in einer Subshell, ohne ihre Werte zu zeigen.

# No environments yet: variables kept in the vault, loaded into a session's shell without showing their values.
tbcdba796 = Noch keine Umgebungen: Variablen im Tresor, die in die Shell einer Sitzung geladen werden, ohne ihre Werte zu zeigen.

# Hide values
tab6d76ed = Werte ausblenden

# Show values
t68f568ba = Werte anzeigen

# NAME=value, a line. A name with nothing after = keeps the value it has.
tae47acf2 = NAME=value, eine pro Zeile. Ein Name ohne etwas nach = behält seinen bisherigen Wert.

# Values shown hide again after a minute, or when you leave the app.
t9608e14a = Angezeigte Werte werden nach einer Minute wieder ausgeblendet, oder wenn du die App verlässt.

# Not shown, of several lines: {names}. The desktop shows them.
tf0ef55de = Nicht angezeigt, da mehrzeilig: { $names }. Der Desktop zeigt sie an.

# Show the values of {name}
t02678451 = Die Werte von { $name } anzeigen

# No notes yet.
t4be168d5 = Noch keine Notizen.

# Untitled
t2e35a678 = Ohne Titel

# this host
t4b4cbe3d = dieser Host

# Delete this note?
t9d3e3253 = Diese Notiz löschen?

# Filter notes
tde67183a = Notizen filtern

# Markdown
tf651116c = Markdown

# Show a sensitive note
t905684dd = Vertrauliche Notiz anzeigen

# For hosts…
t4d6ecc3d = Für Hosts…

# Insert an image…
t2d3653b2 = Bild einfügen…

# Note
t1440c15d = Notiz

# That image cannot be read.
tc5fceb9b = Dieses Bild ist nicht lesbar.

# For hosts
t350fa483 = Für Hosts

# Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your Mac counts here too.
t19519013 = Bezahlt über deinen Apple Account und verlängert, bis du es im App Store kündigst. Auf deinem Mac gekauftes Plus gilt auch hier.

# Bold
t45768d96 = Fett

# Italic
t8db0c08d = Kursiv

# Strikethrough
t2504f1e4 = Durchgestrichen

# Code
t795db914 = Code

# Link
t8e08e589 = Link

# Heading
tfc3003b5 = Überschrift

# Table
td70ceb7f = Tabelle

# Outdent
ta6a77b16 = Ausrücken

# Indent
t5f8d60db = Einrücken

# Undo
t71fd4acf = Widerrufen

# Redo
t7412e5e9 = Wiederholen

# Hide the keyboard
t5cadc433 = Tastatur ausblenden

# Not done
t0f88a146 = Nicht erledigt

# Image
t590ca79a = Bild

# Tip
t1d97162a = Tipp

# Important
tc93c9dc5 = Wichtig

# Warning
t37c4fc8f = Warnung

# Caution
tec06ed06 = Vorsicht

# No sessions open
t483ac645 = Keine Sitzungen offen

# Open one from Hosts.
t7a72807e = Öffne eine über Hosts.

# Sessions
tb69a8aec = Sitzungen

# Connect again
t05dc6981 = Erneut verbinden

# {n} minute | {n} minutes
tf77c9aaa =
    { $n ->
        [one] { $n } Minute
       *[other] { $n } Minuten
    }

# Lock
t71b42d62 = Sperren

# When shellwing starts, and after this long in the background, it hides until {biometry} or your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
taaa2c58c = Beim Start von shellwing und nach dieser Zeit im Hintergrund wird es ausgeblendet, bis { $biometry } oder dein Code bestätigt, dass du es bist. Ein leichter Schutz für ein iPhone, das nicht gesperrt wurde: Die Sitzungen laufen darunter weiter.

# When shellwing starts, and after this long in the background, it hides until your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
t5b7bea20 = Beim Start von shellwing und nach dieser Zeit im Hintergrund wird es ausgeblendet, bis dein Code bestätigt, dass du es bist. Ein leichter Schutz für ein iPhone, das nicht gesperrt wurde: Die Sitzungen laufen darunter weiter.

# This phone has no passcode, so nothing could ask that it is you.
td366e372 = Dieses iPhone hat keinen Code, also kann nichts bestätigen, dass du es bist.

# As the phone
t8ad2f046 = Wie das iPhone

# Text size
t2c041143 = Textgröße

# History
t7d96597f = Verlauf

# Sessions opened after a change take it. A pinch on the terminal sizes its text too; the size is this phone's own.
tde3581cd = Sitzungen, die nach einer Änderung geöffnet werden, übernehmen sie. Auch mit zwei Fingern auf dem Terminal lässt sich die Textgröße ändern; die Größe gilt nur für dieses iPhone.

# New host keys
t48a98987 = Neue Host-Schlüssel

# Accept them
t2dd33559 = Akzeptieren

# Refuse them
t2483aa25 = Ablehnen

# Every {n} second | Every {n} seconds
t0877f108 =
    { $n ->
        [one] Jede Sekunde
       *[other] Alle { $n } Sekunden
    }

# Connections
t25db363e = Verbindungen

# A host's own, in its editor, wins. A key that changed is always refused: forget the host in Known hosts to accept its new one.
t25360db5 = Die eigene Einstellung eines Hosts in seinem Editor hat Vorrang. Ein geänderter Schlüssel wird immer abgelehnt: Vergiss den Host unter Bekannte Hosts, um seinen neuen Schlüssel zu akzeptieren.

# iOS stops an app soon after it leaves the screen, and its connections with it. Reconnect makes a lost one again by itself, waiting longer each time, and at once when you come back; a host's shell kept in tmux (in its editor) is found as it was.
t8012e2b7 = iOS beendet eine App kurz nachdem sie den Bildschirm verlässt, und mit ihr ihre Verbindungen. „Neu verbinden“ stellt eine verlorene Verbindung von selbst wieder her, wartet dabei jedes Mal länger und verbindet sofort, wenn du zurückkommst; die Shell eines Hosts, die in tmux bleibt (im Editor des Hosts), ist so da, wie sie war.

# SSH keys
t7e7cad2b = SSH-Schlüssel

# Saved passwords
tcdae5fca = Gespeicherte Passwörter

# The vault is opening…
t12986dd4 = Der Tresor wird geöffnet…

# Passwords and keys, encrypted on this phone; its key is in the iOS Keychain, on this phone only.
t8cae68cf = Passwörter und Schlüssel, verschlüsselt auf diesem iPhone; sein Schlüssel liegt im iOS-Schlüsselbund, nur auf diesem iPhone.

# Configuration
t1a5ee459 = Konfiguration

# hosts.toml, in the app's own folder
tcdaeae19 = hosts.toml, im eigenen Ordner der App

# Problem
t448c5c7c = Problem

# No host keys known yet: a host's is kept the first time you connect.
ta5bda1d5 = Noch keine bekannten Host-Schlüssel: Der eines Hosts wird bei der ersten Verbindung gespeichert.

# A hashed name
t97c138ac = Ein gehashter Name

# Forget the key of {host}?
t25034152 = Den Schlüssel von { $host } vergessen?

# It is shown to check again the next time you connect.
t51c13890 = Beim nächsten Verbinden wird er dir wieder zur Prüfung gezeigt.

# Filter by name
tbcb12ca7 = Nach Name filtern

# {n} snippet added: run it from a session's Snippets key. | {n} snippets added: run them from a session's Snippets key.
tcc9793a7 =
    { $n ->
        [one] { $n } Snippet hinzugefügt: Führe es in einer Sitzung über die Snippets-Taste aus.
       *[other] { $n } Snippets hinzugefügt: Führe sie in einer Sitzung über die Snippets-Taste aus.
    }

# Asked when it runs: {names}. Once added, it is yours to edit.
t2b67b8d3 = Beim Ausführen gefragt: { $names }. Nach dem Hinzufügen gehört es dir und du kannst es bearbeiten.

# None yet: add one in Library › Envs.
te4d214e4 = Noch keine: Füge in Bibliothek › Umgeb. eine hinzu.

# Picked
t71962a99 = Ausgewählt

# shellwing may not use that folder.
t39f14b58 = shellwing darf diesen Ordner nicht verwenden.

# This phone syncs there now. The recovery key opens the vault on your other devices: write it down.
t237ca793 = Dieses iPhone synchronisiert jetzt dort. Der Wiederherstellungsschlüssel öffnet den Tresor auf deinen anderen Geräten: Schreib ihn auf.

# Place
t9ad2489c = Ort

# Last synced
t2d4f851d = Zuletzt synchronisiert

# not yet
t6d9d33dc = noch nicht

# End-to-end encrypted: the place holds only what the vault's key opens. It syncs every minute while shellwing is open, and when something changes.
tac696b8b = Ende-zu-Ende-verschlüsselt: Der Ort enthält nur, was der Schlüssel des Tresors öffnet. Die Synchronisierung läuft jede Minute, solange shellwing geöffnet ist, und wenn sich etwas ändert.

# {device} asks to join
tf44b389c = { $device } möchte beitreten

# Approve only if it shows {code}. It gets everything the vault holds: passwords, keys, snippets and hosts.
t329319cf = Bestätige nur, wenn es { $code } zeigt. Es erhält alles, was der Tresor enthält: Passwörter, Schlüssel, Snippets und Hosts.

# Devices asking
t49658daf = Anfragende Geräte

# Stop syncing on this phone?
t7ca0b094 = Synchronisierung auf diesem iPhone beenden?

# The vault stays here, and the copy at the place stays for your other devices.
t7b47ff6d = Der Tresor bleibt hier, und die Kopie am Ort bleibt für deine anderen Geräte erhalten.

# Waiting for a device that syncs there…
tb119de8b = Warte auf ein Gerät, das dort synchronisiert…

# Open shellwing on it: it asks whether to let this phone in.
t5b4d0d2f = Öffne shellwing darauf: Es fragt, ob es dieses iPhone zulassen soll.

# {device} answered
t89d183da = { $device } hat geantwortet

# Approve on {device} if it shows the same code.
tbc9bc44d = Bestätige auf { $device }, wenn es denselben Code zeigt.

# Joined: this phone syncs there now.
tfb82a94e = Beigetreten: Dieses iPhone synchronisiert jetzt dort.

# Where
t91dad0f8 = Wo

# Password or app password
t9cc53273 = Passwort oder App-Passwort

# Endpoint: https://s3.eu-west-1.amazonaws.com
t9deef30d = Endpoint: https://s3.eu-west-1.amazonaws.com

# Region (empty: auto)
t6689bdf6 = Region (leer: automatisch)

# Folder in the bucket (optional)
t7c04f452 = Ordner im Bucket (optional)

# Choose another folder…
tcba15eff = Anderen Ordner wählen…

# Sync the vault
tff5adbd9 = Tresor synchronisieren

# Another device's vault is there. Join it to get its hosts, keys, passwords and snippets on this phone.
tfd5abd9b = Dort liegt der Tresor eines anderen Geräts. Tritt ihm bei, um seine Hosts, Schlüssel, Passwörter und Snippets auf dieses iPhone zu holen.

# Pair with a device that syncs there
tb3c83579 = Mit einem Gerät koppeln, das dort synchronisiert

# Join
t30025399 = Beitreten

# XXXX-XXXX-…, 13 groups of 4
t1d59283c = XXXX-XXXX-…, 13 Vierergruppen

# Join with the recovery key
t20a260d4 = Mit dem Wiederherstellungsschlüssel beitreten

# The passphrase set on the other device
t71d27652 = Die auf dem anderen Gerät festgelegte Passphrase

# Join with the passphrase
t97bef16c = Mit der Passphrase beitreten

# To start over instead
tbeb79b84 = Um stattdessen neu zu beginnen

# shellwing did not start.
td364ab30 = shellwing ist nicht gestartet.

# shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. On Windows, Linux and Android, use Google Drive.
t0b506582 = Ein eigener Speicher für shellwing in deiner iCloud: Deine Macs, iPhones und iPads, angemeldet mit derselben Apple-ID, synchronisieren dort. shellwing sieht sonst nichts in deiner iCloud, und was es dort speichert, ist verschlüsselt. Unter Windows, Linux und Android verwende Google Drive.

# A hidden folder of shellwing's own in your Google account's Drive: every device signs in with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t6ffb5a15 = Ein versteckter Ordner nur für shellwing im Drive deines Google-Kontos: Jedes Gerät meldet sich mit demselben Konto an. shellwing sieht sonst nichts in deinem Drive, und was es dort speichert, ist verschlüsselt.

# A folder another device syncs in too, such as shellwing's in iCloud Drive.
t679b365b = Ein Ordner, in dem auch ein anderes Gerät synchronisiert, z. B. der von shellwing in iCloud Drive.

# A private repository on GitHub, GitLab, Gitea or your own server, by its https:// address, with a token that may push there (on GitHub, a fine-grained token with Contents: read and write). Each change is a commit. The token is kept in this phone's vault.
t9526bd07 = Ein privates Repository auf GitHub, GitLab, Gitea oder deinem eigenen Server, über seine https://-Adresse, mit einem Token, das dorthin pushen darf (auf GitHub ein fein abgestuftes Token mit Contents: Lesen und Schreiben). Jede Änderung ist ein Commit. Das Token liegt im Tresor dieses iPhones.

# The password is kept in this phone's vault, never in the place.
t76c422df = Das Passwort liegt im Tresor dieses iPhones, nie am Ort.

# Column {n}
tb3578e13 = Spalte { $n }

# Row {n}
tf0d5ffc7 = Zeile { $n }

# Load an environment
tfd1fc961 = Umgebung laden

# Keep it there
t3cd7dd37 = Dort lassen

# Take it away now
te025e6eb = Jetzt entfernen

# {name}, placed until the session ends
t7fad2b94 = { $name }, abgelegt bis zum Ende der Sitzung

# Unload {name}
t4f418d0b = { $name } entladen

# {path} stays when the session ends.
t3ef97d99 = { $path } bleibt, wenn die Sitzung endet.

# {path} taken away.
tb65f4b23 = { $path } entfernt.

# Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this device: allow it only if you trust them.
t5e57676a = Ohne das verbunden, was diese Hosts aus der Sammlung einer Organisation verlangen. Wer die Sammlung bearbeiten darf, legt es fest, und es wirkt auf diesem Gerät: Erlaube es nur, wenn du diesen Personen vertraust.

# Save {offer} in the vault? It is tried first next time.
t3fd5ca20 = { $offer } im Tresor speichern? Beim nächsten Mal wird dies zuerst versucht.

# Files (SFTP)…
tf423ea3c = Dateien (SFTP)…

# Load an environment…
t8b267127 = Umgebung laden…

# Notes…
te20662aa = Notizen…

# Place a config file…
tdc9941e5 = Konfigurationsdatei ablegen…

# Install a key on this host…
te5f3e2ad = Schlüssel auf diesem Host installieren…

# Left
t92773890 = Nach links

# Up
t42f35940 = Nach oben

# Down
ta4995035 = Nach unten

# Right
t1e9e9f85 = Nach rechts

# Show the keyboard
t6884a1b4 = Tastatur einblenden

# Keys in the vault
t9c92000f = Schlüssel im Tresor

# Make an Ed25519 key and install it
t1913ae2f = Ed25519-Schlüssel erzeugen und installieren

# A new key
t93b96abd = Ein neuer Schlüssel

# Kept in the vault, encrypted; only its public line goes to {host}.
teb44b03c = Verschlüsselt im Tresor gespeichert; nur seine öffentliche Zeile geht an { $host }.

# Install a key
td8f1fd20 = Schlüssel installieren

# {name} is on {host}: it signs in from now on.
tcc1f38f4 = { $name } ist auf { $host }: Ab jetzt erfolgt die Anmeldung damit.

# {name} was on {host} already.
t1b42e91e = { $name } war bereits auf { $host }.

# Its passphrase opens it, or its recovery key (13 groups of four).
td54cf94c = Seine Passphrase öffnet ihn, oder sein Wiederherstellungsschlüssel (13 Vierergruppen).

# No keys yet. Make one, then install it on a host from a session's menu: it signs in from then on, without a password.
td823bccd = Noch keine Schlüssel. Erzeuge einen und installiere ihn dann über das Menü einer Sitzung auf einem Host: Danach erfolgt die Anmeldung damit, ohne Passwort.

# Share
t4f856dd8 = Teilen

# Hosts that sign in with it need another way in.
te6d5f68b = Hosts, die sich damit anmelden, brauchen einen anderen Weg.

# Make a key
ta2572fcb = Schlüssel erzeugen

# A new Ed25519 key
t97812638 = Ein neuer Ed25519-Schlüssel

# Kept in the vault, encrypted, with your other secrets.
t698b5927 = Verschlüsselt im Tresor gespeichert, mit deinen anderen Geheimnissen.

# Nothing saved yet. When a password typed in a session works, shellwing offers to keep it.
t8e21fd8c = Noch nichts gespeichert. Wenn ein in einer Sitzung eingegebenes Passwort funktioniert, bietet shellwing an, es zu speichern.

# A key's passphrase
tdf0a144f = Passphrase eines Schlüssels

# Forget {name}?
t5b101fa2 = { $name } vergessen?

# It is asked for again next time.
t736fd9ad = Beim nächsten Mal wird wieder danach gefragt.

# Write it down and keep it apart from this phone. It opens the vault where nothing else can.
t91c53986 = Schreib ihn auf und bewahre ihn getrennt von diesem iPhone auf. Er öffnet den Tresor, wo nichts anderes es kann.

# Show the vault's recovery key
t45dffa07 = Wiederherstellungsschlüssel des Tresors anzeigen

# Not confirmed: the key stays hidden.
t899a4de3 = Nicht bestätigt: Der Schlüssel bleibt verborgen.

# shellwing was not allowed its folder in Google Drive: sign in again and leave its box ticked
t795937df = shellwing durfte seinen Ordner in Google Drive nicht verwenden: Melde dich erneut an und lass das Kästchen dafür angehakt

# Google did not give a token: {e}
t3897e44e = Google hat kein Token gegeben: { $e }

# Google wants you to sign in again: Settings › Sync
tdc03152b = Google möchte, dass du dich erneut anmeldest: Einstellungen › Sync

# {n} session open | {n} sessions open
t113905d0 =
    { $n ->
        [one] { $n } Sitzung offen
       *[other] { $n } Sitzungen offen
    }

# Close all
td20a2320 = Alle schließen

# Your fingerprint, face or screen lock unlocks it.
t218f9703 = Fingerabdruck, Gesicht oder Displaysperre entsperren es.

# Keep sessions connected
t0bc12e52 = Sitzungen verbunden halten

# While a session is open, a notification shows it and Android keeps it connected.
t1bfce276 = Solange eine Sitzung offen ist, zeigt eine Benachrichtigung sie an und Android hält sie verbunden.

# Battery use
taa2fc90d = Akkunutzung

# Unrestricted: Android leaves the sessions alone.
tbc0972ef = Uneingeschränkt: Android lässt die Sitzungen in Ruhe.

# Optimized: Android may close the sessions in the background. Tap to allow unrestricted use.
tfabc103e = Optimiert: Android kann die Sitzungen im Hintergrund schließen. Tippen, um uneingeschränkte Nutzung zu erlauben.

# Choose the place your other devices sync with. Another place starts a vault of its own there, which they do not see.
te5bb2bfe = Wähle den Ort, mit dem deine anderen Geräte synchronisieren. Ein anderer Ort legt dort einen eigenen Tresor an, den sie nicht sehen.

# A folder another app keeps in step with your other devices, such as Syncthing or Nextcloud: shellwing keeps its files in a shellwing folder in it, encrypted.
tc61cfef5 = Ein Ordner, den eine andere App mit deinen anderen Geräten abgleicht, z. B. Syncthing oder Nextcloud: shellwing legt seine Dateien darin in einem Ordner shellwing ab, verschlüsselt.

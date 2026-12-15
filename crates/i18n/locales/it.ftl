# shellwing in Italian. Each message is found by its English, the
# comment above it; scripts/i18n.py keeps this file in step with the code.

# shellwing saves the files you download from your hosts in this folder.
te769830e = shellwing salva in questa cartella i file che scarichi dai tuoi host.

# Allow
t546d19d2 = Consenti

# unknown client
t2b53b71c = client sconosciuto

# over stdio
t33a24392 = via stdio

# over HTTP
tca59252d = via HTTP

# {n} call refused: no token, or one not known | {n} calls refused: no token, or one not known
t5601443e =
    { $n ->
        [one] { $n } chiamata rifiutata: senza token, o con uno sconosciuto
       *[other] { $n } chiamate rifiutate: senza token, o con uno sconosciuto
    }

# token not known
tea390748 = token sconosciuto

# waiting for you
t49268f5c = in attesa di te

# running
t147eb74c = in esecuzione

# exit 0
tf83c441d = uscita 0

# exit {code}
te0c7c2fc = uscita { $code }

# ended by a signal
t450a0cd5 = terminato da un segnale

# did not run
tf05d1c4a = non eseguito

# stopped
t6ee2f34e = interrotto

# may still run on its host
t7962a4e6 = forse è ancora in esecuzione sull'host

# refused by you
t2fd484b3 = rifiutato da te

# All
t75afe364 = Tutti

# Waiting for you
te8233afc = In attesa di te

# Running
t452925ec = In esecuzione

# Failed
t5579c3d4 = Con errore

# No AI client has run a command yet.
td29d28d8 = Nessun client AI ha ancora eseguito un comando.

# Nothing here.
ta7006e9a = Qui non c'è niente.

# Stop all AI
tddf9c9cc = Interrompi tutta l'AI

# {size} of {most} MB kept on this computer
te9de4c17 = { $size } di { $most } MB conservati su questo computer

# Show in folder
t63890d31 = Mostra nella cartella

# Clear…
t725be072 = Svuota…

# Clear activity
t80bab37b = Svuota attività

# Cancel
t35afca3b = Annulla

# Clear AI activity?
t1d96272a = Svuotare l’Attività AI?

# The commands AI ran and what they printed go, from this computer too. Those running or waiting for you stay.
t812504dc = I comandi eseguiti dall’AI e il loro output spariscono, anche da questo computer. Quelli in corso o in attesa di te restano.

# {place} · from {from} to {to}
tc55cf2fb = { $place } · dalle { $from } alle { $to }

# A client called shellwing with no token, or with one shellwing does not know: most often a client removed in Settings › AI whose config still has its old token, or a session started before its client was added again. Copy the client's config into it again and start it again, or take shellwing out of its config. Refused calls are kept here once a minute at most.
ta15d479a = Un client ha chiamato shellwing senza token, o con uno che shellwing non conosce: di solito un client rimosso in Impostazioni › AI la cui configurazione ha ancora il vecchio token, o una sessione avviata prima che il client fosse aggiunto di nuovo. Copia di nuovo la configurazione del client al suo interno e riavvialo, oppure togli shellwing dalla sua configurazione. Le chiamate rifiutate sono annotate qui al massimo una volta al minuto.

# {client} · {host} · started {when} · {job}
tafbed557 = { $client } · { $host } · avviato alle { $when } · { $job }

# The snippet {name}
t6e8860fa = Lo snippet { $name }

# {client} wants to reach {host}, and {shows} shows a host key not in known_hosts. Trust it only if it is that host's key, as its owner gave it to you: it is kept in known_hosts, and what waits for it goes on.
t8595135e = { $client } vuole raggiungere { $host }, e { $shows } mostra una chiave host che non è in known_hosts. Fidati solo se è la chiave di quell'host, come te l'ha data chi lo gestisce: viene salvata in known_hosts, e ciò che la aspetta prosegue.

# {client} wants to read your pane on {host}: the text programs printed, and what you typed at the prompt. Allowed, it may read it for {n} minutes; it types nothing.
taeedb0b4 = { $client } vuole leggere il tuo riquadro su { $host }: il testo stampato dai programmi e ciò che hai digitato al prompt. Consentito, può leggerlo per { $n } minuti; non digita nulla.

# {client} wants to run this on {host} with sudo's password. It waits for you every time: type the password, which {client} never sees.
tb61899bb = { $client } vuole eseguire questo su { $host } con la password di sudo. Ti aspetta ogni volta: digita la password, che { $client } non vede mai.

# {client} suggests this snippet for {host}. It waits for you: where risky ones wait, every snippet suggested does. Added, it is typed without Enter, for you to read before it runs.
tccc5ba87 = { $client } suggerisce questo snippet per { $host }. Ti aspetta: dove quelli rischiosi aspettano, ogni suggerimento aspetta. Aggiunto, viene digitato senza Invio, perché tu lo legga prima che venga eseguito.

# {client} wants to add this to the notes about {host}. It waits for you: where risky ones wait, every addition to a note does.
tf83dfd33 = { $client } vuole aggiungere questo alle note su { $host }. L'aggiunta ti aspetta: dove quelli rischiosi aspettano, ogni aggiunta a una nota aspetta.

# {client} wants to run this snippet on {host}, with the environments {envs}. It waits for you every time: their values go in, though {client} never sees them, and what it prints goes back.
tc50e2e47 = { $client } vuole eseguire questo snippet su { $host }, con gli ambienti { $envs }. Ti aspetta ogni volta: i loro valori entrano, anche se { $client } non li vede mai, e ciò che stampa torna indietro.

# {client} wants to run this snippet on {host}. It waits for you every time: it is typed without Enter, to be read first.
t67420739 = { $client } vuole eseguire questo snippet su { $host }. Ti aspetta ogni volta: viene digitato senza Invio, per essere letto prima.

# {client} wants to copy this between this computer and {host}. It waits for you: where risky ones wait, every copy does.
tadb87f1e = { $client } vuole copiare questo tra questo computer e { $host }. Ti aspetta: dove quelli rischiosi aspettano, ogni copia aspetta.

# {client} wants to write this on {host}. It waits for you: where risky ones wait, every write does.
t2b63bd77 = { $client } vuole scrivere questo file su { $host }. La scrittura ti aspetta: dove quelli rischiosi aspettano, ogni scrittura aspetta.

# {client} wants to run this on {host}. It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t4a3d83a5 = { $client } vuole eseguire questo comando su { $host }. Il comando ti aspetta: shellwing non può sapere cosa esegue, perché il suo programma viene da una variabile, da un altro comando o da una pipe.

# {client} wants to run this on {host}. It waits for you: its grant asks for every command.
t2a306810 = { $client } vuole eseguire questo comando su { $host }. Il comando ti aspetta: la sua concessione chiede conferma per ogni comando.

# {client} wants to run this on {host}. It waits for you: it has {words}, from the risky list.
t85e6d49e = { $client } vuole eseguire questo comando su { $host }. Il comando ti aspetta: contiene { $words }, dall'elenco delle parole rischiose.

# Trust and go on
tc457169b = Fidati e continua

# Refuse it
tbea0b112 = Rifiuta

# Add it
t6cac0f01 = Aggiungilo

# Remember it for {n} minute | Remember it for {n} minutes
t4f9d0788 =
    { $n ->
        [one] Ricordala per { $n } minuto
       *[other] Ricordala per { $n } minuti
    }

# Run it
t72430853 = Eseguilo

# Use the saved password
ta3f63985 = Usa la password salvata

# Allow for 15 minutes
t6bdfbaf4 = Consenti per 15 minuti

# Run it, and this command again this session
t2efebee7 = Eseguilo, e questo comando di nuovo in questa sessione

# Stop
t4b7f7705 = Interrompi

# Copy output
t64749f61 = Copia output

# connected over stdio and HTTP
t97b6d512 = connesso via stdio e HTTP

# connected over HTTP
td155a9e6 = connesso via HTTP

# connected over stdio
tbe5f3c4f = connesso via stdio

# Not connected yet: Claude Code reads its MCP servers when a session starts. Start a new session, or run /mcp in an open one and reconnect shellwing.
tafc1b3da = Non ancora connesso: Claude Code legge i suoi server MCP all'avvio di una sessione. Avvia una nuova sessione, oppure esegui /mcp in una aperta e riconnetti shellwing.

# Not connected yet: a client reads its MCP servers when it starts. Start it again once this config is in.
t46c09cc3 = Non ancora connesso: un client legge i suoi server MCP all'avvio. Riavvialo dopo aver inserito questa configurazione.

# Not connected yet: {client} reads its MCP servers when it starts. Start it again once this config is in.
t2551707a = Non ancora connesso: { $client } legge i suoi server MCP all'avvio. Riavvialo dopo aver inserito questa configurazione.

# Add this to {file}:
t314ece69 = Aggiungi questo a { $file }:

# Add this to {file}, then press refresh in Customize › MCPs:
tca9c40e7 = Aggiungi questo a { $file }, poi premi aggiorna in Customize › MCPs:

# Run this once in a terminal:
t2a18fdaf = Esegui questo comando una volta in un terminale:

# In Claude Desktop, Settings › Developer › Edit Config, add this to claude_desktop_config.json:
td57f67eb = In Claude Desktop, da Settings › Developer › Edit Config, aggiungi questo a claude_desktop_config.json:

# In Cline, MCP Servers › Configure, add this to cline_mcp_settings.json:
t0ff991db = In Cline, da MCP Servers › Configure, aggiungi questo a cline_mcp_settings.json:

# A client that starts its MCP server itself, over stdio:
td4ff0be4 = Un client che avvia da sé il suo server MCP, via stdio:

# A client that takes an MCP server's address, over Streamable HTTP:
t5f0eb008 = Un client che accetta l'indirizzo di un server MCP, via Streamable HTTP:

# Port {port} is used by another shellwing (its config: {config}): AI clients cannot reach this one over HTTP.
tb0328ba4 = La porta { $port } è usata da un altro shellwing (la sua configurazione: { $config }): i client AI non possono raggiungere questo via HTTP.

# Port {port} is used by another program: AI clients cannot reach shellwing over HTTP.
t82d31e03 = La porta { $port } è usata da un altro programma: i client AI non possono raggiungere shellwing via HTTP.

# AI clients cannot reach shellwing over HTTP, on port {port}: {why}
t559ddcef = I client AI non possono raggiungere shellwing via HTTP, sulla porta { $port }: { $why }

# Run freely
t77cb7aab = Esegui liberamente

# Commands run at once. Each is kept in AI activity, as it runs.
t1bfe0ae2 = I comandi vengono eseguiti subito. Ognuno resta in Attività AI, mentre è in esecuzione.

# Ask for risky ones
td43721d0 = Chiedi per quelli rischiosi

# A command with words from the list below waits for you; the rest run.
t846e6005 = Un comando con parole dell'elenco qui sotto ti aspetta; gli altri vengono eseguiti.

# Ask every time
t26ab736e = Chiedi ogni volta

# Each command waits until you allow it, or allow it for the session.
tdcef213b = Ogni comando aspetta finché non lo consenti, o lo consenti per la sessione.

# Find a host
t5f515591 = Cerca un host

# A command with these words waits
t1678b953 = Un comando con queste parole aspetta

# Try a command: sudo rm -f -r /srv/old
teae21d5e = Prova un comando: sudo rm -f -r /srv/old

# Local folders
t285839dd = Cartelle locali

# none: it copies no file to or from this computer
tffc89e05 = nessuna: non copia alcun file verso o da questo computer

# Add folder…
t85f0d8d4 = Aggiungi cartella…

# Let the AI client use this folder
tf5add2cf = Consenti al client di AI di usare questa cartella

# AI clients
ta302119f = Client AI

# Agents that reach your hosts through shellwing, over MCP. They never see a key, a password or a passphrase: shellwing signs in for them.
t6c56bef3 = Agenti che raggiungono i tuoi host tramite shellwing, via MCP. Non vedono mai una chiave, una password o una passphrase: shellwing accede al posto loro.

# Add client
td53111fb = Aggiungi client

# Which client?
t278d359e = Quale client?

# No client yet: Add client lets one in.
t6815a21c = Ancora nessun client: Aggiungi client ne fa entrare uno.

# token …{end}
t4a145d1b = token …{ $end }

# its config changed: copy it again
t7717ce5b = la sua configurazione è cambiata: copiala di nuovo

# paused
t0a1997cb = in pausa

# last seen {when}
ta3577b28 = visto l'ultima volta · { $when }

# not connected
tb83f675d = non connesso

# Resume
t454d1d8a = Riprendi

# Pause
t44f9bf2d = Metti in pausa

# Config
t6a12e0e7 = Configurazione

# Remove
t21a5901d = Rimuovi

# Pause stops a client for now, and keeps its token and the hosts given it. Remove takes its token back.
t00a3399a = Metti in pausa ferma un client per ora, e ne conserva il token e gli host concessi. Rimuovi ne revoca il token.

# (the token shown when it was added)
t9375386f = (il token mostrato quando il client è stato aggiunto)

# Connection
t09ea4ff9 = Connessione

# Started by the client (stdio)
t382762d3 = Avviato dal client (stdio)

# Over HTTP, shellwing has to be open when the client starts: if it is not, the client has no shellwing tools until it reconnects. Started by the client (stdio), it always has them, and is told to open shellwing.
t18e68d3c = Via HTTP, shellwing deve essere aperto quando il client si avvia: altrimenti il client non ha gli strumenti di shellwing finché non si riconnette. Avviato dal client (stdio), li ha sempre, e gli viene chiesto di aprire shellwing.

# The HTTP endpoint is off: no client reaches it until it is on.
t4fd418c8 = L'endpoint HTTP è disattivato: nessun client lo raggiunge finché non è attivato.

# Turn it on
t931c2d84 = Attivalo

# Copy
t658f3664 = Copia

# The token shows this once: shellwing keeps only its hash. Remove takes it back.
t6ebf1609 = Il token si vede solo questa volta: shellwing ne conserva solo l'hash. Rimuovi lo revoca.

# The token is not kept, only its hash: to see one again, remove the client and add it again.
tf69e6847 = Il token non viene conservato, solo il suo hash: per vederne uno di nuovo, rimuovi il client e aggiungilo di nuovo.

# Listening at {url}
td11f0ae6 = In ascolto su { $url }

# Off: AI clients reach shellwing over stdio only.
ta723113b = Disattivato: i client AI raggiungono shellwing solo via stdio.

# Starting…
t73727cef = Avvio…

# HTTP endpoint
t47bbeda2 = Endpoint HTTP

# For a client that takes a URL, or that runs where shellwing cannot be started (WSL, a container): MCP over HTTP, at this computer's 127.0.0.1. Each client still needs its token.
tedf80962 = Per un client che accetta un URL, o che gira dove shellwing non può essere avviato (WSL, un container): MCP via HTTP, sul 127.0.0.1 di questo computer. Ogni client ha comunque bisogno del suo token.

# Off
t0dc6b4aa = Disattivato

# On
t60e47df0 = Attivato

# Try again
t213e90fa = Riprova

# Use another port
t2f3ad9d6 = Usa un'altra porta

# Port
te2c53cc6 = Porta

# Use it
t1e77da81 = Usalo

# A port from 1024 to 65535.
tfd235465 = Una porta da 1024 a 65535.

# On a computer shared with others, use stdio: any program here can reach a port, while only you can open stdio's socket.
t0658f1b7 = Su un computer condiviso con altri, usa stdio: qualunque programma qui può raggiungere una porta, mentre solo tu puoi aprire il socket di stdio.

# Port {port} is in use: it was not kept.
ta354086e = La porta { $port } è in uso: non è stata salvata.

# {given} of {most} hosts on Free
t6f4267ba = { $given } di { $most } host con Free

# Hosts given
t1ef9da69 = Host concessi

# A client reaches only these. Its commands run in the background, on a connection of their own, and each is kept in AI activity.
t396f69c1 = Un client raggiunge solo questi. I suoi comandi vengono eseguiti in background, su una connessione propria, e ognuno resta in Attività AI.

# AI activity
t07e2f764 = Attività AI

# Take every one back
tb3911aec = Revocali tutti

# Give hosts…
t30b956e9 = Concedi host…

# No host is given to an AI client.
t654696aa = Nessun host è concesso a un client AI.

# {n} host | {n} hosts
t2489674e =
    { $n ->
        [one] { $n } host
       *[other] { $n } host
    }

# {n} paused | {n} paused
t7fb84985 =
    { $n ->
        [one] { $n } in pausa
       *[other] { $n } in pausa
    }

# Client paused
te9192f58 = Client in pausa

# Take all back
t4a2d0a34 = Revocali tutti

# in the background
t04874b67 = in background

# through a tab
t6bca7a6e = tramite una scheda

# reads files
te3f10929 = legge file

# writes files
t0a7257de = scrive file

# reads notes
tf5190423 = legge note

# adds to notes
tc82ac79b = aggiunge alle note

# uses snippets
ta3eb0945 = usa snippet

# while shellwing stays open
t938960ff = finché shellwing resta aperto

# until taken back
tba10b16b = finché non viene revocato

# ended
t1a30bf3b = terminato

# for {n} min more
t955674cd = ancora per { $n } min

# Paused
tde281feb = In pausa

# Take back
t0650c681 = Revoca

# Clear group
tc2447199 = Deseleziona il gruppo

# Select all
t6af21072 = Seleziona tutti

# given already
t0912be5e = già concesso

# No host chosen yet.
t99637c8e = Nessun host scelto per ora.

# {n} host chosen | {n} hosts chosen
tf9b0b9a0 =
    { $n ->
        [one] { $n } host scelto
       *[other] { $n } host scelti
    }

# Clear
t04a57fc2 = Azzera

# Keep the time left: {n} min
t3825b051 = Mantieni il tempo rimasto: { $n } min

# Until I take it back
taacfb8db = Finché non lo revoco

# While shellwing stays open
tdb1d179f = Finché shellwing resta aperto

# 1 hour
t0c43fb4a = 1 ora

# 8 hours
t63affd14 = 8 ore

# Save
t4d2d5d68 = Salva

# Give access
te96c4c6e = Concedi l'accesso

# Give access to {n} host | Give access to {n} hosts
t58ec7fe6 =
    { $n ->
        [one] Concedi l'accesso a { $n } host
       *[other] Concedi l'accesso a { $n } host
    }

# Hosts
tcf9aefb4 = Host

# To
t41f59644 = A

# For
t0f7e1b30 = Per

# How
t644e442d = Modo

# In the background
t206da987 = In background

# On a connection of its own, with no tab. Each command and its output are in AI activity.
t4353fb5e = Su una connessione propria, senza scheda. Ogni comando e il suo output sono in Attività AI.

# Through a tab
tfe61838e = Tramite una scheda

# Typed into a tab to the host, in its shell, where you see it; a tab opens if none is. A password the host asks for there is yours to type.
ta797f7de = Digitati in una scheda sull'host, nella sua shell, dove li vedi; se non ce n'è una, se ne apre una. Una password che l'host chiede lì la digiti tu.

# It may
t5c846351 = Può

# Run commands
t65b79874 = Eseguire comandi

# and see what they print
tef4e221a = e vedere cosa stampano

# Read files
te1736866 = Leggere file

# list folders and read files, over SFTP
tf3b3e2e7 = elencare cartelle e leggere file, tramite SFTP

# Write files
tc9796e43 = Scrivere file

# over SFTP; where risky ones wait, every write waits for you
t2d9c8c34 = tramite SFTP; dove quelli rischiosi aspettano, ogni scrittura ti aspetta

# Read notes
t199095f4 = Leggere note

# the notes about the host, but never a sensitive one
t422cccaf = le note sull'host, ma mai una sensibile

# Add to notes
tb80fd9c4 = Aggiungere alle note

# a new note about the host, or more at the end of one; never changes what is there
tb972781e = una nuova nota sull'host, o altro in fondo a una; non cambia mai ciò che c'è

# Use snippets
t7dbb24e6 = Usare snippet

# list the snippets offered for the host, and run one where it may run commands
t7b7c08af = elencare gli snippet offerti per l'host ed eseguirne uno, dove può eseguire comandi

# Commands
t971550f3 = Comandi

# Given to {client} already: {hosts}. Giving them again replaces what they had; to change one alone, click it under Hosts given.
tbe5d1d91 = Già concessi a { $client }: { $hosts }. Concederli di nuovo sostituisce ciò che avevano; per cambiarne uno solo, fai clic su di esso in Host concessi.

# It never sees a key, a password or a passphrase: a host that would ask for one is refused, and one whose key is not known yet waits for you to trust it. A host's output can carry words meant to steer an agent: give hosts to one you trust with them.
t37801a34 = Non vede mai una chiave, una password o una passphrase: un host che ne chiederebbe una viene rifiutato, e uno la cui chiave non è ancora nota aspetta che tu ti fidi. L'output di un host può contenere parole pensate per guidare un agente: concedi gli host solo a uno a cui li affideresti.

# {given} of {most} hosts on Free: take one back, or get Plus to give AI as many as you like.
td4cda0c4 = { $given } di { $most } host con Free: revocane uno, o passa a Plus per concederne all'AI quanti vuoi.

# Subscribe
t006ab0a3 = Abbonati

# Buy Plus
tafc5ca81 = Acquista Plus

# When AI runs a command
tc94fc353 = Quando l'AI esegue un comando

# For hosts given from now on; each can be set apart in the table above. Every command is kept in AI activity, whichever this is.
t608375b2 = Per gli host concessi d'ora in poi; ognuno può avere la propria impostazione nella tabella qui sopra. Ogni comando resta in Attività AI, qualunque sia questa scelta.

# Risky: a command with any of these, a line each, waits for you
te371b0dd = Rischiosi: un comando con una di queste parole, una per riga, ti aspetta

# The usual list
tcc58d242 = L'elenco di sempre

# Lines of the usual list this one does not have: a click puts one in where the cursor is in the list, or at its end.
t99899f7d = Righe dell'elenco di sempre che questo non ha: un clic ne mette una dove si trova il cursore nell'elenco, o alla fine.

# Add them
t2ad0d606 = Aggiungile

# It runs at once where risky ones wait: no line of the list is in it.
t3bec247c = Dove i comandi rischiosi aspettano, viene eseguito subito: non contiene nessuna riga dell'elenco.

# It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t8810b528 = Il comando ti aspetta: shellwing non può sapere cosa esegue, perché il suo programma viene da una variabile, da un altro comando o da una pipe.

# It waits for you: it has {words}, from the risky list.
tf2b709df = Il comando ti aspetta: contiene { $words }, dall'elenco delle parole rischiose.

# Kept on this computer, as plain text, in parts of {part} MB: what each command printed, its first 64 KB. When they are more than this, the oldest part goes. AI activity shows the last 1000, and clears them all.
tc60b799b = Conservata su questo computer, in chiaro, in parti da { $part } MB: l’output di ogni comando, i suoi primi 64 KB. Oltre questa quantità, la parte più vecchia se ne va. L’Attività AI mostra gli ultimi 1000 e li svuota tutti.

# At least {least} MB: {mb} MB is kept until then.
t4a3240e4 = Almeno { $least } MB: fino ad allora restano { $mb } MB.

# sudo's password
t056c2757 = Password di sudo

# An agent's command that needs sudo's password waits for you to type it, every time; it never sees it. Allowed, it may be kept for that agent on that host this long, at most {most} minutes; 0: never kept.
t1f477160 = Un comando di un agente che richiede la password di sudo aspetta che tu la digiti, ogni volta; l'agente non la vede mai. Consentita, può essere ricordata per quell'agente su quell'host per questo tempo, al massimo { $most } minuti; 0: mai ricordata.

# minutes
tadbcc5ee = minuti

# unlock its windows
t7c69953e = sbloccare le sue finestre

# Confirm it is you to unlock shellwing.
t31ace1f1 = Conferma la tua identità per sbloccare shellwing.

# Checking…
t87f62cb7 = Verifica in corso…

# Not confirmed: shellwing stays locked.
t1db04c44 = Non confermato: shellwing resta bloccato.

# That is not the password.
t06b4bdb7 = La password non è corretta.

# Cannot confirm it is you: {e}
t0a90c137 = Impossibile confermare la tua identità: { $e }

# Windows Hello or your Windows password unlocks it.
tfe68d2e0 = Si sblocca con Windows Hello o con la tua password di Windows.

# Touch ID or your Mac's password unlocks it.
tdd855245 = Si sblocca con Touch ID o con la password del tuo Mac.

# Your login password unlocks it.
t8eeb5228 = Si sblocca con la tua password di accesso.

# Unlock
t9c799975 = Sblocca

# Quit shellwing
t8857c967 = Esci da shellwing

# shellwing is locked
t665c7b6c = shellwing è bloccato

# Your login password
t2348e42c = La tua password di accesso

# shellwing is locked: unlock it in its main window.
tf4ae07e3 = shellwing è bloccato: sbloccalo nella sua finestra principale.

# {what} is not in the App Store's shellwing.
t26a3e825 = { $what } non c'è nello shellwing dell'App Store.

# The local terminal
t3c0a6ff9 = Il terminale locale

# Daylight
t29cc3b47 = Luce del giorno

# Paper
tfea8bfd9 = Carta

# Soft gray
t6d3b9d7c = Grigio tenue

# High contrast
tdc2a9fd1 = Contrasto elevato

# Mist
td071b28c = Nebbia

# Sage
t5152348d = Salvia

# Lavender
t40f6ad0e = Lavanda

# Sand
t3e40cd83 = Sabbia

# Dusk
t44655688 = Crepuscolo

# Neutral
te9330778 = Neutro

# Graphite
tcc5f9dad = Grafite

# Midnight
tfc321421 = Mezzanotte

# Slate
t9637e38e = Ardesia

# Dim
t35691dd9 = Attenuato

# Deep sea
t372a2e54 = Mare profondo

# Espresso
t77f4d515 = Espresso

# Forest
t953ca480 = Foresta

# Plum
t1d8d478b = Prugna

# An edit of {remote} was not written back to the server; the file is kept as {path}.
t62769e5b = Una modifica a { $remote } non è stata salvata sul server; il file è conservato come { $path }.

# {n} edited file was not written back to the server; it is kept in Downloads: {files}. | {n} edited files were not written back to the server; they are kept in Downloads: {files}.
td8a345bd =
    { $n ->
        [one] { $n } file modificato non è stato salvato sul server; è conservato in Download: { $files }.
       *[other] { $n } file modificati non sono stati salvati sul server; sono conservati in Download: { $files }.
    }

# no editor command
tbf2a5d3a = nessun comando per l'editor

# no text editor found
t6256b3da = nessun editor di testo trovato

# Name
t0fe07306 = Nome

# The connection ended.
tc85117e2 = La connessione è terminata.

# The connection ended while writing back.
t424caf2a = La connessione è terminata durante il salvataggio sul server.

# Not connected.
tc9ec8929 = Non connesso.

# Cannot make a folder to edit in: {err}
t4d82727e = Impossibile creare una cartella in cui modificare: { $err }

# the text editor
t91cdab0c = l'editor di testo

# Cannot start {who}: {e}
tc39185d1 = Impossibile avviare { $who }: { $e }

# Not connected: written back once it is.
t8345869d = Non connesso: verrà salvato sul server alla riconnessione.

# Not written back: {e}
t6b172035 = Non salvato sul server: { $e }

# Cannot move it to Downloads: {e}
t33407575 = Impossibile spostarlo in Download: { $e }

# not written back to the server: discard your changes?
t1adcdad0 = non salvato sul server: scartare le modifiche?

# opening…
t185c4e41 = apertura…

# in the editor; each save is written back
tcf8122af = nell'editor; ogni salvataggio viene inviato al server

# written back at {t}
t4a0a44e2 = salvato sul server alle { $t }

# writing back…
ta2088cca = salvataggio sul server…

# changed on the server since you opened it
tf8056821 = modificato sul server dopo che l'hai aperto

# not on the server; moved to Downloads as {name}
tbc889b90 = non sul server; spostato in Download come { $name }

# Open
t538b10e9 = Apri

# Discard
t1e706c21 = Scarta

# Keep in Downloads
t3052af2e = Tieni in Download

# Show
t29742e5c = Mostra

# Overwrite
t78ff0e92 = Sovrascrivi

# Retry
t8036af59 = Riprova

# Upload
t826f7f7c = Carica

# Not deleted: {err}
t74196840 = Non eliminato: { $err }

# Edit in text editor
td8d39fb8 = Modifica nell'editor di testo

# Edit in {editor}
te44cd57b = Modifica in { $editor }

# Open with default app
t5ef80ec5 = Apri con l'app predefinita

# Download
t6964bb19 = Scarica

# Download As…
t955e4fd1 = Scarica come…

# New folder…
t4f4860f1 = Nuova cartella…

# Upload…
tb19d9b38 = Carica…

# Refresh
t0815aad4 = Aggiorna

# Copy path
tf165cb2b = Copia percorso

# Rename…
t8628af0d = Rinomina…

# Delete…
t2fed07aa = Elimina…

# link
t0ddb0669 = link

# {percent}% · {rate}/s
td8a3a0d4 = { $percent }% · { $rate }/s

# starting…
t1a0ebe8f = avvio…

# already there
te2f6c72d = già presente

# Merge
t8b725bc7 = Unisci

# Replace
te4d54f63 = Sostituisci

# Skip
tc197c7e2 = Salta

# done · {size}
t38ca2d3b = completato · { $size }

# Files
te71d1b30 = File

# Home
t52f50eae = Home

# New folder
t1926d127 = Nuova cartella

# Rename {old}
t2a3708da = Rinomina { $old }

# Enter to save · Esc to cancel
t9abaa44e = Enter per salvare · Esc per annullare

# Delete the folder {name} and everything in it?
t219d4be7 = Eliminare la cartella { $name } e tutto il suo contenuto?

# Delete {name}?
t4397aaa4 = Eliminare { $name }?

# Delete
t5797ea6a = Elimina

# Opening SFTP…
t6c4d75a4 = Apertura di SFTP…

# Loading…
tc4e2f181 = Caricamento…

# Empty folder.
t56515154 = Cartella vuota.

# Right-click a file or folder for its actions; drop files here to upload them.
t1377d961 = Fai clic destro su un file o una cartella per le sue azioni; trascina qui i file per caricarli.

# Production
t89cb4f3a = Produzione

# A name is needed.
tad1c356c = Serve un nome.

# Another group has this name.
tc0f2f206 = Un altro gruppo ha già questo nome.

# There is no config directory to save in.
t24dff34a = Non c'è una cartella di configurazione in cui salvare.

# This group cannot be found in hosts.toml.
tbc9872ca = Questo gruppo non si trova in hosts.toml.

# New group
tb7b3f75a = Nuovo gruppo

# Group in hosts.toml
tfc009326 = Gruppo in hosts.toml

# Not saved yet
t8662a2eb = Non ancora salvato

# Same as the app
tf3e994b9 = Come l'app

# Theme for its hosts
t9d045818 = Tema per i suoi host

# None
t304ff7fb = Nessuno

# Certificates from
te7ecc3f7 = Certificati da

# No hosts yet. Choose this group in a host's editor.
t73e08796 = Ancora nessun host. Scegli questo gruppo nell'editor di un host.

# Choose the group in a host's editor to put the host in it.
t880fbefc = Scegli il gruppo nell'editor di un host per inserirvi l'host.

# {n} host: {names} | {n} hosts: {names}
t79084a5c =
    { $n ->
        [one] { $n } host: { $names }
       *[other] { $n } host: { $names }
    }

# Group
t0574902c = Gruppo

# Color
te5b43cf8 = Colore

# A host's own theme wins over its group's.
tad991bdd = Il tema di un host prevale su quello del suo gruppo.

# Its hosts sign in with a certificate from this organization on your shellwing server, good for a few hours. Its admins choose the accounts you may log in as.
t441237fe = I suoi host accedono con un certificato di questa organizzazione sul tuo server shellwing, valido per alcune ore. I suoi amministratori scelgono gli account con cui puoi accedere.

# Delete {title}?
ta14ea5b3 = Eliminare { $title }?

# Delete {title}? Its {n} host stay. | Delete {title}? Its {n} hosts stay.
t7eb2e426 =
    { $n ->
        [one] Eliminare { $title }? Il suo host resta.
       *[other] Eliminare { $title }? I suoi { $n } host restano.
    }

# Automatic
t616a6784 = Automatico

# Key file
t6ed7c612 = File di chiave

# Password
t2cc30838 = Password

# Agent only
t80e1a754 = Solo agent

# optional
t49c5d8f9 = facoltativo

# 10.0.0.5 or host.example.com
t685963cf = 10.0.0.5 o host.example.com

# your login name
t62d0236a = il tuo nome utente

# a host here, an ssh alias, or user@host
tdcf5544b = un host già presente, un alias ssh o user@host

# Staging
tcb81d7c6 = Staging

# Search icons
t024abc2b = Cerca icone

# Another host has this name.
te27e50cd = Un altro host ha già questo nome.

# No spaces.
t02933ecd = Niente spazi.

# Another host uses this.
t946bf8e8 = Un altro host lo usa già.

# An address is needed.
t140a0aeb = Serve un indirizzo.

# 1 to 65535.
t1bbc0d91 = Da 1 a 65535.

# Choose a key.
t6e8ece2a = Scegli una chiave.

# Seconds, 0 to 3600 (0: none).
tc0567af7 = Secondi, da 0 a 3600 (0: nessuno).

# A host cannot jump through itself.
t272071b9 = Un host non può passare per sé stesso.

# Jump hosts or a command: one of them, not both.
t1a129586 = Host intermedi o un comando: uno dei due, non entrambi.

# new key
t2aaac45a = nuova chiave

# the vault is not open
t97a4b927 = la cassaforte non è aperta

# No key made: {e}
t4e14e42b = Nessuna chiave creata: { $e }

# A full path, such as /root/.ssh/id_ed25519.
ta80b048d = Un percorso completo, come /root/.ssh/id_ed25519.

# Its passphrase
t279e8bbb = La sua passphrase

# That passphrase does not open it.
t05c6a9c1 = Questa passphrase non la apre.

# {path} is not an OpenSSH private key.
te16bf944 = { $path } non è una chiave privata OpenSSH.

# Not copied: {e}
t03370a6b = Impossibile copiare: { $e }

# Waiting for the password…
tc4be2aeb = In attesa della password…

# Add to the vault
t236cfbb2 = Aggiungi alla cassaforte

# Read as administrator
t44c7c72e = Leggi come amministratore

# Key file, read as administrator
t023daf07 = File di chiave, letto come amministratore

# The system asks for an administrator's password, once. The key then goes into the vault as one of your own: from then on your vault keeps it, not the file's owner, and it syncs to your other devices.
tfd88dc14 = Il sistema chiede una volta la password di un amministratore. Poi la chiave va nella cassaforte come una delle tue: da allora la custodisce la tua cassaforte, non il proprietario del file, e si sincronizza con gli altri tuoi dispositivi.

# This host cannot be found in hosts.toml.
ta0e18527 = Questo host non si trova in hosts.toml.

# You may connect to the hosts of {name}, not change them.
t90a5554d = Puoi connetterti agli host di { $name }, ma non modificarli.

# This host's collection is no longer synced here.
tdd3d6aa3 = La raccolta di questo host non è più sincronizzata qui.

# {name} copy
t0d616a81 = { $name } copia

# Choose
t73c66160 = Scegli

# Chosen here: the host is not asked which system it runs.
tcef39ba0 = Scelta qui: all'host non si chiede quale sistema esegue.

# Automatic: {system}
td31d5fc9 = Automatica: { $system }

# Seen on the host, which is asked again at most once a day.
tfafb596b = Indicato dall'host, a cui lo si chiede di nuovo al massimo una volta al giorno.

# The host would not say which system it runs. It is asked again at most once a day.
t65649443 = L'host non ha indicato quale sistema esegue. Glielo si chiede di nuovo al massimo una volta al giorno.

# Shows the system the host runs, once it has connected.
t1cc0e6ad = Mostra il sistema dell'host, una volta che si è connesso.

# Icon
t68e6cb10 = Icona

# Change
ta1de2fdd = Cambia

# Systems
t39f411dd = Sistemi

# Cloud
tc0821b1e = Cloud

# Themes
tbf419633 = Temi

# No icon matches.
t23c804ac = Nessuna icona corrisponde.

# host name
t8465975e = nome host

# Reaches
t9a71395c = Raggiunge

# Key
tcd1ac90c = Chiave

# Through
t2e38a41a = Tramite

# Forwards
t5567756b = Inoltri

# It could not be read.
t54886f1b = Non è stato possibile leggerlo.

# From ~/.ssh/config
t85f5968b = Da ~/.ssh/config

# Host from ~/.ssh/config
t6a7dc843 = Host da ~/.ssh/config

# shellwing reads this file but never writes to it. Edit it in your editor, or make a copy here to add a group, a theme, forwards or a saved password.
t509e342f = shellwing legge questo file ma non ci scrive mai. Modificalo nel tuo editor, oppure creane qui una copia per aggiungere un gruppo, un tema, inoltri o una password salvata.

# Open config file
t54ea8995 = Apri file di configurazione

# Copy to my hosts
t72c32fa6 = Copia nei miei host

# New host
t5c18d08d = Nuovo host

# Saved in hosts.toml
teae7befe = Salvato in hosts.toml

# Alias for the command line
ted5013c8 = Alias per la riga di comando

# Address
t700560f3 = Indirizzo

# User
te0a63e12 = Utente

# Sign in
t744be623 = Accesso

# {name} · in the vault · {kind}
tbf1c044e = { $name } · nella cassaforte · { $kind }

# Choose a key
t32d1fb40 = Scegli una chiave

# {name}   in the vault · {kind}
ta6d50f9b = { $name }   nella cassaforte · { $kind }

# Another key file…
t6f4497c1 = Un altro file di chiave…

# Key file as administrator…
t7c2b0195 = File di chiave come amministratore…

# + Generate a key for this host
ta1a39e38 = + Genera una chiave per questo host

# + Generate a key for {host}
t2065d130 = + Genera una chiave per { $host }

# the host
t39dac2c6 = questo host

# {name} is new: {host} does not have it yet. Saving and installing signs in once another way (a password, say), then adds it.
t7ecf0d6d = La chiave { $name } è nuova: { $host } non ce l'ha ancora. Con Salva e installa, shellwing accede una volta in un altro modo (con una password, per esempio) e poi la aggiunge.

# Save and install on {host}
t1707b1d3 = Salva e installa su { $host }

# This key is in your own vault: the others with access to {name} cannot sign in with it. Choose a key file they have, a password, or the organization's certificates.
t123028f6 = Questa chiave è nella tua cassaforte: gli altri con accesso a { $name } non possono accedere con essa. Scegli un file di chiave che hanno, una password o i certificati dell'organizzazione.

# Tries the agent, then your keys in ~/.ssh and the vault, then asks for a password, like ssh.
t786a9bff = Prova l'agent, poi le tue chiavi in ~/.ssh e nella cassaforte, poi chiede una password, come ssh.

# Kept in the vault: no passphrase to ask for.
t74ee0f69 = Conservata nella cassaforte: nessuna passphrase da chiedere.

# Passphrase: asked for when needed, and can be saved in the vault.
tbdfc0bf6 = Passphrase: chiesta quando serve, e si può salvare nella cassaforte.

# Asked for when connecting, and can be saved in the vault.
ta6140863 = Chiesta durante la connessione, e si può salvare nella cassaforte.

# Uses the keys in your ssh-agent.
t3a4ba988 = Usa le chiavi nel tuo ssh-agent.

# {name} (from the group)
t5d454f47 = { $name } (dal gruppo)

# Same as the group
t046bf19d = Come il gruppo

# A certificate from the organization is tried first, before the way above.
t07c38387 = Un certificato dell'organizzazione viene provato per primo, prima del metodo sopra.

# + Add jump
t3f09cb93 = + Aggiungi jump host

# Route
td7d630be = Percorso

# Jump through, in order
tfc8a9b1f = Passa da questi host, in ordine

# Enter adds what you typed · Esc stops adding
ta13c2c20 = Enter aggiunge ciò che hai digitato · Esc smette di aggiungere

# Or through a command
t7ba76a07 = Oppure tramite un comando

# Its input and output carry the connection, as ssh's ProxyCommand: %h, %p, %r and %n are the host, port, user and name. It runs on computers, not phones.
t011a46a2 = Il suo input e output trasportano la connessione, come ProxyCommand di ssh: %h, %p, %r e %n sono host, porta, utente e nome. Funziona sui computer, non sui telefoni.

# + Add forward
tcfdf6ef4 = + Aggiungi inoltro

# Port forwarding
tb033f949 = Inoltro delle porte

# Set up every time this host connects.
t0d74aaf9 = Attivato a ogni connessione di questo host.

# Sync
t89a71bba = Sincronizzazione

# Keep on this device only
t20b0191f = Tieni solo su questo dispositivo

# Not synced: other devices do not see this host.
t657130a6 = Non sincronizzato: gli altri dispositivi non vedono questo host.

# Synced with your other devices when sync is on.
tb80f1c8f = Sincronizzato con gli altri tuoi dispositivi quando la sincronizzazione è attiva.

# {n} (this host only)
tb6562d26 = { $n } (solo questo host)

# Organize
t6ddb17ec = Organizza

# My hosts
tcb6506f0 = I miei host

# Saved in
tf3fe99c3 = Salvato in

# Everybody with access to the collection sees it, end-to-end encrypted.
t4152ce3a = Chiunque abbia accesso alla raccolta lo vede, cifrato end-to-end.

# Only you see it, on your devices.
t6f22a0a3 = Solo tu lo vedi, sui tuoi dispositivi.

# Saving moves it from {from} to {to}: it is deleted for everybody with access to {from}.
t4c0827d7 = Salvando lo sposti da { $from } a { $to }: viene eliminato per chiunque abbia accesso a { $from }.

# Saving moves it from {from} to {to}.
taf4375c8 = Salvando lo sposti da { $from } a { $to }.

# In the collection {name}: everybody with access to it sees it.
t98d877a2 = Nella raccolta { $name }: chiunque vi abbia accesso lo vede.

# Tags
t76bda0c0 = Tag

# + New group…
t9d11ac85 = + Nuovo gruppo…

# New group's name
t2e4cb82f = Nome del nuovo gruppo

# Made when you save this host.
taf695c2c = Creato quando salvi questo host.

# Shown on the tab and the pane border
t090fc8f1 = Mostrato sulla scheda e sul bordo del riquadro

# Favorite: listed first in the host list
t527b0c5e = Preferito: in cima alla lista degli host

# Terminal
t93c562d1 = Terminale

# Theme
t4eaf7c92 = Tema

# Run after connecting
t2b3c50ce = Esegui dopo la connessione

# Typed into the shell once it is ready, after every connect and reconnect.
t2ac048fc = Digitato nella shell appena è pronta, dopo ogni connessione e riconnessione.

# App setting
t4e528c40 = Impostazione dell'app

# Ask
t7cfd61b2 = Chiedi

# Accept new
ta6e1de9b = Accetta nuove

# Strict
t6d561894 = Rigoroso

# Always
tad4bbd04 = Sempre

# Never
tb2ff2b29 = Mai

# none
tada7afdb = nessuno

# {s} s
te78896af = { $s } s

# Advanced
t60f3de7b = Avanzate

# Unknown host key
t57114866 = Chiave host sconosciuta

# The app's setting is {app_key} now. A changed key is always refused.
t6669805b = L'impostazione dell'app ora è { $app_key }. Una chiave cambiata viene sempre rifiutata.

# Session log
t54c8d181 = Log della sessione

# Always: each session is logged to a file from its start. Never: not even when the app logs every session. The app logs {logs} now.
t9ccf92c6 = Sempre: ogni sessione viene registrata in un file fin dall'inizio. Mai: nemmeno quando l'app registra ogni sessione. Ora l'app registra: { $logs }.

# every session
t4dbfb628 = ogni sessione

# Keepalive
t3d5b35a9 = Keepalive

# Seconds between checks; 0: none. Empty: the app's setting ({app_alive}).
t66f5835d = Secondi tra un controllo e l'altro; 0: nessuno. Vuoto: l'impostazione dell'app ({ $app_alive }).

# Forward my agent to this host
t80664148 = Inoltra il mio agent a questo host

# While you are connected, whoever is root on this host can sign in elsewhere with your keys too. Only for hosts you trust.
t741afb89 = Mentre sei connesso, chiunque sia root su questo host può accedere altrove anche con le tue chiavi. Solo per host di cui ti fidi.

# From this host you could then git push or ssh further with the keys on this computer; they are never copied there.
t01f5f399 = Da questo host potrai poi fare git push o collegarti via ssh altrove con le chiavi di questo computer; non vengono mai copiate lì.

# X11 windows
td33b1f40 = Finestre X11

# As ~/.ssh/config
tff363503 = Come ~/.ssh/config

# Untrusted
tb69519d9 = Non attendibile

# Trusted
t102c70dc = Attendibile

# Lets programs on the host open windows here, on an X server. Untrusted ones are kept from your other windows and keyboard; trusted ones are not, so only for hosts you trust.
t07477a92 = Consente ai programmi dell'host di aprire finestre qui, su un server X. Quelli non attendibili restano separati dalle altre finestre e dalla tastiera; quelli attendibili no, quindi solo per host di cui ti fidi.

# Some fields need a look.
teaa35f1a = Alcuni campi vanno controllati.

# Delete {title} for everybody with access to {collection}?
t29fd2554 = Eliminare { $title } per chiunque abbia accesso a { $collection }?

# Delete {title} from hosts.toml?
t596a83da = Eliminare { $title } da hosts.toml?

# Duplicate
tfc330336 = Duplica

# Save and connect
t83731197 = Salva e connetti

# Command palette
td54729b1 = Palette dei comandi

# New tab
td3a5555a = Nuova scheda

# Close the pane
tc4b0686e = Chiudi il riquadro

# Split right
t7c661b21 = Dividi a destra

# Split down
t8ebf2909 = Dividi in basso

# Pane to the left
tbf1cdf5c = Riquadro a sinistra

# Pane to the right
tddc060a9 = Riquadro a destra

# Pane above
t842141d6 = Riquadro sopra

# Pane below
t46005f86 = Riquadro sotto

# Next tab
tb7610e87 = Scheda successiva

# Previous tab
t2908a747 = Scheda precedente

# Go to tab 1–9
t412f3292 = Vai alla scheda 1–9

# Every tab, by host
td3226d58 = Tutte le schede, per host

# Host list
t2c78c1d9 = Lista degli host

# Find in the pane
t9dcfe91c = Cerca nel riquadro

# Type in every pane
t5938c30b = Digita in tutti i riquadri

# Settings
t4b058728 = Impostazioni

# Next theme
t9f747e2d = Tema successivo

# Previous theme
t4c4139ed = Tema precedente

# Quit
tc7b3d356 = Esci

# Paste
tb34a0288 = Incolla

# Larger text
t0acf4d25 = Testo più grande

# Smaller text
t3c9ae792 = Testo più piccolo

# Text at its set size
tfd1aa132 = Testo alla dimensione impostata

# Scroll up a page
t3904cd21 = Scorri su di una pagina

# Scroll down a page
t6cd6ecda = Scorri giù di una pagina

# Back to the bottom
t8f497cc3 = Torna in fondo

# {key} alone is for typing: hold Cmd, Ctrl or Option with it.
ta81ce4ca = { $key } da solo serve a digitare: tieni premuto anche Cmd, Ctrl o Option.

# {key} alone is for typing: hold Ctrl or Alt with it.
t834f7024 = { $key } da solo serve a digitare: tieni premuto anche Ctrl o Alt.

# {key} belongs to the system: it never reaches Shellwing.
tcf75feb6 = { $key } appartiene al sistema: non arriva mai a Shellwing.

# {key} is {what}, which cannot be changed.
t01906ac3 = { $key } è «{ $what }» e non si può cambiare.

# config.toml, [shortcuts]: no shortcut is named `{name}`.
t331b3467 = config.toml, [shortcuts]: nessuna scorciatoia si chiama `{ $name }`.

# config.toml, [shortcuts] {name}: `{key}`: {error}
tb915b010 = config.toml, [shortcuts] { $name }: `{ $key }`: { $error }

# config.toml, [shortcuts] {name}: {why}
t71adda1f = config.toml, [shortcuts] { $name }: { $why }

# config.toml, [shortcuts]: `{key}` is given to both {kept} and {lost}; {kept} keeps it.
te833da37 = config.toml, [shortcuts]: `{ $key }` è assegnato sia a { $kept } sia a { $lost }; resta a { $kept }.

# config.toml, [shortcuts] {name}: `{key}` does not fit; only go_to_tab takes `digit` (1 to 9), and it takes nothing else.
ta357f31b = config.toml, [shortcuts] { $name }: `{ $key }` non è valido qui; solo go_to_tab accetta `digit` (da 1 a 9), e non accetta altro.

# Import
t573e0af4 = Importa

# No hosts in it.
tbb05fee9 = Non contiene host.

# Looking for other SSH apps…
tb71f4415 = Ricerca di altre app SSH…

# No other SSH app with hosts was found here.
tecba4271 = Qui non è stata trovata nessun'altra app SSH con host.

# Import hosts
t956d1e67 = Importa host

# Found on this computer
td811df9d = Trovati su questo computer

# Or a file another app exported
t9e7f0266 = Oppure un file esportato da un'altra app

# Choose a file or folder…
t379a2c2c = Scegli un file o una cartella…

# PuTTY or KiTTY .reg, MobaXterm .mxtsessions, SecureCRT's XML or Sessions folder, Xshell .xts or Sessions folder, Tabby's config.yaml, an ssh config, or CSV with a header.
tf846074b = .reg di PuTTY o KiTTY, .mxtsessions di MobaXterm, XML o cartella Sessions di SecureCRT, .xts o cartella Sessions di Xshell, config.yaml di Tabby, una config ssh o un CSV con intestazione.

# Passwords are not imported: a host asks for its own the first time, and offers to keep it in the vault.
t1b7a0685 = Le password non vengono importate: ogni host chiede la sua la prima volta e propone di conservarla nella cassaforte.

# Import from {app}
tb591e273 = Importa da { $app }

# {n} host checked, of {total}. | {n} hosts checked, of {total}.
t18f6360c =
    { $n ->
        [one] { $n } host selezionato su { $total }.
       *[other] { $n } host selezionati su { $total }.
    }

# {was} here is another host: named apart.
t3dd0ab4e = { $was } qui è già un altro host: rinominato.

# Already here as {name}.
t536acaec = Già presente come { $name }.

# Added: other hosts go through it.
te8d2ba16 = Aggiunto: altri host passano da questo.

# No group
t2721e1c1 = Nessun gruppo

# {n} left out | {n} left out
t1e072c4b =
    { $n ->
        [one] { $n } escluso
       *[other] { $n } esclusi
    }

# This is not a file hosts can be imported from.
tad56c9e9 = Da questo file non si possono importare host.

# {app} keeps this file encrypted, so it cannot be read here.
t63a77bb5 = { $app } tiene questo file cifrato, quindi qui non si può leggere.

# Cannot read it: {e}
t4fd94e68 = Impossibile leggerlo: { $e }

# Its key is PuTTY's .ppk: convert it with puttygen (OpenSSH format) to sign in with it.
t484769a7 = La sua chiave è un .ppk di PuTTY: convertila con puttygen (formato OpenSSH) per accedere con essa.

# Its key {name} is in {app}'s own store: export it there, then add it under Keys.
t09682d64 = La sua chiave { $name } è nell'archivio di { $app }: esportala da lì, poi aggiungila in Chiavi.

# Its jump host {name} is not among the hosts: left out.
t00d9e5b4 = Il suo jump host { $name } non è tra gli host: escluso.

# {name}: not SSH ({protocol})
te0c47344 = { $name }: non SSH ({ $protocol })

# {name}: no address
t9f701d25 = { $name }: nessun indirizzo

# Reading…
t6aad8485 = Lettura…

# Back
tc2954bc2 = Indietro

# Import {n} host | Import {n} hosts
t040b2da6 =
    { $n ->
        [one] Importa { $n } host
       *[other] Importa { $n } host
    }

# Hide the password
te44ecfcb = Nascondi la password

# Show the password
t6d746fd8 = Mostra la password

# Not read: the password was not given.
tf6b727a9 = Non letto: la password non è stata data.

# Not read: the system did not allow it.
t0def7028 = Non letto: il sistema non l'ha permesso.

# This system cannot ask for an administrator's password.
t8f851e9c = Questo sistema non può chiedere la password di un amministratore.

# Not read: {why}
t9133669c = Non letto: { $why }

# Ed25519 (recommended)
t7294b934 = Ed25519 (consigliato)

# A name, to tell your keys apart
t6c2bbece = Un nome, per distinguere le tue chiavi

# Copied the public key.
t66ef7116 = Chiave pubblica copiata.

# Not renamed: {e}
t836adf69 = Impossibile rinominare: { $e }

# Servers that have its public key will not let it in from here any more, from any of your devices.
tf9cc53bc = I server che hanno la sua chiave pubblica non ti faranno più entrare con essa, da nessuno dei tuoi dispositivi.

# {hosts} sign in with it: they will try the other ways (the agent, ~/.ssh, a password) instead. Servers that have its public key keep it until you remove it there.
t20cb489a = { $hosts } accedono con essa: proveranno invece gli altri modi (l'agent, ~/.ssh, una password). I server che hanno la sua chiave pubblica la conservano finché non la rimuovi da lì.

# Deleted {name}.
t0c7abd07 = Eliminato: { $name }.

# Not deleted: {e}
t12e9b880 = Impossibile eliminare: { $e }

# The two passphrases differ.
teb0402b1 = Le due passphrase non coincidono.

# the key is not in the vault
t7ab0b044 = la chiave non è nella cassaforte

# the key does not read
t25447ed3 = la chiave non è leggibile

# Written to {path} and its .pub.
td30d7d74 = Scritta in { $path } e nel suo .pub.

# Not written: {e}
t3ccd278a = Impossibile scrivere: { $e }

# Cannot read {path}: {e}
t7b24cd24 = Impossibile leggere { $path }: { $e }

# Saved the passphrase of {file_name}: it is not asked for again.
t181d393f = Passphrase di { $file_name } salvata: non verrà più chiesta.

# Not saved: {e}
ta9354472 = Impossibile salvare: { $e }

# {name} is in the vault now, and syncs to your other devices.
td3d8b162 = { $name } ora è nella cassaforte e si sincronizza con gli altri tuoi dispositivi.

# {name} is in the ssh-agent now, until it stops.
tf6d081d4 = { $name } ora è nell'ssh-agent, finché l'agent resta attivo.

# Not added: {e}
t6ff07db9 = Impossibile aggiungere: { $e }

# {name} is out of the ssh-agent.
t5ed55b5e = { $name } non è più nell'ssh-agent.

# Not removed: {e}
t7b4feb23 = Impossibile rimuovere: { $e }

# The key is not in the vault.
t16ca2ffe = La chiave non è nella cassaforte.

# Forgot the passphrase of {path}: it is asked for again.
t4b242af5 = Passphrase di { $path } dimenticata: verrà chiesta di nuovo.

# Not forgotten: {e}
t0e3fb3a1 = Impossibile dimenticarla: { $e }

# not used by a host yet
t7a67a5ad = non ancora usata da alcun host

# used by {one}
tefe52e8f = usata da { $one }

# used by {a}, {b}
t72e17f0a = usata da { $a }, { $b }

# used by {n} host | used by {n} hosts
tb629858a =
    { $n ->
        [one] usata da { $n } host
       *[other] usata da { $n } host
    }

# Copy public key
tccf653ee = Copia chiave pubblica

# Install on…
t0dfc84df = Installa su…

# no passphrase
ta9025922 = nessuna passphrase

# passphrase saved in the vault
t2c083e8e = passphrase salvata nella cassaforte

# passphrase
t643fc8a5 = passphrase

# also in the vault
t867e5d66 = anche nella cassaforte

# the same key as {path}
t0e1c7d80 = la stessa chiave di { $path }

# the same key as {name} in the vault
tdfa4ba60 = la stessa chiave di { $name } nella cassaforte

# only in the agent
t3c2bc198 = solo nell'agent

# the agent's key
t7e7cc13c = la chiave dell'agent

# (no comment)
t786863d8 = (nessun commento)

# Export to file…
t7b929ace = Esporta in un file…

# A passphrase, or none
t79f95085 = Una passphrase, o nessuna

# The passphrase again
tc3b3d2cc = Ripeti la passphrase

# Remove from ssh-agent
td745f8e9 = Rimuovi dall'ssh-agent

# Add to ssh-agent
t44341cdb = Aggiungi all'ssh-agent

# Copy to vault
t7ac5f049 = Copia nella cassaforte

# Save its passphrase…
tf91e6d9a = Salva la sua passphrase…

# Forget its saved passphrase
tc70cfa3b = Dimentica la passphrase salvata

# Generate a key
t1824e4f6 = Genera una chiave

# Only for you, to tell your keys apart.
te5c40fac = Solo per te, per distinguere le tue chiavi.

# Type
td155d06d = Tipo

# Ed25519 is short, fast and taken by OpenSSH 6.5 and later. RSA for very old servers.
t4146388b = Ed25519 è corta, veloce e accettata da OpenSSH 6.5 e successivi. RSA per server molto vecchi.

# Comment
t984f9ffe = Commento

# Written at the end of the public key: what a server's authorized_keys shows.
t2a1f71fd = Scritto alla fine della chiave pubblica: è ciò che mostra l'authorized_keys di un server.

# Kept in the vault, encrypted, and synced to your other devices, so it needs no passphrase. To use it with ssh or git too, export it to a file, with a passphrase if you like.
t504dc243 = Conservata nella cassaforte, cifrata e sincronizzata con gli altri tuoi dispositivi, quindi non le serve una passphrase. Per usarla anche con ssh o git, esportala in un file, con una passphrase se vuoi.

# Generating…
t12235a6b = Generazione…

# Generate
tc75562b2 = Genera

# {name} is ready
t17060a6b = { $name } è pronta

# A server lets this key in once its public key is in the server's ~/.ssh/authorized_keys. Install it on a host from here, or copy it into a web console (GitHub, GitLab, a cloud provider).
tb989d6aa = Un server accetta questa chiave quando la sua chiave pubblica è nel file ~/.ssh/authorized_keys del server. Installala su un host da qui, oppure copiala in una console web (GitHub, GitLab, un provider cloud).

# Public key
t9981f45f = Chiave pubblica

# Done
t8dd31791 = Fine

# Install on a host…
ta8313af0 = Installa su un host…

# Import a key file as administrator
t74d1b96b = Importa un file di chiave come amministratore

# Rename the key
t2c552c07 = Rinomina la chiave

# Rename
tc80631f3 = Rinomina

# Export {name}
t78124df8 = Esporta { $name }

# Written as an OpenSSH key file, for ssh, git and other tools, with its .pub beside it. A passphrase locks the file; the key in the vault stays as it is.
teb4d5edb = Scritta come file di chiave OpenSSH, per ssh, git e altri strumenti, con il suo .pub accanto. Una passphrase protegge il file; la chiave nella cassaforte resta com'è.

# Passphrase
t191a2dc5 = Passphrase

# Again
t58fb56ef = Ripeti

# Choose where…
t65990425 = Scegli dove…

# Unlock {path}
ta8940d72 = Sblocca { $path }

# This key file has a passphrase. Type it to copy the key into the vault, where it needs none; the file stays as it is.
tc1aba63d = Questo file di chiave ha una passphrase. Digitala per copiare la chiave nella cassaforte, dove non ne serve nessuna; il file resta com'è.

# This key file has a passphrase. Type it to hand the key to the ssh-agent; the file stays as it is.
td51093f3 = Questo file di chiave ha una passphrase. Digitala per passare la chiave all'ssh-agent; il file resta com'è.

# Save the passphrase of {path}
ta6e38b23 = Salva la passphrase di { $path }

# Kept in the vault, encrypted, and synced: shellwing then signs in with this key without asking, here and on your other devices.
tf45d84f1 = Conservata nella cassaforte, cifrata e sincronizzata: shellwing poi accede con questa chiave senza chiedere, qui e sugli altri tuoi dispositivi.

# Asking the agent…
tabb2eee4 = Interrogazione dell'agent…

# No agent, or it holds no keys.
tcad7e01e = Nessun agent, oppure non contiene chiavi.

# Keys
t602b32ed = Chiavi

# Import key file…
t68acce01 = Importa file di chiave…

# As administrator…
t51b1ff28 = Come amministratore…

# Generate key…
t0d000853 = Genera chiave…

# Keys for signing in to servers. Keys you generate or import here are kept in the vault, encrypted, and sync to your other devices.
t9da1da72 = Chiavi per accedere ai server. Le chiavi che generi o importi qui sono conservate nella cassaforte, cifrate, e si sincronizzano con gli altri tuoi dispositivi.

# The vault cannot be read: {p}
t650c9448 = Impossibile leggere la cassaforte: { $p }

# In the vault
ta13ebcfd = Nella cassaforte

# synced · used only by shellwing
t0714e99d = sincronizzate · usate solo da shellwing

# None yet: generate one, or copy one of your key files here.
t95a0c0ba = Ancora nessuna: generane una o copia qui uno dei tuoi file di chiave.

# In ~/.ssh
t6420c141 = In ~/.ssh

# key files on this computer, shared with ssh and git
t77dbc96f = file di chiave su questo computer, condivisi con ssh e git

# No key files.
t4c7991a8 = Nessun file di chiave.

# In ssh-agent
t98288f7c = Nell'ssh-agent

# offered first when connecting
tc83ab408 = proposte per prime alla connessione

# Hosts set to Automatic try the agent, then ~/.ssh, then the vault, then ask for a password.
t0d28103e = Gli host impostati su Automatico provano l'agent, poi ~/.ssh, poi la cassaforte, poi chiedono una password.

# Find a host, or type one to find hashed lines
te7877ac6 = Cerca un host, o digitane uno per trovare le righe con hash

# Cannot read known_hosts: {e}
t57b65f0a = Impossibile leggere known_hosts: { $e }

# Removed line {line}: the next connection to it asks about its key. The file as it was is known_hosts.old.
tcea0bcc6 = Riga { $line } rimossa: la prossima connessione a quell'host chiederà della sua chiave. Il file com'era prima è known_hosts.old.

# No hosts yet: each one you trust is added here.
t72b46d71 = Ancora nessun host: ogni host di cui ti fidi viene aggiunto qui.

# None matches.
tc9b5b29c = Nessuna corrispondenza.

# a hashed name
t87a3980c = un nome con hash

# {typed} (hashed)
t63339ce3 = { $typed } (con hash)

# {names} and {hashed} hashed
ta6fa2480 = { $names } e { $hashed } con hash

# revoked
tb4e706f5 = revocata

# certificate authority
t5299ff65 = autorità di certificazione

# {fingerprint} · line {line}
t25339948 = { $fingerprint } · riga { $line }

# Known hosts
tc951355f = Host noti

# Open known_hosts
t61ed7186 = Apri known_hosts

# The servers you trust, and their keys, from {path}: the same file ssh reads. A server showing another key is refused, and its pane says what changed. Removing one makes the next connection ask about it again.
tfb280692 = I server di cui ti fidi e le loro chiavi, da { $path }: lo stesso file che legge ssh. Un server che mostra un'altra chiave viene rifiutato, e il suo riquadro dice cosa è cambiato. Se ne rimuovi uno, la prossima connessione chiederà di nuovo.

# {n} key | {n} keys
tc219ff12 =
    { $n ->
        [one] { $n } chiave
       *[other] { $n } chiavi
    }

# Snippet library
t1212f75d = Libreria di snippet

# Its tool (PostgreSQL)
tff6e50ee = Il suo strumento (PostgreSQL)

# Its task (Backup)
t301e1817 = La sua attività (Backup)

# Both (PostgreSQL · Backup)
t116d70a6 = Entrambi (PostgreSQL · Backup)

# Find a command: a tool, a task, a word…
tc13a8368 = Cerca un comando: uno strumento, un'attività, una parola…

# The vault is locked: unlock it in the main window.
te327c98e = La cassaforte è bloccata: sbloccala nella finestra principale.

# {n} snippet added: run it from the palette. | {n} snippets added: run them from the palette.
t10cc86d5 =
    { $n ->
        [one] { $n } snippet aggiunto: eseguilo dalla palette.
       *[other] { $n } snippet aggiunti: eseguili dalla palette.
    }

# Every task
t27417099 = Tutte le attività

# Not added yet
t18e34a9e = Non ancora aggiunti

# Every tool
t72ff8f76 = Tutti gli strumenti

# Added
tb35c3185 = Aggiunti

# Nothing here: try other words, or every task.
ta46c06a7 = Niente qui: prova altre parole, o tutte le attività.

# Pick the {n} not added yet | Pick all {n} not added yet
tb7c21d1f =
    { $n ->
        [one] Seleziona il { $n } non ancora aggiunto
       *[other] Seleziona tutti i { $n } non ancora aggiunti
    }

# Pick the {n} shown | Pick all {n} shown
tbaef77d7 =
    { $n ->
        [one] Seleziona il { $n } mostrato
       *[other] Seleziona tutti i { $n } mostrati
    }

# Makes changes
te471188d = Apporta modifiche

# Added ✓
t27d1ed36 = Aggiunto ✓

# Added ×{n}
t9e411fdf = Aggiunto ×{ $n }

# Click a command to see it, and adjust it before adding. Tick those to add.
t72e679a1 = Fai clic su un comando per vederlo e adattarlo prima di aggiungerlo. Spunta quelli da aggiungere.

# Docs ↗
tffd1857b = Documentazione ↗

# Options
t353e0d45 = Opzioni

# Run with sudo
tf1d67ebb = Esegui con sudo

# it needs root
t992a8383 = richiede root

# Runs
t9a5f395b = Esecuzione

# On the host
t1842b6cb = Sull'host

# In a Docker container: asks which
te04a8531 = In un container Docker: chiede quale

# The files it reads or writes are the container's.
t33082a7c = I file che legge o scrive sono quelli del container.

# None: it asks, or goes without
tfc99399b = Nessuno: chiede, oppure ne fa a meno

# It reads {var}: give it an environment that has it.
t1a1c7252 = Legge { $var }: assegnagli un ambiente che la contenga.

# has {var}
t4d81af7a = contiene { $var }

# None yet: add one in Settings › Environments.
t769ef9f6 = Ancora nessuno: aggiungine uno in Impostazioni › Ambienti.

# Asked when it runs: {names}. Once added, it is yours: edit it in its window.
tfc64bf52 = Chiesti all'esecuzione: { $names }. Una volta aggiunto, è tuo: modificalo nella sua finestra.

# It makes changes: added, it is typed and waits for you to press Enter.
t4d1e2e14 = Apporta modifiche: una volta aggiunto, viene digitato e aspetta che tu prema Enter.

# In your snippets once. | In your snippets {n} times.
t028f555a =
    { $n ->
        [one] Una volta nei tuoi snippet.
       *[other] { $n } volte nei tuoi snippet.
    }

# {n} picked | {n} picked
tf375b5ad =
    { $n ->
        [one] { $n } selezionato
       *[other] { $n } selezionati
    }

# Tick the commands to add; each becomes a snippet of your own.
t71ce4a51 = Spunta i comandi da aggiungere; ognuno diventa un tuo snippet.

# Add {n} to my snippets | Add {n} to my snippets
t9489b24d =
    { $n ->
        [one] Aggiungi { $n } ai miei snippet
       *[other] Aggiungi { $n } ai miei snippet
    }

# Add to my snippets
tacccc61d = Aggiungi ai miei snippet

# File under
t7be2ad59 = Archivia sotto

# No config directory to save to.
ta5f37ee4 = Nessuna cartella di configurazione in cui salvare.

# Theme `{want}` not found; using the default.
t1cda442a = Tema `{ $want }` non trovato; uso quello predefinito.

# {host} sets its own theme in hosts.toml; change it there.
tec1b7d01 = { $host } imposta il proprio tema in hosts.toml; cambialo lì.

# Theme `{id}` not found.
tbae3cb18 = Tema `{ $id }` non trovato.

# Blue and slate
t35054fdd = Blu e ardesia

# Purple and pink
t6bae17ce = Viola e rosa

# Green and teal
tfc91f0a1 = Verde e verde acqua

# Warm
t04a11b58 = Caldo

# Gradient
t993c73c5 = Sfumato

# Gradient, light
td685ec1b = Sfumato, chiaro

# Light, cool
tf5e42e16 = Chiaro, freddo

# Light, warm
tdd571ace = Chiaro, caldo

# Your themes
tb2e83d5c = I tuoi temi

# About shellwing
t884dc61f = Informazioni su shellwing

# Settings…
t64d0d0b4 = Impostazioni…

# Services
t63b30055 = Servizi

# Hide shellwing
t0b646e04 = Nascondi shellwing

# Hide Others
tb1ea29d0 = Nascondi altre

# Show All
ta23c130f = Mostra tutte

# Edit
tc2c76cb1 = Modifica

# Cut
t58e25863 = Taglia

# Select All
tcd7e3b12 = Seleziona tutto

# Window
te78631fd = Finestra

# Minimize
tf0ffec5d = Contrai

# Zoom
t62399752 = Zoom

# Help
tb89df01a = Aiuto

# shellwing Website
t2900a847 = Sito web di shellwing

# Image from {host}
t4b45629c = Immagine da { $host }

# Loading the image…
t457184d7 = Caricamento dell'immagine…

# Image not synced yet
tf2f8e6ad = Immagine non ancora sincronizzata

# The image cannot be shown
teac0ac18 = Impossibile mostrare l'immagine

# The pasted image
t10124f90 = L'immagine incollata

# {name} is too large to be an image here.
t6bd6209b = { $name } è troppo grande per essere un'immagine qui.

# {name} cannot be read: {e}
teff3eb8d = Impossibile leggere { $name }: { $e }

# {name} is not an image that can be read.
t53d0e31f = { $name } non è un'immagine leggibile.

# {name} is too large an image ({width} × {height}).
tad4a609d = { $name } è un'immagine troppo grande ({ $width } × { $height }).

# {host} is on a private network: its image was not downloaded.
tf2d8cf64 = { $host } è su una rete privata: la sua immagine non è stata scaricata.

# {name} could not be downloaded: {e}
t66ad539b = Impossibile scaricare { $name }: { $e }

# New note
t788c7123 = Nuova nota

# Title
t24d471a9 = Titolo

# No category
t44662d06 = Nessuna categoria

# Write here; Markdown shows as you type.
t117b6c23 = Scrivi qui; il Markdown si vede mentre digiti.

# Copy Image
tf77eb889 = Copia immagine

# Save Image As…
t4504c6b5 = Salva immagine come…

# It is not in the vault any more.
td11af590 = Non è più nella cassaforte.

# Images show in Markdown notes; this note is plain text.
tb31ba949 = Le immagini si vedono nelle note Markdown; questa nota è testo semplice.

# Images go in while the note is edited.
t6f2c9191 = Le immagini si inseriscono mentre la nota è in modifica.

# shellwing downloads them from {hosts}, which learn your address. They are then kept in the vault, encrypted, and the links in the note are replaced.
t4f35c5e2 = shellwing le scarica da { $hosts }, che vengono a sapere il tuo indirizzo. Poi sono conservate nella cassaforte, cifrate, e i link nella nota vengono sostituiti.

# Some come over plain http: they could be altered on the way.
tfe0055bd = Alcune arrivano via http semplice: potrebbero essere alterate lungo il percorso.

# Download the note's image from the web? | Download the note's {n} images from the web?
t81c8cf06 =
    { $n ->
        [one] Scaricare dal web l'immagine della nota?
       *[other] Scaricare dal web le { $n } immagini della nota?
    }

# Export
te86349d3 = Esporta

# Export the note?
t3fc8daf1 = Esportare la nota?

# The note and its images are written as files, not encrypted: anyone who can read the folder can read them.
t599b6331 = La nota e le sue immagini vengono scritte come file, non cifrati: chiunque possa leggere la cartella può leggerli.

# Exported without an image not synced yet. | Exported without {n} images not synced yet.
t9b7fcb65 =
    { $n ->
        [one] Esportata senza un'immagine non ancora sincronizzata.
       *[other] Esportata senza { $n } immagini non ancora sincronizzate.
    }

# Not exported: {e}
t9d93dffa = Impossibile esportare: { $e }

# Insert
t0f317948 = Inserisci

# this note
t4545c373 = questa nota

# It goes from the vault, and from your other devices once they sync.
t3c6666da = Sparisce dalla cassaforte, e dagli altri tuoi dispositivi quando si sincronizzano.

# The vault's passphrase
tb66334ea = La passphrase della cassaforte

# Wrong passphrase.
t2ebec270 = Passphrase errata.

# For a host ▾
tfa622581 = Per un host ▾

# No hosts yet.
t71734b03 = Ancora nessun host.

# Saving…
tbd79b37d = Salvataggio…

# Saved
t8a6979e4 = Salvato

# Plain text
tb7fc0ade = Testo semplice

# Preview
tfdda4cf7 = Anteprima

# Sensitive
tf603feef = Sensibile

# Show to AI
t2c763301 = Mostra all'AI

# Download Image | Download {n} Images
t2594894c =
    { $n ->
        [one] Scarica immagine
       *[other] Scarica { $n } immagini
    }

# Export…
tc8865b2d = Esporta…

# Sensitive: its text shows once it is you.
tb81fab1b = Sensibile: il testo si vede dopo che hai confermato la tua identità.

# Show the text
t0ff690fe = Mostra il testo

# Confirm it is you in the system's prompt…
t3ab56316 = Conferma la tua identità nella richiesta del sistema…

# No passphrase guards the vault, so anyone at this device can show it.
t41e36c52 = Nessuna passphrase protegge la cassaforte, quindi chiunque usi questo dispositivo può mostrare il testo.

# Insert into {pane}
t3d5eaffc = Inserisci in { $pane }

# No shell to insert into
t825e7370 = Nessuna shell in cui inserire

# Insert Image…
t012e861b = Inserisci immagine…

# Copy as Markdown
t944799cd = Copia come Markdown

# Turn into
t10726570 = Trasforma in

# Text
t3e142d5e = Testo

# Heading 1
ta590c41a = Titolo 1

# Heading 2
ta490c287 = Titolo 2

# Heading 3
ta390c0f4 = Titolo 3

# Bulleted list
t1721be78 = Elenco puntato

# Numbered list
t910847bb = Elenco numerato

# To-do
t082e6fd6 = Da fare

# Quote
t5abe5677 = Citazione

# Callout
t10591ec3 = Callout

# Code block
t3026e515 = Blocco di codice

# Insert row above
t2f1931cd = Inserisci riga sopra

# Insert row below
t870e8f41 = Inserisci riga sotto

# Duplicate row
te898fcce = Duplica riga

# Insert column left
tb49d3fc3 = Inserisci colonna a sinistra

# Insert column right
t60f12dcc = Inserisci colonna a destra

# Align left
tbdd22217 = Allinea a sinistra

# Align center
t76127b0f = Allinea al centro

# Align right
t1a76ce88 = Allinea a destra

# Grid style
t531d1674 = Stile griglia

# Striped style
t10b52f0d = Stile a righe

# Header style
te7eb6c45 = Stile intestazione

# Minimal style
t70f1e7d5 = Stile minimale

# Delete row
t33de1b52 = Elimina riga

# Delete column
tea682d34 = Elimina colonna

# Delete table
t29ccb392 = Elimina tabella

# Untitled note
t4ce277c4 = Nota senza titolo

# Recent
t50e888fe = Recenti

# Snippets
t648fcbf7 = Snippet

# Environments
t273b1ccb = Ambienti

# Config files
t16261310 = File di configurazione

# Notes
t0ff01b6a = Note

# Actions
te65fb504 = Azioni

# Find a host, or type user@host
t18f005c7 = Cerca un host, o digita user@host

# Find a saved password or passphrase
t8452d3bc = Cerca una password o passphrase salvata

# Find a theme
ta5e61028 = Cerca un tema

# Connect
tdb89a899 = Connetti

# Connect to {typed}
t51c5c888 = Connetti a { $typed }

# a new address; a Host block in ~/.ssh/config applies
t69b58e6c = un nuovo indirizzo; si applica un blocco Host di ~/.ssh/config

# {n} more in the snippet library… | {n} more in the snippet library…
t51d15edf =
    { $n ->
        [one] { $n } altro nella libreria di snippet…
       *[other] Altri { $n } nella libreria di snippet…
    }

# Enter again to forget
t850e9777 = Enter di nuovo per dimenticare

# Nothing matches.
tf8e003c3 = Nessuna corrispondenza.

# ↑↓ move   Tab next group   Enter go to   {new_tab} new tab   Esc close   type > for actions only
tb494b680 = ↑↓ sposta   Tab gruppo successivo   Enter vai   { $new_tab } nuova scheda   Esc chiudi   digita > solo per le azioni

# ↑↓ preview   Enter keep   Esc go back
t60259b3c = ↑↓ anteprima   Enter mantieni   Esc torna indietro

# ↑↓ move   Enter twice forget   Esc close   secrets are never shown
tbc202ae0 = ↑↓ sposta   Enter due volte dimentica   Esc chiudi   i segreti non vengono mai mostrati

# Enter copies   Esc close
t39061ccf = Enter copia   Esc chiudi

# Enter answers   Esc cancels
tbfdc091c = Enter risponde   Esc annulla

# ↑↓ move   Enter choose   Esc cancel
te39c67c2 = ↑↓ sposta   Enter scegli   Esc annulla

# Find hosts
t1f19b271 = Cerca host

# sudo password
t6f1147fd = password di sudo

# Run on hosts
t20ee87e4 = Esegui sugli host

# Choose at least one host.
t98a361a0 = Scegli almeno un host.

# Type a command or a script first.
tc08b2b46 = Prima digita un comando o uno script.

# The script is larger than {kb} KB.
t3c583c57 = Lo script supera { $kb } KB.

# none chosen
t23b63bc7 = nessuno scelto

# {picked} of {all}
tb6c0f13d = { $picked } di { $all }

# No hosts yet: add one in the host list.
tb1cb1380 = Ancora nessun host: aggiungine uno nella lista degli host.

# chosen
t88efc3c3 = scelto

# from #!
te59619bf = da #!

# default
t933b5bde = predefinito

# Command or script
t9263b49e = Comando o script

# Open file…
teb1476db = Apri file…

# From a snippet…
t5b2e9f81 = Da uno snippet…

# From the first line
t4eea1d86 = Dalla prima riga

# No snippets yet.
ta1f34f58 = Ancora nessuno snippet.

# At most
tc4220f87 = Al massimo

# at once
t73078e59 = alla volta

# Give up after
t72dfc173 = Abbandona dopo

# seconds
t66b6cdea = secondi

# One host first, the rest when you say
t2dc320ca = Prima un host, gli altri quando lo dici tu

# Cmd+Enter runs
tc5c50a00 = Cmd+Enter esegue

# Ctrl+Enter runs
t1e0dc7f1 = Ctrl+Enter esegue

# Run
t8d57e66a = Esegui

# Run on {n} host | Run on {n} hosts
t9f3562b2 =
    { $n ->
        [one] Esegui su { $n } host
       *[other] Esegui su { $n } host
    }

# Run it on {first} first, then the other {n}?
tdeeed76d = Eseguirlo prima su { $first }, poi sugli altri { $n }?

# Run it on {n} host? | Run it on {n} hosts?
t15434ee6 =
    { $n ->
        [one] Eseguirlo su { $n } host?
       *[other] Eseguirlo su { $n } host?
    }

# {interpreter}, {n} line | {interpreter}, {n} lines
t8077e5da =
    { $n ->
        [one] { $interpreter }, { $n } riga
       *[other] { $interpreter }, { $n } righe
    }

# signing in to {n} of {all}…
t6d7d8e5a = accesso in corso su { $n } di { $all }…

# {n} of {all} signed in
t11ab0d58 = accesso effettuato su { $n } di { $all }

# at most {n} at once
td03e9105 = al massimo { $n } alla volta

# Signing in: asked now, once
t41418846 = Accesso: chiesto ora, una volta sola

# {target}'s password, again: that one was refused
t39e81801 = Password di { $target }, di nuovo: quella è stata rifiutata

# {target}'s password
t8989af6d = Password di { $target }

# The passphrase of {key}
tb9a076ee = La passphrase di { $key }

# A host key never seen before: {algorithm} {fingerprint}
t064ebede = Una chiave host mai vista prima: { $algorithm } { $fingerprint }

# Leave it out
taaff8ec9 = Escludilo

# Trust it
tf80adc72 = Fidati

# OK
t85e4b82f = OK

# {host} is left out: {why}
ta0fb8060 = { $host } è escluso: { $why }

# sudo password, for every host
tf9f4ad8f = password di sudo, per ogni host

# The same on every host
t09beea56 = La stessa su ogni host

# The script uses sudo: the password goes to each host with it, for sudo there to read, never on a command line, in a file or in what is shown. It is forgotten once the run starts.
t893beb5f = Lo script usa sudo: la password va a ogni host insieme allo script, perché sudo la legga lì, mai su una riga di comando, in un file o in ciò che viene mostrato. Viene dimenticata appena l'esecuzione inizia.

# Run on {host}
t53629f2b = Esegui su { $host }

# started {when}
t0addf546 = avviato alle { $when }

# ran at {when}
tc1949fbd = eseguito alle { $when }

# Again on the {n} that failed | Again on the {n} that failed
t40c7552d =
    { $n ->
        [one] Di nuovo su { $n } host con errore
       *[other] Di nuovo sui { $n } host con errore
    }

# Run again
t7e879b86 = Esegui di nuovo

# {n} ok
t230daddb = { $n } ok

# {n} failed
t747c50a8 = { $n } con errore

# {n} to go
t9b6bf176 = ancora { $n }

# {n} stopped
td3275eca = { $n } interrotti

# By output
t58a5f0b1 = Per output

# By host
ta32dd06e = Per host

# The first host is done. The other {n} wait for you.
tdc76953e = Il primo host ha finito. Gli altri { $n } ti aspettano.

# Run on the other {n} | Run on the other {n}
t4cc1f343 =
    { $n ->
        [one] Esegui su { $n } altro host
       *[other] Esegui sugli altri { $n }
    }

# Still going
t1099eee7 = Ancora in corso

# Stopped before they ended
t0c0b45b9 = Interrotti prima di finire

# It printed more than {mb} MB: the rest is not kept.
t3b5e54ea = Ha stampato più di { $mb } MB: il resto non viene conservato.

# Open a tab
t85019429 = Apri una scheda

# Given up on after {s} seconds.
tf245d128 = Abbandonato dopo { $s } secondi.

# sudo did not take the password
tb2c3fb01 = sudo non ha accettato la password

# sudo asked for a password
t31a388e9 = sudo ha chiesto una password

# did not connect
t7efff279 = connessione non riuscita

# given up on
t4eec5298 = abbandonato

# signing in
t727e0a33 = accesso in corso

# asks something
tf96d1b57 = chiede qualcosa

# signed in
t1a42c214 = accesso effettuato

# left out
t73aeedd4 = escluso

# waiting
teeda06a8 = in attesa

# sudo refused
tdd8b1f54 = rifiutato da sudo

# sudo takes no askpass
teac38fc7 = sudo non accetta askpass

# An old sudo-rs: the password cannot reach it. The host's classic sudo takes it.
tb15d7c10 = Un vecchio sudo-rs: la password non può raggiungerlo. Il sudo classico dell’host la accetta.

# What each host says shows here, grouped by output.
taede9a2c = Qui compare ciò che dice ogni host, raggruppato per output.

# It runs as ssh host 'command' would, with no terminal, read whole before it starts, so nothing in it reads the rest of it. sudo's password is asked once, before it runs; anything else that asks (a y/n) gets no answer.
t82319ee2 = Viene eseguito come farebbe ssh host 'command', senza terminale, letto per intero prima di iniziare, quindi nulla al suo interno legge il resto. La password di sudo viene chiesta una volta, prima dell'esecuzione; qualsiasi altra domanda (un y/n) non riceve risposta.

# About
t58e096de = Informazioni

# © {year} HivePaaS. The shellwing name and logo are trademarks of HivePaaS.
ta956e96f = © { $year } HivePaaS. Il nome e il logo shellwing sono marchi di HivePaaS.

# A native SSH client for Linux, macOS and Windows.
t182e3bec = Un client SSH nativo per Linux, macOS e Windows.

# Version {version} · {os} {arch}
t6bead5ae = Versione { $version } · { $os } { $arch }

# Copy version info
t3d37483c = Copia info sulla versione

# Copied: {info}
t183c7f9f = Copiato: { $info }

# Updates
t483075a5 = Aggiornamenti

# The App Store keeps shellwing up to date.
tdd0bcfd9 = L’App Store mantiene shellwing aggiornato.

# Rate shellwing
t6ed327fe = Valuta shellwing

# This build has no release keys, so it cannot tell of updates.
t378182cb = Questa build non ha chiavi di rilascio, quindi non può segnalare aggiornamenti.

# shellwing {version} is ready
t3f4cfe3f = shellwing { $version } è pronto

# It is installed when you quit, or now with Restart.
t6fecac86 = Viene installato quando esci, oppure subito con «Riavvia».

# Restart now
t54001a7c = Riavvia ora

# shellwing {version}
tfc977e10 = shellwing { $version }

# Looking for a newer version…
tf1905fe9 = Ricerca di una versione più recente…

# shellwing {version} is out
t5b33836c = È uscito shellwing { $version }

# Run these in a terminal. They check the download against the signed list of releases, and sudo asks for your password.
t98b9753c = Esegui questi comandi in un terminale. Verificano il download con l'elenco firmato delle versioni, e sudo chiede la tua password.

# Copied.
t53842cb1 = Copiato.

# Open in a local terminal
t556d080c = Apri in un terminale locale

# Skip this version
t2c33d756 = Salta questa versione

# How to update
t3603428f = Come aggiornare

# Download and install
t1a99173f = Scarica e installa

# {by} updates it: {command}
tdf2cab9c = Lo aggiorna { $by }: { $command }

# {by} updates it.
t84b27295 = Lo aggiorna { $by }.

# It is downloaded and checked, then installed when you quit.
tb46c0678 = Viene scaricato e verificato, poi installato quando esci.

# Download the package for your system, and install it with {tool}.
tb4036d6e = Scarica il pacchetto per il tuo sistema e installalo con { $tool }.

# Download it, and install it in place of this one.
t39312eae = Scaricalo e installalo al posto di questo.

# The download failed: {why}
t5e96c075 = Download non riuscito: { $why }

# The last look failed: {why}
td122a092 = L'ultimo controllo non è riuscito: { $why }

# Up to date (looked {when}).
t4665ef60 = Aggiornato (controllato { $when }).

# Not looked yet.
t5a3ba058 = Non ancora controllato.

# This is a beta: you are told of newer betas, and of the release that follows them.
t1d6a96bc = Questa è una beta: ricevi avvisi per le beta più recenti e per la release che le segue.

# This is a release: you are told of newer releases, not of betas.
t9d2d8250 = Questa è una release: ricevi avvisi per le release più recenti, non per le beta.

# Check now
t4f0e0677 = Controlla ora

# Look for updates once a day
tcc27ace1 = Cerca aggiornamenti una volta al giorno

# It reads the list of releases from GitHub, and believes it only when its signatures verify. Nothing is downloaded or installed without you.
t258cdfd9 = Legge l'elenco delle release da GitHub e se ne fida solo se le firme sono valide. Niente viene scaricato o installato senza di te.

# Visit shellwing.app
t1d2ed540 = Visita shellwing.app

# Report a problem
t7b1728e7 = Segnala un problema

# Release notes
tc52ab62f = Note di rilascio

# Open source
ta04619ce = Open source

# shellwing is free and open source, under the GPL-3.0-or-later license. Read the code, build it yourself, report a problem or send a fix.
tcde8081b = shellwing è gratuito e open source, con licenza GPL-3.0-or-later. Leggi il codice, compilalo da te, segnala un problema o invia una correzione.

# A native HTTP(S) debugging proxy that keeps up with big sessions.
t86e5ad3e = Un proxy di debug HTTP(S) nativo che regge sessioni grandi.

# See, pause and change every request your apps make: mobile and desktop apps, servers and AI agents.
tb382bdc2 = Guarda, metti in pausa e modifica ogni richiesta delle tue app: app mobili e desktop, server e agenti IA.

# Visit tracewing.app
t4668641f = Visita tracewing.app

# A file archiver that puts every core to work and opens archives safely.
t5d2a9fa0 = Un archiviatore di file che mette al lavoro ogni core e apre gli archivi in sicurezza.

# ZIP, 7z, RAR, tar and more, on macOS, Windows and Linux.
tc05c7ec9 = ZIP, 7z, RAR, tar e altro, su macOS, Windows e Linux.

# Visit packwing.app
t11cbc28f = Visita packwing.app

# From the same author
te0bcddcb = Dallo stesso autore

# Open source · Apache-2.0
tf33a768c = Open source · Apache-2.0

# A self-hosted platform for your apps, built on Docker Swarm
t92f3d8ce = Una piattaforma self-hosted per le tue app, basata su Docker Swarm

# On your servers
te5da903f = Sui tuoi server

# Deploy from Git or a Docker image, with domains and automatic TLS, logs, metrics and scaling across a cluster.
t1671a837 = Deploy da Git o da un'immagine Docker, con domini e TLS automatico, log, metriche e scalabilità su un cluster.

# On your own computer
t75086b1c = Sul tuo computer

# Install it on your own computer in place of Docker Desktop or Portainer, and still get full app management on top.
te7416212 = Installalo sul tuo computer al posto di Docker Desktop o Portainer, e avrai in più la gestione completa delle app.

# 300+ one-click apps
t6a770b0a = Oltre 300 app con un clic

# Deploy on push
tb0bfc3e9 = Deploy a ogni push

# Pull request previews
t4e4180fc = Anteprime delle pull request

# Automatic TLS
t9e9776ed = TLS automatico

# Live logs and metrics
tebe3a172 = Log e metriche in tempo reale

# Functions
t69d796ee = Funzioni

# Visit hivepaas.com
t0632975a = Visita hivepaas.com

# You might also like HivePaaS, from the same author: an open-source, self-hosted alternative to Heroku, Render and Coolify.
t1f5d9e97 = Potrebbe piacerti anche HivePaaS, dello stesso autore: un'alternativa open source e self-hosted a Heroku, Render e Coolify.

# Press a digit from 1 to 9 with the keys to hold, such as {example}: the digit picks the tab.
t78f1fce3 = Premi una cifra da 1 a 9 insieme ai tasti da tenere premuti, come { $example }: la cifra sceglie la scheda.

# Reset
t0ac8a560 = Ripristina

# Every shortcut back to its own keys?
t0990da9d = Riportare ogni scorciatoia ai suoi tasti predefiniti?

# Reset all
t3c3d9373 = Ripristina tutto

# Keyboard
t27d1a714 = Tastiera

# Window shortcuts never reach the remote host. Click a key to change it and press the new one (Esc stops); + gives a shortcut one more key, × takes one away. They are kept in config.toml, under [shortcuts].
t1bbd6fbd = Le scorciatoie della finestra non arrivano mai all'host remoto. Fai clic su un tasto per cambiarlo e premi quello nuovo (Esc interrompe); + aggiunge un tasto a una scorciatoia, × ne toglie uno. Sono salvate in config.toml, sotto [shortcuts].

# In a pane, cannot be changed
t8cb028d3 = In un riquadro, non modificabile

# Use it anyway
t52386b1a = Usalo comunque

# Swap
te519d36e = Scambia

# {key} is {what}'s. Swap: {what} gets {old}.
t6f1711d7 = { $key } è di «{ $what }». Scambia: «{ $what }» riceve { $old }.

# Move it here
t8c848ead = Spostalo qui

# {key} is {what}'s. Move it here: {what} loses it.
t010b909d = { $key } è di «{ $what }». Spostalo qui: «{ $what }» lo perde.

# Programs in the terminal use {key} (as Ctrl+R searches the shell's history, Alt+B goes back a word): taken here, they never get it.
t13aa6dfa = I programmi nel terminale usano { $key } (come Ctrl+R che cerca nella cronologia della shell, o Alt+B che torna indietro di una parola): se lo prendi qui, non lo ricevono mai.

# Press keys…
t2b545ab4 = Premi i tasti…

# License
t38e70ee4 = Licenza

# Plus, monthly, from the App Store
tbaef90af = Plus, mensile, dall'App Store

# Plus, yearly, from the App Store
t0c9b32d6 = Plus, annuale, dall'App Store

# Renews {day}
t83e9c94f = Si rinnova il { $day }

# Ends {day}
t34a7f3d3 = Termina il { $day }

# Current
tb3d0c37a = Attivo

# Your subscription
t28aa1e33 = Il tuo abbonamento

# Manage Subscription
t11820d57 = Gestisci abbonamento

# Your other devices
t347df3d7 = I tuoi altri dispositivi

# Link the subscription to an account on the portal, in your browser: its key then works in shellwing on your other devices, and renews with the subscription. Only the App Store's record of the subscription is sent.
tde84d8f9 = Collega l'abbonamento a un account del portale, nel browser: la sua chiave funziona poi in shellwing sui tuoi altri dispositivi, e si rinnova con l'abbonamento. Viene inviata solo la registrazione dell'abbonamento fatta dall'App Store.

# Use Plus on your other devices
tecf0e2cd = Usa Plus sugli altri dispositivi

# Not linked: {why}
taa104503 = Non collegato: { $why }

# {yearly} a year, or {monthly} a month
t4341aaa0 = { $yearly } all'anno, o { $monthly } al mese

# Not sold in your country's App Store
t589a9b3c = Non in vendita nell'App Store del tuo paese

# Subscribe for a year
tbd520104 = Abbonati per un anno

# Subscribe for a month
tf3cf4d6d = Abbonati per un mese

# Waiting for approval: Plus is yours once it is given.
t1916aaf7 = In attesa di approvazione: Plus sarà tuo appena concessa.

# The App Store found no subscription of yours to restore.
ta4460358 = L'App Store non ha trovato abbonamenti tuoi da ripristinare.

# The App Store said: {why}
t63db2287 = L'App Store ha detto: { $why }

# Plans
t88c56053 = Piani

# Coming soon
t91ee7fb9 = In arrivo

# Restore Purchases
t8ade61c5 = Ripristina acquisti

# Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your iPhone counts here too.
t92e6e85d = Pagato con il tuo Account Apple e rinnovato finché non lo annulli nell'App Store. Plus acquistato sul tuo iPhone vale anche qui.

# shellwing {plan}, a trial
tba91ceb2 = shellwing { $plan }, in prova

# shellwing {plan}
t1473b1a3 = shellwing { $plan }

# Your key
tef1ffe45 = La tua chiave

# Issued to
t44ef5cad = Intestata a

# Valid
td2661011 = Validità

# Seats
t8f706321 = Utenti

# Manage subscription
ta4d53e37 = Gestisci abbonamento

# Asking for a newer key…
t4f3129ec = Richiesta di una chiave più recente…

# The last refresh failed: {why}
t983c8222 = L'ultimo aggiornamento non è riuscito: { $why }

# Ask for a newer key once a day
te0f1a844 = Chiedi una chiave più recente una volta al giorno

# It sends the key alone to the portal it came from, so that a renewal, a change of plan or a cancel reaches this device within a day. Off, the key lasts to its end.
tea0c1e7d = Invia solo la chiave al portale da cui proviene, così un rinnovo, un cambio di piano o una disdetta arrivano a questo dispositivo entro un giorno. Se disattivato, la chiave dura fino alla sua scadenza.

# $1.99 a month, or $19.99 a year
t2b071dec = $1.99 al mese, o $19.99 all'anno

# Or try it free for 14 days, once, from the same page.
tc858f7b6 = Oppure provalo gratis per 14 giorni, una volta, dalla stessa pagina.

# Enter a key
tcff591bd = Inserisci una chiave

# The key was emailed to you, and is on your account's page. Paste it whole: line breaks do not matter. It stays on this device: each of yours takes it once.
td0b781e2 = La chiave ti è arrivata per email, ed è nella pagina del tuo account. Incollala intera: gli a capo non contano. Resta su questo dispositivo: ognuno dei tuoi la riceve una volta.

# Activate
t3b8f0190 = Attiva

# Open the vault to keep a key on this device.
t72582353 = Apri la cassaforte per conservare una chiave su questo dispositivo.

# Paste your license key first.
t3a7a91f5 = Incolla prima la tua chiave di licenza.

# General
t5561fd0b = Generali

# Appearance
t31018b9f = Aspetto

# SSH and security
t699a801a = SSH e sicurezza

# Vault
td432914f = Cassaforte

# AI
t23d5135f = AI

# Off Apple devices, iCloud asks more: you sign in to your Apple ID in the browser, with its password and code, and again whenever Apple ends the sign-in. It syncs slower than on a Mac or iPhone, and a first sync of a big vault takes minutes.
t607f81d5 = Fuori dai dispositivi Apple, iCloud chiede di più: accedi al tuo ID Apple nel browser, con password e codice, e di nuovo ogni volta che Apple termina l'accesso. Sincronizza più lentamente che su un Mac o un iPhone, e la prima sincronizzazione di una cassaforte grande richiede minuti.

# Its password (an app password, where it has them)
t22e462e2 = La sua password (una password per le app, dove esiste)

# none: the top of the bucket
t863402f7 = nessuna: la radice del bucket

# Its secret
t5709e2db = Il suo segreto

# https://github.com/you/vault.git, or git@github.com:you/vault.git
t367f2cde = https://github.com/you/vault.git, oppure git@github.com:you/vault.git

# its default
t7a9ad2ec = quello predefinito

# one that may push there
t4399d721 = uno che può fare push lì

# none: git signs in as it does for you
ta76cffea = nessuno: git accede come fa di solito per te

# any (Gitea: yours)
t97f35ca8 = qualsiasi (Gitea: il tuo)

# The address the browser shows
te5cbb3fd = L'indirizzo mostrato dal browser

# choose a folder
tcaf5dc69 = scegli una cartella

# Fill in the server's address.
tce72be65 = Inserisci l’indirizzo del server.

# The address starts with https://.
t2ed84724 = L'indirizzo inizia con https://.

# Fill in the address, the user and the password.
t164fba4d = Compila indirizzo, utente e password.

# Fill in the endpoint, the bucket, the access key and its secret.
t03a28947 = Compila endpoint, bucket, chiave di accesso e relativo segreto.

# The endpoint starts with https://.
t64b883b1 = L'endpoint inizia con https://.

# Fill in the repository's address.
t5a34e5a8 = Inserisci l'indirizzo del repository.

# The git built into shellwing reaches a repository over HTTPS: its https:// address.
tc591a707 = Il git integrato in shellwing raggiunge un repository tramite HTTPS: con il suo indirizzo https://.

# Fill in a token: the git built into shellwing signs in with one.
tbeeaf8d8 = Inserisci un token: il git integrato in shellwing accede con quello.

# {shell} (yours)
tb016dc00 = { $shell } (la tua)

# e.g. code -n, or /path/to/editor --flag
t455dc834 = es. code -n, oppure /path/to/editor --flag

# Paste your license key
t3c4da5cf = Incolla la tua chiave di licenza

# Keep logs here
t18df5c77 = Salva i log qui

# Cannot sign in: {e}
tf98212fb = Impossibile accedere: { $e }

# That is another Apple ID than the one this vault syncs with: sign in with that one.
t313429f3 = È un ID Apple diverso da quello con cui si sincronizza questa cassaforte: accedi con quello.

# No iCloud sign-in in that: paste the whole address the browser shows after signing in.
tbe35dd99 = Qui non c'è nessun accesso a iCloud: incolla l'intero indirizzo che il browser mostra dopo l'accesso.

# If the browser did not come back to shellwing after you signed in, copy the address it shows and paste it here.
t7822a154 = Se dopo l'accesso il browser non è tornato a shellwing, copia l'indirizzo che mostra e incollalo qui.

# git {version} is installed: Connect again.
t92082827 = git { $version } è installato: premi di nuovo Connetti.

# When Apple's installer is done, Connect again.
t2a710b03 = Quando l'installer di Apple ha finito, premi di nuovo Connetti.

# git was not installed: {e}
t7a63a93e = git non è stato installato: { $e }

# Default ({font})
ta4f51a30 = Predefinito ({ $font })

# Default (the system's)
te8f5418b = Predefinito (quello del sistema)

# Font
ta77a5eb0 = Font

# App text
t3b9aa6d3 = Testo dell'app

# Tabs, the host list, the palette, panels and this page.
t494aba4f = Schede, lista degli host, palette, pannelli e questa pagina.

# Size
ta6478e7c = Dimensione

# Given
t6aa6fc16 = Concessa

# Not given
t36c438c3 = Non concessa

# Forget
t6e3fab8c = Dimentica

# Forgotten: shellwing asks for it again at its next start.
t1e7b87f0 = Dimenticata: shellwing la chiederà di nuovo al prossimo avvio.

# Give access…
t2944867e = Dai accesso…

# Folders
t542fed8a = Cartelle

# The App Store's shellwing reaches only the folders you give it, and keeps them from one start to the next.
t7b03139b = Lo shellwing dell'App Store raggiunge solo le cartelle che gli dai, e le tiene da un avvio all'altro.

# Downloads
t539307de = Download

# The system's
t520575b7 = Quello del sistema

# Custom…
ta391dade = Personalizzato…

# The file's path is added at the end. Enter saves.
tdd20b80e = Il percorso del file viene aggiunto alla fine. Enter salva.

# As the system ({language})
t4956cc50 = Come il sistema ({ $language })

# Language
t9a73db9b = Lingua

# shellwing's own words: menus, Settings, questions and notices. What the terminal shows is the server's. This device's own: it does not sync.
t74b71048 = I testi di shellwing: menu, Impostazioni, domande e avvisi. Ciò che mostra il terminale viene dal server. Vale solo per questo dispositivo: non si sincronizza.

# Text editor for remote files
tdc31a941 = Editor di testo per i file remoti

# Edit in text editor, in the Files panel, opens a copy with it and writes the file back each time you save. The system's is the desktop's app for plain text.
t3110b5e8 = «Modifica nell'editor di testo», nel pannello File, apre una copia con questo editor e salva il file sul server a ogni salvataggio. Quello del sistema è l'app del desktop per il testo semplice.

# Open the last tabs at start
tf7087aa7 = Riapri le ultime schede all'avvio

# When shellwing starts without a host, it opens the tabs and splits it had.
t2b27326b = Quando shellwing si avvia senza un host, riapre le schede e le divisioni che aveva.

# Hosts from another app
tffafddac = Host da un'altra app

# PuTTY, KiTTY, MobaXterm, SecureCRT, Xshell, Tabby, ~/.ssh/config or a CSV file: their hosts, groups, jump hosts and forwards, shown first to choose from. Passwords are not imported.
tdd2c4842 = PuTTY, KiTTY, MobaXterm, SecureCRT, Xshell, Tabby, ~/.ssh/config o un file CSV: i loro host, gruppi, jump host e inoltri, mostrati prima per poterli scegliere. Le password non vengono importate.

# Import…
tecc08160 = Importa…

# These settings, for this device. Edits in the file apply at once.
ta0344de9 = Queste impostazioni, per questo dispositivo. Le modifiche al file si applicano subito.

# Hosts and groups. Synced. No secrets.
t4f70346f = Host e gruppi. Sincronizzato. Nessun segreto.

# Your own themes.
t69ba4c4a = I tuoi temi.

# Passwords and passphrases, encrypted.
te7f92b47 = Password e passphrase, cifrate.

# System keychain
t6e83d178 = Portachiavi di sistema

# The vault's unlock key.
tdda85be9 = La chiave di sblocco della cassaforte.

# Where settings live
tf63ebef5 = Dove si trovano le impostazioni

# Open folder
t713a842f = Apri cartella

# System
t8f3184bc = Sistema

# Dark
t45570065 = Scuro

# Light
t8ad2f8cf = Chiaro

# Block
tbd074002 = Blocco

# Bar
tdbbc7dba = Barra

# Underline
t9a85011f = Sottolineato

# When scrolling
t3d08a81e = Durante lo scorrimento

# Terminal text
t77332e04 = Testo del terminale

# Line height
t64697aa2 = Altezza riga

# Cursor
t558a502f = Cursore

# Scrollbar
ta18bd919 = Barra di scorrimento

# Padding at the sides
tb8eb2bd4 = Margine laterale

# Top and bottom
t56cbbc10 = Sopra e sotto

# Mode
t534e7732 = Modalità

# The system is light now.
t50316f27 = Ora il sistema è chiaro.

# The system is dark now.
t03050ee1 = Ora il sistema è scuro.

# App colors
tfb1bbe48 = Colori dell'app

# The app's own: the title bar, the host list, panels and menus. The terminal takes its theme's.
t04d02208 = Quelli dell'app: la barra del titolo, la lista degli host, i pannelli e i menu. Il terminale usa quelli del suo tema.

# Terminal theme, light
t7d52a2a4 = Tema del terminale, chiaro

# Terminal theme, dark
tf112a1cc = Tema del terminale, scuro

# The terminal's, while the app is light; the dark mode keeps its own. A host can have its own in its editor.
t0b71dd99 = Quello del terminale, quando l'app è chiara; la modalità scura ha il suo. Un host può avere il proprio nel suo editor.

# The terminal's, while the app is dark; the light mode keeps its own. A host can have its own in its editor.
te0303bcd = Quello del terminale, quando l'app è scura; la modalità chiara ha il suo. Un host può avere il proprio nel suo editor.

# Open themes folder
t64678e0b = Apri cartella dei temi

# A .toml file there is a theme of your own.
t39d886ba = Ogni file .toml lì dentro è un tuo tema.

# The app's accent from the theme
t44bdb829 = Colore d'accento dell'app dal tema

# The logo, what is chosen and the main buttons take the theme's accent color, in place of the app's blue. One too close to the app's background is not taken.
tb5bd008b = Il logo, gli elementi selezionati e i pulsanti principali prendono il colore d'accento del tema, al posto del blu dell'app. Un colore troppo simile allo sfondo dell'app non viene usato.

# {k} k
t450902df = { $k } k

# Reconnect
tcf289b06 = Riconnetti

# Close
tcd86acc3 = Chiudi

# Scrollback
tc94c2be7 = Cronologia di scorrimento

# Lines kept per pane, now {lines}. More uses more memory; new tabs get it.
tc5513217 = Righe conservate per riquadro, ora { $lines }. Di più usa più memoria; vale per le nuove schede.

# When a connection drops
ted68d834 = Quando una connessione cade

# Reconnect tries again by itself, waiting longer each time. After exit, Enter connects again.
t0b750ede = Riconnetti riprova da solo, aspettando ogni volta di più. Dopo l'uscita, Enter si riconnette.

# Local shell
tef7cec6a = Shell locale

# The App Store's shellwing has no local terminal: macOS keeps it in a sandbox, where a shell would not see this Mac's files. The shellwing downloaded from shellwing.app has one.
tba8e7b20 = Lo shellwing dell'App Store non ha un terminale locale: macOS lo tiene in una sandbox, dove una shell non vedrebbe i file di questo Mac. Lo shellwing scaricato da shellwing.app ce l'ha.

# Not in the App Store's shellwing
tabc20fb7 = Non c'è nello shellwing dell'App Store

# What a local terminal runs (This computer, in the host list), with its arguments. Empty: your own shell. Enter saves; new local tabs get it.
t235223ca = Ciò che esegue un terminale locale (Questo computer, nella lista degli host), con i suoi argomenti. Vuoto: la tua shell. Enter salva; vale per le nuove schede locali.

# Raw
ta689aa91 = Grezzo

# Change…
t16f90b63 = Cambia…

# Use the default
tb4d20336 = Usa quello predefinito

# Session logs
t6a227ff6 = Log delle sessioni

# Log every session
t31c190d6 = Registra ogni sessione

# From its start, to a file of its own. A host can say otherwise in its editor, and Start Logging in a pane's menu logs it from then on.
t8375a4d9 = Dall'inizio, in un file a parte. Un host può decidere diversamente nel suo editor, e Avvia registrazione nel menu di un riquadro la registra da quel momento in poi.

# Format
tffb0ff72 = Formato

# Text: the lines as they were left, colors gone; what full-screen programs (vim, htop) draw is left out. Raw: every byte as it came, which cat or less -R shows in color.
taebfec38 = Testo: le righe come sono rimaste, senza colori; ciò che disegnano i programmi a schermo intero (vim, htop) viene escluso. Grezzo: ogni byte così come è arrivato, che cat o less -R mostrano a colori.

# The time on each line
t2324a143 = L'ora su ogni riga

# Each line of a text log starts with the date and time it was written.
taf5ab76c = Ogni riga di un log di testo inizia con la data e l'ora in cui è stata scritta.

# Folder
t06357afd = Cartella

# Logs go to {folder}. Only you can read them: they hold whatever the sessions showed.
t6395d795 = I log vanno in { $folder }. Solo tu puoi leggerli: contengono tutto ciò che le sessioni hanno mostrato.

# No folder for logs: choose one.
tc4affc27 = Nessuna cartella per i log: scegline una.

# Found. Its keys are tried first.
tc1d15743 = Trovato. Le sue chiavi vengono provate per prime.

# Not found (SSH_AUTH_SOCK is not set).
tb9e9f472 = Non trovato (SSH_AUTH_SOCK non è impostato).

# Refuse
t9bcada35 = Rifiuta

# Unknown host keys
t2534790f = Chiavi host sconosciute

# Ask shows the fingerprint and sends nothing until you accept it. Accept new records it and goes on; Refuse turns it away. A changed key is always refused. A host can have its own in its editor.
t2abc37ff = Chiedi mostra l'impronta e non invia nulla finché non la accetti. Accetta nuove la registra e prosegue; Rifiuta la respinge. Una chiave cambiata viene sempre rifiutata. Un host può avere la propria impostazione nel suo editor.

# A check every so often, so idle connections are not dropped and dead ones are noticed after 3 misses. Now {now}. A host's own (or its ServerAliveInterval) wins.
t1b853e51 = Un controllo periodico, così le connessioni inattive non cadono e quelle morte vengono rilevate dopo 3 risposte mancate. Ora { $now }. Prevale quello di un host (o il suo ServerAliveInterval).

# off
tab3a8a0a = disattivato

# known_hosts file
t2e38efc6 = File known_hosts

# Shared with ssh. shellwing adds the keys you trust.
t43d70395 = Condiviso con ssh. shellwing aggiunge le chiavi di cui ti fidi.

# ssh config file
t70767f0d = File di configurazione ssh

# Read only. Its hosts show in the host list.
tc5c7d789 = Sola lettura. I suoi host compaiono nella lista degli host.

# Agent
tf5a4f646 = Agent

# Keys in ssh-agent (Pageant or the OpenSSH agent on Windows).
t28b5b26a = Chiavi nell'ssh-agent (Pageant o l'agent OpenSSH su Windows).

# Sync settings too
ta578f67d = Sincronizza anche le impostazioni

# The look (dark or light, themes, fonts), the terminal's and SSH's defaults, and logging. Each device keeps its own sync folder, log folder, local shell, editor and keyboard shortcuts.
t27d3016a = L'aspetto (scuro o chiaro, temi, font), i valori predefiniti del terminale e di SSH, e i log. Ogni dispositivo mantiene la propria cartella di sincronizzazione, cartella dei log, shell locale, editor e scorciatoie da tastiera.

# Let a passphrase join new devices
t6906cf2c = Consenti a una passphrase di aggiungere nuovi dispositivi

# A new device that syncs the same place types it instead of the recovery key or being approved here. It is kept there, sealed by the passphrase: anyone who can read the place can try to guess it, so it has to be hard to guess.
t637858c5 = Un nuovo dispositivo che si sincronizza con lo stesso posto la digita invece di usare la chiave di recupero o di essere approvato da qui. Lì viene conservata, sigillata dalla passphrase: chiunque possa leggere quel posto può provare a indovinarla, quindi dev'essere difficile da indovinare.

# Hosts kept on this device only (in their editor) stay out of it.
t06079f7b = Gli host tenuti solo su questo dispositivo (nel loro editor) ne restano fuori.

# Where to sync
taa6d7944 = Dove sincronizzare

# When it syncs
t4849994e = Quando si sincronizza

# Or a place of your own
t7b88a644 = Oppure un posto tuo

# Hosts, saved passwords, keys and snippets travel through a folder another app syncs (iCloud Drive, Syncthing, Dropbox), a WebDAV server, S3-compatible storage or Git. Everything there is encrypted with your recovery key; the server never sees a secret.
t99dee6c8 = Host, password salvate, chiavi e snippet passano per una cartella sincronizzata da un'altra app (iCloud Drive, Syncthing, Dropbox), un server WebDAV, uno storage compatibile S3 o Git. Lì tutto è cifrato con la tua chiave di recupero; il server non vede mai un segreto.

# With {shown}
tabf6bc68 = Con { $shown }

# Sign in to iCloud again
t1bb0a9e4 = Accedi di nuovo a iCloud

# Show the recovery key
t16f62979 = Mostra la chiave di recupero

# Stop syncing
t59fdbd70 = Interrompi la sincronizzazione

# Your place
t63cb5f41 = Il tuo posto

# A folder
te84ceb50 = Una cartella

# S3-compatible
tdfb04144 = Compatibile S3

# shellwing server
t5fee1d8d = Server shellwing

# Sign in to iCloud
tdce120f8 = Accedi a iCloud

# Use iCloud
tffdd46ac = Usa iCloud

# Sign in with Google
t5f146018 = Accedi con Google

# Sign in with Microsoft
t6f1ccc7d = Accedi con Microsoft

# Sign in with Dropbox
t3d35f56b = Accedi con Dropbox

# iCloud Drive, Syncthing, a Dropbox or OneDrive folder, a network share.
tc7eed334 = iCloud Drive, Syncthing, una cartella Dropbox o OneDrive, una condivisione di rete.

# Choose a folder…
t6268d49f = Scegli una cartella…

# Nextcloud, ownCloud, Synology, Koofr, Fastmail: the address of a folder there.
t5f763441 = Nextcloud, ownCloud, Synology, Koofr, Fastmail: l'indirizzo di una cartella lì.

# AWS S3, Cloudflare R2, Backblaze B2, MinIO, Wasabi: a bucket, and a key that can read and write it.
t179167f5 = AWS S3, Cloudflare R2, Backblaze B2, MinIO, Wasabi: un bucket e una chiave che possa leggerlo e scriverci.

# Endpoint
t27e7d69c = Endpoint

# Region (if it asks for one)
t23e4c7d3 = Regione (se richiesta)

# Bucket
te34e3557 = Bucket

# Folder in the bucket
t4c3f6707 = Cartella nel bucket

# Access key
t837b43b8 = Chiave di accesso

# Secret key
t47252d7a = Chiave segreta

# A hidden folder of shellwing's own in your Google account's Drive: you sign in in the browser, on each device with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t1497df80 = Una cartella nascosta solo di shellwing nel Drive del tuo account Google: accedi nel browser, su ogni dispositivo con lo stesso account. shellwing non vede nient’altro nel tuo Drive, e ciò che vi conserva è cifrato.

# On the phones too: Android and iPhone.
t1edf3b7f = Anche sui telefoni: Android e iPhone.

# A folder of shellwing's own in your OneDrive, Apps › shellwing: you sign in in the browser, on each device with the same Microsoft account. shellwing sees nothing else in your OneDrive, and what it keeps there is encrypted.
t0b6ce2b1 = Una cartella solo di shellwing nel tuo OneDrive, Apps › shellwing: accedi nel browser, su ogni dispositivo con lo stesso account Microsoft. shellwing non vede nient’altro nel tuo OneDrive, e ciò che vi conserva è cifrato.

# A personal Microsoft account; work and school accounts are not supported yet.
t494d4ea3 = Un account Microsoft personale; gli account aziendali e dell’istituto di istruzione non sono ancora supportati.

# A folder of shellwing's own in your Dropbox, Apps › shellwing: you sign in in the browser, on each device with the same Dropbox account. shellwing sees nothing else in your Dropbox, and what it keeps there is encrypted.
tb2cb90fd = Una cartella solo di shellwing nel tuo Dropbox, Apps › shellwing: accedi nel browser, su ogni dispositivo con lo stesso account Dropbox. shellwing non vede nient’altro nel tuo Dropbox, e ciò che vi conserva è cifrato.

# shellwing's own storage in your iCloud, reached through Apple's web service: your Macs, iPhones and iPads signed in to the same Apple ID sync there too. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted.
t7bc8c95e = Uno spazio tutto di shellwing nel tuo iCloud, raggiunto tramite il servizio web di Apple: anche i tuoi Mac, iPhone e iPad con lo stesso ID Apple si sincronizzano lì. shellwing non vede nient'altro nel tuo iCloud, e ciò che vi conserva è cifrato.

# shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. Windows and Linux reach it too, signing in in the browser.
t2589344a = Uno spazio tutto di shellwing nel tuo iCloud: i tuoi Mac, iPhone e iPad con lo stesso ID Apple si sincronizzano lì. shellwing non vede nient'altro nel tuo iCloud, e ciò che vi conserva è cifrato. Anche Windows e Linux lo raggiungono, accedendo nel browser.

# A shellwing server your company or you run: you sign in in the browser. It keeps your data encrypted and never has your keys.
t16c496e4 = Un server shellwing gestito da te o dalla tua azienda: accedi nel browser. Conserva i tuoi dati cifrati e non ha mai le tue chiavi.

# This computer's git ({version})
t3d37179d = Il git di questo computer ({ $version })

# This computer's git
t9fe8b3ac = Il git di questo computer

# Built into shellwing
tf9b92fd6 = Integrato in shellwing

# A private repository on GitHub, GitLab, Gitea or your own server. Each change is a commit.
t71022442 = Un repository privato su GitHub, GitLab, Gitea o un tuo server. Ogni modifica è un commit.

# Git keeps every version: images in notes stay in the repository's history, encrypted, even after they are removed, so it only grows.
t7d448954 = Git conserva ogni versione: le immagini nelle note restano nella cronologia del repository, cifrate, anche dopo essere state rimosse, quindi il repository può solo crescere.

# Git
tb6b5540b = Git

# shellwing's own git: over HTTPS, signed in with a token. The system's git is not used, even where there is one, nor its sign-ins and SSH keys.
t1f77937d = Il git di shellwing stesso: tramite HTTPS, con accesso tramite un token. Il git del sistema non viene usato, nemmeno se presente, né i suoi accessi o le sue chiavi SSH.

# It signs in as it does for you: its credential manager, your SSH keys and agent.
tc7858704 = Accede come fa di solito per te: il suo gestore di credenziali, le tue chiavi SSH e l'agent.

# Repository
te763c8b5 = Repository

# Branch
ta3e27665 = Branch

# Token
t3a355bd2 = Token

# Token (if git cannot sign in by itself)
t7919b94b = Token (se git non riesce ad accedere da solo)

# The token's user
tb1ad1226 = L'utente del token

# The password, secret key or token stays on this device, in the vault; other devices sign in with their own.
t2527393b = La password, la chiave segreta o il token restano su questo dispositivo, nella cassaforte; gli altri dispositivi accedono con i propri.

# Installing git…
t77685894 = Installazione di git…

# Sign in in your browser, then come back here.
t53007abd = Accedi nel browser, poi torna qui.

# Session logs need Plus: on Free, no session is logged, whatever is set here. Logs written before stay.
t0f6a434c = I log delle sessioni richiedono Plus: con Free nessuna sessione viene registrata, qualunque cosa sia impostata qui. I log scritti prima restano.

# See the plans
td4a315e7 = Vedi i piani

# Syncing through {service} needs Plus. Free syncs through a folder, WebDAV, S3, Git or a shellwing server.
tc5d1e980 = La sincronizzazione tramite { $service } richiede Plus. Free sincronizza tramite una cartella, WebDAV, S3, Git o un server shellwing.

# macOS installs it with Apple's Command Line Tools, in a dialog of its own.
t4d2669ba = macOS lo installa con i Command Line Tools di Apple, in una finestra di dialogo apposita.

# Install git…
te826846c = Installa git…

# Windows installs it with winget, and asks to allow it.
t1f4d87c1 = Windows lo installa con winget e chiede di autorizzarlo.

# Download git
te5143d09 = Scarica git

# Install it in a terminal, then Connect again:
t6e62c13a = Installalo in un terminale, poi premi di nuovo Connetti:

# Install a newer git (git-scm.com), then Connect again.
t9a84a209 = Installa un git più recente (git-scm.com), poi premi di nuovo Connetti.

# None saved yet.
t0c60ecfc = Ancora nessuna salvata.

# {n} saved. | {n} saved.
t2764bcb7 =
    { $n ->
        [one] { $n } salvata.
       *[other] { $n } salvate.
    }

# The vault is not open.
t3636924b = La cassaforte non è aperta.

# Locked: its passphrase or recovery key opens it.
t351c2ed0 = Bloccata: si apre con la sua passphrase o con la chiave di recupero.

# Not open.
tcd6d61d0 = Non aperta.

# In the system keychain, and kept by a passphrase too.
tc986f88d = Nel portachiavi di sistema, e protetta anche da una passphrase.

# Kept by its passphrase: typed when shellwing starts.
t31c62b2e = Protetta dalla sua passphrase: da digitare all'avvio di shellwing.

# In the system keychain.
te1cb09c0 = Nel portachiavi di sistema.

# Open, but nothing keeps its key: set a passphrase.
teba6e9a1 = Aperta, ma niente protegge la sua chiave: imposta una passphrase.

# Unlock…
tc671ed6b = Sblocca…

# Change the passphrase…
t9653b30a = Cambia la passphrase…

# Set a passphrase…
tc40202f8 = Imposta una passphrase…

# Lock now
t1aa78686 = Blocca ora

# Ask for it at every start
t1535bdfc = Chiedila a ogni avvio

# Remove the passphrase
tc153db4a = Rimuovi la passphrase

# Keep it in the system keychain
tc01bbcf0 = Conservala nel portachiavi di sistema

# {m} min
t7eebb6a4 = { $m } min

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until Touch ID or your Mac's password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
ta9231ed4 = All'avvio di shellwing, e dopo questo tempo senza tasti premuti né clic, le sue finestre si nascondono finché Touch ID o la password del tuo Mac non confermano che sei tu. Una protezione leggera per uno schermo lasciato sbloccato: le sessioni continuano sotto.

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until Windows Hello or your Windows password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
t34186d03 = All'avvio di shellwing, e dopo questo tempo senza tasti premuti né clic, le sue finestre si nascondono finché Windows Hello o la tua password di Windows non confermano che sei tu. Una protezione leggera per uno schermo lasciato sbloccato: le sessioni continuano sotto.

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until your login password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
teb40e26b = All'avvio di shellwing, e dopo questo tempo senza tasti premuti né clic, le sue finestre si nascondono finché la tua password di accesso non conferma che sei tu. Una protezione leggera per uno schermo lasciato sbloccato: le sessioni continuano sotto.

# Lock shellwing when away
t7ad7e7d1 = Blocca shellwing in tua assenza

# Saved passwords and passphrases
t4b07c4a2 = Password e passphrase salvate

# Offered for saving after you type one that works, and tried before asking next time. Kept in vault.db, encrypted.
ta9eeda13 = Proposte per il salvataggio dopo che ne digiti una che funziona, e provate prima di chiedere la volta successiva. Conservate in vault.db, cifrate.

# Manage…
t4f2e18b6 = Gestisci…

# The vault's key
td09ac71d = La chiave della cassaforte

# What opens vault.db. A passphrase keeps it where there is no system keychain (or as well as one); the recovery key always opens it, if the passphrase is forgotten or the keychain loses it.
t6a54a5a7 = Ciò che apre vault.db. Una passphrase la custodisce dove non c'è un portachiavi di sistema (o insieme a esso); la chiave di recupero lo apre sempre, se la passphrase viene dimenticata o il portachiavi la perde.

# From shellwing.app
te789423d = Da shellwing.app

# Copies the hosts, settings and vault of the shellwing downloaded from shellwing.app on this Mac: they take the place of what is here when shellwing starts again, and what is here is kept beside them. shellwing.app keeps its own.
t6052b22d = Copia gli host, le impostazioni e la cassaforte dello shellwing scaricato da shellwing.app su questo Mac: prendono il posto di ciò che c'è qui quando shellwing si riapre, e ciò che c'è qui viene tenuto accanto. shellwing.app tiene i suoi.

# Use the vault from shellwing.app…
t070f28a3 = Usa la cassaforte di shellwing.app…

# When the vault is locked, {name} opens it, as its passphrase does (which still works). The fingers enrolled now: adding one stops it, until it is turned on again. Needs a signed build of shellwing.
t056f7fb9 = Quando la cassaforte è bloccata, { $name } la apre, come fa la sua passphrase (che continua a funzionare). Valgono le dita registrate ora: aggiungerne una lo disattiva, finché non viene riattivato. Serve una build firmata di shellwing.

# When the vault is locked, {name} (a fingerprint, the face or this device's PIN) opens it, as its passphrase does (which still works). The key is kept by this device's security chip.
t0baa8f35 = Quando la cassaforte è bloccata, { $name } (un'impronta digitale, il volto o il PIN di questo dispositivo) la apre, come fa la sua passphrase (che continua a funzionare). La chiave è custodita dal chip di sicurezza di questo dispositivo.

# Unlock with {name}
t7c964cc4 = Sblocca con { $name }

# Lock when idle
ta18da274 = Blocca quando inattiva

# After this long without a key pressed or a click, the vault locks until its passphrase is typed. Only while the system keychain does not hold its key: each start asks for the passphrase then.
tf6c5f76d = Dopo questo tempo senza tasti premuti né clic, la cassaforte si blocca finché non viene digitata la sua passphrase. Solo se il portachiavi di sistema non contiene la sua chiave: in tal caso ogni avvio chiede la passphrase.

# Open config.toml
t07a52335 = Apri config.toml

# Filter by name, tag or address
t84bd523e = Filtra per nome, tag o indirizzo

# connected
t54eed4d0 = connesso

# connecting
t5fb60aa7 = connessione in corso

# connection lost
te76d62e9 = connessione persa

# could not connect
t87553579 = connessione non riuscita

# closed
tebee50c5 = chiusa

# One command, many hosts
t05dcb762 = Un comando, molti host

# What AI clients run
t81fb801a = Ciò che eseguono i client AI

# ACTIONS
t62d7de84 = AZIONI

# Cmd+click to add or take away
t36133970 = Cmd+click per aggiungere o togliere

# Ctrl+click to add or take away
t47785603 = Ctrl+click per aggiungere o togliere

# Give to AI…
ta74a1e27 = Concedi all'AI…

# Run on the {n} host of {group} | Run on the {n} hosts of {group}
t4ecd858a =
    { $n ->
        [one] Esegui su { $n } host di { $group }
       *[other] Esegui sui { $n } host di { $group }
    }

# No hosts yet
ta58f36ff = Ancora nessun host

# No host matches.
t2a8f8871 = Nessun host corrisponde.

# No hosts yet. Add one, or Host blocks to ~/.ssh/config.
tbbe50baa = Ancora nessun host. Aggiungine uno, o aggiungi blocchi Host a ~/.ssh/config.

# Import hosts from another app…
tb00d665f = Importa host da un'altra app…

# Give access to ~/.ssh…
te934cb9e = Dai accesso a ~/.ssh…

# + Host
t0e963f08 = + Host

# + Group
t9585c651 = + Gruppo

# HOSTS
t0d325d34 = HOST

# New snippet
tff3f7838 = Nuovo snippet

# What it does, to find it in the palette
td9b8e02f = Cosa fa, per trovarlo nella palette

# A name and a command are needed.
t7f4c69bb = Servono un nome e un comando.

# this snippet
t155d1e08 = questo snippet

# Every host
t77846bfe = Tutti gli host

# A group ▾
tcd864ec5 = Un gruppo ▾

# One host ▾
t1864f915 = Un host ▾

# Offered for
tbafebe63 = Proposto per

# No groups yet: make one in the host list.
t31c54e54 = Ancora nessun gruppo: creane uno nella lista degli host.

# The palette lists it in panes of those hosts only.
t66336218 = La palette lo elenca solo nei riquadri di quegli host.

# (deleted)
tb7bba50b = (eliminato)

# + Add
ta0ef59dd = + Aggiungi

# Environments it needs
tebd9fda9 = Ambienti necessari

# {n} variable | {n} variables
te4598f62 =
    { $n ->
        [one] { $n } variabile
       *[other] { $n } variabili
    }

# It runs in a subshell that has their variables; they go when it ends.
td5ccd9da = Viene eseguito in una subshell che ha le loro variabili; spariscono quando termina.

# Values
t8d4d225b = Valori

# from the pane's host
t0607dcd8 = dall'host del riquadro

# asked when it runs
t8ee70b94 = chiesto all'esecuzione

# {{host}}, {{user}} and {{address}} are filled in; any other {{name}} is asked for when it runs.
t482910da = {"{{"}host{"}}"}, {"{{"}user{"}}"} e {"{{"}address{"}}"} vengono compilati; ogni altro {"{{"}name{"}}"} viene chiesto all'esecuzione.

# Run it: press Enter after typing it
t32122ee4 = Eseguilo: premi Enter dopo averlo digitato

# Off: it is typed, and waits for you to read it.
t2ccc04b4 = Disattivato: viene digitato e aspetta che tu lo legga.

# {n} line | {n} lines
t5c4bb67a =
    { $n ->
        [one] { $n } riga
       *[other] { $n } righe
    }

# Run in {pane}
t27e0e0f9 = Esegui in { $pane }

# Connect a tab in the main window to run it there.
tc580324f = Connetti una scheda nella finestra principale per eseguirlo lì.

# {n} byte | {n} bytes
te8f231ba =
    { $n ->
        [one] { $n } byte
       *[other] { $n } byte
    }

# {n} MB
t3258fa2a = { $n } MB

# {n} KB
te253ff0c = { $n } KB

# The file's text
t7fb1322b = Il testo del file

# What it is, such as kube prod
t2c4b7067 = Cos'è, ad esempio kube prod

# It is not text, or longer than {max} KB: replace it from a file instead.
t70f95162 = Non è testo, o supera { $max } KB: sostituiscilo invece da un file.

# Where it goes: a path from / or from ~/, such as ~/.kube/config.
t2b706ff4 = Dove va: un percorso da / o da ~/, ad esempio ~/.kube/config.

# Where it goes: a file's path, not a folder's.
t0038f509 = Dove va: il percorso di un file, non di una cartella.

# Permissions: three octal digits, such as 600.
t5dde13fd = Permessi: tre cifre ottali, ad esempio 600.

# {size}, not text
t5956f56a = { $size }, non testo

# Edit…
t8e7efcd7 = Modifica…

# It goes from the vault, and from your other devices once they sync. Where it was placed, it stays.
t9903435f = Sparisce dalla cassaforte, e dai tuoi altri dispositivi quando si sincronizzano. Dove è stato posizionato, resta.

# Choose a file…
t28a576c9 = Scegli un file…

# {file}: {size}, kept as it is
t9e564235 = { $file }: { $size }, conservato così com'è

# Content
tc1679f62 = Contenuto

# Text up to {edited} is edited here; any file up to {max} can be taken from this computer.
t992520da = Il testo fino a { $edited } si modifica qui; qualsiasi file fino a { $max } si può prendere da questo computer.

# Until the tab closes
t5ad5ff54 = Fino alla chiusura della scheda

# To stay
t89fb6375 = In modo permanente

# When placed
t82fcea82 = Al posizionamento

# What placing it offers first, for Enter: taken away when the tab closes, or left on the host.
t9867bbe6 = Cosa propone per primo il posizionamento, con Enter: rimosso alla chiusura della scheda, o lasciato sull'host.

# The palette offers to place it in panes of those hosts only.
tdc9acac2 = La palette propone di posizionarlo solo nei riquadri di quegli host.

# Where it goes on the host
taf38972d = Dove va sull'host

# Permissions
t8700fd83 = Permessi

# New config file
td0fa9fed = Nuovo file di configurazione

# Edit config file
t56c9aeed = Modifica file di configurazione

# Category
tafb3e591 = Categoria

# The vault's passphrase, to show the values
teecb1d4f = La passphrase della cassaforte, per mostrare i valori

# No passphrase guards the vault, so anyone at this device can show them. Show the values?
tc7928fa4 = Nessuna passphrase protegge la cassaforte, quindi chiunque usi questo dispositivo può mostrarli. Mostrare i valori?

# value
t425ed3ca = valore

# What they are for, such as AWS production
tb620b1e5 = A cosa servono, ad esempio AWS produzione

# {name} is not a variable's name.
tdd2c4c4b = { $name } non è un nome di variabile.

# {name} is there twice.
te1458d84 = { $name } c'è due volte.

# {name} has no value.
t387a8908 = { $name } non ha un valore.

# Add a variable: a name and its value.
t6150163b = Aggiungi una variabile: un nome e il suo valore.

# The clipboard holds no NAME=value lines.
tbf497c49 = Gli appunti non contengono righe NAME=value.

# Not NAME=value: {e}
t65a67e1e = Non è NAME=value: { $e }

# needed by {n} snippet | needed by {n} snippets
t79d75da2 =
    { $n ->
        [one] richiesto da { $n } snippet
       *[other] richiesto da { $n } snippet
    }

# Its variables go from the vault, and from your other devices once they sync. Shells it is loaded in keep them until unloaded.
td2d90383 = Le sue variabili spariscono dalla cassaforte, e dai tuoi altri dispositivi quando si sincronizzano. Le shell in cui è caricato le mantengono finché non viene rimosso.

# The palette offers to load it in panes of those hosts only.
t67715aad = La palette propone di caricarlo solo nei riquadri di quegli host.

# Variables
t7996f062 = Variabili

# Add a variable
tf53dee25 = Aggiungi una variabile

# Paste a .env file
tf0c57252 = Incolla un file .env

# A value can take several lines: Enter starts another, {save} saves.
ta46f6540 = Un valore può occupare più righe: Enter ne inizia un'altra, { $save } salva.

# New environment
tf3955dbc = Nuovo ambiente

# Edit environment
t79646cbc = Modifica ambiente

# sensitive
ta2bd2f4f = sensibile

# Start from the library
t401f9cb9 = Parti dalla libreria

# {n} ready commands for {tools} and more: check a server, back it up, clean it, test it. Pick the ones you want; they become your own snippets, to edit as you like.
tffb7b170 = { $n } comandi pronti per { $tools } e altro: controllare un server, farne il backup, pulirlo, testarlo. Scegli quelli che vuoi; diventano snippet tuoi, da modificare come preferisci.

# Open the library
t79d7b3ad = Apri la libreria

# from the library
td908f0d1 = dalla libreria

# from {client}
t541be172 = da { $client }

# typed, not run
td4e41905 = digitato, non eseguito

# with {envs}
tba31f3bb = con { $envs }

# None yet.
t786bc275 = Ancora nessuno.

# Library…
t3d769c8c = Libreria…

# New snippet…
tec3111a4 = Nuovo snippet…

# New environment…
t0c42d278 = Nuovo ambiente…

# New config file…
t58dfdc93 = Nuovo file di configurazione…

# New note…
tdad71f9d = Nuova nota…

# Variables for the shell, such as an API's keys, kept encrypted in the vault and synced with it. Load one into a pane from the palette ({chord}, under Environments) or the pane's menu, and unload it when done; or let a snippet that needs it have it for itself alone.
t7baa8160 = Variabili per la shell, come le chiavi di un'API, conservate cifrate nella cassaforte e sincronizzate con essa. Carica un ambiente in un riquadro dalla palette ({ $chord }, sotto Ambienti) o dal menu del riquadro, e rimuovilo quando hai finito; oppure lascia che uno snippet che ne ha bisogno lo abbia solo per sé.

# Commands you run often. Run one from the palette ({chord}, then type its name): Enter runs it in the pane, {alt} in every pane of the tab. Kept in the vault, so they sync with your hosts.
tb1ca142d = Comandi che esegui spesso. Eseguine uno dalla palette ({ $chord }, poi digita il suo nome): Enter lo esegue nel riquadro, { $alt } in ogni riquadro della scheda. Conservati nella cassaforte, quindi si sincronizzano con i tuoi host.

# Free text, kept encrypted in the vault and synced with it: what a server is for, how to restart it, codes to keep. Each opens in a window of its own, from here or the palette ({chord}, under Notes); plain text or Markdown, saved as you type.
t5a3830ee = Testo libero, conservato cifrato nella cassaforte e sincronizzato con essa: a cosa serve un server, come riavviarlo, codici da tenere. Ognuna si apre in una finestra propria, da qui o dalla palette ({ $chord }, sotto Note); testo semplice o Markdown, salvato mentre scrivi.

# Files to place on hosts, such as ~/.kube/config or ~/.aws/credentials, kept encrypted in the vault and synced with it. Place one from the palette ({chord}, under Config files) or the pane's menu: until the tab closes, or to stay.
ta84c0f04 = File da posizionare sugli host, come ~/.kube/config o ~/.aws/credentials, conservati cifrati nella cassaforte e sincronizzati con essa. Posizionane uno dalla palette ({ $chord }, sotto File di configurazione) o dal menu del riquadro: fino alla chiusura della scheda, o in modo permanente.

# More in the library: {n} not added yet › | More in the library: {n} not added yet ›
tf7e18b27 =
    { $n ->
        [one] Altro nella libreria: { $n } non ancora aggiunto ›
       *[other] Altro nella libreria: { $n } non ancora aggiunti ›
    }

# While loaded, the server can read them
te60c8275 = Finché sono caricate, il server può leggerle

# Values are sent with the echo off and kept out of the shell's history, but a shell that has them holds them in its memory: whoever has root on that server, or runs as your user there, can read them until they are unloaded or the shell ends.
t87b5db80 = I valori vengono inviati con l'eco disattivata e tenuti fuori dalla cronologia della shell, ma una shell che li ha li tiene in memoria: chi ha root su quel server, o vi lavora con il tuo utente, può leggerli finché non vengono rimossi o la shell termina.

# Load them on servers you trust, unload them when done, and prefer keys that expire or can do little, such as short-lived tokens or a role with only what the work needs.
t16991c40 = Caricale su server di cui ti fidi, rimuovile quando hai finito, e preferisci chiavi che scadono o possono fare poco, come token a breve durata o un ruolo con solo ciò che serve al lavoro.

# A placed file is on the server's disk, with its permissions: whoever has root there can read it until it is removed. Place secrets on servers you trust, until the tab closes.
t1d5d16cc = Un file posizionato è sul disco del server, con i suoi permessi: chi ha root lì può leggerlo finché non viene rimosso. Posiziona i segreti su server di cui ti fidi, fino alla chiusura della scheda.

# {{host}}, {{user}} and {{address}} are filled in for the pane's host; any other {{name}} is asked for when the snippet runs.
t95cfcc45 = {"{{"}host{"}}"}, {"{{"}user{"}}"} e {"{{"}address{"}}"} vengono compilati per l'host del riquadro; ogni altro {"{{"}name{"}}"} viene chiesto all'esecuzione dello snippet.

# The App Store has no subscription of yours to link.
t9dee58ba = L'App Store non ha abbonamenti tuoi da collegare.

# {n} password | {n} passwords
tf07ec59c =
    { $n ->
        [one] { $n } password
       *[other] { $n } password
    }

# {n} snippet | {n} snippets
t4a5f7c7a =
    { $n ->
        [one] { $n } snippet
       *[other] { $n } snippet
    }

# {n} environment | {n} environments
t97db2cda =
    { $n ->
        [one] { $n } ambiente
       *[other] { $n } ambienti
    }

# {n} config file | {n} config files
tc9aa46c2 =
    { $n ->
        [one] { $n } file di configurazione
       *[other] { $n } file di configurazione
    }

# {n} note | {n} notes
t9adc29da =
    { $n ->
        [one] { $n } nota
       *[other] { $n } note
    }

# NOT SYNCING
t7c7f0ba3 = NON SINCRONIZZATO

# Your hosts on every device. Just sign in.
t88dd5f11 = I tuoi host su ogni dispositivo. Basta accedere.

# Hosts, passwords, keys and snippets stay on this computer for now.
td2cff7db = Host, password, chiavi e snippet restano su questo computer, per ora.

# See shellwing cloud
t88cbb4e0 = Scopri shellwing cloud

# A folder, WebDAV, S3 or Git of your own:
t42ad626a = Una cartella, WebDAV, S3 o Git tuoi:

# Settings › Sync
t6790eaeb = Impostazioni › Sincronizzazione

# SYNC
t476c685a = SINCRONIZZAZIONE

# Open Settings › Sync
tbef0fba1 = Apri Impostazioni › Sincronizzazione

# With {place} · {how}
t9b0b52b1 = Con { $place } · { $how }

# With {place}
t6c9fa51a = Con { $place }

# Synced · {when}
ta250b3ba = Sincronizzato · { $when }

# Set up
t43c06abc = Configura

# Syncing…
t8ad2ae06 = Sincronizzazione…

# Not synced
t4d1a6724 = Non sincronizzato

# Paused: the vault is locked
tfff0fb2a = In pausa: la cassaforte è bloccata

# With {place}, once it is open
tf75bc464 = Con { $place }, una volta aperta la cassaforte

# Sync through {service} needs Plus
t62388dc7 = La sincronizzazione tramite { $service } richiede Plus

# Nothing syncs until a key is back. The vault and {place} are left as they are.
t5f79de7f = Non si sincronizza nulla finché non torna una chiave. La cassaforte e { $place } restano come sono.

# Renew
t9a23808e = Rinnova

# Sync now
ta34dd8fe = Sincronizza ora

# Hosts, saved passwords, keys and snippets follow you to every computer.
t025d99af = Host, password salvate, chiavi e snippet ti seguono su ogni computer.

# Nothing to set up: no folder, no server, no key to type on a new device.
tde7b1d58 = Niente da configurare: nessuna cartella, nessun server, nessuna chiave da digitare su un nuovo dispositivo.

# Encrypted on your devices: shellwing never sees your secrets.
t35aecaf3 = Cifrato sui tuoi dispositivi: shellwing non vede mai i tuoi segreti.

# Create an account
td7f6c093 = Crea un account

# or continue with
t2f60c9bf = o continua con

# Your hosts on every device, through a place you choose.
t4c93dc54 = I tuoi host su ogni dispositivo, attraverso un posto che scegli tu.

# Hosts, saved passwords, keys and snippets follow you to every device.
t692b2012 = Host, password salvate, chiavi e snippet ti seguono su ogni dispositivo.

# End-to-end encrypted: everything is encrypted on your device, with your vault's key, before it leaves.
t8c0f4059 = Cifrato end-to-end: tutto viene cifrato sul tuo dispositivo, con la chiave della cassaforte, prima di uscirne.

# The place keeps only encrypted files: neither it nor whoever runs it sees a host, a password or a key.
tfb9f74c2 = Il posto conserva solo file cifrati: né lui né chi lo gestisce vede un host, una password o una chiave.

# Rather not keep it yourself?
t616f184a = Preferisci non custodirla tu?

# shellwing cloud keeps it for you: sign in on each device, and that is all. Still end-to-end encrypted.
t81dee99e = shellwing cloud la custodisce per te: accedi su ogni dispositivo, e basta. Sempre cifrata end-to-end.

# shellwing cloud is coming: signing in opens with it.
t8de35792 = shellwing cloud è in arrivo: l'accesso sarà disponibile con il lancio.

# {n} host · coming soon | {n} hosts · coming soon
t08904d1a =
    { $n ->
        [one] { $n } host · in arrivo
       *[other] { $n } host · in arrivo
    }

# unlimited · coming soon
t7c4d88dd = illimitati · in arrivo

# just now
ta715ef0f = proprio ora

# a minute ago
t85ac693d = un minuto fa

# {n} minute ago | {n} minutes ago
t6c7302d6 =
    { $n ->
        [one] { $n } minuto fa
       *[other] { $n } minuti fa
    }

# an hour ago
t84377069 = un'ora fa

# {n} hour ago | {n} hours ago
t137b052e =
    { $n ->
        [one] { $n } ora fa
       *[other] { $n } ore fa
    }

# {n} day ago | {n} days ago
tb9fa7744 =
    { $n ->
        [one] { $n } giorno fa
       *[other] { $n } giorni fa
    }

# Find a tab: host, user, title
t187bd0b5 = Cerca una scheda: host, utente, titolo

# {n} tab | {n} tabs
t09a24eca =
    { $n ->
        [one] { $n } scheda
       *[other] { $n } schede
    }

# {n} pane | {n} panes
tb53e7b62 =
    { $n ->
        [one] { $n } riquadro
       *[other] { $n } riquadri
    }

# this tab
tfd01d10a = questa scheda

# Tab {number}
te154cf6f = Scheda { $number }

# No tab matches.
t9b01e94e = Nessuna scheda corrisponde.

# ↑↓ choose
t983339a6 = ↑↓ scegli

# Enter go to it
td90b12ab = Enter vai alla scheda

# Cmd+W close it
t6246d272 = Cmd+W chiudila

# Ctrl+W close it
t82a6adaf = Ctrl+W chiudila

# Find
t3e1cd17a = Cerca

# Invalid pattern
t5b9dcaca = Pattern non valido

# No results
tdd4785bc = Nessun risultato

# {current} of {total}{more}
ta6206114 = { $current } di { $total }{ $more }

# {total} found{more}
t59fb4764 = { $total } trovati{ $more }

# ↓ Back to bottom (Shift+End)
t5a2b7304 = ↓ Torna in fondo (Shift+End)

# A full-screen program is running in this pane: leave it, then try again.
t20301272 = In questo riquadro è in esecuzione un programma a schermo intero: chiudilo, poi riprova.

# Removed {n} file. | Removed {n} files.
t0f179fa4 =
    { $n ->
        [one] { $n } file rimosso.
       *[other] { $n } file rimossi.
    }

# Not kept: {e}
tc12e4203 = Non mantenuto: { $e }

# {path} stays when the tab closes.
t4d349d57 = { $path } resta alla chiusura della scheda.

# {n} file stays when the tab closes. | {n} files stay when the tab closes.
t500558bd =
    { $n ->
        [one] { $n } file resta alla chiusura della scheda.
       *[other] { $n } file restano alla chiusura della scheda.
    }

# What was there before is {path}.
td07a4718 = Quello che c'era prima è { $path }.

# {name} is loaded into this shell.
t5bc879d1 = { $name } è caricato in questa shell.

# Log saved: {path}
tcc43a8d9 = Log salvato: { $path }

# Logging to {path}
td2342a94 = Registrazione in { $path }

# Cannot log: {e}
tb673f869 = Impossibile registrare: { $e }

# Saved as HTML: {path}
t21558f46 = Salvato come HTML: { $path }

# Saved as text: {path}
t17977298 = Salvato come testo: { $path }

# Keep
t555cbe68 = Mantieni

# logging
t897ecb9e = registrazione

# listening
t77104bea = in ascolto

# Installing {key} on {host}…
t9e6d8462 = Installazione di { $key } su { $host }…

# the connection ended
t36d02558 = la connessione è terminata

# {key} is installed on {host}.
t4ae79143 = { $key } è installata su { $host }.

# {host} has {key} already.
t12a2b3c2 = { $host } ha già { $key }.

# {key} was not installed on {host}: {why}
t25610553 = { $key } non è stata installata su { $host }: { $why }

# Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this computer: allow it only if you trust them.
t108152c1 = Connesso senza ciò che chiedono questi host della raccolta di un'organizzazione. Lo imposta chi può modificare la raccolta, e agisce su questo computer: consentilo solo se ti fidi di loro.

# Not now
t2c3d6fce = Non ora

# Allow and reconnect
t6f3784ee = Consenti e riconnetti

# {key} is installed on {host}. Sign in to {host} with it from now on?
ta04e62fb = { $key } è installata su { $host }. Accedere a { $host } con essa d'ora in poi?

# Use it for {host}
t704df588 = Usala per { $host }

# Match case (Alt+C)
t692d685e = Maiuscole/minuscole (Alt+C)

# Regular expression (Alt+R)
tc1b10302 = Espressione regolare (Alt+R)

# Drop to type their paths
t65840017 = Rilascia per scriverne i percorsi

# Drop to upload to {dir}
ta7f589b0 = Rilascia per caricare in { $dir }

# Drop to upload to the home folder
t1514f805 = Rilascia per caricare nella cartella home

# The Files panel browses a server over SFTP; this pane is a shell on this computer.
t0e83f1c9 = Il pannello File esplora un server tramite SFTP; questo riquadro è una shell su questo computer.

# Saved in the vault.
t0d69c4e6 = Salvato nella cassaforte.

# Save the password for {target} in the vault?
tceb19137 = Salvare la password per { $target } nella cassaforte?

# Save the passphrase of {key_path} in the vault?
tc75d3456 = Salvare la passphrase di { $key_path } nella cassaforte?

# The host key for {host} has changed.
t1e510d66 = La chiave host di { $host } è cambiata.

# If the server was reinstalled or its key replaced, trust the new key. If you do not know why it changed, do not: someone may be between you and the server, reading what you send.
t26f8b8a1 = Se il server è stato reinstallato o la sua chiave sostituita, fidati della nuova chiave. Se non sai perché è cambiata, non farlo: qualcuno potrebbe trovarsi tra te e il server e leggere ciò che invii.

# Known
t3f42d62c = Conosciuta

# {old}  (known_hosts line {line})
t8797a1b8 = { $old }  (known_hosts riga { $line })

# Now
t8b3dc597 = Attuale

# Trust the new key and connect
t48aebd90 = Fidati della nuova chiave e connetti

# Not trusted: {e}
tdfcff622 = Fiducia non registrata: { $e }

# Connection lost. Trying again in {seconds} s (attempt {attempt} of {attempts}).
t63f1b6c3 = Connessione persa. Nuovo tentativo tra { $seconds } s (tentativo { $attempt } di { $attempts }).

# Gave up after {n} attempt. Enter tries again. | Gave up after {n} attempts. Enter tries again.
t446dfb2c =
    { $n ->
        [one] Interrotto dopo { $n } tentativo. Enter riprova.
       *[other] Interrotto dopo { $n } tentativi. Enter riprova.
    }

# Connection lost. Enter tries again.
t1ca41f48 = Connessione persa. Enter riprova.

# {why}. Enter starts it again.
tcad1f44f = { $why }. Enter la riavvia.

# {why}. Enter reconnects.
t9788f089 = { $why }. Enter riconnette.

# Could not connect. Enter tries again.
tfbba91f8 = Connessione non riuscita. Enter riprova.

# Stop (Esc)
t47aaed65 = Ferma (Esc)

# Start again (Enter)
tbfd489be = Riavvia (Enter)

# Reconnect (Enter)
t06029ac3 = Riconnetti (Enter)

# Font size {size}
t3fc7bcbc = Dimensione carattere { $size }

# The pasted text could run commands. Paste again within 5 s to send it anyway.
t6e9aeddb = Il testo incollato potrebbe eseguire comandi. Incolla di nuovo entro 5 s per inviarlo comunque.

# Logging stopped: {e}
t435e7ac0 = Registrazione interrotta: { $e }

# Command Palette…
t14aa6ff7 = Palette dei comandi…

# Snippets…
t2b3c5b61 = Snippet…

# Load Environment…
td34b2cc0 = Carica ambiente…

# Place Config File…
t49f82f0c = Posiziona file di configurazione…

# Keep a File in the Vault…
t25c07703 = Conserva un file nella cassaforte…

# Keep {names} on the host
t80142336 = Mantieni { $names } sull'host

# Remove {names}
t4efeb00b = Rimuovi { $names }

# Unload {names}
t362b9a48 = Rimuovi { $names }

# Find…
t1ecb565a = Cerca…

# Hide Files
t55bc30ae = Nascondi file

# Browse Files (SFTP)
tf41b1da0 = Esplora file (SFTP)

# Forward a Port…
te7550adc = Inoltra una porta…

# Save Output as Text…
tffbf1682 = Salva l'output come testo…

# Save Output as HTML…
t30c151b0 = Salva l'output come HTML…

# with colors
te0d866bb = con i colori

# Stop Logging
td281e470 = Interrompi registrazione

# Start Logging
t72c41b76 = Avvia registrazione

# Stop AI Reading This Pane
t9880e65f = Interrompi la lettura del riquadro da parte dell'AI

# Let AI Read This Pane…
ta9b9606a = Fai leggere questo riquadro all'AI…

# Split Right
t50db06c1 = Dividi a destra

# Split Down
t1165de29 = Dividi in basso

# Close Pane
t21a947cf = Chiudi riquadro

# {client} may read this pane · {n} min left
ta9958111 = { $client } può leggere questo riquadro · ancora { $n } min

# {client} wants to reach {host}, whose host key is not in known_hosts: AI activity has it, waiting for you.
tb7c4470c = { $client } vuole raggiungere { $host }, la cui chiave host non è in known_hosts: è in Attività AI, e ti aspetta.

# {client} wants to run a command on {host}: AI activity has it, waiting for you.
tc4369c9f = { $client } vuole eseguire un comando su { $host }: è in Attività AI, e ti aspetta.

# Paused: {client} waits until you let it go on.
t56154080 = In pausa: { $client } aspetta finché non lo lasci continuare.

# {client} is using this tab: {n} command so far. | {client} is using this tab: {n} commands so far.
ta805a0f4 =
    { $n ->
        [one] { $client } sta usando questa scheda: { $n } comando finora.
       *[other] { $client } sta usando questa scheda: { $n } comandi finora.
    }

# Let it go on
t6f36d148 = Lascialo continuare

# Take access back
td619baa7 = Revoca l'accesso

# No AI client is let in yet: Settings › AI adds one.
tdabeeb56 = Ancora nessun client di AI: Impostazioni › AI ne aggiunge uno.

# Let an AI client read this pane for {n} minutes?
t5bc3e821 = Far leggere questo riquadro a un client di AI per { $n } minuti?

# It reads the pane's text: what programs printed, and what you typed at the prompt. It types nothing. You can stop it at any time.
tbabe0f81 = Legge il testo del riquadro: ciò che i programmi hanno stampato e ciò che hai digitato al prompt. Non digita nulla. Puoi interromperlo in qualsiasi momento.

# Config files · {category}
t59edc3e9 = File di configurazione · { $category }

# placed: Enter places it again
taf8f6d41 = posizionato: Enter lo posiziona di nuovo

# {name} · {size} · permissions {mode}
ta22bb64e = { $name } · { $size } · permessi { $mode }

# Where on {host}
t0f76d445 = Dove su { $host }

# Cannot place {name}: {e}
t1383f29b = Impossibile posizionare { $name }: { $e }

# Replace the one placed here until the tab closes
t5ca1c37e = Sostituisci quello posizionato qui fino alla chiusura della scheda

# What was there before still comes back when the tab closes.
t55130ddc = Quello che c'era prima torna comunque alla chiusura della scheda.

# Keep the one placed here
t840a8b5a = Mantieni quello posizionato qui

# It stays when the tab closes.
tb2bc8f3b = Resta alla chiusura della scheda.

# {path} holds it already.
t3ec4172b = { $path } lo contiene già.

# Place it to stay
t698a38cf = Posizionalo in modo permanente

# Place it until the tab closes
t19537c52 = Posizionalo fino alla chiusura della scheda

# Then it is taken away.
t1302797a = Poi viene rimosso.

# Replace it, keeping the old one
tc95f7291 = Sostituiscilo, conservando quello vecchio

# As {path}
tfb10a76a = Come { $path }

# Replace it
t1e17fc0c = Sostituiscilo

# The one there now is gone.
t7fa127b9 = Quello presente ora va perso.

# Replace the file there until the tab closes
t7e646019 = Sostituisci il file presente fino alla chiusura della scheda

# The one there now is set aside, and comes back when the tab closes.
t8c121382 = Quello presente ora viene messo da parte, e torna alla chiusura della scheda.

# {path} is there already…
td716b366 = { $path } esiste già…

# Place at {path}…
tdcc97a76 = Posiziona in { $path }…

# Placed {name} at {path} until the tab closes.
t59328aae = { $name } posizionato in { $path } fino alla chiusura della scheda.

# Placed {name} at {path}.
tfce33e2b = { $name } posizionato in { $path }.

# Took away {n} config file left here from before. | Took away {n} config files left here from before.
ta674430e =
    { $n ->
        [one] Rimosso { $n } file di configurazione rimasto da prima.
       *[other] Rimossi { $n } file di configurazione rimasti da prima.
    }

# Left {path} as it is: it changed since it was placed.
tccbb9d92 = { $path } lasciato com'è: è cambiato da quando è stato posizionato.

# Kept encrypted as a config file, for this host, up to {max} KB.
tf7742770 = Conservato cifrato come file di configurazione, per questo host, fino a { $max } KB.

# A file on {host} to keep in the vault
t63904f7b = Un file su { $host } da conservare nella cassaforte

# Kept {path} in the vault: see Settings › Config files.
t8589664d = { $path } conservato nella cassaforte: vedi Impostazioni › File di configurazione.

# Removing the config files placed…
tbd123099 = Rimozione dei file di configurazione posizionati…

# shellwing {plan} is yours on this device.
t747af1aa = shellwing { $plan } è tuo su questo dispositivo.

# The license key is removed from this device.
t30d0a5c0 = La chiave di licenza è stata rimossa da questo dispositivo.

# The vault is not open: open it to keep a license key.
tf741233b = La cassaforte non è aperta: aprila per conservare una chiave di licenza.

# Cannot keep the license key: {e}
t38dd3fb5 = Impossibile conservare la chiave di licenza: { $e }

# Open a tab first
t6460fddf = Apri prima una scheda

# Connect first
t0b55252f = Connettiti prima

# Notes for {host}
ta77bd589 = Note per { $host }

# Notes · {category}
tbb112cdf = Note · { $category }

# The window closed.
t26993482 = La finestra si è chiusa.

# its collection's settings for {names} wait until you allow them, on a tab to it
t3306232b = le impostazioni della sua raccolta per { $names } aspettano che tu le consenta, in una scheda connessa all'host

# Stop and close
tb789bdac = Interrompi e chiudi

# Close the tab?
tc626ae98 = Chiudere la scheda?

# It is still running: closing stops it on the hosts it has not ended on.
t853369a2 = È ancora in esecuzione: chiudendo lo si interrompe sugli host dove non ha ancora finito.

# the system's package manager
t11465c20 = il gestore di pacchetti del sistema

# the App Store
ta8cbd72e = l'App Store

# the Microsoft Store
t1df799a1 = il Microsoft Store

# shellwing {version} is out: {by} updates it ({command}).
t270e30ba = shellwing { $version } è disponibile: lo aggiorna { $by } ({ $command }).

# shellwing {version} is out: {by} updates it.
t34c8e3f2 = shellwing { $version } è disponibile: lo aggiorna { $by }.

# No folder to download to.
t2bfc1370 = Nessuna cartella in cui scaricare.

# shellwing {version} is ready: it is installed when you quit, or now with Restart.
t4cc4357e = shellwing { $version } è pronto: viene installato all'uscita, oppure subito con «Riavvia».

# Restart to update
tbbbbda26 = Riavvia per aggiornare

# Update available
t676409df = Aggiornamento disponibile

# Downloading… {got} of {total}
taee668c2 = Download… { $got } di { $total }

# Downloading… {got}
t4873b921 = Download… { $got }

# New host…
t13806b73 = Nuovo host…

# Manage access…
t4003f650 = Gestisci l'accesso…

# Give its key…
t5f2231e7 = Dai la sua chiave…

# Secrets to change…
tdba41f83 = Segreti da cambiare…

# shellwing reads your SSH config and keys from this folder, and adds the hosts you trust to known_hosts.
tca1caced = shellwing legge da questa cartella la tua configurazione SSH e le tue chiavi, e aggiunge a known_hosts gli host di cui ti fidi.

# shellwing syncs your vault through this folder.
t43080182 = shellwing sincronizza la tua cassaforte tramite questa cartella.

# shellwing keeps session logs in this folder.
t376f3374 = shellwing tiene i log delle sessioni in questa cartella.

# shellwing copies your hosts, settings and vault from this folder, shellwing.app's. shellwing.app keeps them too.
tf6a02287 = shellwing copia i tuoi host, le impostazioni e la cassaforte da questa cartella, quella di shellwing.app. Anche shellwing.app li tiene.

# Copied. Quit shellwing and open it again: it opens with the vault from shellwing.app.
t3d64bce0 = Copiato. Esci da shellwing e riaprilo: si aprirà con la cassaforte di shellwing.app.

# Copied, without its key: quit shellwing and open it again, then open the vault with its passphrase or recovery key.
tc0528c95 = Copiato, senza la sua chiave: esci da shellwing e riaprilo, poi apri la cassaforte con la sua passphrase o con la chiave di recupero.

# Over SSH only
t14e43465 = Solo tramite SSH

# Snippets · {category}
t85f58d76 = Snippet · { $category }

# Enter · Alt+Enter: {n} pane | Enter · Alt+Enter: {n} panes
t3bbceccc =
    { $n ->
        [one] Enter · Alt+Enter: { $n } riquadro
       *[other] Enter · Alt+Enter: { $n } riquadri
    }

# Snippet library…
tff254ce3 = Libreria di snippet…

# {n} ready command to add | {n} ready commands to add
t134e12f0 =
    { $n ->
        [one] { $n } comando pronto da aggiungere
       *[other] { $n } comandi pronti da aggiungere
    }

# Open a tab first · Alt+Enter: add…
tcd0bb8f7 = Apri prima una scheda · Alt+Enter: aggiungi…

# Enter types it · Alt+Enter: add…
t7556b445 = Enter lo digita · Alt+Enter: aggiungi…

# Library · {tool}
t8f5c1ee7 = Libreria · { $tool }

# Open a tab first: a snippet runs in the focused pane.
t45260fd2 = Apri prima una scheda: uno snippet viene eseguito nel riquadro attivo.

# in this pane
t57139bb8 = in questo riquadro

# in {n} pane | in {n} panes
tca97c422 =
    { $n ->
        [one] in { $n } riquadro
       *[other] in { $n } riquadri
    }

# {snippet} · {panes} · {name} ({at} of {total})
t6748f755 = { $snippet } · { $panes } · { $name } ({ $at } di { $total })

# Will run
teaaf5750 = Verrà eseguito

# An environment this needs was deleted: edit the snippet.
tb37e7456 = Un ambiente necessario è stato eliminato: modifica lo snippet.

# loaded: Enter loads it again
t1a97d76a = caricato: Enter lo carica di nuovo

# Split the tab first: there is one pane to type in.
t72699bd1 = Dividi prima la scheda: c'è un solo riquadro in cui digitare.

# Close the pane?
tf2b43783 = Chiudere il riquadro?

# The connection to {one} is open; closing ends it.
t7958d376 = La connessione a { $one } è aperta; chiudendo verrà terminata.

# {n} connection is open; closing ends it. | {n} connections are open; closing ends them.
tbac763bb =
    { $n ->
        [one] { $n } connessione è aperta; chiudendo verrà terminata.
       *[other] { $n } connessioni sono aperte; chiudendo verranno terminate.
    }

# Not allowed: {e}
t839d4e8b = Non consentito: { $e }

# Cannot open a terminal: {e}
t3ffc1c98 = Impossibile aprire un terminale: { $e }

# shellwing cannot lock here: this system has no way to ask that it is you.
t222eeef4 = shellwing non può bloccarsi qui: questo sistema non ha modo di verificare che sei tu.

# A connection is open; quitting closes it.
tf3732b18 = Una connessione è aperta; uscendo verrà chiusa.

# {n} connection is open; quitting closes it. | {n} connections are open; quitting closes them.
td41065cb =
    { $n ->
        [one] { $n } connessione è aperta; uscendo verrà chiusa.
       *[other] { $n } connessioni sono aperte; uscendo verranno chiuse.
    }

# Restart
t2f44ed8c = Riavvia

# Restart to install the update?
tdab4b0cf = Riavviare per installare l'aggiornamento?

# Quit shellwing?
tfa31f588 = Uscire da shellwing?

# Syncing the notes before quitting…
tb66945de = Sincronizzazione delle note prima di uscire…

# Choose a host on the left to connect.
tf7759ebb = Scegli un host a sinistra per connetterti.

# Unlock the vault…
tdf659182 = Sblocca la cassaforte…

# Snippets, environments and config files are in it.
t1646a763 = Snippet, ambienti e file di configurazione sono al suo interno.

# Another tab to {title}
ta46c00f0 = Un'altra scheda su { $title }

# Split right, to {title}
tef0930dc = Dividi a destra, su { $title }

# Split down, to {title}
tfe6ae2e4 = Dividi in basso, su { $title }

# Close the tab
t1c6c1637 = Chiudi la scheda

# Stop typing in every pane
tfa86f71a = Smetti di digitare in tutti i riquadri

# Type in every pane of this tab
t047bdf97 = Digita in tutti i riquadri di questa scheda

# All {count} tabs, by host…
t4780291e = Tutte le { $count } schede, per host…

# Find in {title}…
t9f86553f = Cerca in { $title }…

# Save the output of {title} as text…
t8947128e = Salva l'output di { $title } come testo…

# Save the output of {title} as HTML, with colors…
t1c2d8b8c = Salva l'output di { $title } come HTML, con i colori…

# Stop logging {title}
t87730020 = Interrompi la registrazione di { $title }

# Log {title} to a file
t2f1b2b25 = Registra { $title } in un file

# Hide the files
td567c539 = Nascondi i file

# Files on {title}
t13c5bc91 = File su { $title }

# Forward a port through {title}…
t9f033387 = Inoltra una porta tramite { $title }…

# Unload environment: {names}
tbe80f7b5 = Rimuovi ambiente: { $names }

# Run on hosts…
t8ceaeff0 = Esegui sugli host…

# Change theme…
t85a401b4 = Cambia tema…

# Hide the host list
td7560c88 = Nascondi la lista degli host

# Show the host list
t4754a8f9 = Mostra la lista degli host

# Saved passwords and passphrases…
tdfc17c92 = Password e passphrase salvate…

# Lock the vault
tc05449a1 = Blocca la cassaforte

# Lock shellwing
ta4580143 = Blocca shellwing

# Sync now with {place}
t8aad97ad = Sincronizza ora con { $place }

# Secrets to change in {name}…
t6dbdbc5f = Segreti da cambiare in { $name }…

# Somebody who lost access could read them
t19bcc0de = Qualcuno che ha perso l'accesso poteva leggerli

# Manage access to {name}…
t56bf0afe = Gestisci l'accesso a { $name }…

# Who may connect, edit or manage it
t63fb49f5 = Chi può connettersi, modificarla o gestirla

# Give the key of {name}…
t57ffca8e = Dai la chiave di { $name }…

# To the people granted it who wait for it
tee158d1d = Alle persone autorizzate che la aspettano

# Sync passwords with a folder…
t74de6b57 = Sincronizza le password con una cartella…

# Sync passwords with a server…
tc73a9bf6 = Sincronizza le password con un server…

# Restart to install shellwing {version}
taadea299 = Riavvia per installare shellwing { $version }

# shellwing {version} is out…
tab699ac8 = shellwing { $version } è disponibile…

# Check for updates
t70ad7706 = Cerca aggiornamenti

# New group…
t2c0113fa = Nuovo gruppo…

# Undo import from {app}
t971f8deb = Annulla l'importazione da { $app }

# Edit host {name}…
te6b404e6 = Modifica host { $name }…

# Edit hosts.toml
tbfa1762c = Modifica hosts.toml

# Edit config.toml
tf108a14d = Modifica config.toml

# No snippet for this host: add one in Settings › Snippets.
tdd2847bb = Nessuno snippet per questo host: aggiungine uno in Impostazioni › Snippet.

# No config file for this host: add one in Settings › Config files.
t4b38a37d = Nessun file di configurazione per questo host: aggiungine uno in Impostazioni › File di configurazione.

# No environment for this host: add one in Settings › Environments.
t1b95315b = Nessun ambiente per questo host: aggiungine uno in Impostazioni › Ambienti.

# This host uses the theme `{t}` from hosts.toml; change it there.
td55512c8 = Questo host usa il tema `{ $t }` da hosts.toml; cambialo lì.

# Synced {n} change from other devices. | Synced {n} changes from other devices.
tffe9e6a0 =
    { $n ->
        [one] Sincronizzata { $n } modifica da altri dispositivi.
       *[other] Sincronizzate { $n } modifiche da altri dispositivi.
    }

# A note was changed on two devices: the other version is kept as {title}.
t9024ea9c = Una nota è stata modificata su due dispositivi: l'altra versione è conservata come { $title }.

# {n} note was changed on two devices: the other version is kept beside it. | {n} notes were changed on two devices: the other versions are kept beside them.
tbe970732 =
    { $n ->
        [one] { $n } nota è stata modificata su due dispositivi: l'altra versione è conservata accanto.
       *[other] { $n } note sono state modificate su due dispositivi: le altre versioni sono conservate accanto.
    }

# Somebody lost access to {name}: its key is replaced. Change what they could read: Secrets to change in {name}, in the palette.
t6b22b8e8 = Qualcuno ha perso l'accesso a { $name }: la sua chiave è stata sostituita. Cambia ciò che poteva leggere: Segreti da cambiare in { $name }, nella palette.

# Somebody lost access to {name}: its key is replaced.
t189f91dc = Qualcuno ha perso l'accesso a { $name }: la sua chiave è stata sostituita.

# Another device started over at {place}: this device stopped syncing there. Connect again in Settings › Sync to join the vault there.
tc6181798 = Un altro dispositivo ha ricominciato in { $place }: questo dispositivo ha smesso di sincronizzare lì. Connettiti di nuovo in Impostazioni › Sincronizzazione per unirti alla cassaforte che c’è.

# Sync: {e}
t8cb8c8c3 = Sincronizzazione: { $e }

# The other device refused to let this one in.
t1d4ed983 = L'altro dispositivo ha rifiutato di far entrare questo.

# No device let this one in within 10 minutes. Ask again, or use the recovery key.
t410f845d = Nessun dispositivo ha fatto entrare questo entro 10 minuti. Chiedi di nuovo, o usa la chiave di recupero.

# Pairing: {e}
te7df26f8 = Abbinamento: { $e }

# Let {device} into this vault?
tfab743ab = Far entrare { $device } in questa cassaforte?

# It gets everything the vault holds: passwords, keys, snippets and hosts. Approve only if {device} shows the code {code}.
tc6029096 = Riceve tutto ciò che contiene la cassaforte: password, chiavi, snippet e host. Approva solo se { $device } mostra il codice { $code }.

# Approve
te6edf55a = Approva

# The vault is locked
t78b7a6ee = La cassaforte è bloccata

# Its passphrase opens it, or its recovery key (13 groups of four). Esc leaves it locked: Unlock the vault, in the palette, asks again.
t5eb207c8 = La apre la sua passphrase, o la sua chiave di recupero (13 gruppi di quattro). Esc la lascia bloccata: «Sblocca la cassaforte», nella palette, la richiede di nuovo.

# The system keychain lost the vault's key
t444b9525 = Il portachiavi di sistema ha perso la chiave della cassaforte

# Its recovery key (13 groups of four) opens it, and puts the key back in the keychain.
ta628efeb = La apre la sua chiave di recupero (13 gruppi di quattro), che rimette anche la chiave nel portachiavi.

# {name} is asking
ta753cd6b = { $name } sta chiedendo

# Or type the passphrase here.
tb78be92d = Oppure digita qui la passphrase.

# The vault's passphrase, or its recovery key
t81044cdb = La passphrase della cassaforte, o la sua chiave di recupero

# The recovery key
tbaa8dc18 = La chiave di recupero

# The vault is open.
t3773d56a = La cassaforte è aperta.

# Not opened that way: {e}
t7693053c = Non aperta in quel modo: { $e }

# Type it again
ta4c19926 = Digitala di nuovo

# To be sure of it.
te7d01782 = Per esserne sicuri.

# There is no system keychain to keep the vault's key
t04970b55 = Non c'è un portachiavi di sistema per conservare la chiave della cassaforte

# A passphrase keeps it instead: you type it when shellwing starts. At least {min} characters. Esc: no saved passwords, keys or sync this time.
t2fd0f1b3 = Al suo posto la protegge una passphrase: la digiti all'avvio di shellwing. Almeno { $min } caratteri. Esc: niente password salvate, chiavi o sincronizzazione, per questa volta.

# A passphrase for the vault
t25841dd8 = Una passphrase per la cassaforte

# It opens the vault where the system keychain cannot. At least {min} characters.
tf7ebf632 = Apre la cassaforte dove il portachiavi di sistema non può. Almeno { $min } caratteri.

# Easy to guess: strength {strength} of 4
tfef8d16e = Facile da indovinare: robustezza { $strength } su 4

# Someone with this computer's files could find it and open the vault. Type it again to keep it, or type a stronger one instead: several unrelated words work well.
t1c53c624 = Chi ottiene i file di questo computer potrebbe scoprirla e aprire la cassaforte. Digitala di nuovo per tenerla, oppure digitane una più robusta: più parole non correlate funzionano bene.

# For this computer only
t74f54351 = Solo per questo computer

# It keeps the vault's key here, and never leaves it. What syncs is sealed with other keys: the recovery key, and the sync passphrase if one is set.
t2b0ec831 = Custodisce qui la chiave della cassaforte e non lascia mai questo computer. Ciò che si sincronizza è sigillato con altre chiavi: la chiave di recupero e, se impostata, la passphrase di sincronizzazione.

# A passphrase
tf2500b30 = Una passphrase

# That does not open it: {e}.
tdcd34ef8 = Così non si apre: { $e }.

# The vault stays locked: {e}
t05ea3b39 = La cassaforte resta bloccata: { $e }

# Too short: at least {min} characters.
tff7b3675 = Troppo corta: almeno { $min } caratteri.

# The two were not the same.
t60aece29 = Le due non coincidono.

# Recovery key
t02904a59 = Chiave di recupero

# Enter copies
t4cc7b1ae = Enter copia

# Write this key down and keep it safe.
t86925e9b = Annota questa chiave e conservala al sicuro.

# It opens the vault if the passphrase is forgotten; Settings › Vault shows it again.
t1de04861 = Apre la cassaforte se dimentichi la passphrase; Impostazioni › Cassaforte la mostra di nuovo.

# The vault is ready; its passphrase keeps it.
t41eb3235 = La cassaforte è pronta; la protegge la sua passphrase.

# The passphrase opens the vault too now.
tb612b2c2 = Ora anche la passphrase apre la cassaforte.

# No passphrase set: {e}
t41c038bf = Nessuna passphrase impostata: { $e }

# A passphrase that joins new devices
tde75a705 = Una passphrase per aggiungere nuovi dispositivi

# Typed on a new device that syncs the same folder, instead of the recovery key. Anyone who can read the folder can try to guess it: four or more unrelated words, at least {min} characters.
t703339bb = Si digita su un nuovo dispositivo che sincronizza la stessa cartella, al posto della chiave di recupero. Chiunque possa leggere la cartella può provare a indovinarla: quattro o più parole non correlate, almeno { $min } caratteri.

# A sync passphrase
ta0a73805 = Una passphrase di sincronizzazione

# {place} lets a passphrase join its vault
t2ac4c55f = { $place } permette di unirsi alla sua cassaforte con una passphrase

# The one set on a device that syncs (Settings › Sync). Secrets saved here are kept and merged.
t14a40721 = Quella impostata su un dispositivo che si sincronizza (Impostazioni › Sincronizzazione). I segreti salvati qui vengono conservati e uniti.

# The sync passphrase
t9fb2f5f5 = La passphrase di sincronizzazione

# Too easy to guess (strength {strength} of 4; 3 is needed). Several unrelated words work well.
tb51562c6 = Troppo facile da indovinare (robustezza { $strength } su 4; serve 3). Più parole non correlate funzionano bene.

# Not set: this device does not sync.
t3aadb1e5 = Non impostata: questo dispositivo non si sincronizza.

# Setting the sync passphrase…
tbf6d3ccf = Impostazione della passphrase di sincronizzazione…

# New devices can join with the sync passphrase now.
t2bd178bc = Ora i nuovi dispositivi possono unirsi con la passphrase di sincronizzazione.

# Not set: {e}
t8229a0e7 = Non impostata: { $e }

# Joining…
taa884c51 = Unione in corso…

# Cannot join: {e}
t6d9d6813 = Impossibile unirsi: { $e }

# Approve it on a device that syncs
t70c052c8 = Approvalo su un dispositivo che si sincronizza

# That device asks whether to let this one in; you check both show the same code.
tb533a5e4 = Quel dispositivo chiede se far entrare questo; controlla che entrambi mostrino lo stesso codice.

# Type the recovery key
te9ca27fa = Digita la chiave di recupero

# The 13 groups of four from when syncing started.
t23f96b77 = I 13 gruppi di quattro di quando è iniziata la sincronizzazione.

# Type the sync passphrase
t8cd53b17 = Digita la passphrase di sincronizzazione

# The one a device that syncs set to let new devices join.
taf23bf2b = Quella impostata da un dispositivo che si sincronizza per far unire nuovi dispositivi.

# Start over here
taae11fcb = Ricomincia qui

# Delete the vault there, for every device, and sync this one instead.
t2f052f15 = Elimina la cassaforte lì, per ogni dispositivo, e sincronizza questa al suo posto.

# {folder} holds a vault from another device: join it
t3ef84906 = { $folder } contiene una cassaforte di un altro dispositivo: unisciti

# It is deleted for every device. The devices that sync there stop syncing, and join the vault from here again. What each device holds stays on it.
t4724ef65 = Viene eliminata per ogni dispositivo. I dispositivi che sincronizzano lì smettono e si uniscono di nuovo alla cassaforte da qui. Ciò che ogni dispositivo contiene resta su di esso.

# Delete and start over
t09c44b27 = Elimina e ricomincia

# Delete the vault at {place}?
tf1213c1e = Eliminare la cassaforte in { $place }?

# Starting over…
t977f653f = Ricominciando…

# Cannot sync: {e}
td3aecb42 = Impossibile sincronizzare: { $e }

# Code {code}
t0e7c074b = Codice { $code }

# {device} asks whether to let this device in. Approve there if it shows this same code.
t24c15ff5 = { $device } chiede se far entrare questo dispositivo. Approva lì se mostra questo stesso codice.

# Waiting for a device that syncs
t6e41520f = In attesa di un dispositivo che si sincronizza

# Open shellwing on a device that syncs this folder: it asks whether to let this one in. Esc cancels.
ted2b04ee = Apri shellwing su un dispositivo che sincronizza questa cartella: chiederà se far entrare questo. Esc annulla.

# Sync with this folder
t8eb0599a = Sincronizza con questa cartella

# Cannot keep the password: {e}
tcf7fa2ce = Impossibile conservare la password: { $e }

# it is still opening
tdc19bf2a = si sta ancora aprendo

# Cannot sync: the vault: {why}.
tad5847da = Impossibile sincronizzare: la cassaforte: { $why }.

# This vault synced with another Microsoft account here
t2a5f6a77 = Questa cassaforte si sincronizzava qui con un altro account Microsoft

# Your devices sync through one Microsoft account's OneDrive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t09c91085 = I tuoi dispositivi si sincronizzano tramite il OneDrive di un solo account Microsoft. Se intendevi quello usato prima, accedi con quello; { $account } è un altro, dove gli altri tuoi dispositivi non ci sono.

# Not connected: another Microsoft account.
teaa1105d = Non connesso: un altro account Microsoft.

# This vault synced with another Dropbox account here
t6eac4fcd = Questa cassaforte si sincronizzava qui con un altro account Dropbox

# Your devices sync through one Dropbox account. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t6eefe9fd = I tuoi dispositivi si sincronizzano tramite un solo account Dropbox. Se intendevi quello usato prima, accedi con quello; { $account } è un altro, dove gli altri tuoi dispositivi non ci sono.

# Not connected: another Dropbox account.
t50118333 = Non connesso: un altro account Dropbox.

# This vault synced with another Google account here
t034ab2ca = Questa cassaforte si sincronizzava qui con un altro account Google

# Your devices sync through one Google account's Drive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t081948c0 = I tuoi dispositivi si sincronizzano tramite il Drive di un solo account Google. Se intendevi quello usato prima, accedi con quello; { $account } è un altro, dove gli altri tuoi dispositivi non ci sono.

# Not connected: another Google account.
t49ca10e8 = Non connesso: un altro account Google.

# Use {account}
t6031bd93 = Usa { $account }

# Connecting to {place}…
tea99befd = Connessione a { $place }…

# What the vault keeps there is encrypted, but anyone can see how many hosts it holds and when your devices sync. A private repository is safer.
t5376e59a = Ciò che la cassaforte conserva lì è cifrato, ma chiunque può vedere quanti host contiene e quando i tuoi dispositivi si sincronizzano. Un repository privato è più sicuro.

# Use another repository
tbbd1ade5 = Usa un altro repository

# Anyone can read this repository
t8df04abb = Chiunque può leggere questo repository

# Not connected: anyone can read this repository.
t649a5b7d = Non connesso: chiunque può leggere questo repository.

# Connecting…
t4d2cf951 = Connessione in corso…

# The vault: {why}.
t775cecf8 = La cassaforte: { $why }.

# Joined: this device syncs with {place}.
t8992145b = Unito: questo dispositivo si sincronizza con { $place }.

# Cannot save where the vault syncs: {e}
t7eec807c = Impossibile salvare dove si sincronizza la cassaforte: { $e }

# {folder} holds a vault from another device.
tccddb8cb = { $folder } contiene una cassaforte di un altro dispositivo.

# Type its recovery key to share it. Secrets saved here are kept and merged.
t7915bff9 = Digita la sua chiave di recupero per condividerla. I segreti salvati qui vengono conservati e uniti.

# That recovery key does not open it.
t2418fa69 = Quella chiave di recupero non la apre.

# Check each group of four; letters and case do not need to be exact.
t6a984230 = Controlla ogni gruppo di quattro; non serve che lettere e maiuscole siano esatte.

# Recovery key: XXXX-XXXX-…
t931d6f73 = Chiave di recupero: XXXX-XXXX-…

# Connected
t7bf69370 = Connessi

# Other hosts · connected first
t63758b2c = Altri host · prima quelli connessi

# Install {key} on…
t80b2a794 = Installa { $key } su…

# {key} goes on here once connected.
t02f786c3 = { $key } viene installata qui dopo la connessione.

# no config directory
t33e2c7cb = nessuna cartella di configurazione

# {host} signs in with {key} from now on.
t054dfae0 = D'ora in poi { $host } accede con { $key }.

# Cannot edit hosts.toml: {e}
t917924da = Impossibile modificare hosts.toml: { $e }

# Saved {name}.
t966c9f6d = { $name } salvato.

# Collections need syncing with a shellwing server.
t2c569ab8 = Le raccolte devono essere sincronizzate con un server shellwing.

# Cannot list who waits: {e}
t27666c65 = Impossibile elencare chi è in attesa: { $e }

# Fingerprint {fingerprint}: compare it with the one on their Profile page, then give.
te5720513 = Impronta { $fingerprint }: confrontala con quella nella sua pagina Profilo, poi dai la chiave.

# Suspended in the organization: they can have it once they are back.
t52d41370 = Sospeso nell'organizzazione: potrà riceverla al suo rientro.

# Has no encryption key yet: they sync the shellwing app with the server once.
t7c7319f3 = Non ha ancora una chiave di cifratura: deve sincronizzare una volta l'app shellwing con il server.

# Everybody with access holds the key.
td9e661ee = Chiunque abbia accesso ha già la chiave.

# Give the key of {name} to whom?
t2cdda213 = A chi dare la chiave di { $name }?

# Cannot read who has access: {e}
t5566362d = Impossibile leggere chi ha accesso: { $e }

# {permission}, a group
t7a59c6dc = { $permission }, un gruppo

# Grant somebody…
td007775d = Concedi l'accesso a qualcuno…

# A person or a group of the organization
tf1974207 = Una persona o un gruppo dell'organizzazione

# Who has access to {name}
t7a73df49 = Chi ha accesso a { $name }

# Owner: has Manage already
t430fba35 = Proprietario: ha già «Gestisci»

# Suspended: has it once active again
td816223c = Sospeso: lo avrà quando sarà di nuovo attivo

# A group: everybody in it
t185fe798 = Un gruppo: tutti i suoi membri

# Everybody of the organization has access already.
t65fbe8e5 = Tutta l'organizzazione ha già accesso.

# Grant {name} to whom?
tc1a460bb = A chi concedere l'accesso a { $name }?

# {detail} · now
t9ca9aebd = { $detail } · attuale

# Take access away
t095b309e = Togli l'accesso

# The collection gets a new key, which they never have
tf16d52b6 = La raccolta riceve una nuova chiave, che non avrà mai

# What may {who} do in {name}?
tcfce5912 = Cosa può fare { $who } in { $name }?

# {who} no longer has access to {name}.
tc39eb663 = { $who } non ha più accesso a { $name }.

# {who} has {permission} on {name} now.
tf84e42da = Ora { $who } ha «{ $permission }» su { $name }.

# {who} has {permission} on {name}. Give them its key once they wait for it: Give the key of {name}, in the palette.
t73393a50 = { $who } ha «{ $permission }» su { $name }. Dagli la chiave quando la aspetta: Dai la chiave di { $name }, nella palette.

# Access was not changed: {e}
tdf3aeb2c = L'accesso non è stato modificato: { $e }

# All changed: take this list away
tc0346301 = Tutto cambiato: togli questa lista

# Change each where it is used, then here in the collection.
t4e94b74c = Cambia ciascuno dove è usato, poi qui nella raccolta.

# Somebody who lost access to {name} could read these: change them
t4bd96d3f = Qualcuno che ha perso l'accesso a { $name } poteva leggere questi: cambiali

# {name} has the key of {collection} now.
t4dd83f7b = Ora { $name } ha la chiave di { $collection }.

# The key was not given: {e}
t9260982f = La chiave non è stata data: { $e }

# Saved the group {name}.
t58507cbd = Gruppo { $name } salvato.

# Deleted the group {name}.
t2dbe70db = Gruppo { $name } eliminato.

# Imported {n} host from {app}. | Imported {n} hosts from {app}.
t57e0e370 =
    { $n ->
        [one] { $n } host importato da { $app }.
       *[other] { $n } host importati da { $app }.
    }

# {n} left out. | {n} left out.
t96ae7881 =
    { $n ->
        [one] { $n } escluso.
       *[other] { $n } esclusi.
    }

# The palette can undo it.
t21bfdf84 = La palette può annullarlo.

# The import from {app} is undone.
t5f37b9b7 = L'importazione da { $app } è stata annullata.

# Session logs need Plus.
t02e04eec = I log delle sessioni richiedono Plus.

# Port 8080 here reaches localhost:80 as the server sees it.
t51796bc3 = La porta 8080 qui raggiunge localhost:80 così come lo vede il server.

# Port 9000 on the server reaches localhost:3000 here.
t79226dc9 = La porta 9000 sul server raggiunge localhost:3000 qui.

# A SOCKS proxy on port 1080 here; connections go out from the server.
t8be5905e = Un proxy SOCKS sulla porta 1080 qui; le connessioni escono dal server.

# For this tab, until it is closed
tfe049b9e = Per questa scheda, finché non viene chiusa

# To forward on every connection, add it to the host's forward list in hosts.toml.
te97c1f00 = Per inoltrare a ogni connessione, aggiungilo all'elenco degli inoltri dell'host in hosts.toml.

# Syncing. Write this key down and keep it safe.
t967ce868 = Sincronizzazione attiva. Annota questa chiave e conservala al sicuro.

# The key of the synced vault.
te0a56fe7 = La chiave della cassaforte sincronizzata.

# Another device needs it to join; it also opens the vault if this device is lost.
ta32e11fd = Serve a un altro dispositivo per unirsi; apre anche la cassaforte se perdi questo dispositivo.

# the vault is still opening
t0cf7277a = la cassaforte si sta ancora aprendo

# No saved passwords: {why}.
tf97d3647 = Nessuna password salvata: { $why }.

# Password for {target}
t2cd4c302 = Password per { $target }

# Enter to forget
t7512451f = Enter per dimenticare

# Passphrase of {key_path}
t328fcceb = Passphrase di { $key_path }

# Cannot read the vault: {e}
taee646ba = Impossibile leggere la cassaforte: { $e }

# Nothing saved yet: after a password works, the pane offers to save it.
t586cd916 = Ancora niente di salvato: quando una password funziona, il riquadro propone di salvarla.

# Pairing cancelled.
t9bf01ace = Abbinamento annullato.

# Cannot take the list away: {e}
t65900621 = Impossibile togliere la lista: { $e }

# Forgotten.
te8ff7bb9 = Dimenticato.

# Theme: {name}
ted8446cd = Tema: { $name }

# Cannot read the key: {e}
t744465b3 = Impossibile leggere la chiave: { $e }

# the system keychain does not hold the vault's key: without a passphrase, only the recovery key would open it
td554dbfe = il portachiavi di sistema non contiene la chiave della cassaforte: senza una passphrase, solo la chiave di recupero potrebbe aprirla

# The vault opens with the system keychain alone now.
t5426fdee = Ora la cassaforte si apre solo con il portachiavi di sistema.

# Passphrase kept: {e}.
tcc4fe4d2 = Passphrase mantenuta: { $e }.

# Presence
t834965a4 = Presenza

# {name} opens the vault now, as its passphrase does.
t30f109d1 = Ora { $name } apre la cassaforte, come fa la sua passphrase.

# {name} no longer opens the vault.
t92f8fdac = { $name } non apre più la cassaforte.

# The vault is locked.
tc91b8040 = La cassaforte è bloccata.

# The vault cannot lock: the system keychain opens it, or it has no passphrase.
t2e6801fd = La cassaforte non può bloccarsi: la apre il portachiavi di sistema, oppure non ha una passphrase.

# The vault's key is out of the system keychain: each start asks for the passphrase.
tc8dd0fb9 = La chiave della cassaforte non è più nel portachiavi di sistema: a ogni avvio viene chiesta la passphrase.

# The key stays in the keychain: {e}.
tdbb24cfc = La chiave resta nel portachiavi: { $e }.

# New devices join with the recovery key, or by approving them.
t4b5eba19 = I nuovi dispositivi si uniscono con la chiave di recupero, o approvandoli.

# Not stopped: {e}
t3ea0b584 = Non interrotta: { $e }

# The system keychain keeps the vault's key now.
tbdfd4327 = Ora il portachiavi di sistema conserva la chiave della cassaforte.

# Stopped syncing. What is there and the secrets here are kept.
t4ba0ed42 = Sincronizzazione interrotta. Ciò che c'è lì e i segreti qui restano.

# Cannot create the file: {e}
te92446ce = Impossibile creare il file: { $e }

# No config directory.
t16df9b1f = Nessuna cartella di configurazione.

# The vault locked: {n} minute without use. | The vault locked: {n} minutes without use.
t9abc648a =
    { $n ->
        [one] La cassaforte si è bloccata: { $n } minuto di inattività.
       *[other] La cassaforte si è bloccata: { $n } minuti di inattività.
    }

# Passwords cannot be saved: {p}
t1ce3459e = Impossibile salvare le password: { $p }

# this computer
t7d16e2ca = questo computer

# Local terminal
t50537e20 = Terminale locale

# Typing goes to {listening} of {n} pane. Click a pane's badge to leave it out or bring it back. | Typing goes to {listening} of {n} panes. Click a pane's badge to leave it out or bring it back.
t3023d2ae =
    { $n ->
        [one] Ciò che digiti va a { $listening } di { $n } riquadro. Fai clic sul badge di un riquadro per escluderlo o reincluderlo.
       *[other] Ciò che digiti va a { $listening } di { $n } riquadri. Fai clic sul badge di un riquadro per escluderlo o reincluderlo.
    }

# Stop ({keys})
t6ae11828 = Ferma ({ $keys })

# This computer
tfa0d176a = Questo computer

# Favorites
t7c2c53ba = Preferiti

# read only
t0d7ec241 = sola lettura

# waiting for its key
tb827ed42 = in attesa della sua chiave

# Shared · {org}
t280d0e57 = Condivisi · { $org }

# Shared
teb0bbef4 = Condivisi

# find a host, connect, run an action
t4b795631 = cerca un host, connettiti, esegui un'azione

# a new tab
t8ed35e75 = nuova scheda

# close the tab
teb891a97 = chiudi la scheda

# next tab
ta7702de7 = scheda successiva

# go to a tab
tf70ede40 = vai a una scheda

# show or hide the host list
t9489dcc2 = mostra o nascondi la lista degli host

# Choose a host on the left to connect
t8354c717 = Scegli un host a sinistra per connetterti

# or press {keys} to find one, or to connect to user@host
t4f67c373 = oppure premi { $keys } per cercarne uno, o per connetterti a user@host

# Added by {client}, {date}
t54bde893 = Aggiunto da { $client }, { $date }

# Connects to its hosts; cannot change them
t316bd4ec = Si connette ai suoi host; non può modificarli

# Changes its hosts
t8d9014d3 = Modifica i suoi host

# Manage
td7aff116 = Gestisci

# Edits, grants access and gives the key
t7c52884e = Modifica, concede l'accesso e dà la chiave

# Shared in {org}: everybody granted it sees its hosts, end-to-end encrypted.
t2b0a441e = Condivisa in { $org }: chiunque abbia accesso ne vede gli host, cifrato end-to-end.

# Shared in an organization: everybody granted it sees its hosts, end-to-end encrypted.
tb7742f20 = Condivisa in un'organizzazione: chiunque abbia accesso ne vede gli host, cifrato end-to-end.

# Runs a command on this computer to connect: {command}
tb315c6bd = Esegue un comando su questo computer per connettersi: { $command }

# Goes through {hosts} first, as this computer knows them
t819b0018 = Passa prima per { $hosts }, come li conosce questo computer

# Forwards ports: {forward}
tde2adb5a = Inoltra porte: { $forward }

# Lets the host use your ssh-agent while connected
t848bef88 = Lascia che l'host usi il tuo ssh-agent mentre sei connesso

# Lets its programs open windows here and read your keyboard (trusted X11)
ted3d4c0e = Lascia che i suoi programmi aprano finestre qui e leggano la tua tastiera (X11 attendibile)

# Lets its programs open windows here (X11)
t7d003faa = Lascia che i suoi programmi aprano finestre qui (X11)

# Takes the host's key the first time without asking you
tbda4f1d9 = Accetta la chiave dell'host la prima volta senza chiedertelo

# Types a command into its shell once connected: {command}
t0a40f947 = Digita un comando nella sua shell una volta connesso: { $command }

# Name: another host has this name.
tcf956656 = Nome: un altro host ha questo nome.

# Alias: another host uses this.
t6d4194b8 = Alias: un altro host lo usa già.

# The command is {size} KB; {max} KB at most.
ta78b9fbd = Il comando è di { $size } KB; al massimo { $max } KB.

# {name}: a name takes {max} characters at most.
t190cce46 = { $name }: un nome può avere al massimo { $max } caratteri.

# {name} is {size} KB; a value takes {max} KB at most.
t8a0064ca = { $name } è di { $size } KB; un valore può essere al massimo di { $max } KB.

# {count} variables; {max} at most.
t1c9f770c = { $count } variabili; al massimo { $max }.

# The variables come to {size} KB; {max} KB at most.
tdbf76954 = Le variabili arrivano a { $size } KB; al massimo { $max } KB.

# The file is {size} KB; {max} KB at most.
tf2bc7ef2 = Il file è di { $size } KB; al massimo { $max } KB.

# The note is {size} KB; {max} KB at most.
td5e1ea7c = La nota è di { $size } KB; al massimo { $max } KB.

# The image is {size} KB; {max} KB at most.
t7bb41ed9 = L'immagine è di { $size } KB; al massimo { $max } KB.

# The note's images come to {size} MB; {max} MB at most.
t085c57f3 = Le immagini della nota arrivano a { $size } MB; al massimo { $max } MB.

# Not an image that can be kept: a PNG or a JPEG.
tccae79a4 = Non è un'immagine che si può conservare: serve un PNG o un JPEG.

# The shell did not take the variables: it is not at its prompt, or not a POSIX shell (sh, bash, zsh).
ta1a9b215 = La shell non ha accettato le variabili: non è al prompt, oppure non è una shell POSIX (sh, bash, zsh).

# It has no variables.
t0993a534 = Non ha variabili.

# With the ones loaded, that comes to {size} KB; a shell takes {max} KB at most: unload one first.
t3883bd87 = Con quelli caricati si arriva a { $size } KB; una shell accetta al massimo { $max } KB: prima rimuovine uno.

# Server
t6d7302f2 = Server

# Database
tf09430d8 = Database

# Web
t72645431 = Web

# Container
tb23d4718 = Container

# Firewall
tce907b11 = Firewall

# Router
t922ed124 = Router

# Storage
t34eddf06 = Archiviazione

# Home network
t674f73a8 = Rete domestica

# Compute
t5bc0161a = Calcolo

# Mail
t53707c4e = Posta

# Desktop
t64215c53 = Desktop

# Bastion
tad4e4b8f = Bastion

# Test
t2ffcbe05 = Test

# Sync through a folder, WebDAV, S3, Git or a shellwing server; up to {count} hosts given to AI.
tdb330614 = Sincronizzazione tramite una cartella, WebDAV, S3, Git o un server shellwing; fino a { $count } host concessi all'AI.

# Sync through Google Drive, OneDrive, iCloud and Dropbox too, and AI and session logs without limits.
t6ac3c7f4 = Sincronizzazione anche tramite Google Drive, OneDrive, iCloud e Dropbox, e AI e log delle sessioni senza limiti.

# Plus, with shellwing cloud.
tec960429 = Tutto Plus, con shellwing cloud.

# Pro for an organization, by the person.
td589724e = Pro per le organizzazioni, a persona.

# Trial, until {day}
te47bf0ad = Prova, fino al { $day }

# Until {day}
t78539927 = Fino al { $day }

# Ended {day}: it keeps working until {until}.
taa03ef53 = Scaduta il { $day }: funziona ancora fino al { $until }.

# Ended {day}: Free since {since}.
t2339fb55 = Scaduta il { $day }: Free dal { $since }.

# This is not a valid shellwing license key.
tb120175c = Questa non è una chiave di licenza shellwing valida.

# this device syncs with no shellwing server: connect one in Settings › Sync
t10561845 = questo dispositivo non si sincronizza con nessun server shellwing: connettine uno in Impostazioni › Sincronizzazione

# this device is not signed in to the server: connect again in Settings › Sync
t0ce953a7 = questo dispositivo non ha effettuato l'accesso al server: connettiti di nuovo in Impostazioni › Sincronizzazione

# every host
t444612de = tutti gli host

# changes arrive at once
tef9f1437 = le modifiche arrivano subito

# connecting; checked every minute meanwhile
t58ac831c = connessione in corso; nel frattempo controllato ogni minuto

# checked every 30 seconds while open
t2933ae50 = controllato ogni 30 secondi finché è aperto

# busy; checked again in {n} minute | busy; checked again in {n} minutes
tb198727a =
    { $n ->
        [one] occupato; nuovo controllo tra { $n } minuto
       *[other] occupato; nuovo controllo tra { $n } minuti
    }

# checked every minute
tb90fdfdb = controllato ogni minuto

# its password is not saved on this device: connect again in Settings › Sync
td2fdfc60 = la sua password non è salvata su questo dispositivo: connettiti di nuovo in Impostazioni › Sincronizzazione

# {title} (from {device})
t63a0d436 = { $title } (da { $device })

# {title} (from another device)
t0e55da75 = { $title } (da un altro dispositivo)

# hosts not synced: {e}
te7d5212e = host non sincronizzati: { $e }

# settings not synced: {e}
tf8592ea2 = impostazioni non sincronizzate: { $e }

# settings not written: {e}
t60f438b7 = impostazioni non salvate: { $e }

# hosts not written: {e}
t00f3a4eb = host non salvati: { $e }

# Where it goes: a file's path from / or from ~/, such as ~/.kube/config.
t37ca034c = Dove va: il percorso di un file da / o da ~/, ad esempio ~/.kube/config.

# Nothing is at {path}.
ta5cf42ea = Non c'è niente in { $path }.

# This host is not one of yours to change.
t0f1f752a = Questo host non è tra i tuoi: non puoi modificarlo.

# This host runs a command after connecting: add tmux to it in the host's settings.
t0885207b = Questo host esegue un comando dopo la connessione: aggiungi tmux a quel comando nelle impostazioni dell'host.

# They do not wait for its key any more.
tf982de37 = Non aspetta più la sua chiave.

# Address: an address is needed.
t3f9c8dd7 = Indirizzo: serve un indirizzo.

# Address: no spaces.
t1a9d2c69 = Indirizzo: niente spazi.

# Alias: no spaces.
t240468fd = Alias: niente spazi.

# Port: 1 to 65535.
t48e7bff2 = Porta: da 1 a 65535.

# User: no spaces.
t7b146164 = Utente: niente spazi.

# Key: choose a key.
t96503d0f = Chiave: scegli una chiave.

# Keepalive: seconds, 0 to 3600 (0: none).
t868fa0cd = Keepalive: secondi, da 0 a 3600 (0: nessuno).

# Jump: a host cannot jump through itself.
tf5b576a7 = Jump host: un host non può passare per sé stesso.

# Forward {forward}: {e}
t575e8c34 = Inoltro { $forward }: { $e }

# the password for {target}
t33a923dd = la password per { $target }

# the passphrase of {path}
t847f4536 = la passphrase di { $path }

# A full-screen program is running: leave it, then try again.
t1dca493f = È in esecuzione un programma a schermo intero: chiudilo, poi riprova.

# iCloud did not send a sign-in back: sign in again.
t74f14cc8 = iCloud non ha rimandato nessun accesso: accedi di nuovo.

# Another device started over at {place}: this phone stopped syncing there. Connect again to join the vault there.
tcf615a6b = Un altro dispositivo ha ricominciato in { $place }: questo telefono ha smesso di sincronizzare lì. Connettiti di nuovo per unirti alla cassaforte che c’è.

# iCloud is not available here.
t7f6937e9 = iCloud non è disponibile qui.

# The vault is locked: open it in Settings, under Vault.
t7c6654d9 = La cassaforte è bloccata: aprila in Impostazioni, sotto Cassaforte.

# A native SSH client for iPhone, iPad, Android, Linux, macOS and Windows.
tbe5acf9e = Un client SSH nativo per iPhone, iPad, Android, Linux, macOS e Windows.

# Copied
t8dc21305 = Copiato

# Unlock shellwing
t25d6e4bc = Sblocca shellwing

# {biometry} or your passcode unlocks it.
t22b7de26 = { $biometry } o il tuo codice lo sbloccano.

# Your passcode unlocks it.
t22c93782 = Il tuo codice lo sblocca.

# {n} session stays connected underneath. | {n} sessions stay connected underneath.
t8f2f0709 =
    { $n ->
        [one] { $n } sessione resta connessa in background.
       *[other] { $n } sessioni restano connesse in background.
    }

# iCloud is restricted on this device.
tbb1215bb = iCloud è limitato su questo dispositivo.

# iCloud is not available right now: check that you are signed in, in the Settings app.
t5bc6f50e = iCloud non è disponibile al momento: controlla nell'app Impostazioni di aver eseguito l'accesso.

# This device is not signed in to iCloud: sign in in the Settings app, then try again.
t5e3a886e = Questo dispositivo non ha eseguito l'accesso a iCloud: accedi nell'app Impostazioni, poi riprova.

# No config files yet: files kept in the vault (a kubeconfig, an .npmrc), placed on a host from a session.
t773e80be = Ancora nessun file di configurazione: file conservati nella cassaforte (un kubeconfig, un .npmrc), posizionati su un host da una sessione.

# stays
t6210bca9 = permanente

# Placed to stay
t326d488a = Posizionato in modo permanente

# Placed, it stays when the session ends.
t596dc3ba = Una volta posizionato, resta quando la sessione termina.

# Placed, it is taken away when the session ends.
tcb169849 = Una volta posizionato, viene rimosso quando la sessione termina.

# Binary, {size}: kept as it is.
td3506722 = Binario, { $size }: conservato così com'è.

# Replace from Files…
t910b03ca = Sostituisci da File…

# Only a text file can be imported here.
t94955dee = Qui si può importare solo un file di testo.

# Permissions: three digits from 0 to 7, such as 600.
tad710134 = Permessi: tre cifre da 0 a 7, ad esempio 600.

# No config files for this host. Keep them in Library › Files.
t31aa06de = Nessun file di configurazione per questo host. Conservali in Libreria › File.

# Place a config file
t2bd139bb = Posiziona un file di configurazione

# Replace the one placed until the session ends
t72427900 = Sostituisci quello posizionato fino alla fine della sessione

# Place it until the session ends
tf442be28 = Posizionalo fino alla fine della sessione

# Replace it until the session ends
t96406163 = Sostituiscilo fino alla fine della sessione

# Cannot place {name}: {error}
t816e11b0 = Impossibile posizionare { $name }: { $error }

# {name} is at {path} until the session ends.
t10182ed5 = { $name } è in { $path } fino alla fine della sessione.

# {name} is at {path}.
t3b2e2230 = { $name } è in { $path }.

# If the vault syncs, it goes from your other devices too.
t3c800198 = Se la cassaforte si sincronizza, sparisce anche dai tuoi altri dispositivi.

# The folder and everything in it are deleted on {host}.
t200fdede = La cartella e tutto il suo contenuto vengono eliminati su { $host }.

# It is deleted on {host}.
td57ed776 = Viene eliminato su { $host }.

# Upload from Files…
t3efaa7bd = Carica da File…

# Hidden files
t3f0de492 = File nascosti

# Add
t9dc3aa14 = Aggiungi

# Make
t486bedcf = Crea

# Download the folder
t1c6b8ca2 = Scarica la cartella

# Keep in the vault
t08dcb490 = Conserva nella cassaforte

# Copy the path
t095d064e = Copia il percorso

# A name without /, please.
t7055c52a = Un nome senza /, per favore.

# Making {name}…
t431597d3 = Creazione di { $name }…

# Renaming…
t87125000 = Rinomina in corso…

# Deleting {name}…
ta17d02e6 = Eliminazione di { $name }…

# {name} deleted.
tf36570a5 = { $name } eliminato.

# Downloading {name}…
t49917320 = Download di { $name }…

# Opening {name}…
t24b03450 = Apertura di { $name }…

# Uploading {name}…
t763593ef = Caricamento di { $name }…

# Uploading {n} item… | Uploading {n} items…
t4d21b20c =
    { $n ->
        [one] Caricamento di { $n } elemento…
       *[other] Caricamento di { $n } elementi…
    }

# {name} uploaded.
t0b81da1e = { $name } caricato.

# {n} item uploaded. | {n} items uploaded.
tbf7cc840 =
    { $n ->
        [one] { $n } elemento caricato.
       *[other] { $n } elementi caricati.
    }

# Keeping {name}…
tbb0f5ffb = Conservazione di { $name }…

# {name} is in the vault: Library › Files.
t71be4d4c = { $name } è nella cassaforte: Libreria › File.

# {path} changed on {host} since it was opened.
ta4924204 = { $path } è cambiato su { $host } da quando è stato aperto.

# Replace it with this
tf329d9b0 = Sostituiscilo con questo

# Not saved: {error}
t2fe29775 = Non salvato: { $error }

# A host's own theme wins over its group's. Choose the group in a host's editor to put the host in it.
t3ff468c2 = Il tema proprio di un host prevale su quello del suo gruppo. Scegli il gruppo nell'editor di un host per inserirvi l'host.

# Delete {group}?
t6801beba = Eliminare { $group }?

# Delete {group}? Its {n} host stays, in no group. | Delete {group}? Its {n} hosts stay, in no group.
t8d5eff39 =
    { $n ->
        [one] Eliminare { $group }? Il suo { $n } host resta, senza gruppo.
       *[other] Eliminare { $group }? I suoi { $n } host restano, senza gruppo.
    }

# No color
te96206b1 = Nessun colore

# as the server says
ta204abe7 = come indica il server

# Alias
t22e1f2f7 = Alias

# Make a key for this host
tfc47113a = Crea una chiave per questo host

# Make a key for {host}
tc4091336 = Crea una chiave per { $host }

# {name} is new: the host does not have it yet. Connect once another way (a password), then install it from the session's menu.
t14c6a565 = { $name } è nuova: l'host non ce l'ha ancora. Connettiti una volta in un altro modo (una password), poi installala dal menu della sessione.

# Tries the keys in the vault, then asks for a password, like ssh.
t4c5dd8b2 = Prova le chiavi nella cassaforte, poi chiede una password, come ssh.

# A key file of another device: this phone signs in with the vault's keys.
t85abc601 = Un file di chiave di un altro dispositivo: questo telefono accede con le chiavi della cassaforte.

# Uses the keys in an ssh-agent: a desktop's; a phone has none.
t4b96b415 = Usa le chiavi in un ssh-agent: quello di un desktop; un telefono non ne ha.

# Add a jump
t16c79e2d = Aggiungi un jump host

# Straight to the host. A jump goes through another host first (a bastion).
t31e98c98 = Direttamente all'host. Con un jump host si passa prima per un altro host (un bastion).

# Favorite: listed first
t7bd2a9c8 = Preferito: in cima alla lista

# Keep the shell on the host (tmux)
ta3e2fb16 = Mantieni la shell sull'host (tmux)

# In tmux, a connection made again finds the same shell, its programs still running: the phone may lose it in the background. tmux has to be on the host; without it, the shell is as usual.
t6b4d9cba = In tmux, una nuova connessione ritrova la stessa shell, con i suoi programmi ancora in esecuzione: il telefono può perderla in background. tmux deve essere sull'host; senza, la shell funziona come al solito.

# Host keys
t2f5a3205 = Chiavi host

# As in Settings
t46210079 = Come nelle Impostazioni

# Accept new ones
tc99d0b88 = Accetta nuove

# Known ones only
t2234971d = Solo quelle note

# Keepalive (s)
t13e524f5 = Keepalive (s)

# as in Settings
tf8e77e19 = come nelle Impostazioni

# Another session
t4d6f66b8 = Un'altra sessione

# Edit {name}
t4688b082 = Modifica { $name }

# Waiting for somebody who manages it to give you its key.
t42b71640 = In attesa che qualcuno che la gestisce ti dia la sua chiave.

# Add a host
t38d39c8f = Aggiungi un host

# A collection has a new key
t0dc9c1a6 = Una raccolta ha una nuova chiave

# Somebody lost access to {name}: its key is replaced. Change what they could read: they are listed above your hosts.
t4672bd05 = Qualcuno ha perso l'accesso a { $name }: la sua chiave è stata sostituita. Cambia ciò che poteva leggere: è elencato sopra i tuoi host.

# Add one with +, or sync the hosts of your other devices.
tceb03600 = Aggiungine uno con +, o sincronizza gli host dei tuoi altri dispositivi.

# Give
t1978793c = Dai

# Give the key to {name}?
t51bb693b = Dare la chiave a { $name }?

# Permission
t9bc44a22 = Permesso

# Access saved. Anybody newly granted waits for the key: give it from the key button.
tffdfd275 = Accesso salvato. Chi ha appena ricevuto l'accesso aspetta la chiave: dagliela dal pulsante della chiave.

# Access saved.
t59c55f0a = Accesso salvato.

# The connection was lost: the shell it opened again is a new one, and what ran in the old one has stopped.
tdd6ae665 = La connessione è stata persa: la shell riaperta è nuova, e ciò che girava nella vecchia si è fermato.

# Turn it on for this host
tc65b7761 = Attivalo per questo host

# On {host}, with its package manager:
t835c083f = Su { $host }, con il suo gestore di pacchetti:

# On the host, as its system installs it:
t8201e0c7 = Sull'host, come lo installa il suo sistema:

# Type it into the shell
t6e43a7cd = Digitalo nella shell

# Type the first one into the shell
ta492c163 = Digita il primo nella shell

# Typed into the shell: press Enter to run it.
td263f566 = Digitato nella shell: premi Enter per eseguirlo.

# Install tmux
tb7e0554e = Installa tmux

# Or another program
tffd505cb = O un altro programma

# Put its command in the host's Run after connecting.
t90547ea2 = Mette il suo comando in «Esegui dopo la connessione» dell'host.

# Don't suggest it for this host
t7fbbe969 = Non suggerirlo per questo host

# From the next connection, {host} opens in tmux.
t79539125 = Dalla prossima connessione, { $host } si apre in tmux.

# the Keychain said {status}
tc1738579 = il Portachiavi ha risposto { $status }

# Envs
tf645a165 = Ambienti

# Part
te3596034 = Sezione

# Library
ta8532270 = Libreria

# No snippets yet. Make one with +, or sync those of your other devices.
tf81b77f9 = Ancora nessuno snippet. Creane uno con +, o sincronizza quelli dei tuoi altri dispositivi.

# No snippets for this host.
tbf3767c5 = Nessuno snippet per questo host.

# Browse the snippet library
t63787b2e = Esplora la libreria di snippet

# Filter snippets
tbb9b10c7 = Filtra snippet

# Offered
t2bd643c4 = Proposto

# Everywhere
t327a596f = Ovunque

# Group: {group}
t0d904ce9 = Gruppo: { $group }

# Host: {host}
t3fb3f6b3 = Host: { $host }

# Press Enter after it
te4ce8331 = Premi Enter dopo

# Command
tc67c8f52 = Comando

# {{name}} asks for a value when it runs; {{host}}, {{user}} and {{address}} come from the session.
td02256f4 = {"{{"}name{"}}"} chiede un valore all'esecuzione; {"{{"}host{"}}"}, {"{{"}user{"}}"} e {"{{"}address{"}}"} vengono dalla sessione.

# Runs with
te90c2175 = Eseguito con

# Their variables are given to it alone, in a subshell, without showing their values.
t4ef64333 = Le loro variabili vengono passate solo allo snippet, in una subshell, senza mostrarne i valori.

# No environments yet: variables kept in the vault, loaded into a session's shell without showing their values.
tbcdba796 = Ancora nessun ambiente: variabili conservate nella cassaforte, caricate nella shell di una sessione senza mostrarne i valori.

# Hide values
tab6d76ed = Nascondi valori

# Show values
t68f568ba = Mostra valori

# NAME=value, a line. A name with nothing after = keeps the value it has.
tae47acf2 = NAME=value, uno per riga. Un nome senza nulla dopo = mantiene il valore che ha.

# Values shown hide again after a minute, or when you leave the app.
t9608e14a = I valori mostrati si nascondono di nuovo dopo un minuto, o quando esci dall'app.

# Not shown, of several lines: {names}. The desktop shows them.
tf0ef55de = Non mostrati, perché su più righe: { $names }. Il desktop li mostra.

# Show the values of {name}
t02678451 = Mostra i valori di { $name }

# No notes yet.
t4be168d5 = Ancora nessuna nota.

# Untitled
t2e35a678 = Senza titolo

# this host
t4b4cbe3d = questo host

# Delete this note?
t9d3e3253 = Eliminare questa nota?

# Filter notes
tde67183a = Filtra note

# Markdown
tf651116c = Markdown

# Show a sensitive note
t905684dd = Mostra una nota sensibile

# For hosts…
t4d6ecc3d = Per gli host…

# Insert an image…
t2d3653b2 = Inserisci un'immagine…

# Note
t1440c15d = Nota

# That image cannot be read.
tc5fceb9b = Impossibile leggere quell'immagine.

# For hosts
t350fa483 = Per gli host

# Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your Mac counts here too.
t19519013 = Pagato con il tuo Account Apple e rinnovato finché non lo annulli nell'App Store. Plus acquistato sul tuo Mac vale anche qui.

# Bold
t45768d96 = Grassetto

# Italic
t8db0c08d = Corsivo

# Strikethrough
t2504f1e4 = Barrato

# Code
t795db914 = Codice

# Link
t8e08e589 = Link

# Heading
tfc3003b5 = Titolo

# Table
td70ceb7f = Tabella

# Outdent
ta6a77b16 = Riduci rientro

# Indent
t5f8d60db = Aumenta rientro

# Undo
t71fd4acf = Annulla

# Redo
t7412e5e9 = Ripeti

# Hide the keyboard
t5cadc433 = Nascondi la tastiera

# Not done
t0f88a146 = Non completato

# Image
t590ca79a = Immagine

# Tip
t1d97162a = Suggerimento

# Important
tc93c9dc5 = Importante

# Warning
t37c4fc8f = Avviso

# Caution
tec06ed06 = Attenzione

# No sessions open
t483ac645 = Nessuna sessione aperta

# Open one from Hosts.
t7a72807e = Aprine una da Host.

# Sessions
tb69a8aec = Sessioni

# Connect again
t05dc6981 = Riconnetti

# {n} minute | {n} minutes
tf77c9aaa =
    { $n ->
        [one] { $n } minuto
       *[other] { $n } minuti
    }

# Lock
t71b42d62 = Blocca

# When shellwing starts, and after this long in the background, it hides until {biometry} or your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
taaa2c58c = All'avvio di shellwing, e dopo questo tempo in background, si nasconde finché { $biometry } o il tuo codice non confermano che sei tu. Una protezione leggera per un telefono lasciato sbloccato: le sessioni continuano sotto.

# When shellwing starts, and after this long in the background, it hides until your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
t5b7bea20 = All'avvio di shellwing, e dopo questo tempo in background, si nasconde finché il tuo codice non conferma che sei tu. Una protezione leggera per un telefono lasciato sbloccato: le sessioni continuano sotto.

# This phone has no passcode, so nothing could ask that it is you.
td366e372 = Questo telefono non ha un codice, quindi niente può verificare che sei tu.

# As the phone
t8ad2f046 = Come il telefono

# Text size
t2c041143 = Dimensione testo

# History
t7d96597f = Cronologia

# Sessions opened after a change take it. A pinch on the terminal sizes its text too; the size is this phone's own.
tde3581cd = Le sessioni aperte dopo una modifica la adottano. Anche pizzicando il terminale se ne cambia la dimensione del testo; la dimensione vale solo per questo telefono.

# New host keys
t48a98987 = Nuove chiavi host

# Accept them
t2dd33559 = Accettale

# Refuse them
t2483aa25 = Rifiutale

# Every {n} second | Every {n} seconds
t0877f108 =
    { $n ->
        [one] Ogni { $n } secondo
       *[other] Ogni { $n } secondi
    }

# Connections
t25db363e = Connessioni

# A host's own, in its editor, wins. A key that changed is always refused: forget the host in Known hosts to accept its new one.
t25360db5 = Prevale l'impostazione propria di un host, nel suo editor. Una chiave cambiata viene sempre rifiutata: dimentica l'host in Host noti per accettarne la nuova.

# iOS stops an app soon after it leaves the screen, and its connections with it. Reconnect makes a lost one again by itself, waiting longer each time, and at once when you come back; a host's shell kept in tmux (in its editor) is found as it was.
t8012e2b7 = iOS ferma un'app poco dopo che lascia lo schermo, e con essa le sue connessioni. «Riconnetti» ricrea da sé una connessione persa, aspettando di più ogni volta, e subito quando torni; la shell di un host mantenuta in tmux (nel suo editor) si ritrova com'era.

# SSH keys
t7e7cad2b = Chiavi SSH

# Saved passwords
tcdae5fca = Password salvate

# The vault is opening…
t12986dd4 = Apertura della cassaforte…

# Passwords and keys, encrypted on this phone; its key is in the iOS Keychain, on this phone only.
t8cae68cf = Password e chiavi, cifrate su questo telefono; la sua chiave è nel Portachiavi di iOS, solo su questo telefono.

# Configuration
t1a5ee459 = Configurazione

# hosts.toml, in the app's own folder
tcdaeae19 = hosts.toml, nella cartella dell'app

# Problem
t448c5c7c = Problema

# No host keys known yet: a host's is kept the first time you connect.
ta5bda1d5 = Ancora nessuna chiave host nota: quella di un host viene salvata la prima volta che ti connetti.

# A hashed name
t97c138ac = Un nome con hash

# Forget the key of {host}?
t25034152 = Dimenticare la chiave di { $host }?

# It is shown to check again the next time you connect.
t51c13890 = Ti verrà mostrata di nuovo da verificare la prossima volta che ti connetti.

# Filter by name
tbcb12ca7 = Filtra per nome

# {n} snippet added: run it from a session's Snippets key. | {n} snippets added: run them from a session's Snippets key.
tcc9793a7 =
    { $n ->
        [one] { $n } snippet aggiunto: eseguilo dal tasto Snippet di una sessione.
       *[other] { $n } snippet aggiunti: eseguili dal tasto Snippet di una sessione.
    }

# Asked when it runs: {names}. Once added, it is yours to edit.
t2b67b8d3 = Chiesti all'esecuzione: { $names }. Una volta aggiunto, puoi modificarlo come vuoi.

# None yet: add one in Library › Envs.
te4d214e4 = Ancora nessuno: aggiungine uno in Libreria › Ambienti.

# Picked
t71962a99 = Selezionato

# shellwing may not use that folder.
t39f14b58 = shellwing non ha il permesso di usare quella cartella.

# This phone syncs there now. The recovery key opens the vault on your other devices: write it down.
t237ca793 = Ora questo telefono si sincronizza lì. La chiave di recupero apre la cassaforte sui tuoi altri dispositivi: annotala.

# Place
t9ad2489c = Posto

# Last synced
t2d4f851d = Ultima sincronizzazione

# not yet
t6d9d33dc = non ancora

# End-to-end encrypted: the place holds only what the vault's key opens. It syncs every minute while shellwing is open, and when something changes.
tac696b8b = Cifrato end-to-end: il posto contiene solo ciò che la chiave della cassaforte apre. Si sincronizza ogni minuto mentre shellwing è aperto, e quando qualcosa cambia.

# {device} asks to join
tf44b389c = { $device } chiede di unirsi

# Approve only if it shows {code}. It gets everything the vault holds: passwords, keys, snippets and hosts.
t329319cf = Approva solo se mostra { $code }. Riceve tutto ciò che contiene la cassaforte: password, chiavi, snippet e host.

# Devices asking
t49658daf = Dispositivi in attesa

# Stop syncing on this phone?
t7ca0b094 = Interrompere la sincronizzazione su questo telefono?

# The vault stays here, and the copy at the place stays for your other devices.
t7b47ff6d = La cassaforte resta qui, e la copia nel posto resta per i tuoi altri dispositivi.

# Waiting for a device that syncs there…
tb119de8b = In attesa di un dispositivo che si sincronizza lì…

# Open shellwing on it: it asks whether to let this phone in.
t5b4d0d2f = Apri shellwing su quel dispositivo: chiederà se far entrare questo telefono.

# {device} answered
t89d183da = { $device } ha risposto

# Approve on {device} if it shows the same code.
tbc9bc44d = Approva su { $device } se mostra lo stesso codice.

# Joined: this phone syncs there now.
tfb82a94e = Unito: ora questo telefono si sincronizza lì.

# Where
t91dad0f8 = Dove

# Password or app password
t9cc53273 = Password o password per app

# Endpoint: https://s3.eu-west-1.amazonaws.com
t9deef30d = Endpoint: https://s3.eu-west-1.amazonaws.com

# Region (empty: auto)
t6689bdf6 = Regione (vuoto: automatica)

# Folder in the bucket (optional)
t7c04f452 = Cartella nel bucket (facoltativa)

# Choose another folder…
tcba15eff = Scegli un'altra cartella…

# Sync the vault
tff5adbd9 = Sincronizza la cassaforte

# Another device's vault is there. Join it to get its hosts, keys, passwords and snippets on this phone.
tfd5abd9b = Lì c'è la cassaforte di un altro dispositivo. Unisciti per avere i suoi host, chiavi, password e snippet su questo telefono.

# Pair with a device that syncs there
tb3c83579 = Abbina a un dispositivo che si sincronizza lì

# Join
t30025399 = Unisciti

# XXXX-XXXX-…, 13 groups of 4
t1d59283c = XXXX-XXXX-…, 13 gruppi di 4

# Join with the recovery key
t20a260d4 = Unisciti con la chiave di recupero

# The passphrase set on the other device
t71d27652 = La passphrase impostata sull'altro dispositivo

# Join with the passphrase
t97bef16c = Unisciti con la passphrase

# To start over instead
tbeb79b84 = Per ricominciare invece

# shellwing did not start.
td364ab30 = shellwing non si è avviato.

# shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. On Windows, Linux and Android, use Google Drive.
t0b506582 = Uno spazio tutto di shellwing nel tuo iCloud: i tuoi Mac, iPhone e iPad con lo stesso ID Apple si sincronizzano lì. shellwing non vede nient'altro nel tuo iCloud, e ciò che vi conserva è cifrato. Su Windows, Linux e Android, usa Google Drive.

# A hidden folder of shellwing's own in your Google account's Drive: every device signs in with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t6ffb5a15 = Una cartella nascosta solo di shellwing nel Drive del tuo account Google: ogni dispositivo accede con lo stesso account. shellwing non vede nient’altro nel tuo Drive, e ciò che vi conserva è cifrato.

# A folder another device syncs in too, such as shellwing's in iCloud Drive.
t679b365b = Una cartella in cui si sincronizza anche un altro dispositivo, come quella di shellwing in iCloud Drive.

# A private repository on GitHub, GitLab, Gitea or your own server, by its https:// address, with a token that may push there (on GitHub, a fine-grained token with Contents: read and write). Each change is a commit. The token is kept in this phone's vault.
t9526bd07 = Un repository privato su GitHub, GitLab, Gitea o un tuo server, tramite il suo indirizzo https://, con un token che può fare push lì (su GitHub, un token fine-grained con Contents: read and write). Ogni modifica è un commit. Il token è conservato nella cassaforte di questo telefono.

# The password is kept in this phone's vault, never in the place.
t76c422df = La password è conservata nella cassaforte di questo telefono, mai nel posto.

# Column {n}
tb3578e13 = Colonna { $n }

# Row {n}
tf0d5ffc7 = Riga { $n }

# Load an environment
tfd1fc961 = Carica un ambiente

# Keep it there
t3cd7dd37 = Lascialo lì

# Take it away now
te025e6eb = Rimuovilo ora

# {name}, placed until the session ends
t7fad2b94 = { $name }, posizionato fino alla fine della sessione

# Unload {name}
t4f418d0b = Rimuovi { $name }

# {path} stays when the session ends.
t3ef97d99 = { $path } resta quando la sessione termina.

# {path} taken away.
tb65f4b23 = { $path } rimosso.

# Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this device: allow it only if you trust them.
t5e57676a = Connesso senza ciò che chiedono questi host della raccolta di un'organizzazione. Lo imposta chi può modificare la raccolta, e agisce su questo dispositivo: consentilo solo se ti fidi di loro.

# Save {offer} in the vault? It is tried first next time.
t3fd5ca20 = Salvare { $offer } nella cassaforte? La prossima volta verrà provata per prima.

# Files (SFTP)…
tf423ea3c = File (SFTP)…

# Load an environment…
t8b267127 = Carica un ambiente…

# Notes…
te20662aa = Note…

# Place a config file…
tdc9941e5 = Posiziona un file di configurazione…

# Install a key on this host…
te5f3e2ad = Installa una chiave su questo host…

# Left
t92773890 = Sinistra

# Up
t42f35940 = Su

# Down
ta4995035 = Giù

# Right
t1e9e9f85 = Destra

# Show the keyboard
t6884a1b4 = Mostra la tastiera

# Keys in the vault
t9c92000f = Chiavi nella cassaforte

# Make an Ed25519 key and install it
t1913ae2f = Crea una chiave Ed25519 e installala

# A new key
t93b96abd = Una nuova chiave

# Kept in the vault, encrypted; only its public line goes to {host}.
teb44b03c = Conservata cifrata nella cassaforte; solo la sua riga pubblica va a { $host }.

# Install a key
td8f1fd20 = Installa una chiave

# {name} is on {host}: it signs in from now on.
tcc1f38f4 = { $name } è su { $host }: d'ora in poi si accede con essa.

# {name} was on {host} already.
t1b42e91e = { $name } era già su { $host }.

# Its passphrase opens it, or its recovery key (13 groups of four).
td54cf94c = La apre la sua passphrase, o la sua chiave di recupero (13 gruppi di quattro).

# No keys yet. Make one, then install it on a host from a session's menu: it signs in from then on, without a password.
td823bccd = Ancora nessuna chiave. Creane una, poi installala su un host dal menu di una sessione: da quel momento si accede con essa, senza password.

# Share
t4f856dd8 = Condividi

# Hosts that sign in with it need another way in.
te6d5f68b = Gli host a cui si accede con essa avranno bisogno di un altro modo di accesso.

# Make a key
ta2572fcb = Crea una chiave

# A new Ed25519 key
t97812638 = Una nuova chiave Ed25519

# Kept in the vault, encrypted, with your other secrets.
t698b5927 = Conservata cifrata nella cassaforte, con gli altri tuoi segreti.

# Nothing saved yet. When a password typed in a session works, shellwing offers to keep it.
t8e21fd8c = Ancora niente di salvato. Quando una password digitata in una sessione funziona, shellwing propone di conservarla.

# A key's passphrase
tdf0a144f = La passphrase di una chiave

# Forget {name}?
t5b101fa2 = Dimenticare { $name }?

# It is asked for again next time.
t736fd9ad = Verrà chiesta di nuovo la prossima volta.

# Write it down and keep it apart from this phone. It opens the vault where nothing else can.
t91c53986 = Annotala e conservala lontano da questo telefono. Apre la cassaforte quando nient'altro può farlo.

# Show the vault's recovery key
t45dffa07 = Mostra la chiave di recupero della cassaforte

# Not confirmed: the key stays hidden.
t899a4de3 = Non confermato: la chiave resta nascosta.

# shellwing was not allowed its folder in Google Drive: sign in again and leave its box ticked
t795937df = shellwing non ha avuto il permesso di usare la sua cartella in Google Drive: accedi di nuovo e lascia selezionata la sua casella

# Google did not give a token: {e}
t3897e44e = Google non ha dato un token: { $e }

# Google wants you to sign in again: Settings › Sync
tdc03152b = Google chiede di accedere di nuovo: Impostazioni › Sincronizzazione

# {n} session open | {n} sessions open
t113905d0 =
    { $n ->
        [one] { $n } sessione aperta
       *[other] { $n } sessioni aperte
    }

# Close all
td20a2320 = Chiudi tutto

# Your fingerprint, face or screen lock unlocks it.
t218f9703 = La tua impronta, il volto o il blocco schermo lo sbloccano.

# Keep sessions connected
t0bc12e52 = Mantieni le sessioni connesse

# While a session is open, a notification shows it and Android keeps it connected.
t1bfce276 = Finché una sessione è aperta, una notifica la mostra e Android la mantiene connessa.

# Battery use
taa2fc90d = Utilizzo batteria

# Unrestricted: Android leaves the sessions alone.
tbc0972ef = Senza restrizioni: Android lascia stare le sessioni.

# Optimized: Android may close the sessions in the background. Tap to allow unrestricted use.
tfabc103e = Ottimizzato: Android può chiudere le sessioni in background. Tocca per consentire l'uso senza restrizioni.

# Choose the place your other devices sync with. Another place starts a vault of its own there, which they do not see.
te5bb2bfe = Scegli il posto con cui si sincronizzano gli altri tuoi dispositivi. Un altro posto crea lì una cassaforte a sé, che loro non vedono.

# A folder another app keeps in step with your other devices, such as Syncthing or Nextcloud: shellwing keeps its files in a shellwing folder in it, encrypted.
tc61cfef5 = Una cartella che un'altra app tiene allineata con gli altri tuoi dispositivi, come Syncthing o Nextcloud: shellwing tiene i suoi file in una cartella shellwing al suo interno, cifrati.

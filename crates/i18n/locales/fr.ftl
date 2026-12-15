# shellwing in fr. Each message is found by its English, the
# comment above it; scripts/i18n.py keeps this file in step with the code.

# shellwing saves the files you download from your hosts in this folder.
te769830e = shellwing enregistre dans ce dossier les fichiers que vous téléchargez depuis vos hôtes.

# Allow
t546d19d2 = Autoriser

# unknown client
t2b53b71c = client inconnu

# over stdio
t33a24392 = via stdio

# over HTTP
tca59252d = via HTTP

# {n} call refused: no token, or one not known | {n} calls refused: no token, or one not known
t5601443e =
    { $n ->
        [one] { $n } appel refusé : sans jeton, ou avec un jeton inconnu
       *[other] { $n } appels refusés : sans jeton, ou avec un jeton inconnu
    }

# token not known
tea390748 = jeton inconnu

# waiting for you
t49268f5c = en attente de vous

# running
t147eb74c = en cours

# exit 0
tf83c441d = code de sortie 0

# exit {code}
te0c7c2fc = code de sortie { $code }

# ended by a signal
t450a0cd5 = terminé par un signal

# did not run
tf05d1c4a = non exécuté

# stopped
t6ee2f34e = arrêté

# may still run on its host
t7962a4e6 = tourne peut-être encore sur le serveur

# refused by you
t2fd484b3 = refusé par vous

# All
t75afe364 = Tous

# Waiting for you
te8233afc = En attente de vous

# Running
t452925ec = En cours

# Failed
t5579c3d4 = En échec

# No AI client has run a command yet.
td29d28d8 = Aucun client AI n'a encore exécuté de commande.

# Nothing here.
ta7006e9a = Rien ici.

# Stop all AI
tddf9c9cc = Arrêter toute l'AI

# {size} of {most} MB kept on this computer
te9de4c17 = { $size } sur { $most } Mo gardés sur cet ordinateur

# Show in folder
t63890d31 = Afficher dans le dossier

# Clear…
t725be072 = Vider…

# Clear activity
t80bab37b = Vider l’activité

# Cancel
t35afca3b = Annuler

# Clear AI activity?
t1d96272a = Vider l’activité AI ?

# The commands AI ran and what they printed go, from this computer too. Those running or waiting for you stay.
t812504dc = Les commandes lancées par l’AI et ce qu’elles ont affiché disparaissent, de cet ordinateur aussi. Celles en cours ou qui vous attendent restent.

# {place} · from {from} to {to}
tc55cf2fb = { $place } · de { $from } à { $to }

# A client called shellwing with no token, or with one shellwing does not know: most often a client removed in Settings › AI whose config still has its old token, or a session started before its client was added again. Copy the client's config into it again and start it again, or take shellwing out of its config. Refused calls are kept here once a minute at most.
ta15d479a = Un client a appelé shellwing sans jeton, ou avec un jeton que shellwing ne connaît pas : le plus souvent un client retiré dans Réglages › AI dont la configuration contient encore l'ancien jeton, ou une session lancée avant que son client soit ajouté à nouveau. Copiez à nouveau la configuration du client dans celui-ci et relancez-le, ou retirez shellwing de sa configuration. Les appels refusés sont consignés ici une fois par minute au plus.

# {client} · {host} · started {when} · {job}
tafbed557 = { $client } · { $host } · lancé à { $when } · { $job }

# The snippet {name}
t6e8860fa = L'extrait { $name }

# {client} wants to reach {host}, and {shows} shows a host key not in known_hosts. Trust it only if it is that host's key, as its owner gave it to you: it is kept in known_hosts, and what waits for it goes on.
t8595135e = { $client } veut joindre { $host }, et { $shows } présente une clé de serveur absente de known_hosts. Ne lui faites confiance que si c'est bien la clé de ce serveur, telle que son responsable vous l'a donnée : elle est enregistrée dans known_hosts, et ce qui l'attend continue.

# {client} wants to read your pane on {host}: the text programs printed, and what you typed at the prompt. Allowed, it may read it for {n} minutes; it types nothing.
taeedb0b4 = { $client } veut lire votre volet sur { $host } : le texte affiché par les programmes, et ce que vous avez tapé à l'invite. Autorisé, il peut le lire pendant { $n } minutes ; il ne tape rien.

# {client} wants to run this on {host} with sudo's password. It waits for you every time: type the password, which {client} never sees.
tb61899bb = { $client } veut exécuter ceci sur { $host } avec le mot de passe sudo. Il vous attend à chaque fois : saisissez le mot de passe, que { $client } ne voit jamais.

# {client} suggests this snippet for {host}. It waits for you: where risky ones wait, every snippet suggested does. Added, it is typed without Enter, for you to read before it runs.
tccc5ba87 = { $client } propose cet extrait pour { $host }. Il vous attend : là où les commandes risquées attendent, chaque proposition attend. Ajouté, il est saisi sans Entrée, pour que vous le lisiez avant qu'il s'exécute.

# {client} wants to add this to the notes about {host}. It waits for you: where risky ones wait, every addition to a note does.
tf83dfd33 = { $client } veut ajouter ceci aux notes sur { $host }. L'ajout vous attend : là où les commandes risquées attendent, chaque ajout à une note attend.

# {client} wants to run this snippet on {host}, with the environments {envs}. It waits for you every time: their values go in, though {client} never sees them, and what it prints goes back.
tc50e2e47 = { $client } veut exécuter cet extrait sur { $host }, avec les environnements { $envs }. Il vous attend à chaque fois : leurs valeurs y entrent, sans que { $client } ne les voie jamais, et ce qu'il affiche lui revient.

# {client} wants to run this snippet on {host}. It waits for you every time: it is typed without Enter, to be read first.
t67420739 = { $client } veut exécuter cet extrait sur { $host }. Il vous attend à chaque fois : il est saisi sans Entrée, pour être lu d'abord.

# {client} wants to copy this between this computer and {host}. It waits for you: where risky ones wait, every copy does.
tadb87f1e = { $client } veut copier ceci entre cet ordinateur et { $host }. Il vous attend : là où les commandes risquées attendent, chaque copie attend.

# {client} wants to write this on {host}. It waits for you: where risky ones wait, every write does.
t2b63bd77 = { $client } veut écrire ceci sur { $host }. L'écriture vous attend : là où les commandes risquées attendent, chaque écriture attend.

# {client} wants to run this on {host}. It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t4a3d83a5 = { $client } veut exécuter ceci sur { $host }. La commande vous attend : shellwing ne peut pas savoir ce qu’elle exécute, son programme venant d’une variable, d’une autre commande ou d’un pipe.

# {client} wants to run this on {host}. It waits for you: its grant asks for every command.
t2a306810 = { $client } veut exécuter ceci sur { $host }. La commande vous attend : son accès demande votre accord pour chaque commande.

# {client} wants to run this on {host}. It waits for you: it has {words}, from the risky list.
t85e6d49e = { $client } veut exécuter ceci sur { $host }. La commande vous attend : elle contient { $words }, de la liste des mots risqués.

# Trust and go on
tc457169b = Faire confiance et continuer

# Refuse it
tbea0b112 = Refuser

# Add it
t6cac0f01 = Ajouter

# Remember it for {n} minute | Remember it for {n} minutes
t4f9d0788 =
    { $n ->
        [one] Le retenir { $n } minute
       *[other] Le retenir { $n } minutes
    }

# Run it
t72430853 = Exécuter

# Use the saved password
ta3f63985 = Utiliser le mot de passe enregistré

# Allow for 15 minutes
t6bdfbaf4 = Autoriser 15 minutes

# Run it, and this command again this session
t2efebee7 = Exécuter, et cette commande à nouveau durant cette session

# Stop
t4b7f7705 = Arrêter

# Copy output
t64749f61 = Copier la sortie

# connected over stdio and HTTP
t97b6d512 = connecté via stdio et HTTP

# connected over HTTP
td155a9e6 = connecté via HTTP

# connected over stdio
tbe5f3c4f = connecté via stdio

# Not connected yet: Claude Code reads its MCP servers when a session starts. Start a new session, or run /mcp in an open one and reconnect shellwing.
tafc1b3da = Pas encore connecté : Claude Code lit ses serveurs MCP au démarrage d'une session. Démarrez une nouvelle session, ou lancez /mcp dans une session ouverte et reconnectez shellwing.

# Not connected yet: a client reads its MCP servers when it starts. Start it again once this config is in.
t46c09cc3 = Pas encore connecté : un client lit ses serveurs MCP au démarrage. Relancez-le une fois cette configuration en place.

# Not connected yet: {client} reads its MCP servers when it starts. Start it again once this config is in.
t2551707a = Pas encore connecté : { $client } lit ses serveurs MCP au démarrage. Relancez-le une fois cette configuration en place.

# Add this to {file}:
t314ece69 = Ajoutez ceci à { $file } :

# Add this to {file}, then press refresh in Customize › MCPs:
tca9c40e7 = Ajoutez ceci à { $file }, puis appuyez sur actualiser dans Customize › MCPs :

# Run this once in a terminal:
t2a18fdaf = Exécutez ceci une fois dans un terminal :

# In Claude Desktop, Settings › Developer › Edit Config, add this to claude_desktop_config.json:
td57f67eb = Dans Claude Desktop, Settings › Developer › Edit Config, ajoutez ceci à claude_desktop_config.json :

# In Cline, MCP Servers › Configure, add this to cline_mcp_settings.json:
t0ff991db = Dans Cline, MCP Servers › Configure, ajoutez ceci à cline_mcp_settings.json :

# A client that starts its MCP server itself, over stdio:
td4ff0be4 = Un client qui lance lui-même son serveur MCP, via stdio :

# A client that takes an MCP server's address, over Streamable HTTP:
t5f0eb008 = Un client qui prend l'adresse d'un serveur MCP, via Streamable HTTP :

# Port {port} is used by another shellwing (its config: {config}): AI clients cannot reach this one over HTTP.
tb0328ba4 = Le port { $port } est utilisé par un autre shellwing (sa configuration : { $config }) : les clients AI ne peuvent pas atteindre celui-ci via HTTP.

# Port {port} is used by another program: AI clients cannot reach shellwing over HTTP.
t82d31e03 = Le port { $port } est utilisé par un autre programme : les clients AI ne peuvent pas atteindre shellwing via HTTP.

# AI clients cannot reach shellwing over HTTP, on port {port}: {why}
t559ddcef = Les clients AI ne peuvent pas atteindre shellwing via HTTP, sur le port { $port } : { $why }

# Run freely
t77cb7aab = Exécuter librement

# Commands run at once. Each is kept in AI activity, as it runs.
t1bfe0ae2 = Les commandes s'exécutent aussitôt. Chacune est conservée dans Activité AI, pendant son exécution.

# Ask for risky ones
td43721d0 = Demander pour les risquées

# A command with words from the list below waits for you; the rest run.
t846e6005 = Une commande avec des mots de la liste ci-dessous vous attend ; les autres s'exécutent.

# Ask every time
t26ab736e = Demander à chaque fois

# Each command waits until you allow it, or allow it for the session.
tdcef213b = Chaque commande attend que vous l'autorisiez, ou que vous l'autorisiez pour la session.

# Find a host
t5f515591 = Cherchez un serveur

# A command with these words waits
t1678b953 = Une commande avec ces mots attend

# Try a command: sudo rm -f -r /srv/old
teae21d5e = Essayer une commande : sudo rm -f -r /srv/old

# Local folders
t285839dd = Dossiers locaux

# none: it copies no file to or from this computer
tffc89e05 = aucun : il ne copie aucun fichier vers ou depuis cet ordinateur

# Add folder…
t85f0d8d4 = Ajouter un dossier…

# Let the AI client use this folder
tf5add2cf = Autoriser le client d'AI à utiliser ce dossier

# AI clients
ta302119f = Clients AI

# Agents that reach your hosts through shellwing, over MCP. They never see a key, a password or a passphrase: shellwing signs in for them.
t6c56bef3 = Des agents qui atteignent vos serveurs via shellwing, par MCP. Ils ne voient jamais de clé, de mot de passe ni de phrase secrète : shellwing se connecte pour eux.

# Add client
td53111fb = Ajouter un client

# Which client?
t278d359e = Quel client ?

# No client yet: Add client lets one in.
t6815a21c = Aucun client pour l'instant : Ajouter un client en fait entrer un.

# token …{end}
t4a145d1b = token …{ $end }

# its config changed: copy it again
t7717ce5b = sa configuration a changé : copiez-la de nouveau

# paused
t0a1997cb = en pause

# last seen {when}
ta3577b28 = vu pour la dernière fois · { $when }

# not connected
tb83f675d = non connecté

# Resume
t454d1d8a = Reprendre

# Pause
t44f9bf2d = Mettre en pause

# Config
t6a12e0e7 = Configuration

# Remove
t21a5901d = Retirer

# Pause stops a client for now, and keeps its token and the hosts given it. Remove takes its token back.
t00a3399a = Mettre en pause arrête un client pour l'instant, et garde son token et les serveurs qui lui sont accordés. Retirer lui reprend son token.

# (the token shown when it was added)
t9375386f = (le token affiché lors de son ajout)

# Connection
t09ea4ff9 = Connexion

# Started by the client (stdio)
t382762d3 = Lancé par le client (stdio)

# Over HTTP, shellwing has to be open when the client starts: if it is not, the client has no shellwing tools until it reconnects. Started by the client (stdio), it always has them, and is told to open shellwing.
t18e68d3c = Via HTTP, shellwing doit être ouvert au démarrage du client : sinon, le client n'a pas les outils de shellwing tant qu'il ne se reconnecte pas. Lancé par le client (stdio), il les a toujours, et on lui demande d'ouvrir shellwing.

# The HTTP endpoint is off: no client reaches it until it is on.
t4fd418c8 = L'endpoint HTTP est désactivé : aucun client ne l'atteint tant qu'il n'est pas activé.

# Turn it on
t931c2d84 = L'activer

# Copy
t658f3664 = Copier

# The token shows this once: shellwing keeps only its hash. Remove takes it back.
t6ebf1609 = Le token ne s'affiche que cette fois : shellwing n'en garde que le hachage. Retirer le révoque.

# The token is not kept, only its hash: to see one again, remove the client and add it again.
tf69e6847 = Le token n'est pas conservé, seulement son hachage : pour en revoir un, retirez le client et ajoutez-le de nouveau.

# Listening at {url}
td11f0ae6 = À l'écoute sur { $url }

# Off: AI clients reach shellwing over stdio only.
ta723113b = Désactivé : les clients AI n'atteignent shellwing que via stdio.

# Starting…
t73727cef = Démarrage…

# HTTP endpoint
t47bbeda2 = Endpoint HTTP

# For a client that takes a URL, or that runs where shellwing cannot be started (WSL, a container): MCP over HTTP, at this computer's 127.0.0.1. Each client still needs its token.
tedf80962 = Pour un client qui prend une URL, ou qui tourne là où shellwing ne peut pas être lancé (WSL, un conteneur) : MCP via HTTP, sur le 127.0.0.1 de cet ordinateur. Chaque client a toujours besoin de son token.

# Off
t0dc6b4aa = Désactivé

# On
t60e47df0 = Activé

# Try again
t213e90fa = Réessayer

# Use another port
t2f3ad9d6 = Utiliser un autre port

# Port
te2c53cc6 = Port

# Use it
t1e77da81 = L'utiliser

# A port from 1024 to 65535.
tfd235465 = Un port de 1024 à 65535.

# On a computer shared with others, use stdio: any program here can reach a port, while only you can open stdio's socket.
t0658f1b7 = Sur un ordinateur partagé avec d'autres, utilisez stdio : tout programme ici peut atteindre un port, alors que vous seul pouvez ouvrir le socket de stdio.

# Port {port} is in use: it was not kept.
ta354086e = Le port { $port } est utilisé : il n'a pas été conservé.

# {given} of {most} hosts on Free
t6f4267ba = { $given } serveurs sur { $most } avec Free

# Hosts given
t1ef9da69 = Serveurs accordés

# A client reaches only these. Its commands run in the background, on a connection of their own, and each is kept in AI activity.
t396f69c1 = Un client n'atteint que ceux-ci. Ses commandes s'exécutent en arrière-plan, sur une connexion à elles, et chacune est conservée dans Activité AI.

# AI activity
t07e2f764 = Activité AI

# Take every one back
tb3911aec = Tout retirer

# Give hosts…
t30b956e9 = Accorder des serveurs…

# No host is given to an AI client.
t654696aa = Aucun serveur n'est accordé à un client AI.

# {n} host | {n} hosts
t2489674e =
    { $n ->
        [one] { $n } serveur
       *[other] { $n } serveurs
    }

# {n} paused | {n} paused
t7fb84985 =
    { $n ->
        [one] { $n } en pause
       *[other] { $n } en pause
    }

# Client paused
te9192f58 = Client en pause

# Take all back
t4a2d0a34 = Tout retirer

# in the background
t04874b67 = en arrière-plan

# through a tab
t6bca7a6e = via un onglet

# reads files
te3f10929 = lit des fichiers

# writes files
t0a7257de = écrit des fichiers

# reads notes
tf5190423 = lit des notes

# adds to notes
tc82ac79b = complète des notes

# uses snippets
ta3eb0945 = utilise des extraits

# while shellwing stays open
t938960ff = tant que shellwing reste ouvert

# until taken back
tba10b16b = jusqu'au retrait

# ended
t1a30bf3b = terminé

# for {n} min more
t955674cd = encore { $n } min

# Paused
tde281feb = En pause

# Take back
t0650c681 = Retirer

# Clear group
tc2447199 = Désélectionner le groupe

# Select all
t6af21072 = Tout sélectionner

# given already
t0912be5e = déjà accordé

# No host chosen yet.
t99637c8e = Aucun serveur choisi pour l'instant.

# {n} host chosen | {n} hosts chosen
tf9b0b9a0 =
    { $n ->
        [one] { $n } serveur choisi
       *[other] { $n } serveurs choisis
    }

# Clear
t04a57fc2 = Désélectionner

# Keep the time left: {n} min
t3825b051 = Garder le temps restant : { $n } min

# Until I take it back
taacfb8db = Jusqu'à ce que je le retire

# While shellwing stays open
tdb1d179f = Tant que shellwing reste ouvert

# 1 hour
t0c43fb4a = 1 heure

# 8 hours
t63affd14 = 8 heures

# Save
t4d2d5d68 = Enregistrer

# Give access
te96c4c6e = Accorder l'accès

# Give access to {n} host | Give access to {n} hosts
t58ec7fe6 =
    { $n ->
        [one] Accorder l'accès à { $n } serveur
       *[other] Accorder l'accès à { $n } serveurs
    }

# Hosts
tcf9aefb4 = Serveurs

# To
t41f59644 = À

# For
t0f7e1b30 = Durée

# How
t644e442d = Mode

# In the background
t206da987 = En arrière-plan

# On a connection of its own, with no tab. Each command and its output are in AI activity.
t4353fb5e = Sur une connexion à part, sans onglet. Chaque commande et sa sortie sont dans Activité AI.

# Through a tab
tfe61838e = Via un onglet

# Typed into a tab to the host, in its shell, where you see it; a tab opens if none is. A password the host asks for there is yours to type.
ta797f7de = Saisies dans un onglet ouvert sur le serveur, dans son shell, sous vos yeux ; un onglet s'ouvre s'il n'y en a aucun. Un mot de passe que le serveur y demande, c'est à vous de le saisir.

# It may
t5c846351 = Il peut

# Run commands
t65b79874 = Exécuter des commandes

# and see what they print
tef4e221a = et voir ce qu'elles affichent

# Read files
te1736866 = Lire des fichiers

# list folders and read files, over SFTP
tf3b3e2e7 = lister les dossiers et lire les fichiers, via SFTP

# Write files
tc9796e43 = Écrire des fichiers

# over SFTP; where risky ones wait, every write waits for you
t2d9c8c34 = via SFTP ; là où les commandes risquées attendent, chaque écriture vous attend

# Read notes
t199095f4 = Lire des notes

# the notes about the host, but never a sensitive one
t422cccaf = les notes sur l'hôte, mais jamais une note sensible

# Add to notes
tb80fd9c4 = Compléter des notes

# a new note about the host, or more at the end of one; never changes what is there
tb972781e = une nouvelle note sur l'hôte, ou une suite à la fin d'une note ; ne change jamais ce qui s'y trouve

# Use snippets
t7dbb24e6 = Utiliser des extraits

# list the snippets offered for the host, and run one where it may run commands
t7b7c08af = lister les extraits proposés pour l'hôte, et en exécuter un là où il peut exécuter des commandes

# Commands
t971550f3 = Commandes

# Given to {client} already: {hosts}. Giving them again replaces what they had; to change one alone, click it under Hosts given.
tbe5d1d91 = Déjà accordés à { $client } : { $hosts }. Les accorder à nouveau remplace ce qu'ils avaient ; pour en changer un seul, cliquez dessus dans Serveurs accordés.

# It never sees a key, a password or a passphrase: a host that would ask for one is refused, and one whose key is not known yet waits for you to trust it. A host's output can carry words meant to steer an agent: give hosts to one you trust with them.
t37801a34 = Il ne voit jamais de clé, de mot de passe ni de phrase secrète : un serveur qui en demanderait est refusé, et un serveur dont la clé n'est pas encore connue attend que vous lui fassiez confiance. La sortie d'un serveur peut contenir des mots destinés à piloter un agent : n'accordez des serveurs qu'à un client à qui vous les confiez.

# {given} of {most} hosts on Free: take one back, or get Plus to give AI as many as you like.
td4cda0c4 = { $given } serveurs sur { $most } avec Free : retirez-en un, ou passez à Plus pour en accorder autant que vous voulez à l'AI.

# Subscribe
t006ab0a3 = S'abonner

# Buy Plus
tafc5ca81 = Acheter Plus

# When AI runs a command
tc94fc353 = Quand l'AI exécute une commande

# For hosts given from now on; each can be set apart in the table above. Every command is kept in AI activity, whichever this is.
t608375b2 = Pour les serveurs accordés à partir de maintenant ; chacun peut être réglé à part dans le tableau ci-dessus. Chaque commande est conservée dans Activité AI, quel que soit ce réglage.

# Risky: a command with any of these, a line each, waits for you
te371b0dd = Risqué : une commande contenant l'un de ces mots, un par ligne, vous attend

# The usual list
tcc58d242 = La liste habituelle

# Lines of the usual list this one does not have: a click puts one in where the cursor is in the list, or at its end.
t99899f7d = Lignes de la liste habituelle que celle-ci n’a pas : un clic en place une là où se trouve le curseur dans la liste, ou à la fin.

# Add them
t2ad0d606 = Les ajouter

# It runs at once where risky ones wait: no line of the list is in it.
t3bec247c = Là où les commandes risquées attendent, elle s’exécute aussitôt : aucune ligne de la liste ne s’y trouve.

# It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t8810b528 = La commande vous attend : shellwing ne peut pas savoir ce qu’elle exécute, son programme venant d’une variable, d’une autre commande ou d’un pipe.

# It waits for you: it has {words}, from the risky list.
tf2b709df = La commande vous attend : elle contient { $words }, de la liste des mots risqués.

# Kept on this computer, as plain text, in parts of {part} MB: what each command printed, its first 64 KB. When they are more than this, the oldest part goes. AI activity shows the last 1000, and clears them all.
tc60b799b = Gardée sur cet ordinateur, en texte clair, par parties de { $part } Mo : ce que chaque commande a affiché, ses 64 premiers Ko. Au-delà de cette taille, la partie la plus ancienne part. L’Activité AI montre les 1000 dernières, et les vide toutes.

# At least {least} MB: {mb} MB is kept until then.
t4a3240e4 = Au moins { $least } Mo : { $mb } Mo restent en attendant.

# sudo's password
t056c2757 = Mot de passe sudo

# An agent's command that needs sudo's password waits for you to type it, every time; it never sees it. Allowed, it may be kept for that agent on that host this long, at most {most} minutes; 0: never kept.
t1f477160 = Une commande d'un agent qui demande le mot de passe sudo attend que vous le saisissiez, à chaque fois ; l'agent ne le voit jamais. Autorisé, il peut être retenu pour cet agent sur cet hôte pendant cette durée, au plus { $most } minutes ; 0 : jamais retenu.

# minutes
tadbcc5ee = minutes

# unlock its windows
t7c69953e = déverrouiller ses fenêtres

# Confirm it is you to unlock shellwing.
t31ace1f1 = Confirmez que c'est bien vous pour déverrouiller shellwing.

# Checking…
t87f62cb7 = Vérification…

# Not confirmed: shellwing stays locked.
t1db04c44 = Non confirmé : shellwing reste verrouillé.

# That is not the password.
t06b4bdb7 = Ce n'est pas le mot de passe.

# Cannot confirm it is you: {e}
t0a90c137 = Impossible de confirmer que c'est vous : { $e }

# Windows Hello or your Windows password unlocks it.
tfe68d2e0 = Windows Hello ou votre mot de passe Windows le déverrouille.

# Touch ID or your Mac's password unlocks it.
tdd855245 = Touch ID ou le mot de passe de votre Mac le déverrouille.

# Your login password unlocks it.
t8eeb5228 = Votre mot de passe de connexion le déverrouille.

# Unlock
t9c799975 = Déverrouiller

# Quit shellwing
t8857c967 = Quitter shellwing

# shellwing is locked
t665c7b6c = shellwing est verrouillé

# Your login password
t2348e42c = Votre mot de passe de connexion

# shellwing is locked: unlock it in its main window.
tf4ae07e3 = shellwing est verrouillé : déverrouillez-le dans sa fenêtre principale.

# {what} is not in the App Store's shellwing.
t26a3e825 = { $what } n'est pas dans le shellwing de l'App Store.

# The local terminal
t3c0a6ff9 = Le terminal local

# Daylight
t29cc3b47 = Lumière du jour

# Paper
tfea8bfd9 = Papier

# Soft gray
t6d3b9d7c = Gris doux

# High contrast
tdc2a9fd1 = Contraste élevé

# Mist
td071b28c = Brume

# Sage
t5152348d = Sauge

# Lavender
t40f6ad0e = Lavande

# Sand
t3e40cd83 = Sable

# Dusk
t44655688 = Crépuscule

# Neutral
te9330778 = Neutre

# Graphite
tcc5f9dad = Graphite

# Midnight
tfc321421 = Minuit

# Slate
t9637e38e = Ardoise

# Dim
t35691dd9 = Tamisé

# Deep sea
t372a2e54 = Mer profonde

# Espresso
t77f4d515 = Espresso

# Forest
t953ca480 = Forêt

# Plum
t1d8d478b = Prune

# An edit of {remote} was not written back to the server; the file is kept as {path}.
t62769e5b = Une modification de { $remote } n'a pas été renvoyée au serveur ; le fichier est conservé sous { $path }.

# {n} edited file was not written back to the server; it is kept in Downloads: {files}. | {n} edited files were not written back to the server; they are kept in Downloads: {files}.
td8a345bd =
    { $n ->
        [one] { $n } fichier modifié n'a pas été renvoyé au serveur ; il est conservé dans Downloads : { $files }.
       *[other] { $n } fichiers modifiés n'ont pas été renvoyés au serveur ; ils sont conservés dans Downloads : { $files }.
    }

# no editor command
tbf2a5d3a = aucune commande d'éditeur

# no text editor found
t6256b3da = aucun éditeur de texte trouvé

# Name
t0fe07306 = Nom

# The connection ended.
tc85117e2 = La connexion s'est terminée.

# The connection ended while writing back.
t424caf2a = La connexion s'est terminée pendant le renvoi.

# Not connected.
tc9ec8929 = Non connecté.

# Cannot make a folder to edit in: {err}
t4d82727e = Impossible de créer un dossier de modification : { $err }

# the text editor
t91cdab0c = l'éditeur de texte

# Cannot start {who}: {e}
tc39185d1 = Impossible de lancer { $who } : { $e }

# Not connected: written back once it is.
t8345869d = Non connecté : renvoyé dès que la connexion revient.

# Not written back: {e}
t6b172035 = Non renvoyé : { $e }

# Cannot move it to Downloads: {e}
t33407575 = Impossible de le déplacer dans Downloads : { $e }

# not written back to the server: discard your changes?
t1adcdad0 = non renvoyé au serveur : abandonner vos modifications ?

# opening…
t185c4e41 = ouverture…

# in the editor; each save is written back
tcf8122af = dans l'éditeur ; chaque enregistrement est renvoyé

# written back at {t}
t4a0a44e2 = renvoyé à { $t }

# writing back…
ta2088cca = renvoi…

# changed on the server since you opened it
tf8056821 = modifié sur le serveur depuis son ouverture

# not on the server; moved to Downloads as {name}
tbc889b90 = absent du serveur ; déplacé dans Downloads sous le nom { $name }

# Open
t538b10e9 = Ouvrir

# Discard
t1e706c21 = Abandonner

# Keep in Downloads
t3052af2e = Garder dans Downloads

# Show
t29742e5c = Afficher

# Overwrite
t78ff0e92 = Écraser

# Retry
t8036af59 = Réessayer

# Upload
t826f7f7c = Téléverser

# Not deleted: {err}
t74196840 = Non supprimé : { $err }

# Edit in text editor
td8d39fb8 = Modifier dans l'éditeur de texte

# Edit in {editor}
te44cd57b = Modifier dans { $editor }

# Open with default app
t5ef80ec5 = Ouvrir avec l'application par défaut

# Download
t6964bb19 = Télécharger

# Download As…
t955e4fd1 = Télécharger sous…

# New folder…
t4f4860f1 = Nouveau dossier…

# Upload…
tb19d9b38 = Téléverser…

# Refresh
t0815aad4 = Actualiser

# Copy path
tf165cb2b = Copier le chemin

# Rename…
t8628af0d = Renommer…

# Delete…
t2fed07aa = Supprimer…

# link
t0ddb0669 = lien

# {percent}% · {rate}/s
td8a3a0d4 = { $percent } % · { $rate }/s

# starting…
t1a0ebe8f = démarrage…

# already there
te2f6c72d = déjà présent

# Merge
t8b725bc7 = Fusionner

# Replace
te4d54f63 = Remplacer

# Skip
tc197c7e2 = Ignorer

# done · {size}
t38ca2d3b = terminé · { $size }

# Files
te71d1b30 = Fichiers

# Home
t52f50eae = Dossier personnel

# New folder
t1926d127 = Nouveau dossier

# Rename {old}
t2a3708da = Renommer { $old }

# Enter to save · Esc to cancel
t9abaa44e = Enter pour enregistrer · Esc pour annuler

# Delete the folder {name} and everything in it?
t219d4be7 = Supprimer le dossier { $name } et tout son contenu ?

# Delete {name}?
t4397aaa4 = Supprimer { $name } ?

# Delete
t5797ea6a = Supprimer

# Opening SFTP…
t6c4d75a4 = Ouverture de SFTP…

# Loading…
tc4e2f181 = Chargement…

# Empty folder.
t56515154 = Dossier vide.

# Right-click a file or folder for its actions; drop files here to upload them.
t1377d961 = Clic droit sur un fichier ou un dossier pour ses actions ; déposez des fichiers ici pour les téléverser.

# Production
t89cb4f3a = Production

# A name is needed.
tad1c356c = Un nom est requis.

# Another group has this name.
tc0f2f206 = Un autre groupe porte ce nom.

# There is no config directory to save in.
t24dff34a = Il n'y a aucun dossier de configuration où enregistrer.

# This group cannot be found in hosts.toml.
tbc9872ca = Ce groupe est introuvable dans hosts.toml.

# New group
tb7b3f75a = Nouveau groupe

# Group in hosts.toml
tfc009326 = Groupe dans hosts.toml

# Not saved yet
t8662a2eb = Pas encore enregistré

# Same as the app
tf3e994b9 = Comme l'application

# Theme for its hosts
t9d045818 = Thème de ses serveurs

# None
t304ff7fb = Aucun

# Certificates from
te7ecc3f7 = Certificats de

# No hosts yet. Choose this group in a host's editor.
t73e08796 = Aucun serveur pour l'instant. Choisissez ce groupe dans l'éditeur d'un serveur.

# Choose the group in a host's editor to put the host in it.
t880fbefc = Choisissez le groupe dans l'éditeur d'un serveur pour y placer ce serveur.

# {n} host: {names} | {n} hosts: {names}
t79084a5c =
    { $n ->
        [one] { $n } serveur : { $names }
       *[other] { $n } serveurs : { $names }
    }

# Group
t0574902c = Groupe

# Color
te5b43cf8 = Couleur

# A host's own theme wins over its group's.
tad991bdd = Le thème propre d'un serveur l'emporte sur celui de son groupe.

# Its hosts sign in with a certificate from this organization on your shellwing server, good for a few hours. Its admins choose the accounts you may log in as.
t441237fe = Ses serveurs se connectent avec un certificat de cette organisation sur votre serveur shellwing, valable quelques heures. Ses administrateurs choisissent les comptes avec lesquels vous pouvez vous connecter.

# Delete {title}?
ta14ea5b3 = Supprimer { $title } ?

# Delete {title}? Its {n} host stay. | Delete {title}? Its {n} hosts stay.
t7eb2e426 =
    { $n ->
        [one] Supprimer { $title } ? Son serveur ({ $n }) est conservé.
       *[other] Supprimer { $title } ? Ses { $n } serveurs sont conservés.
    }

# Automatic
t616a6784 = Automatique

# Key file
t6ed7c612 = Fichier de clé

# Password
t2cc30838 = Mot de passe

# Agent only
t80e1a754 = Agent uniquement

# optional
t49c5d8f9 = facultatif

# 10.0.0.5 or host.example.com
t685963cf = 10.0.0.5 ou host.example.com

# your login name
t62d0236a = votre nom d'utilisateur

# a host here, an ssh alias, or user@host
tdcf5544b = un serveur d'ici, un alias ssh ou user@host

# Staging
tcb81d7c6 = Préproduction

# Search icons
t024abc2b = Rechercher une icône

# Another host has this name.
te27e50cd = Un autre serveur porte ce nom.

# No spaces.
t02933ecd = Pas d'espaces.

# Another host uses this.
t946bf8e8 = Un autre serveur l'utilise.

# An address is needed.
t140a0aeb = Une adresse est requise.

# 1 to 65535.
t1bbc0d91 = De 1 à 65535.

# Choose a key.
t6e8ece2a = Choisissez une clé.

# Seconds, 0 to 3600 (0: none).
tc0567af7 = Secondes, de 0 à 3600 (0 : aucun).

# A host cannot jump through itself.
t272071b9 = Un serveur ne peut pas passer par lui-même.

# Jump hosts or a command: one of them, not both.
t1a129586 = Des serveurs intermédiaires ou une commande : l'un ou l'autre, pas les deux.

# new key
t2aaac45a = nouvelle clé

# the vault is not open
t97a4b927 = le coffre n'est pas ouvert

# No key made: {e}
t4e14e42b = Aucune clé créée : { $e }

# A full path, such as /root/.ssh/id_ed25519.
ta80b048d = Un chemin complet, comme /root/.ssh/id_ed25519.

# Its passphrase
t279e8bbb = Sa phrase secrète

# That passphrase does not open it.
t05c6a9c1 = Cette phrase secrète ne l'ouvre pas.

# {path} is not an OpenSSH private key.
te16bf944 = { $path } n'est pas une clé privée OpenSSH.

# Not copied: {e}
t03370a6b = Non copiée : { $e }

# Waiting for the password…
tc4be2aeb = En attente du mot de passe…

# Add to the vault
t236cfbb2 = Ajouter au coffre

# Read as administrator
t44c7c72e = Lire en administrateur

# Key file, read as administrator
t023daf07 = Fichier de clé, lu en administrateur

# The system asks for an administrator's password, once. The key then goes into the vault as one of your own: from then on your vault keeps it, not the file's owner, and it syncs to your other devices.
tfd88dc14 = Le système demande une fois le mot de passe d'un administrateur. La clé va ensuite dans le coffre comme l'une des vôtres : dès lors votre coffre la garde, plus le propriétaire du fichier, et elle se synchronise avec vos autres appareils.

# This host cannot be found in hosts.toml.
ta0e18527 = Ce serveur est introuvable dans hosts.toml.

# You may connect to the hosts of {name}, not change them.
t90a5554d = Vous pouvez vous connecter aux serveurs de { $name }, pas les modifier.

# This host's collection is no longer synced here.
tdd3d6aa3 = La collection de ce serveur n'est plus synchronisée ici.

# {name} copy
t0d616a81 = copie de { $name }

# Choose
t73c66160 = Choisir

# Chosen here: the host is not asked which system it runs.
tcef39ba0 = Choisie ici : on ne demande pas au serveur quel système il exécute.

# Automatic: {system}
td31d5fc9 = Automatique : { $system }

# Seen on the host, which is asked again at most once a day.
tfafb596b = Indiqué par le serveur, qui est interrogé de nouveau au plus une fois par jour.

# The host would not say which system it runs. It is asked again at most once a day.
t65649443 = Le serveur n'a pas indiqué quel système il exécute. Il est interrogé de nouveau au plus une fois par jour.

# Shows the system the host runs, once it has connected.
t1cc0e6ad = Affiche le système du serveur, une fois qu'il s'est connecté.

# Icon
t68e6cb10 = Icône

# Change
ta1de2fdd = Modifier

# Systems
t39f411dd = Systèmes

# Cloud
tc0821b1e = Cloud

# Themes
tbf419633 = Thèmes

# No icon matches.
t23c804ac = Aucune icône ne correspond.

# host name
t8465975e = nom du serveur

# Reaches
t9a71395c = Atteint

# Key
tcd1ac90c = Clé

# Through
t2e38a41a = Via

# Forwards
t5567756b = Redirections

# It could not be read.
t54886f1b = Impossible de le lire.

# From ~/.ssh/config
t85f5968b = Depuis ~/.ssh/config

# Host from ~/.ssh/config
t6a7dc843 = Serveur de ~/.ssh/config

# shellwing reads this file but never writes to it. Edit it in your editor, or make a copy here to add a group, a theme, forwards or a saved password.
t509e342f = shellwing lit ce fichier mais n'y écrit jamais. Modifiez-le dans votre éditeur, ou faites-en une copie ici pour ajouter un groupe, un thème, des redirections ou un mot de passe enregistré.

# Open config file
t54ea8995 = Ouvrir le fichier de configuration

# Copy to my hosts
t72c32fa6 = Copier dans mes serveurs

# New host
t5c18d08d = Nouveau serveur

# Saved in hosts.toml
teae7befe = Enregistré dans hosts.toml

# Alias for the command line
ted5013c8 = Alias pour la ligne de commande

# Address
t700560f3 = Adresse

# User
te0a63e12 = Utilisateur

# Sign in
t744be623 = Authentification

# {name} · in the vault · {kind}
tbf1c044e = { $name } · dans le coffre · { $kind }

# Choose a key
t32d1fb40 = Choisir une clé

# {name}   in the vault · {kind}
ta6d50f9b = { $name }   dans le coffre · { $kind }

# Another key file…
t6f4497c1 = Autre fichier de clé…

# Key file as administrator…
t7c2b0195 = Fichier de clé en administrateur…

# + Generate a key for this host
ta1a39e38 = + Générer une clé pour ce serveur

# + Generate a key for {host}
t2065d130 = + Générer une clé pour { $host }

# the host
t39dac2c6 = le serveur

# {name} is new: {host} does not have it yet. Saving and installing signs in once another way (a password, say), then adds it.
t7ecf0d6d = { $name } est nouvelle : { $host } ne l'a pas encore. Enregistrer et installer se connecte une fois autrement (par mot de passe, par exemple), puis l'ajoute.

# Save and install on {host}
t1707b1d3 = Enregistrer et installer sur { $host }

# This key is in your own vault: the others with access to {name} cannot sign in with it. Choose a key file they have, a password, or the organization's certificates.
t123028f6 = Cette clé est dans votre propre coffre : les autres personnes ayant accès à { $name } ne peuvent pas se connecter avec. Choisissez un fichier de clé qu'elles ont, un mot de passe ou les certificats de l'organisation.

# Tries the agent, then your keys in ~/.ssh and the vault, then asks for a password, like ssh.
t786a9bff = Essaie l'agent, puis vos clés dans ~/.ssh et le coffre, puis demande un mot de passe, comme ssh.

# Kept in the vault: no passphrase to ask for.
t74ee0f69 = Conservée dans le coffre : aucune phrase secrète à demander.

# Passphrase: asked for when needed, and can be saved in the vault.
tbdfc0bf6 = Phrase secrète : demandée si nécessaire, et peut être enregistrée dans le coffre.

# Asked for when connecting, and can be saved in the vault.
ta6140863 = Demandé à la connexion, et peut être enregistré dans le coffre.

# Uses the keys in your ssh-agent.
t3a4ba988 = Utilise les clés de votre ssh-agent.

# {name} (from the group)
t5d454f47 = { $name } (du groupe)

# Same as the group
t046bf19d = Comme le groupe

# A certificate from the organization is tried first, before the way above.
t07c38387 = Un certificat de l'organisation est essayé d'abord, avant la méthode ci-dessus.

# + Add jump
t3f09cb93 = + Ajouter un rebond

# Route
td7d630be = Itinéraire

# Jump through, in order
tfc8a9b1f = Passer par, dans l'ordre

# Enter adds what you typed · Esc stops adding
ta13c2c20 = Enter ajoute ce que vous avez saisi · Esc arrête l'ajout

# Or through a command
t7ba76a07 = Ou par une commande

# Its input and output carry the connection, as ssh's ProxyCommand: %h, %p, %r and %n are the host, port, user and name. It runs on computers, not phones.
t011a46a2 = Son entrée et sa sortie portent la connexion, comme ProxyCommand de ssh : %h, %p, %r et %n sont le serveur, le port, l'utilisateur et le nom. Elle s'exécute sur les ordinateurs, pas sur les téléphones.

# + Add forward
tcfdf6ef4 = + Ajouter une redirection

# Port forwarding
tb033f949 = Redirection de port

# Set up every time this host connects.
t0d74aaf9 = Mise en place à chaque connexion de ce serveur.

# Sync
t89a71bba = Synchronisation

# Keep on this device only
t20b0191f = Garder sur cet appareil uniquement

# Not synced: other devices do not see this host.
t657130a6 = Non synchronisé : les autres appareils ne voient pas ce serveur.

# Synced with your other devices when sync is on.
tb80f1c8f = Synchronisé avec vos autres appareils quand la synchronisation est active.

# {n} (this host only)
tb6562d26 = { $n } (ce serveur uniquement)

# Organize
t6ddb17ec = Organisation

# My hosts
tcb6506f0 = Mes serveurs

# Saved in
tf3fe99c3 = Enregistré dans

# Everybody with access to the collection sees it, end-to-end encrypted.
t4152ce3a = Toutes les personnes ayant accès à la collection le voient, chiffré de bout en bout.

# Only you see it, on your devices.
t6f22a0a3 = Vous seul le voyez, sur vos appareils.

# Saving moves it from {from} to {to}: it is deleted for everybody with access to {from}.
t4c0827d7 = L'enregistrer le déplace de { $from } vers { $to } : il est supprimé pour toutes les personnes ayant accès à { $from }.

# Saving moves it from {from} to {to}.
taf4375c8 = L'enregistrer le déplace de { $from } vers { $to }.

# In the collection {name}: everybody with access to it sees it.
t98d877a2 = Dans la collection { $name } : toutes les personnes qui y ont accès le voient.

# Tags
t76bda0c0 = Étiquettes

# + New group…
t9d11ac85 = + Nouveau groupe…

# New group's name
t2e4cb82f = Nom du nouveau groupe

# Made when you save this host.
taf695c2c = Créé lorsque vous enregistrez ce serveur.

# Shown on the tab and the pane border
t090fc8f1 = Affichée sur l'onglet et la bordure du volet

# Favorite: listed first in the host list
t527b0c5e = Favori : listé en premier dans la liste des serveurs

# Terminal
t93c562d1 = Terminal

# Theme
t4eaf7c92 = Thème

# Run after connecting
t2b3c50ce = Exécuter après la connexion

# Typed into the shell once it is ready, after every connect and reconnect.
t2ac048fc = Saisi dans le shell dès qu'il est prêt, après chaque connexion et reconnexion.

# App setting
t4e528c40 = Réglage de l'application

# Ask
t7cfd61b2 = Demander

# Accept new
ta6e1de9b = Accepter les nouvelles

# Strict
t6d561894 = Strict

# Always
tad4bbd04 = Toujours

# Never
tb2ff2b29 = Jamais

# none
tada7afdb = aucun

# {s} s
te78896af = { $s } s

# Advanced
t60f3de7b = Avancé

# Unknown host key
t57114866 = Clé du serveur inconnue

# The app's setting is {app_key} now. A changed key is always refused.
t6669805b = Le réglage de l'application est actuellement { $app_key }. Une clé modifiée est toujours refusée.

# Session log
t54c8d181 = Journal de session

# Always: each session is logged to a file from its start. Never: not even when the app logs every session. The app logs {logs} now.
t9ccf92c6 = Toujours : chaque session est journalisée dans un fichier dès son début. Jamais : pas même quand l'application journalise toutes les sessions. L'application journalise actuellement { $logs }.

# every session
t4dbfb628 = toutes les sessions

# Keepalive
t3d5b35a9 = Maintien de connexion

# Seconds between checks; 0: none. Empty: the app's setting ({app_alive}).
t66f5835d = Secondes entre les vérifications ; 0 : aucune. Vide : le réglage de l'application ({ $app_alive }).

# Forward my agent to this host
t80664148 = Transférer mon agent vers ce serveur

# While you are connected, whoever is root on this host can sign in elsewhere with your keys too. Only for hosts you trust.
t741afb89 = Tant que vous êtes connecté, quiconque est root sur ce serveur peut aussi se connecter ailleurs avec vos clés. Uniquement pour les serveurs de confiance.

# From this host you could then git push or ssh further with the keys on this computer; they are never copied there.
t01f5f399 = Depuis ce serveur, vous pourriez alors faire git push ou ssh plus loin avec les clés de cet ordinateur ; elles n'y sont jamais copiées.

# X11 windows
td33b1f40 = Fenêtres X11

# As ~/.ssh/config
tff363503 = Comme ~/.ssh/config

# Untrusted
tb69519d9 = Non fiable

# Trusted
t102c70dc = Fiable

# Lets programs on the host open windows here, on an X server. Untrusted ones are kept from your other windows and keyboard; trusted ones are not, so only for hosts you trust.
t07477a92 = Permet aux programmes du serveur d'ouvrir des fenêtres ici, sur un serveur X. Les non fiables sont tenus à l'écart de vos autres fenêtres et du clavier ; les fiables non, donc seulement pour les serveurs de confiance.

# Some fields need a look.
teaa35f1a = Certains champs sont à vérifier.

# Delete {title} for everybody with access to {collection}?
t29fd2554 = Supprimer { $title } pour toutes les personnes ayant accès à { $collection } ?

# Delete {title} from hosts.toml?
t596a83da = Supprimer { $title } de hosts.toml ?

# Duplicate
tfc330336 = Dupliquer

# Save and connect
t83731197 = Enregistrer et se connecter

# Command palette
td54729b1 = Palette de commandes

# New tab
td3a5555a = Nouvel onglet

# Close the pane
tc4b0686e = Fermer le volet

# Split right
t7c661b21 = Diviser à droite

# Split down
t8ebf2909 = Diviser vers le bas

# Pane to the left
tbf1cdf5c = Volet de gauche

# Pane to the right
tddc060a9 = Volet de droite

# Pane above
t842141d6 = Volet du dessus

# Pane below
t46005f86 = Volet du dessous

# Next tab
tb7610e87 = Onglet suivant

# Previous tab
t2908a747 = Onglet précédent

# Go to tab 1–9
t412f3292 = Aller à l'onglet 1–9

# Every tab, by host
td3226d58 = Tous les onglets, par serveur

# Host list
t2c78c1d9 = Liste des serveurs

# Find in the pane
t9dcfe91c = Rechercher dans le volet

# Type in every pane
t5938c30b = Saisir dans tous les volets

# Settings
t4b058728 = Réglages

# Next theme
t9f747e2d = Thème suivant

# Previous theme
t4c4139ed = Thème précédent

# Quit
tc7b3d356 = Quitter

# Paste
tb34a0288 = Coller

# Larger text
t0acf4d25 = Texte plus grand

# Smaller text
t3c9ae792 = Texte plus petit

# Text at its set size
tfd1aa132 = Texte à la taille réglée

# Scroll up a page
t3904cd21 = Remonter d'une page

# Scroll down a page
t6cd6ecda = Descendre d'une page

# Back to the bottom
t8f497cc3 = Revenir en bas

# {key} alone is for typing: hold Cmd, Ctrl or Option with it.
ta81ce4ca = { $key } seule sert à la saisie : maintenez Cmd, Ctrl ou Option en même temps.

# {key} alone is for typing: hold Ctrl or Alt with it.
t834f7024 = { $key } seule sert à la saisie : maintenez Ctrl ou Alt en même temps.

# {key} belongs to the system: it never reaches Shellwing.
tcf75feb6 = { $key } est réservé au système et n'arrive jamais à Shellwing.

# {key} is {what}, which cannot be changed.
t01906ac3 = { $key } sert à « { $what } », qui ne peut pas être modifié.

# config.toml, [shortcuts]: no shortcut is named `{name}`.
t331b3467 = config.toml, [shortcuts] : aucun raccourci ne s'appelle `{ $name }`.

# config.toml, [shortcuts] {name}: `{key}`: {error}
tb915b010 = config.toml, [shortcuts] { $name } : `{ $key }` : { $error }

# config.toml, [shortcuts] {name}: {why}
t71adda1f = config.toml, [shortcuts] { $name } : { $why }

# config.toml, [shortcuts]: `{key}` is given to both {kept} and {lost}; {kept} keeps it.
te833da37 = config.toml, [shortcuts] : `{ $key }` est attribué à la fois à { $kept } et à { $lost } ; { $kept } le garde.

# config.toml, [shortcuts] {name}: `{key}` does not fit; only go_to_tab takes `digit` (1 to 9), and it takes nothing else.
ta357f31b = config.toml, [shortcuts] { $name } : `{ $key }` ne convient pas ; seul go_to_tab accepte `digit` (1 à 9), et il n'accepte rien d'autre.

# Import
t573e0af4 = Importer

# No hosts in it.
tbb05fee9 = Il ne contient aucun serveur.

# Looking for other SSH apps…
tb71f4415 = Recherche d'autres applis SSH…

# No other SSH app with hosts was found here.
tecba4271 = Aucune autre appli SSH avec des serveurs n'a été trouvée ici.

# Import hosts
t956d1e67 = Importer des serveurs

# Found on this computer
td811df9d = Trouvé sur cet ordinateur

# Or a file another app exported
t9e7f0266 = Ou un fichier exporté par une autre appli

# Choose a file or folder…
t379a2c2c = Choisir un fichier ou un dossier…

# PuTTY or KiTTY .reg, MobaXterm .mxtsessions, SecureCRT's XML or Sessions folder, Xshell .xts or Sessions folder, Tabby's config.yaml, an ssh config, or CSV with a header.
tf846074b = .reg de PuTTY ou KiTTY, .mxtsessions de MobaXterm, XML ou dossier Sessions de SecureCRT, .xts ou dossier Sessions de Xshell, config.yaml de Tabby, une config ssh, ou un CSV avec en-tête.

# Passwords are not imported: a host asks for its own the first time, and offers to keep it in the vault.
t1b7a0685 = Les mots de passe ne sont pas importés : chaque serveur demande le sien la première fois et propose de le garder dans le coffre.

# Import from {app}
tb591e273 = Importer depuis { $app }

# {n} host checked, of {total}. | {n} hosts checked, of {total}.
t18f6360c =
    { $n ->
        [one] { $n } serveur coché sur { $total }.
       *[other] { $n } serveurs cochés sur { $total }.
    }

# {was} here is another host: named apart.
t3dd0ab4e = Un autre serveur s'appelle déjà { $was } ici : renommé.

# Already here as {name}.
t536acaec = Déjà ici sous le nom { $name }.

# Added: other hosts go through it.
te8d2ba16 = Ajouté : d'autres serveurs passent par lui.

# No group
t2721e1c1 = Sans groupe

# {n} left out | {n} left out
t1e072c4b =
    { $n ->
        [one] { $n } laissé de côté
       *[other] { $n } laissés de côté
    }

# This is not a file hosts can be imported from.
tad56c9e9 = Impossible d'importer des serveurs depuis ce fichier.

# {app} keeps this file encrypted, so it cannot be read here.
t63a77bb5 = { $app } garde ce fichier chiffré : il ne peut pas être lu ici.

# Cannot read it: {e}
t4fd94e68 = Lecture impossible : { $e }

# Its key is PuTTY's .ppk: convert it with puttygen (OpenSSH format) to sign in with it.
t484769a7 = Sa clé est un .ppk de PuTTY : convertissez-la avec puttygen (format OpenSSH) pour vous connecter avec.

# Its key {name} is in {app}'s own store: export it there, then add it under Keys.
t09682d64 = Sa clé { $name } est dans le magasin propre à { $app } : exportez-la là-bas, puis ajoutez-la dans Clés.

# Its jump host {name} is not among the hosts: left out.
t00d9e5b4 = Son serveur de rebond { $name } n'est pas parmi les serveurs : laissé de côté.

# {name}: not SSH ({protocol})
te0c47344 = { $name } : pas SSH ({ $protocol })

# {name}: no address
t9f701d25 = { $name } : pas d'adresse

# Reading…
t6aad8485 = Lecture…

# Back
tc2954bc2 = Retour

# Import {n} host | Import {n} hosts
t040b2da6 =
    { $n ->
        [one] Importer { $n } serveur
       *[other] Importer { $n } serveurs
    }

# Hide the password
te44ecfcb = Masquer le mot de passe

# Show the password
t6d746fd8 = Afficher le mot de passe

# Not read: the password was not given.
tf6b727a9 = Non lu : le mot de passe n'a pas été donné.

# Not read: the system did not allow it.
t0def7028 = Non lu : le système ne l'a pas permis.

# This system cannot ask for an administrator's password.
t8f851e9c = Ce système ne peut pas demander le mot de passe d'un administrateur.

# Not read: {why}
t9133669c = Non lu : { $why }

# Ed25519 (recommended)
t7294b934 = Ed25519 (recommandé)

# A name, to tell your keys apart
t6c2bbece = Un nom, pour distinguer vos clés

# Copied the public key.
t66ef7116 = Clé publique copiée.

# Not renamed: {e}
t836adf69 = Non renommée : { $e }

# Servers that have its public key will not let it in from here any more, from any of your devices.
tf9cc53bc = Les serveurs qui ont sa clé publique ne l'accepteront plus depuis ici, depuis aucun de vos appareils.

# {hosts} sign in with it: they will try the other ways (the agent, ~/.ssh, a password) instead. Servers that have its public key keep it until you remove it there.
t20cb489a = { $hosts } se connectent avec elle : ils essaieront plutôt les autres moyens (l'agent, ~/.ssh, un mot de passe). Les serveurs qui ont sa clé publique la conservent jusqu'à ce que vous l'y retiriez.

# Deleted {name}.
t0c7abd07 = { $name } supprimée.

# Not deleted: {e}
t12e9b880 = Non supprimée : { $e }

# The two passphrases differ.
teb0402b1 = Les deux phrases secrètes diffèrent.

# the key is not in the vault
t7ab0b044 = la clé n'est pas dans le coffre

# the key does not read
t25447ed3 = la clé est illisible

# Written to {path} and its .pub.
td30d7d74 = Écrite dans { $path } et son .pub.

# Not written: {e}
t3ccd278a = Non écrite : { $e }

# Cannot read {path}: {e}
t7b24cd24 = Impossible de lire { $path } : { $e }

# Saved the passphrase of {file_name}: it is not asked for again.
t181d393f = Phrase secrète de { $file_name } enregistrée : elle ne sera plus demandée.

# Not saved: {e}
ta9354472 = Non enregistrée : { $e }

# {name} is in the vault now, and syncs to your other devices.
td3d8b162 = { $name } est maintenant dans le coffre et se synchronise avec vos autres appareils.

# {name} is in the ssh-agent now, until it stops.
tf6d081d4 = { $name } est maintenant dans le ssh-agent, jusqu'à son arrêt.

# Not added: {e}
t6ff07db9 = Non ajoutée : { $e }

# {name} is out of the ssh-agent.
t5ed55b5e = { $name } est retirée du ssh-agent.

# Not removed: {e}
t7b4feb23 = Non retirée : { $e }

# The key is not in the vault.
t16ca2ffe = La clé n'est pas dans le coffre.

# Forgot the passphrase of {path}: it is asked for again.
t4b242af5 = Phrase secrète de { $path } oubliée : elle sera de nouveau demandée.

# Not forgotten: {e}
t0e3fb3a1 = Non oubliée : { $e }

# not used by a host yet
t7a67a5ad = pas encore utilisée par un serveur

# used by {one}
tefe52e8f = utilisée par { $one }

# used by {a}, {b}
t72e17f0a = utilisée par { $a }, { $b }

# used by {n} host | used by {n} hosts
tb629858a =
    { $n ->
        [one] utilisée par { $n } serveur
       *[other] utilisée par { $n } serveurs
    }

# Copy public key
tccf653ee = Copier la clé publique

# Install on…
t0dfc84df = Installer sur…

# no passphrase
ta9025922 = aucune phrase secrète

# passphrase saved in the vault
t2c083e8e = phrase secrète enregistrée dans le coffre

# passphrase
t643fc8a5 = phrase secrète

# also in the vault
t867e5d66 = aussi dans le coffre

# the same key as {path}
t0e1c7d80 = la même clé que { $path }

# the same key as {name} in the vault
tdfa4ba60 = la même clé que { $name } dans le coffre

# only in the agent
t3c2bc198 = uniquement dans l'agent

# the agent's key
t7e7cc13c = la clé de l'agent

# (no comment)
t786863d8 = (sans commentaire)

# Export to file…
t7b929ace = Exporter vers un fichier…

# A passphrase, or none
t79f95085 = Une phrase secrète, ou aucune

# The passphrase again
tc3b3d2cc = La phrase secrète, de nouveau

# Remove from ssh-agent
td745f8e9 = Retirer du ssh-agent

# Add to ssh-agent
t44341cdb = Ajouter au ssh-agent

# Copy to vault
t7ac5f049 = Copier dans le coffre

# Save its passphrase…
tf91e6d9a = Enregistrer sa phrase secrète…

# Forget its saved passphrase
tc70cfa3b = Oublier sa phrase secrète enregistrée

# Generate a key
t1824e4f6 = Générer une clé

# Only for you, to tell your keys apart.
te5c40fac = Pour vous uniquement, pour distinguer vos clés.

# Type
td155d06d = Type

# Ed25519 is short, fast and taken by OpenSSH 6.5 and later. RSA for very old servers.
t4146388b = Ed25519 est court, rapide et accepté par OpenSSH 6.5 et versions ultérieures. RSA pour les très anciens serveurs.

# Comment
t984f9ffe = Commentaire

# Written at the end of the public key: what a server's authorized_keys shows.
t2a1f71fd = Écrit à la fin de la clé publique : ce qu'affiche le fichier authorized_keys d'un serveur.

# Kept in the vault, encrypted, and synced to your other devices, so it needs no passphrase. To use it with ssh or git too, export it to a file, with a passphrase if you like.
t504dc243 = Conservée dans le coffre, chiffrée et synchronisée avec vos autres appareils, elle n'a donc pas besoin de phrase secrète. Pour l'utiliser aussi avec ssh ou git, exportez-la dans un fichier, avec une phrase secrète si vous le souhaitez.

# Generating…
t12235a6b = Génération…

# Generate
tc75562b2 = Générer

# {name} is ready
t17060a6b = { $name } est prête

# A server lets this key in once its public key is in the server's ~/.ssh/authorized_keys. Install it on a host from here, or copy it into a web console (GitHub, GitLab, a cloud provider).
tb989d6aa = Un serveur accepte cette clé dès que sa clé publique figure dans le fichier ~/.ssh/authorized_keys du serveur. Installez-la sur un serveur d'ici, ou copiez-la dans une console web (GitHub, GitLab, un fournisseur cloud).

# Public key
t9981f45f = Clé publique

# Done
t8dd31791 = Terminé

# Install on a host…
ta8313af0 = Installer sur un serveur…

# Import a key file as administrator
t74d1b96b = Importer un fichier de clé en administrateur

# Rename the key
t2c552c07 = Renommer la clé

# Rename
tc80631f3 = Renommer

# Export {name}
t78124df8 = Exporter { $name }

# Written as an OpenSSH key file, for ssh, git and other tools, with its .pub beside it. A passphrase locks the file; the key in the vault stays as it is.
teb4d5edb = Écrite sous forme de fichier de clé OpenSSH, pour ssh, git et d'autres outils, avec son .pub à côté. Une phrase secrète verrouille le fichier ; la clé du coffre reste inchangée.

# Passphrase
t191a2dc5 = Phrase secrète

# Again
t58fb56ef = Confirmation

# Choose where…
t65990425 = Choisir l'emplacement…

# Unlock {path}
ta8940d72 = Déverrouiller { $path }

# This key file has a passphrase. Type it to copy the key into the vault, where it needs none; the file stays as it is.
tc1aba63d = Ce fichier de clé a une phrase secrète. Saisissez-la pour copier la clé dans le coffre, où elle n'en a pas besoin ; le fichier reste inchangé.

# This key file has a passphrase. Type it to hand the key to the ssh-agent; the file stays as it is.
td51093f3 = Ce fichier de clé a une phrase secrète. Saisissez-la pour confier la clé au ssh-agent ; le fichier reste inchangé.

# Save the passphrase of {path}
ta6e38b23 = Enregistrer la phrase secrète de { $path }

# Kept in the vault, encrypted, and synced: shellwing then signs in with this key without asking, here and on your other devices.
tf45d84f1 = Conservée dans le coffre, chiffrée et synchronisée : shellwing se connecte alors avec cette clé sans demander, ici et sur vos autres appareils.

# Asking the agent…
tabb2eee4 = Interrogation de l'agent…

# No agent, or it holds no keys.
tcad7e01e = Aucun agent, ou il ne contient aucune clé.

# Keys
t602b32ed = Clés

# Import key file…
t68acce01 = Importer un fichier de clé…

# As administrator…
t51b1ff28 = En administrateur…

# Generate key…
t0d000853 = Générer une clé…

# Keys for signing in to servers. Keys you generate or import here are kept in the vault, encrypted, and sync to your other devices.
t9da1da72 = Clés pour se connecter aux serveurs. Les clés générées ou importées ici sont conservées dans le coffre, chiffrées, et se synchronisent avec vos autres appareils.

# The vault cannot be read: {p}
t650c9448 = Le coffre est illisible : { $p }

# In the vault
ta13ebcfd = Dans le coffre

# synced · used only by shellwing
t0714e99d = synchronisées · utilisées uniquement par shellwing

# None yet: generate one, or copy one of your key files here.
t95a0c0ba = Aucune pour l'instant : générez-en une, ou copiez ici l'un de vos fichiers de clé.

# In ~/.ssh
t6420c141 = Dans ~/.ssh

# key files on this computer, shared with ssh and git
t77dbc96f = fichiers de clé sur cet ordinateur, partagés avec ssh et git

# No key files.
t4c7991a8 = Aucun fichier de clé.

# In ssh-agent
t98288f7c = Dans ssh-agent

# offered first when connecting
tc83ab408 = proposées en premier à la connexion

# Hosts set to Automatic try the agent, then ~/.ssh, then the vault, then ask for a password.
t0d28103e = Les serveurs réglés sur Automatique essaient l'agent, puis ~/.ssh, puis le coffre, puis demandent un mot de passe.

# Find a host, or type one to find hashed lines
te7877ac6 = Cherchez un serveur, ou saisissez-en un pour trouver les lignes hachées

# Cannot read known_hosts: {e}
t57b65f0a = Impossible de lire known_hosts : { $e }

# Removed line {line}: the next connection to it asks about its key. The file as it was is known_hosts.old.
tcea0bcc6 = Ligne { $line } retirée : la prochaine connexion à ce serveur demandera quoi faire de sa clé. Le fichier d'origine est known_hosts.old.

# No hosts yet: each one you trust is added here.
t72b46d71 = Aucun serveur pour l'instant : chaque serveur que vous approuvez est ajouté ici.

# None matches.
tc9b5b29c = Aucun résultat.

# a hashed name
t87a3980c = un nom haché

# {typed} (hashed)
t63339ce3 = { $typed } (haché)

# {names} and {hashed} hashed
ta6fa2480 = { $names } et { $hashed } hachés

# revoked
tb4e706f5 = révoquée

# certificate authority
t5299ff65 = autorité de certification

# {fingerprint} · line {line}
t25339948 = { $fingerprint } · ligne { $line }

# Known hosts
tc951355f = Serveurs connus

# Open known_hosts
t61ed7186 = Ouvrir known_hosts

# The servers you trust, and their keys, from {path}: the same file ssh reads. A server showing another key is refused, and its pane says what changed. Removing one makes the next connection ask about it again.
tfb280692 = Les serveurs que vous approuvez, et leurs clés, depuis { $path } : le même fichier que lit ssh. Un serveur qui présente une autre clé est refusé, et son volet indique ce qui a changé. En retirer un fait que la prochaine connexion pose de nouveau la question.

# {n} key | {n} keys
tc219ff12 =
    { $n ->
        [one] { $n } clé
       *[other] { $n } clés
    }

# Snippet library
t1212f75d = Bibliothèque d'extraits

# Its tool (PostgreSQL)
tff6e50ee = Son outil (PostgreSQL)

# Its task (Backup)
t301e1817 = Sa tâche (Sauvegarde)

# Both (PostgreSQL · Backup)
t116d70a6 = Les deux (PostgreSQL · Sauvegarde)

# Find a command: a tool, a task, a word…
tc13a8368 = Cherchez une commande : un outil, une tâche, un mot…

# The vault is locked: unlock it in the main window.
te327c98e = Le coffre est verrouillé : déverrouillez-le dans la fenêtre principale.

# {n} snippet added: run it from the palette. | {n} snippets added: run them from the palette.
t10cc86d5 =
    { $n ->
        [one] { $n } extrait ajouté : exécutez-le depuis la palette.
       *[other] { $n } extraits ajoutés : exécutez-les depuis la palette.
    }

# Every task
t27417099 = Toutes les tâches

# Not added yet
t18e34a9e = Pas encore ajoutées

# Every tool
t72ff8f76 = Tous les outils

# Added
tb35c3185 = Ajoutées

# Nothing here: try other words, or every task.
ta46c06a7 = Rien ici : essayez d'autres mots, ou toutes les tâches.

# Pick the {n} not added yet | Pick all {n} not added yet
tb7c21d1f =
    { $n ->
        [one] Sélectionner la { $n } pas encore ajoutée
       *[other] Sélectionner les { $n } pas encore ajoutées
    }

# Pick the {n} shown | Pick all {n} shown
tbaef77d7 =
    { $n ->
        [one] Sélectionner la { $n } affichée
       *[other] Sélectionner les { $n } affichées
    }

# Makes changes
te471188d = Apporte des changements

# Added ✓
t27d1ed36 = Ajoutée ✓

# Added ×{n}
t9e411fdf = Ajoutée ×{ $n }

# Click a command to see it, and adjust it before adding. Tick those to add.
t72e679a1 = Cliquez sur une commande pour la voir et l'ajuster avant de l'ajouter. Cochez celles à ajouter.

# Docs ↗
tffd1857b = Documentation ↗

# Options
t353e0d45 = Options

# Run with sudo
tf1d67ebb = Exécuter avec sudo

# it needs root
t992a8383 = nécessite root

# Runs
t9a5f395b = Exécution

# On the host
t1842b6cb = Sur le serveur

# In a Docker container: asks which
te04a8531 = Dans un conteneur Docker : demande lequel

# The files it reads or writes are the container's.
t33082a7c = Les fichiers qu'elle lit ou écrit sont ceux du conteneur.

# None: it asks, or goes without
tfc99399b = Aucun : demande le mot de passe, ou s'en passe

# It reads {var}: give it an environment that has it.
t1a1c7252 = Elle lit { $var } : donnez-lui un environnement qui la contient.

# has {var}
t4d81af7a = contient { $var }

# None yet: add one in Settings › Environments.
t769ef9f6 = Aucun pour l'instant : ajoutez-en un dans Réglages › Environnements.

# Asked when it runs: {names}. Once added, it is yours: edit it in its window.
tfc64bf52 = Demandé à l'exécution : { $names }. Une fois ajoutée, elle est à vous : modifiez-la dans sa fenêtre.

# It makes changes: added, it is typed and waits for you to press Enter.
t4d1e2e14 = Elle apporte des changements : une fois ajoutée, elle est seulement saisie et attend que vous appuyiez sur Enter.

# In your snippets once. | In your snippets {n} times.
t028f555a =
    { $n ->
        [one] { $n } fois dans vos extraits.
       *[other] { $n } fois dans vos extraits.
    }

# {n} picked | {n} picked
tf375b5ad =
    { $n ->
        [one] { $n } sélectionnée
       *[other] { $n } sélectionnées
    }

# Tick the commands to add; each becomes a snippet of your own.
t71ce4a51 = Cochez les commandes à ajouter ; chacune devient un extrait à vous.

# Add {n} to my snippets | Add {n} to my snippets
t9489b24d =
    { $n ->
        [one] Ajouter { $n } à mes extraits
       *[other] Ajouter { $n } à mes extraits
    }

# Add to my snippets
tacccc61d = Ajouter à mes extraits

# File under
t7be2ad59 = Classer sous

# No config directory to save to.
ta5f37ee4 = Aucun dossier de configuration où enregistrer.

# Theme `{want}` not found; using the default.
t1cda442a = Thème `{ $want }` introuvable ; thème par défaut utilisé.

# {host} sets its own theme in hosts.toml; change it there.
tec1b7d01 = { $host } définit son propre thème dans hosts.toml ; modifiez-le là.

# Theme `{id}` not found.
tbae3cb18 = Thème `{ $id }` introuvable.

# Blue and slate
t35054fdd = Bleu et ardoise

# Purple and pink
t6bae17ce = Violet et rose

# Green and teal
tfc91f0a1 = Vert et sarcelle

# Warm
t04a11b58 = Chaud

# Gradient
t993c73c5 = Dégradé

# Gradient, light
td685ec1b = Dégradé, clair

# Light, cool
tf5e42e16 = Clair, froid

# Light, warm
tdd571ace = Clair, chaud

# Your themes
tb2e83d5c = Vos thèmes

# About shellwing
t884dc61f = À propos de shellwing

# Settings…
t64d0d0b4 = Réglages…

# Services
t63b30055 = Services

# Hide shellwing
t0b646e04 = Masquer shellwing

# Hide Others
tb1ea29d0 = Masquer les autres

# Show All
ta23c130f = Tout afficher

# Edit
tc2c76cb1 = Modifier

# Cut
t58e25863 = Couper

# Select All
tcd7e3b12 = Tout sélectionner

# Window
te78631fd = Fenêtre

# Minimize
tf0ffec5d = Placer dans le Dock

# Zoom
t62399752 = Zoom

# Help
tb89df01a = Aide

# shellwing Website
t2900a847 = Site web de shellwing

# Image from {host}
t4b45629c = Image de { $host }

# Loading the image…
t457184d7 = Chargement de l'image…

# Image not synced yet
tf2f8e6ad = Image pas encore synchronisée

# The image cannot be shown
teac0ac18 = L'image ne peut pas être affichée

# The pasted image
t10124f90 = L'image collée

# {name} is too large to be an image here.
t6bd6209b = { $name } est trop gros pour être une image ici.

# {name} cannot be read: {e}
teff3eb8d = Impossible de lire { $name } : { $e }

# {name} is not an image that can be read.
t53d0e31f = { $name } n'est pas une image lisible.

# {name} is too large an image ({width} × {height}).
tad4a609d = { $name } est une image trop grande ({ $width } × { $height }).

# {host} is on a private network: its image was not downloaded.
tf2d8cf64 = { $host } est sur un réseau privé : son image n'a pas été téléchargée.

# {name} could not be downloaded: {e}
t66ad539b = Impossible de télécharger { $name } : { $e }

# New note
t788c7123 = Nouvelle note

# Title
t24d471a9 = Titre

# No category
t44662d06 = Sans catégorie

# Write here; Markdown shows as you type.
t117b6c23 = Écrivez ici ; le Markdown s'affiche à la frappe.

# Copy Image
tf77eb889 = Copier l'image

# Save Image As…
t4504c6b5 = Enregistrer l'image sous…

# It is not in the vault any more.
td11af590 = Il n'est plus dans le coffre.

# Images show in Markdown notes; this note is plain text.
tb31ba949 = Les images s'affichent dans les notes Markdown ; cette note est en texte brut.

# Images go in while the note is edited.
t6f2c9191 = Les images s'ajoutent pendant que la note est modifiée.

# shellwing downloads them from {hosts}, which learn your address. They are then kept in the vault, encrypted, and the links in the note are replaced.
t4f35c5e2 = shellwing les télécharge depuis { $hosts }, qui apprennent votre adresse. Elles sont ensuite gardées dans le coffre, chiffrées, et les liens de la note sont remplacés.

# Some come over plain http: they could be altered on the way.
tfe0055bd = Certaines arrivent en http simple : elles pourraient être modifiées en chemin.

# Download the note's image from the web? | Download the note's {n} images from the web?
t81c8cf06 =
    { $n ->
        [one] Télécharger l'image de la note depuis le web ?
       *[other] Télécharger les { $n } images de la note depuis le web ?
    }

# Export
te86349d3 = Exporter

# Export the note?
t3fc8daf1 = Exporter la note ?

# The note and its images are written as files, not encrypted: anyone who can read the folder can read them.
t599b6331 = La note et ses images sont écrites comme fichiers, non chiffrés : quiconque peut lire le dossier peut les lire.

# Exported without an image not synced yet. | Exported without {n} images not synced yet.
t9b7fcb65 =
    { $n ->
        [one] Exportée sans une image pas encore synchronisée.
       *[other] Exportée sans { $n } images pas encore synchronisées.
    }

# Not exported: {e}
t9d93dffa = Non exportée : { $e }

# Insert
t0f317948 = Insérer

# this note
t4545c373 = cette note

# It goes from the vault, and from your other devices once they sync.
t3c6666da = Il est retiré du coffre, et de vos autres appareils dès leur synchronisation.

# The vault's passphrase
tb66334ea = Phrase secrète du coffre

# Wrong passphrase.
t2ebec270 = Phrase secrète incorrecte.

# For a host ▾
tfa622581 = Pour un serveur ▾

# No hosts yet.
t71734b03 = Aucun serveur pour l'instant.

# Saving…
tbd79b37d = Enregistrement…

# Saved
t8a6979e4 = Enregistrés

# Plain text
tb7fc0ade = Texte brut

# Preview
tfdda4cf7 = Aperçu

# Sensitive
tf603feef = Sensible

# Show to AI
t2c763301 = Visible par l'AI

# Download Image | Download {n} Images
t2594894c =
    { $n ->
        [one] Télécharger l'image
       *[other] Télécharger { $n } images
    }

# Export…
tc8865b2d = Exporter…

# Sensitive: its text shows once it is you.
tb81fab1b = Sensible : son texte s'affiche une fois confirmé que c'est vous.

# Show the text
t0ff690fe = Afficher le texte

# Confirm it is you in the system's prompt…
t3ab56316 = Confirmez que c'est vous dans la fenêtre du système…

# No passphrase guards the vault, so anyone at this device can show it.
t41e36c52 = Aucune phrase secrète ne protège le coffre : toute personne devant cet appareil peut l'afficher.

# Insert into {pane}
t3d5eaffc = Insérer dans { $pane }

# No shell to insert into
t825e7370 = Aucun shell où insérer

# Insert Image…
t012e861b = Insérer une image…

# Copy as Markdown
t944799cd = Copier en Markdown

# Turn into
t10726570 = Transformer en

# Text
t3e142d5e = Texte

# Heading 1
ta590c41a = Titre 1

# Heading 2
ta490c287 = Titre 2

# Heading 3
ta390c0f4 = Titre 3

# Bulleted list
t1721be78 = Liste à puces

# Numbered list
t910847bb = Liste numérotée

# To-do
t082e6fd6 = Tâche

# Quote
t5abe5677 = Citation

# Callout
t10591ec3 = Encadré

# Code block
t3026e515 = Bloc de code

# Insert row above
t2f1931cd = Insérer une ligne au-dessus

# Insert row below
t870e8f41 = Insérer une ligne en dessous

# Duplicate row
te898fcce = Dupliquer la ligne

# Insert column left
tb49d3fc3 = Insérer une colonne à gauche

# Insert column right
t60f12dcc = Insérer une colonne à droite

# Align left
tbdd22217 = Aligner à gauche

# Align center
t76127b0f = Centrer

# Align right
t1a76ce88 = Aligner à droite

# Grid style
t531d1674 = Style grille

# Striped style
t10b52f0d = Style rayé

# Header style
te7eb6c45 = Style en-tête

# Minimal style
t70f1e7d5 = Style minimal

# Delete row
t33de1b52 = Supprimer la ligne

# Delete column
tea682d34 = Supprimer la colonne

# Delete table
t29ccb392 = Supprimer le tableau

# Untitled note
t4ce277c4 = Note sans titre

# Recent
t50e888fe = Récents

# Snippets
t648fcbf7 = Extraits

# Environments
t273b1ccb = Environnements

# Config files
t16261310 = Fichiers de configuration

# Notes
t0ff01b6a = Notes

# Actions
te65fb504 = Actions

# Find a host, or type user@host
t18f005c7 = Cherchez un serveur, ou saisissez user@host

# Find a saved password or passphrase
t8452d3bc = Cherchez un mot de passe ou une phrase secrète enregistrés

# Find a theme
ta5e61028 = Cherchez un thème

# Connect
tdb89a899 = Se connecter

# Connect to {typed}
t51c5c888 = Se connecter à { $typed }

# a new address; a Host block in ~/.ssh/config applies
t69b58e6c = une nouvelle adresse ; un bloc Host de ~/.ssh/config s'applique

# {n} more in the snippet library… | {n} more in the snippet library…
t51d15edf =
    { $n ->
        [one] { $n } de plus dans la bibliothèque d'extraits…
       *[other] { $n } de plus dans la bibliothèque d'extraits…
    }

# Enter again to forget
t850e9777 = Enter de nouveau pour oublier

# Nothing matches.
tf8e003c3 = Aucun résultat.

# ↑↓ move   Tab next group   Enter go to   {new_tab} new tab   Esc close   type > for actions only
tb494b680 = ↑↓ déplacer   Tab groupe suivant   Enter y aller   { $new_tab } nouvel onglet   Esc fermer   saisissez > pour les actions uniquement

# ↑↓ preview   Enter keep   Esc go back
t60259b3c = ↑↓ aperçu   Enter garder   Esc revenir

# ↑↓ move   Enter twice forget   Esc close   secrets are never shown
tbc202ae0 = ↑↓ déplacer   Enter deux fois oublier   Esc fermer   les secrets ne sont jamais affichés

# Enter copies   Esc close
t39061ccf = Enter copie   Esc ferme

# Enter answers   Esc cancels
tbfdc091c = Enter répond   Esc annule

# ↑↓ move   Enter choose   Esc cancel
te39c67c2 = ↑↓ déplacer   Enter choisir   Esc annuler

# Find hosts
t1f19b271 = Cherchez des serveurs

# sudo password
t6f1147fd = Mot de passe sudo

# Run on hosts
t20ee87e4 = Exécuter sur des serveurs

# Choose at least one host.
t98a361a0 = Choisissez au moins un serveur.

# Type a command or a script first.
tc08b2b46 = Saisissez d'abord une commande ou un script.

# The script is larger than {kb} KB.
t3c583c57 = Le script dépasse { $kb } Ko.

# none chosen
t23b63bc7 = aucun choisi

# {picked} of {all}
tb6c0f13d = { $picked } sur { $all }

# No hosts yet: add one in the host list.
tb1cb1380 = Aucun serveur pour l'instant : ajoutez-en un dans la liste des serveurs.

# chosen
t88efc3c3 = choisi

# from #!
te59619bf = d'après #!

# default
t933b5bde = par défaut

# Command or script
t9263b49e = Commande ou script

# Open file…
teb1476db = Ouvrir un fichier…

# From a snippet…
t5b2e9f81 = Depuis un extrait…

# From the first line
t4eea1d86 = D'après la première ligne

# No snippets yet.
ta1f34f58 = Aucun extrait pour l'instant.

# At most
tc4220f87 = Au plus

# at once
t73078e59 = à la fois

# Give up after
t72dfc173 = Abandonner après

# seconds
t66b6cdea = secondes

# One host first, the rest when you say
t2dc320ca = Un serveur d'abord, les autres quand vous le dites

# Cmd+Enter runs
tc5c50a00 = Cmd+Enter exécute

# Ctrl+Enter runs
t1e0dc7f1 = Ctrl+Enter exécute

# Run
t8d57e66a = Exécuter

# Run on {n} host | Run on {n} hosts
t9f3562b2 =
    { $n ->
        [one] Exécuter sur { $n } serveur
       *[other] Exécuter sur { $n } serveurs
    }

# Run it on {first} first, then the other {n}?
tdeeed76d = L'exécuter d'abord sur { $first }, puis sur les { $n } autres ?

# Run it on {n} host? | Run it on {n} hosts?
t15434ee6 =
    { $n ->
        [one] L'exécuter sur { $n } serveur ?
       *[other] L'exécuter sur { $n } serveurs ?
    }

# {interpreter}, {n} line | {interpreter}, {n} lines
t8077e5da =
    { $n ->
        [one] { $interpreter }, { $n } ligne
       *[other] { $interpreter }, { $n } lignes
    }

# signing in to {n} of {all}…
t6d7d8e5a = { $n } sur { $all } en cours d'authentification…

# {n} of {all} signed in
t11ab0d58 = { $n } sur { $all } authentifiés

# at most {n} at once
td03e9105 = au plus { $n } à la fois

# Signing in: asked now, once
t41418846 = Authentification : tout est demandé maintenant, une seule fois

# {target}'s password, again: that one was refused
t39e81801 = Mot de passe de { $target }, à nouveau : celui-ci a été refusé

# {target}'s password
t8989af6d = Mot de passe de { $target }

# The passphrase of {key}
tb9a076ee = Phrase secrète de { $key }

# A host key never seen before: {algorithm} {fingerprint}
t064ebede = Une clé de serveur jamais vue : { $algorithm } { $fingerprint }

# Leave it out
taaff8ec9 = L'omettre

# Trust it
tf80adc72 = L'approuver

# OK
t85e4b82f = OK

# {host} is left out: {why}
ta0fb8060 = { $host } est omis : { $why }

# sudo password, for every host
tf9f4ad8f = Mot de passe sudo, pour tous les serveurs

# The same on every host
t09beea56 = Le même sur tous les serveurs

# The script uses sudo: the password goes to each host with it, for sudo there to read, never on a command line, in a file or in what is shown. It is forgotten once the run starts.
t893beb5f = Le script utilise sudo : le mot de passe part avec lui vers chaque serveur, pour que sudo l'y lise, jamais sur une ligne de commande, dans un fichier ni dans ce qui est affiché. Il est oublié dès que l'exécution commence.

# Run on {host}
t53629f2b = Exécuter sur { $host }

# started {when}
t0addf546 = lancé à { $when }

# ran at {when}
tc1949fbd = exécuté à { $when }

# Again on the {n} that failed | Again on the {n} that failed
t40c7552d =
    { $n ->
        [one] À nouveau sur le { $n } en échec
       *[other] À nouveau sur les { $n } en échec
    }

# Run again
t7e879b86 = Exécuter à nouveau

# {n} ok
t230daddb = { $n } OK

# {n} failed
t747c50a8 = { $n } en échec

# {n} to go
t9b6bf176 = encore { $n }

# {n} stopped
td3275eca = { $n } à l'arrêt

# By output
t58a5f0b1 = Par sortie

# By host
ta32dd06e = Par serveur

# The first host is done. The other {n} wait for you.
tdc76953e = Le premier serveur a terminé. Les { $n } autres vous attendent.

# Run on the other {n} | Run on the other {n}
t4cc1f343 =
    { $n ->
        [one] Exécuter sur le { $n } restant
       *[other] Exécuter sur les { $n } restants
    }

# Still going
t1099eee7 = Toujours en cours

# Stopped before they ended
t0c0b45b9 = Arrêtés avant la fin

# It printed more than {mb} MB: the rest is not kept.
t3b5e54ea = La sortie dépasse { $mb } Mo : le reste n'est pas conservé.

# Open a tab
t85019429 = Ouvrir un onglet

# Given up on after {s} seconds.
tf245d128 = Abandonné après { $s } secondes.

# sudo did not take the password
tb2c3fb01 = sudo n'a pas accepté le mot de passe

# sudo asked for a password
t31a388e9 = sudo a demandé un mot de passe

# did not connect
t7efff279 = non connecté

# given up on
t4eec5298 = abandonné

# signing in
t727e0a33 = authentification en cours

# asks something
tf96d1b57 = demande quelque chose

# signed in
t1a42c214 = authentifié

# left out
t73aeedd4 = omis

# waiting
teeda06a8 = en attente

# sudo refused
tdd8b1f54 = sudo refusé

# sudo takes no askpass
teac38fc7 = sudo n’accepte pas d’askpass

# An old sudo-rs: the password cannot reach it. The host's classic sudo takes it.
tb15d7c10 = Un ancien sudo-rs : le mot de passe ne peut pas lui parvenir. Le sudo classique de l’hôte l’accepte.

# What each host says shows here, grouped by output.
taede9a2c = Ce que dit chaque serveur s'affiche ici, regroupé par sortie.

# It runs as ssh host 'command' would, with no terminal, read whole before it starts, so nothing in it reads the rest of it. sudo's password is asked once, before it runs; anything else that asks (a y/n) gets no answer.
t82319ee2 = Il s'exécute comme le ferait ssh host 'command', sans terminal, lu en entier avant de démarrer, si bien que rien dedans ne lit la suite. Le mot de passe de sudo est demandé une fois, avant l'exécution ; toute autre question (un y/n) reste sans réponse.

# About
t58e096de = À propos

# © {year} HivePaaS. The shellwing name and logo are trademarks of HivePaaS.
ta956e96f = © { $year } HivePaaS. Le nom et le logo shellwing sont des marques de HivePaaS.

# A native SSH client for Linux, macOS and Windows.
t182e3bec = Un client SSH natif pour Linux, macOS et Windows.

# Version {version} · {os} {arch}
t6bead5ae = Version { $version } · { $os } { $arch }

# Copy version info
t3d37483c = Copier les infos de version

# Copied: {info}
t183c7f9f = Copié : { $info }

# Updates
t483075a5 = Mises à jour

# The App Store keeps shellwing up to date.
tdd0bcfd9 = L’App Store tient shellwing à jour.

# Rate shellwing
t6ed327fe = Noter shellwing

# This build has no release keys, so it cannot tell of updates.
t378182cb = Cette version n’a pas de clés de publication : elle ne peut pas signaler les mises à jour.

# shellwing {version} is ready
t3f4cfe3f = shellwing { $version } est prêt

# It is installed when you quit, or now with Restart.
t6fecac86 = Il s'installe quand vous quittez, ou maintenant avec Redémarrer.

# Restart now
t54001a7c = Redémarrer maintenant

# shellwing {version}
tfc977e10 = shellwing { $version }

# Looking for a newer version…
tf1905fe9 = Recherche d'une version plus récente…

# shellwing {version} is out
t5b33836c = shellwing { $version } est disponible

# Run these in a terminal. They check the download against the signed list of releases, and sudo asks for your password.
t98b9753c = Exécutez ces commandes dans un terminal. Elles vérifient le téléchargement d'après la liste signée des versions, et sudo demande votre mot de passe.

# Copied.
t53842cb1 = Copié.

# Open in a local terminal
t556d080c = Ouvrir dans un terminal local

# Skip this version
t2c33d756 = Ignorer cette version

# How to update
t3603428f = Comment mettre à jour

# Download and install
t1a99173f = Télécharger et installer

# {by} updates it: {command}
tdf2cab9c = Mise à jour via { $by } : { $command }

# {by} updates it.
t84b27295 = Mise à jour via { $by }.

# It is downloaded and checked, then installed when you quit.
tb46c0678 = Il est téléchargé et vérifié, puis installé quand vous quittez.

# Download the package for your system, and install it with {tool}.
tb4036d6e = Téléchargez le paquet pour votre système et installez-le avec { $tool }.

# Download it, and install it in place of this one.
t39312eae = Téléchargez-la, puis installez-la à la place de celle-ci.

# The download failed: {why}
t5e96c075 = Le téléchargement a échoué : { $why }

# The last look failed: {why}
td122a092 = La dernière vérification a échoué : { $why }

# Up to date (looked {when}).
t4665ef60 = À jour (vérifié { $when }).

# Not looked yet.
t5a3ba058 = Pas encore vérifié.

# This is a beta: you are told of newer betas, and of the release that follows them.
t1d6a96bc = Ceci est une bêta : les bêtas plus récentes vous sont signalées, ainsi que la version stable qui les suit.

# This is a release: you are told of newer releases, not of betas.
t9d2d8250 = Ceci est une version stable : les versions stables plus récentes vous sont signalées, pas les bêtas.

# Check now
t4f0e0677 = Vérifier maintenant

# Look for updates once a day
tcc27ace1 = Rechercher les mises à jour une fois par jour

# It reads the list of releases from GitHub, and believes it only when its signatures verify. Nothing is downloaded or installed without you.
t258cdfd9 = La liste des versions est lue sur GitHub, et n'est crue que si ses signatures sont valides. Rien n'est téléchargé ni installé sans vous.

# Visit shellwing.app
t1d2ed540 = Visiter shellwing.app

# Report a problem
t7b1728e7 = Signaler un problème

# Release notes
tc52ab62f = Notes de version

# Open source
ta04619ce = Open source

# shellwing is free and open source, under the GPL-3.0-or-later license. Read the code, build it yourself, report a problem or send a fix.
tcde8081b = shellwing est un logiciel libre et open source, sous licence GPL-3.0-or-later. Lisez le code, compilez-le vous-même, signalez un problème ou proposez un correctif.

# A native HTTP(S) debugging proxy that keeps up with big sessions.
t86e5ad3e = Un proxy de débogage HTTP(S) natif qui suit les grandes sessions.

# See, pause and change every request your apps make: mobile and desktop apps, servers and AI agents.
tb382bdc2 = Voyez, mettez en pause et modifiez chaque requête de vos apps : apps mobiles et de bureau, serveurs et agents d’IA.

# Visit tracewing.app
t4668641f = Visiter tracewing.app

# A file archiver that puts every core to work and opens archives safely.
t5d2a9fa0 = Un archiveur de fichiers qui fait travailler chaque cœur et ouvre les archives en toute sécurité.

# ZIP, 7z, RAR, tar and more, on macOS, Windows and Linux.
tc05c7ec9 = ZIP, 7z, RAR, tar et plus encore, sur macOS, Windows et Linux.

# Visit packwing.app
t11cbc28f = Visiter packwing.app

# From the same author
te0bcddcb = Du même auteur

# Open source · Apache-2.0
tf33a768c = Open source · Apache-2.0

# A self-hosted platform for your apps, built on Docker Swarm
t92f3d8ce = Une plateforme auto-hébergée pour vos applications, basée sur Docker Swarm

# On your servers
te5da903f = Sur vos serveurs

# Deploy from Git or a Docker image, with domains and automatic TLS, logs, metrics and scaling across a cluster.
t1671a837 = Déployez depuis Git ou une image Docker, avec domaines et TLS automatique, logs, métriques et mise à l’échelle sur un cluster.

# On your own computer
t75086b1c = Sur votre propre ordinateur

# Install it on your own computer in place of Docker Desktop or Portainer, and still get full app management on top.
te7416212 = Installez-le sur votre ordinateur à la place de Docker Desktop ou Portainer, avec en plus une gestion complète des applications.

# 300+ one-click apps
t6a770b0a = Plus de 300 applications en un clic

# Deploy on push
tb0bfc3e9 = Déploiement à chaque push

# Pull request previews
t4e4180fc = Aperçus des pull requests

# Automatic TLS
t9e9776ed = TLS automatique

# Live logs and metrics
tebe3a172 = Logs et métriques en direct

# Functions
t69d796ee = Fonctions

# Visit hivepaas.com
t0632975a = Visiter hivepaas.com

# You might also like HivePaaS, from the same author: an open-source, self-hosted alternative to Heroku, Render and Coolify.
t1f5d9e97 = Vous aimerez peut-être HivePaaS, du même auteur : une alternative open source et auto-hébergée à Heroku, Render et Coolify.

# Press a digit from 1 to 9 with the keys to hold, such as {example}: the digit picks the tab.
t78f1fce3 = Appuyez sur un chiffre de 1 à 9 avec les touches à maintenir, par exemple { $example } : le chiffre choisit l'onglet.

# Reset
t0ac8a560 = Réinitialiser

# Every shortcut back to its own keys?
t0990da9d = Remettre chaque raccourci sur ses touches par défaut ?

# Reset all
t3c3d9373 = Tout réinitialiser

# Keyboard
t27d1a714 = Clavier

# Window shortcuts never reach the remote host. Click a key to change it and press the new one (Esc stops); + gives a shortcut one more key, × takes one away. They are kept in config.toml, under [shortcuts].
t1bbd6fbd = Les raccourcis de la fenêtre n'atteignent jamais le serveur distant. Cliquez sur une touche pour la modifier et appuyez sur la nouvelle (Esc annule) ; + ajoute une touche à un raccourci, × en retire une. Ils sont conservés dans config.toml, sous [shortcuts].

# In a pane, cannot be changed
t8cb028d3 = Dans un volet, non modifiables

# Use it anyway
t52386b1a = Utiliser quand même

# Swap
te519d36e = Échanger

# {key} is {what}'s. Swap: {what} gets {old}.
t6f1711d7 = { $key } appartient à « { $what } ». Échanger : « { $what } » reçoit { $old }.

# Move it here
t8c848ead = Déplacer ici

# {key} is {what}'s. Move it here: {what} loses it.
t010b909d = { $key } appartient à « { $what } ». Déplacer ici : « { $what } » perd { $key }.

# Programs in the terminal use {key} (as Ctrl+R searches the shell's history, Alt+B goes back a word): taken here, they never get it.
t13aa6dfa = Les programmes du terminal utilisent { $key } (Ctrl+R cherche dans l'historique du shell, Alt+B recule d'un mot) : s'il est pris ici, ils ne le reçoivent jamais.

# Press keys…
t2b545ab4 = Appuyez sur les touches…

# License
t38e70ee4 = Licence

# Plus, monthly, from the App Store
tbaef90af = Plus, mensuel, depuis l'App Store

# Plus, yearly, from the App Store
t0c9b32d6 = Plus, annuel, depuis l'App Store

# Renews {day}
t83e9c94f = Renouvelé le { $day }

# Ends {day}
t34a7f3d3 = Prend fin le { $day }

# Current
tb3d0c37a = En cours

# Your subscription
t28aa1e33 = Votre abonnement

# Manage Subscription
t11820d57 = Gérer l'abonnement

# Your other devices
t347df3d7 = Vos autres appareils

# Link the subscription to an account on the portal, in your browser: its key then works in shellwing on your other devices, and renews with the subscription. Only the App Store's record of the subscription is sent.
tde84d8f9 = Associez l'abonnement à un compte du portail, dans votre navigateur : sa clé fonctionne alors dans shellwing sur vos autres appareils, et se renouvelle avec l'abonnement. Seul l'enregistrement de l'abonnement par l'App Store est envoyé.

# Use Plus on your other devices
tecf0e2cd = Utiliser Plus sur vos autres appareils

# Not linked: {why}
taa104503 = Non associé : { $why }

# {yearly} a year, or {monthly} a month
t4341aaa0 = { $yearly } par an, ou { $monthly } par mois

# Not sold in your country's App Store
t589a9b3c = Non vendu dans l'App Store de votre pays

# Subscribe for a year
tbd520104 = S'abonner pour un an

# Subscribe for a month
tf3cf4d6d = S'abonner pour un mois

# Waiting for approval: Plus is yours once it is given.
t1916aaf7 = En attente d'approbation : Plus sera à vous une fois accordé.

# The App Store found no subscription of yours to restore.
ta4460358 = L'App Store n'a trouvé aucun abonnement à restaurer.

# The App Store said: {why}
t63db2287 = L'App Store a répondu : { $why }

# Plans
t88c56053 = Offres

# Coming soon
t91ee7fb9 = Bientôt disponible

# Restore Purchases
t8ade61c5 = Restaurer les achats

# Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your iPhone counts here too.
t92e6e85d = Payé avec votre compte Apple, et renouvelé jusqu'à ce que vous l'annuliez dans l'App Store. Plus acheté sur votre iPhone compte aussi ici.

# shellwing {plan}, a trial
tba91ceb2 = shellwing { $plan }, à l'essai

# shellwing {plan}
t1473b1a3 = shellwing { $plan }

# Your key
tef1ffe45 = Votre clé

# Issued to
t44ef5cad = Titulaire

# Valid
td2661011 = Validité

# Seats
t8f706321 = Utilisateurs

# Manage subscription
ta4d53e37 = Gérer l'abonnement

# Asking for a newer key…
t4f3129ec = Demande d'une clé plus récente…

# The last refresh failed: {why}
t983c8222 = La dernière actualisation a échoué : { $why }

# Ask for a newer key once a day
te0f1a844 = Demander une clé plus récente une fois par jour

# It sends the key alone to the portal it came from, so that a renewal, a change of plan or a cancel reaches this device within a day. Off, the key lasts to its end.
tea0c1e7d = Seule la clé est envoyée au portail d'où elle vient, pour qu'un renouvellement, un changement d'offre ou une résiliation parvienne à cet appareil en un jour. Désactivé, la clé dure jusqu'à son terme.

# $1.99 a month, or $19.99 a year
t2b071dec = $1.99 par mois, ou $19.99 par an

# Or try it free for 14 days, once, from the same page.
tc858f7b6 = Ou essayez-le gratuitement 14 jours, une fois, depuis la même page.

# Enter a key
tcff591bd = Saisir une clé

# The key was emailed to you, and is on your account's page. Paste it whole: line breaks do not matter. It stays on this device: each of yours takes it once.
td0b781e2 = La clé vous a été envoyée par e-mail, et figure sur la page de votre compte. Collez-la en entier : les retours à la ligne n'ont pas d'importance. Elle reste sur cet appareil : chacun des vôtres la reçoit une fois.

# Activate
t3b8f0190 = Activer

# Open the vault to keep a key on this device.
t72582353 = Ouvrez le coffre pour garder une clé sur cet appareil.

# Paste your license key first.
t3a7a91f5 = Collez d'abord votre clé de licence.

# General
t5561fd0b = Général

# Appearance
t31018b9f = Apparence

# SSH and security
t699a801a = SSH et sécurité

# Vault
td432914f = Coffre

# AI
t23d5135f = AI

# Off Apple devices, iCloud asks more: you sign in to your Apple ID in the browser, with its password and code, and again whenever Apple ends the sign-in. It syncs slower than on a Mac or iPhone, and a first sync of a big vault takes minutes.
t607f81d5 = Hors des appareils Apple, iCloud demande davantage : vous vous connectez à votre identifiant Apple dans le navigateur, avec son mot de passe et son code, puis à nouveau chaque fois qu'Apple met fin à la connexion. La synchronisation est plus lente que sur un Mac ou un iPhone, et la première d'un gros coffre prend plusieurs minutes.

# Its password (an app password, where it has them)
t22e462e2 = Son mot de passe (un mot de passe d'application, s'il en propose)

# none: the top of the bucket
t863402f7 = aucun : la racine du bucket

# Its secret
t5709e2db = Son secret

# https://github.com/you/vault.git, or git@github.com:you/vault.git
t367f2cde = https://github.com/you/vault.git, ou git@github.com:you/vault.git

# its default
t7a9ad2ec = sa valeur par défaut

# one that may push there
t4399d721 = un token autorisé à y pousser

# none: git signs in as it does for you
ta76cffea = aucun : git s'authentifie comme il le fait pour vous

# any (Gitea: yours)
t97f35ca8 = n'importe lequel (Gitea : le vôtre)

# The address the browser shows
te5cbb3fd = L'adresse qu'affiche le navigateur

# choose a folder
tcaf5dc69 = choisissez un dossier

# Fill in the server's address.
tce72be65 = Saisissez l’adresse du serveur.

# The address starts with https://.
t2ed84724 = L'adresse commence par https://.

# Fill in the address, the user and the password.
t164fba4d = Renseignez l'adresse, l'utilisateur et le mot de passe.

# Fill in the endpoint, the bucket, the access key and its secret.
t03a28947 = Renseignez l'endpoint, le bucket, la clé d'accès et son secret.

# The endpoint starts with https://.
t64b883b1 = L'endpoint commence par https://.

# Fill in the repository's address.
t5a34e5a8 = Renseignez l'adresse du dépôt.

# The git built into shellwing reaches a repository over HTTPS: its https:// address.
tc591a707 = Le git intégré à shellwing atteint un dépôt via HTTPS : par son adresse https://.

# Fill in a token: the git built into shellwing signs in with one.
tbeeaf8d8 = Renseignez un token : le git intégré à shellwing s'authentifie avec.

# {shell} (yours)
tb016dc00 = { $shell } (le vôtre)

# e.g. code -n, or /path/to/editor --flag
t455dc834 = p. ex. code -n, ou /path/to/editor --flag

# Paste your license key
t3c4da5cf = Collez votre clé de licence

# Keep logs here
t18df5c77 = Conserver les journaux ici

# Cannot sign in: {e}
tf98212fb = Connexion impossible : { $e }

# That is another Apple ID than the one this vault syncs with: sign in with that one.
t313429f3 = C'est un autre identifiant Apple que celui avec lequel ce coffre se synchronise : connectez-vous avec celui-là.

# No iCloud sign-in in that: paste the whole address the browser shows after signing in.
tbe35dd99 = Aucune connexion iCloud là-dedans : collez l'adresse complète qu'affiche le navigateur après la connexion.

# If the browser did not come back to shellwing after you signed in, copy the address it shows and paste it here.
t7822a154 = Si le navigateur n'est pas revenu à shellwing après votre connexion, copiez l'adresse qu'il affiche et collez-la ici.

# git {version} is installed: Connect again.
t92082827 = git { $version } est installé : cliquez de nouveau sur Se connecter.

# When Apple's installer is done, Connect again.
t2a710b03 = Une fois le programme d'installation d'Apple terminé, cliquez de nouveau sur Se connecter.

# git was not installed: {e}
t7a63a93e = git n'a pas été installé : { $e }

# Default ({font})
ta4f51a30 = Par défaut ({ $font })

# Default (the system's)
te8f5418b = Par défaut (celle du système)

# Font
ta77a5eb0 = Police

# App text
t3b9aa6d3 = Texte de l'application

# Tabs, the host list, the palette, panels and this page.
t494aba4f = Les onglets, la liste des serveurs, la palette, les panneaux et cette page.

# Size
ta6478e7c = Taille

# Given
t6aa6fc16 = Accordé

# Not given
t36c438c3 = Non accordé

# Forget
t6e3fab8c = Oublier

# Forgotten: shellwing asks for it again at its next start.
t1e7b87f0 = Oublié : shellwing le redemandera à son prochain démarrage.

# Give access…
t2944867e = Donner l'accès…

# Folders
t542fed8a = Dossiers

# The App Store's shellwing reaches only the folders you give it, and keeps them from one start to the next.
t7b03139b = Le shellwing de l'App Store n'atteint que les dossiers que vous lui donnez, et les garde d'un démarrage à l'autre.

# Downloads
t539307de = Téléchargements

# The system's
t520575b7 = Celui du système

# Custom…
ta391dade = Personnalisé…

# The file's path is added at the end. Enter saves.
tdd20b80e = Le chemin du fichier est ajouté à la fin. Enter enregistre.

# As the system ({language})
t4956cc50 = Comme le système ({ $language })

# Language
t9a73db9b = Langue

# shellwing's own words: menus, Settings, questions and notices. What the terminal shows is the server's. This device's own: it does not sync.
t74b71048 = Les textes propres à shellwing : menus, Réglages, questions et notifications. Ce qu'affiche le terminal vient du serveur. Propre à cet appareil : ne se synchronise pas.

# Text editor for remote files
tdc31a941 = Éditeur de texte pour les fichiers distants

# Edit in text editor, in the Files panel, opens a copy with it and writes the file back each time you save. The system's is the desktop's app for plain text.
t3110b5e8 = Modifier dans l'éditeur de texte, dans le panneau Fichiers, ouvre une copie avec celui-ci et renvoie le fichier au serveur à chaque enregistrement. Celui du système est l'application du bureau pour le texte brut.

# Open the last tabs at start
tf7087aa7 = Rouvrir les derniers onglets au démarrage

# When shellwing starts without a host, it opens the tabs and splits it had.
t2b27326b = Quand shellwing démarre sans serveur, il rouvre les onglets et divisions qu'il avait.

# Hosts from another app
tffafddac = Serveurs d'une autre appli

# PuTTY, KiTTY, MobaXterm, SecureCRT, Xshell, Tabby, ~/.ssh/config or a CSV file: their hosts, groups, jump hosts and forwards, shown first to choose from. Passwords are not imported.
tdd2c4842 = PuTTY, KiTTY, MobaXterm, SecureCRT, Xshell, Tabby, ~/.ssh/config ou un fichier CSV : leurs serveurs, groupes, serveurs de rebond et redirections, montrés d'abord pour choisir. Les mots de passe ne sont pas importés.

# Import…
tecc08160 = Importer…

# These settings, for this device. Edits in the file apply at once.
ta0344de9 = Ces réglages, pour cet appareil. Les modifications dans le fichier s'appliquent immédiatement.

# Hosts and groups. Synced. No secrets.
t4f70346f = Serveurs et groupes. Synchronisé. Aucun secret.

# Your own themes.
t69ba4c4a = Vos propres thèmes.

# Passwords and passphrases, encrypted.
te7f92b47 = Mots de passe et phrases secrètes, chiffrés.

# System keychain
t6e83d178 = Trousseau du système

# The vault's unlock key.
tdda85be9 = La clé de déverrouillage du coffre.

# Where settings live
tf63ebef5 = Emplacement des réglages

# Open folder
t713a842f = Ouvrir le dossier

# System
t8f3184bc = Système

# Dark
t45570065 = Sombre

# Light
t8ad2f8cf = Clair

# Block
tbd074002 = Bloc

# Bar
tdbbc7dba = Barre

# Underline
t9a85011f = Souligné

# When scrolling
t3d08a81e = Pendant le défilement

# Terminal text
t77332e04 = Texte du terminal

# Line height
t64697aa2 = Hauteur de ligne

# Cursor
t558a502f = Curseur

# Scrollbar
ta18bd919 = Barre de défilement

# Padding at the sides
tb8eb2bd4 = Marge sur les côtés

# Top and bottom
t56cbbc10 = En haut et en bas

# Mode
t534e7732 = Mode

# The system is light now.
t50316f27 = Le système est actuellement en mode clair.

# The system is dark now.
t03050ee1 = Le système est actuellement en mode sombre.

# App colors
tfb1bbe48 = Couleurs de l'app

# The app's own: the title bar, the host list, panels and menus. The terminal takes its theme's.
t04d02208 = Celles de l'app : la barre de titre, la liste des serveurs, les volets et les menus. Le terminal prend celles de son thème.

# Terminal theme, light
t7d52a2a4 = Thème du terminal, clair

# Terminal theme, dark
tf112a1cc = Thème du terminal, sombre

# The terminal's, while the app is light; the dark mode keeps its own. A host can have its own in its editor.
t0b71dd99 = Celui du terminal, quand l'application est claire ; le mode sombre garde le sien. Un serveur peut avoir le sien dans son éditeur.

# The terminal's, while the app is dark; the light mode keeps its own. A host can have its own in its editor.
te0303bcd = Celui du terminal, quand l'application est sombre ; le mode clair garde le sien. Un serveur peut avoir le sien dans son éditeur.

# Open themes folder
t64678e0b = Ouvrir le dossier des thèmes

# A .toml file there is a theme of your own.
t39d886ba = Un fichier .toml placé là est un thème personnel.

# The app's accent from the theme
t44bdb829 = L'accent de l'application d'après le thème

# The logo, what is chosen and the main buttons take the theme's accent color, in place of the app's blue. One too close to the app's background is not taken.
tb5bd008b = Le logo, la sélection et les boutons principaux prennent la couleur d'accent du thème, au lieu du bleu de l'application. Une couleur trop proche du fond de l'application n'est pas retenue.

# {k} k
t450902df = { $k } k

# Reconnect
tcf289b06 = Reconnecter

# Close
tcd86acc3 = Fermer

# Scrollback
tc94c2be7 = Historique de défilement

# Lines kept per pane, now {lines}. More uses more memory; new tabs get it.
tc5513217 = Lignes conservées par volet, actuellement { $lines }. Davantage utilise plus de mémoire ; les nouveaux onglets en bénéficient.

# When a connection drops
ted68d834 = Quand une connexion est coupée

# Reconnect tries again by itself, waiting longer each time. After exit, Enter connects again.
t0b750ede = Reconnecter réessaie automatiquement, en attendant plus longtemps à chaque fois. Après exit, Enter reconnecte.

# Local shell
tef7cec6a = Shell local

# The App Store's shellwing has no local terminal: macOS keeps it in a sandbox, where a shell would not see this Mac's files. The shellwing downloaded from shellwing.app has one.
tba8e7b20 = Le shellwing de l'App Store n'a pas de terminal local : macOS le garde dans un bac à sable, où un shell ne verrait pas les fichiers de ce Mac. Le shellwing téléchargé sur shellwing.app en a un.

# Not in the App Store's shellwing
tabc20fb7 = Pas dans le shellwing de l'App Store

# What a local terminal runs (This computer, in the host list), with its arguments. Empty: your own shell. Enter saves; new local tabs get it.
t235223ca = Ce qu'exécute un terminal local (Cet ordinateur, dans la liste des serveurs), avec ses arguments. Vide : votre propre shell. Enter enregistre ; les nouveaux onglets locaux en bénéficient.

# Raw
ta689aa91 = Brut

# Change…
t16f90b63 = Modifier…

# Use the default
tb4d20336 = Utiliser la valeur par défaut

# Session logs
t6a227ff6 = Journaux de session

# Log every session
t31c190d6 = Journaliser chaque session

# From its start, to a file of its own. A host can say otherwise in its editor, and Start Logging in a pane's menu logs it from then on.
t8375a4d9 = Dès son début, dans un fichier dédié. Un serveur peut en décider autrement dans son éditeur, et Démarrer la journalisation dans le menu d'un volet la journalise à partir de ce moment.

# Format
tffb0ff72 = Format

# Text: the lines as they were left, colors gone; what full-screen programs (vim, htop) draw is left out. Raw: every byte as it came, which cat or less -R shows in color.
taebfec38 = Texte : les lignes telles qu'elles ont été laissées, sans couleurs ; ce que dessinent les programmes plein écran (vim, htop) est omis. Brut : chaque octet tel qu'il est arrivé, que cat ou less -R affiche en couleur.

# The time on each line
t2324a143 = L'heure sur chaque ligne

# Each line of a text log starts with the date and time it was written.
taf5ab76c = Chaque ligne d'un journal texte commence par la date et l'heure de son écriture.

# Folder
t06357afd = Dossier

# Logs go to {folder}. Only you can read them: they hold whatever the sessions showed.
t6395d795 = Les journaux vont dans { $folder }. Vous seul pouvez les lire : ils contiennent tout ce qu'ont affiché les sessions.

# No folder for logs: choose one.
tc4affc27 = Aucun dossier pour les journaux : choisissez-en un.

# Found. Its keys are tried first.
tc1d15743 = Trouvé. Ses clés sont essayées en premier.

# Not found (SSH_AUTH_SOCK is not set).
tb9e9f472 = Introuvable (SSH_AUTH_SOCK n'est pas défini).

# Refuse
t9bcada35 = Refuser

# Unknown host keys
t2534790f = Clés de serveur inconnues

# Ask shows the fingerprint and sends nothing until you accept it. Accept new records it and goes on; Refuse turns it away. A changed key is always refused. A host can have its own in its editor.
t2abc37ff = Demander affiche l'empreinte et n'envoie rien tant que vous ne l'acceptez pas. Accepter les nouvelles l'enregistre et continue ; Refuser la rejette. Une clé modifiée est toujours refusée. Un serveur peut avoir son propre réglage dans son éditeur.

# A check every so often, so idle connections are not dropped and dead ones are noticed after 3 misses. Now {now}. A host's own (or its ServerAliveInterval) wins.
t1b853e51 = Une vérification de temps en temps, pour que les connexions inactives ne soient pas coupées et que les connexions mortes soient détectées après 3 échecs. Actuellement { $now }. Le réglage propre d'un serveur (ou son ServerAliveInterval) l'emporte.

# off
tab3a8a0a = désactivé

# known_hosts file
t2e38efc6 = Fichier known_hosts

# Shared with ssh. shellwing adds the keys you trust.
t43d70395 = Partagé avec ssh. shellwing y ajoute les clés que vous approuvez.

# ssh config file
t70767f0d = Fichier de configuration ssh

# Read only. Its hosts show in the host list.
tc5c7d789 = Lecture seule. Ses serveurs apparaissent dans la liste des serveurs.

# Agent
tf5a4f646 = Agent

# Keys in ssh-agent (Pageant or the OpenSSH agent on Windows).
t28b5b26a = Clés dans ssh-agent (Pageant ou l'agent OpenSSH sous Windows).

# Sync settings too
ta578f67d = Synchroniser aussi les réglages

# The look (dark or light, themes, fonts), the terminal's and SSH's defaults, and logging. Each device keeps its own sync folder, log folder, local shell, editor and keyboard shortcuts.
t27d3016a = L'apparence (sombre ou clair, thèmes, polices), les valeurs par défaut du terminal et de SSH, et la journalisation. Chaque appareil garde son propre dossier de synchronisation, dossier de journaux, shell local, éditeur et raccourcis clavier.

# Let a passphrase join new devices
t6906cf2c = Permettre à une phrase secrète d'ajouter de nouveaux appareils

# A new device that syncs the same place types it instead of the recovery key or being approved here. It is kept there, sealed by the passphrase: anyone who can read the place can try to guess it, so it has to be hard to guess.
t637858c5 = Un nouvel appareil qui synchronise le même emplacement la saisit au lieu de la clé de récupération ou d'une approbation ici. La clé y est conservée, scellée par la phrase secrète : quiconque peut lire l'emplacement peut tenter de deviner celle-ci, elle doit donc être difficile à deviner.

# Hosts kept on this device only (in their editor) stay out of it.
t06079f7b = Les serveurs conservés sur cet appareil uniquement (dans leur éditeur) en sont exclus.

# Where to sync
taa6d7944 = Où synchroniser

# When it syncs
t4849994e = Pendant la synchronisation

# Or a place of your own
t7b88a644 = Ou un emplacement à vous

# Hosts, saved passwords, keys and snippets travel through a folder another app syncs (iCloud Drive, Syncthing, Dropbox), a WebDAV server, S3-compatible storage or Git. Everything there is encrypted with your recovery key; the server never sees a secret.
t99dee6c8 = Les serveurs, mots de passe enregistrés, clés et extraits transitent par un dossier qu'une autre application synchronise (iCloud Drive, Syncthing, Dropbox), un serveur WebDAV, un stockage compatible S3 ou Git. Tout y est chiffré avec votre clé de récupération ; le serveur ne voit jamais aucun secret.

# With {shown}
tabf6bc68 = Avec { $shown }

# Sign in to iCloud again
t1bb0a9e4 = Se reconnecter à iCloud

# Show the recovery key
t16f62979 = Afficher la clé de récupération

# Stop syncing
t59fdbd70 = Arrêter la synchronisation

# Your place
t63cb5f41 = Votre emplacement

# A folder
te84ceb50 = Un dossier

# S3-compatible
tdfb04144 = Compatible S3

# shellwing server
t5fee1d8d = Serveur shellwing

# Sign in to iCloud
tdce120f8 = Se connecter à iCloud

# Use iCloud
tffdd46ac = Utiliser iCloud

# Sign in with Google
t5f146018 = Se connecter avec Google

# Sign in with Microsoft
t6f1ccc7d = Se connecter avec Microsoft

# Sign in with Dropbox
t3d35f56b = Se connecter avec Dropbox

# iCloud Drive, Syncthing, a Dropbox or OneDrive folder, a network share.
tc7eed334 = iCloud Drive, Syncthing, un dossier Dropbox ou OneDrive, un partage réseau.

# Choose a folder…
t6268d49f = Choisir un dossier…

# Nextcloud, ownCloud, Synology, Koofr, Fastmail: the address of a folder there.
t5f763441 = Nextcloud, ownCloud, Synology, Koofr, Fastmail : l'adresse d'un dossier sur ce service.

# AWS S3, Cloudflare R2, Backblaze B2, MinIO, Wasabi: a bucket, and a key that can read and write it.
t179167f5 = AWS S3, Cloudflare R2, Backblaze B2, MinIO, Wasabi : un bucket, et une clé qui peut le lire et y écrire.

# Endpoint
t27e7d69c = Endpoint

# Region (if it asks for one)
t23e4c7d3 = Région (si elle est demandée)

# Bucket
te34e3557 = Bucket

# Folder in the bucket
t4c3f6707 = Dossier dans le bucket

# Access key
t837b43b8 = Clé d'accès

# Secret key
t47252d7a = Clé secrète

# A hidden folder of shellwing's own in your Google account's Drive: you sign in in the browser, on each device with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t1497df80 = Un dossier caché propre à shellwing dans le Drive de votre compte Google : vous vous connectez dans le navigateur, sur chaque appareil avec le même compte. shellwing ne voit rien d’autre dans votre Drive, et ce qu’il y garde est chiffré.

# On the phones too: Android and iPhone.
t1edf3b7f = Aussi sur les téléphones : Android et iPhone.

# A folder of shellwing's own in your OneDrive, Apps › shellwing: you sign in in the browser, on each device with the same Microsoft account. shellwing sees nothing else in your OneDrive, and what it keeps there is encrypted.
t0b6ce2b1 = Un dossier propre à shellwing dans votre OneDrive, Apps › shellwing : vous vous connectez dans le navigateur, sur chaque appareil avec le même compte Microsoft. shellwing ne voit rien d’autre dans votre OneDrive, et ce qu’il y garde est chiffré.

# A personal Microsoft account; work and school accounts are not supported yet.
t494d4ea3 = Un compte Microsoft personnel ; les comptes professionnels et scolaires ne sont pas encore pris en charge.

# A folder of shellwing's own in your Dropbox, Apps › shellwing: you sign in in the browser, on each device with the same Dropbox account. shellwing sees nothing else in your Dropbox, and what it keeps there is encrypted.
tb2cb90fd = Un dossier propre à shellwing dans votre Dropbox, Apps › shellwing : vous vous connectez dans le navigateur, sur chaque appareil avec le même compte Dropbox. shellwing ne voit rien d’autre dans votre Dropbox, et ce qu’il y garde est chiffré.

# shellwing's own storage in your iCloud, reached through Apple's web service: your Macs, iPhones and iPads signed in to the same Apple ID sync there too. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted.
t7bc8c95e = Un espace propre à shellwing dans votre iCloud, atteint par le service web d'Apple : vos Mac, iPhone et iPad connectés au même identifiant Apple s'y synchronisent aussi. shellwing ne voit rien d'autre dans votre iCloud, et ce qu'il y garde est chiffré.

# shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. Windows and Linux reach it too, signing in in the browser.
t2589344a = Un espace propre à shellwing dans votre iCloud : vos Mac, iPhone et iPad connectés au même identifiant Apple s'y synchronisent. shellwing ne voit rien d'autre dans votre iCloud, et ce qu'il y garde est chiffré. Windows et Linux l'atteignent aussi, avec une connexion dans le navigateur.

# A shellwing server your company or you run: you sign in in the browser. It keeps your data encrypted and never has your keys.
t16c496e4 = Un serveur shellwing géré par vous ou votre entreprise : vous vous connectez dans le navigateur. Il garde vos données chiffrées et n’a jamais vos clés.

# This computer's git ({version})
t3d37179d = Le git de cet ordinateur ({ $version })

# This computer's git
t9fe8b3ac = Le git de cet ordinateur

# Built into shellwing
tf9b92fd6 = Intégré à shellwing

# A private repository on GitHub, GitLab, Gitea or your own server. Each change is a commit.
t71022442 = Un dépôt privé sur GitHub, GitLab, Gitea ou votre propre serveur. Chaque modification est un commit.

# Git keeps every version: images in notes stay in the repository's history, encrypted, even after they are removed, so it only grows.
t7d448954 = Git conserve chaque version : les images des notes restent chiffrées dans l'historique du dépôt, même après leur suppression ; il ne fait donc que grossir.

# Git
tb6b5540b = Git

# shellwing's own git: over HTTPS, signed in with a token. The system's git is not used, even where there is one, nor its sign-ins and SSH keys.
t1f77937d = Le git propre à shellwing : via HTTPS, authentifié par un token. Le git du système n'est pas utilisé, même s'il y en a un, ni ses identifiants ni ses clés SSH.

# It signs in as it does for you: its credential manager, your SSH keys and agent.
tc7858704 = Il s'authentifie comme il le fait pour vous : son gestionnaire d'identifiants, vos clés SSH et votre agent.

# Repository
te763c8b5 = Dépôt

# Branch
ta3e27665 = Branche

# Token
t3a355bd2 = Token

# Token (if git cannot sign in by itself)
t7919b94b = Token (si git ne peut pas s'authentifier seul)

# The token's user
tb1ad1226 = L'utilisateur du token

# The password, secret key or token stays on this device, in the vault; other devices sign in with their own.
t2527393b = Le mot de passe, la clé secrète ou le token reste sur cet appareil, dans le coffre ; les autres appareils s'authentifient avec les leurs.

# Installing git…
t77685894 = Installation de git…

# Sign in in your browser, then come back here.
t53007abd = Connectez-vous dans le navigateur, puis revenez ici.

# Session logs need Plus: on Free, no session is logged, whatever is set here. Logs written before stay.
t0f6a434c = Les journaux de session nécessitent Plus : avec Free, aucune session n'est journalisée, quel que soit le réglage ici. Les journaux déjà écrits restent.

# See the plans
td4a315e7 = Voir les offres

# Syncing through {service} needs Plus. Free syncs through a folder, WebDAV, S3, Git or a shellwing server.
tc5d1e980 = La synchronisation par { $service } nécessite Plus. Free synchronise par un dossier, WebDAV, S3, Git ou un serveur shellwing.

# macOS installs it with Apple's Command Line Tools, in a dialog of its own.
t4d2669ba = macOS l'installe avec les Command Line Tools d'Apple, dans une fenêtre dédiée.

# Install git…
te826846c = Installer git…

# Windows installs it with winget, and asks to allow it.
t1f4d87c1 = Windows l'installe avec winget, et demande l'autorisation.

# Download git
te5143d09 = Télécharger git

# Install it in a terminal, then Connect again:
t6e62c13a = Installez-le dans un terminal, puis cliquez de nouveau sur Se connecter :

# Install a newer git (git-scm.com), then Connect again.
t9a84a209 = Installez une version plus récente de git (git-scm.com), puis cliquez de nouveau sur Se connecter.

# None saved yet.
t0c60ecfc = Aucun enregistré pour l'instant.

# {n} saved. | {n} saved.
t2764bcb7 =
    { $n ->
        [one] { $n } enregistré.
       *[other] { $n } enregistrés.
    }

# The vault is not open.
t3636924b = Le coffre n'est pas ouvert.

# Locked: its passphrase or recovery key opens it.
t351c2ed0 = Verrouillé : sa phrase secrète ou la clé de récupération l'ouvre.

# Not open.
tcd6d61d0 = Non ouvert.

# In the system keychain, and kept by a passphrase too.
tc986f88d = Dans le trousseau du système, et protégé aussi par une phrase secrète.

# Kept by its passphrase: typed when shellwing starts.
t31c62b2e = Protégé par sa phrase secrète : saisie au démarrage de shellwing.

# In the system keychain.
te1cb09c0 = Dans le trousseau du système.

# Open, but nothing keeps its key: set a passphrase.
teba6e9a1 = Ouvert, mais rien ne conserve sa clé : définissez une phrase secrète.

# Unlock…
tc671ed6b = Déverrouiller…

# Change the passphrase…
t9653b30a = Changer la phrase secrète…

# Set a passphrase…
tc40202f8 = Définir une phrase secrète…

# Lock now
t1aa78686 = Verrouiller maintenant

# Ask for it at every start
t1535bdfc = La demander à chaque démarrage

# Remove the passphrase
tc153db4a = Supprimer la phrase secrète

# Keep it in the system keychain
tc01bbcf0 = La conserver dans le trousseau du système

# {m} min
t7eebb6a4 = { $m } min

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until Touch ID or your Mac's password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
ta9231ed4 = Au démarrage de shellwing, et après ce délai sans touche pressée ni clic, ses fenêtres sont masquées jusqu'à ce que Touch ID ou le mot de passe de votre Mac confirme que c'est vous. Une protection légère pour un écran resté déverrouillé : les sessions continuent en dessous.

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until Windows Hello or your Windows password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
t34186d03 = Au démarrage de shellwing, et après ce délai sans touche pressée ni clic, ses fenêtres sont masquées jusqu'à ce que Windows Hello ou votre mot de passe Windows confirme que c'est vous. Une protection légère pour un écran resté déverrouillé : les sessions continuent en dessous.

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until your login password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
teb40e26b = Au démarrage de shellwing, et après ce délai sans touche pressée ni clic, ses fenêtres sont masquées jusqu'à ce que votre mot de passe de connexion confirme que c'est vous. Une protection légère pour un écran resté déverrouillé : les sessions continuent en dessous.

# Lock shellwing when away
t7ad7e7d1 = Verrouiller shellwing en votre absence

# Saved passwords and passphrases
t4b07c4a2 = Mots de passe et phrases secrètes enregistrés

# Offered for saving after you type one that works, and tried before asking next time. Kept in vault.db, encrypted.
ta9eeda13 = Proposés à l'enregistrement dès que vous en saisissez un qui fonctionne, et essayés avant de demander la fois suivante. Conservés dans vault.db, chiffrés.

# Manage…
t4f2e18b6 = Gérer…

# The vault's key
td09ac71d = La clé du coffre

# What opens vault.db. A passphrase keeps it where there is no system keychain (or as well as one); the recovery key always opens it, if the passphrase is forgotten or the keychain loses it.
t6a54a5a7 = Ce qui ouvre vault.db. Une phrase secrète la conserve là où il n'y a pas de trousseau du système (ou en plus de celui-ci) ; la clé de récupération l'ouvre toujours, si la phrase secrète est oubliée ou si le trousseau la perd.

# From shellwing.app
te789423d = Depuis shellwing.app

# Copies the hosts, settings and vault of the shellwing downloaded from shellwing.app on this Mac: they take the place of what is here when shellwing starts again, and what is here is kept beside them. shellwing.app keeps its own.
t6052b22d = Copie les hôtes, les réglages et le coffre du shellwing téléchargé sur shellwing.app sur ce Mac : ils prennent la place de ce qui est ici au prochain démarrage de shellwing, et ce qui est ici est gardé à côté. shellwing.app garde les siens.

# Use the vault from shellwing.app…
t070f28a3 = Utiliser le coffre de shellwing.app…

# When the vault is locked, {name} opens it, as its passphrase does (which still works). The fingers enrolled now: adding one stops it, until it is turned on again. Needs a signed build of shellwing.
t056f7fb9 = Quand le coffre est verrouillé, { $name } l'ouvre, comme sa phrase secrète (qui fonctionne toujours). Seuls les doigts enregistrés actuellement : en ajouter un le désactive, jusqu'à ce qu'il soit réactivé. Nécessite une version signée de shellwing.

# When the vault is locked, {name} (a fingerprint, the face or this device's PIN) opens it, as its passphrase does (which still works). The key is kept by this device's security chip.
t0baa8f35 = Quand le coffre est verrouillé, { $name } (une empreinte digitale, le visage ou le code PIN de cet appareil) l'ouvre, comme sa phrase secrète (qui fonctionne toujours). La clé est conservée par la puce de sécurité de cet appareil.

# Unlock with {name}
t7c964cc4 = Déverrouiller avec { $name }

# Lock when idle
ta18da274 = Verrouiller en cas d'inactivité

# After this long without a key pressed or a click, the vault locks until its passphrase is typed. Only while the system keychain does not hold its key: each start asks for the passphrase then.
tf6c5f76d = Après ce délai sans touche pressée ni clic, le coffre se verrouille jusqu'à ce que sa phrase secrète soit saisie. Uniquement tant que le trousseau du système ne contient pas sa clé : chaque démarrage demande alors la phrase secrète.

# Open config.toml
t07a52335 = Ouvrir config.toml

# Filter by name, tag or address
t84bd523e = Filtrer par nom, étiquette ou adresse

# connected
t54eed4d0 = connecté

# connecting
t5fb60aa7 = connexion en cours

# connection lost
te76d62e9 = connexion perdue

# could not connect
t87553579 = connexion impossible

# closed
tebee50c5 = fermé

# One command, many hosts
t05dcb762 = Une commande, de nombreux serveurs

# What AI clients run
t81fb801a = Ce qu'exécutent les clients AI

# ACTIONS
t62d7de84 = ACTIONS

# Cmd+click to add or take away
t36133970 = Cmd+click pour ajouter ou retirer

# Ctrl+click to add or take away
t47785603 = Ctrl+click pour ajouter ou retirer

# Give to AI…
ta74a1e27 = Accorder à l'AI…

# Run on the {n} host of {group} | Run on the {n} hosts of {group}
t4ecd858a =
    { $n ->
        [one] Exécuter sur le { $n } serveur de { $group }
       *[other] Exécuter sur les { $n } serveurs de { $group }
    }

# No hosts yet
ta58f36ff = Aucun serveur pour l'instant

# No host matches.
t2a8f8871 = Aucun serveur ne correspond.

# No hosts yet. Add one, or Host blocks to ~/.ssh/config.
tbbe50baa = Aucun serveur pour l'instant. Ajoutez-en un, ou ajoutez des blocs Host à ~/.ssh/config.

# Import hosts from another app…
tb00d665f = Importer des serveurs d'une autre appli…

# Give access to ~/.ssh…
te934cb9e = Donner l'accès à ~/.ssh…

# + Host
t0e963f08 = + Serveur

# + Group
t9585c651 = + Groupe

# HOSTS
t0d325d34 = SERVEURS

# New snippet
tff3f7838 = Nouvel extrait

# What it does, to find it in the palette
td9b8e02f = Ce qu'il fait, pour le trouver dans la palette

# A name and a command are needed.
t7f4c69bb = Un nom et une commande sont requis.

# this snippet
t155d1e08 = cet extrait

# Every host
t77846bfe = Tous les serveurs

# A group ▾
tcd864ec5 = Un groupe ▾

# One host ▾
t1864f915 = Un serveur ▾

# Offered for
tbafebe63 = Proposé pour

# No groups yet: make one in the host list.
t31c54e54 = Aucun groupe pour l'instant : créez-en un dans la liste des serveurs.

# The palette lists it in panes of those hosts only.
t66336218 = La palette le propose uniquement dans les volets de ces serveurs.

# (deleted)
tb7bba50b = (supprimé)

# + Add
ta0ef59dd = + Ajouter

# Environments it needs
tebd9fda9 = Environnements requis

# {n} variable | {n} variables
te4598f62 =
    { $n ->
        [one] { $n } variable
       *[other] { $n } variables
    }

# It runs in a subshell that has their variables; they go when it ends.
td5ccd9da = Il s'exécute dans un sous-shell qui a leurs variables ; elles disparaissent à la fin.

# Values
t8d4d225b = Valeurs

# from the pane's host
t0607dcd8 = du serveur du volet

# asked when it runs
t8ee70b94 = demandée à l'exécution

# {{host}}, {{user}} and {{address}} are filled in; any other {{name}} is asked for when it runs.
t482910da = {"{{"}host{"}}"}, {"{{"}user{"}}"} et {"{{"}address{"}}"} sont remplis ; tout autre {"{{"}name{"}}"} est demandé à l'exécution.

# Run it: press Enter after typing it
t32122ee4 = L'exécuter : appuyer sur Enter après l'avoir saisi

# Off: it is typed, and waits for you to read it.
t2ccc04b4 = Désactivé : il est seulement saisi, et attend que vous le relisiez.

# {n} line | {n} lines
t5c4bb67a =
    { $n ->
        [one] { $n } ligne
       *[other] { $n } lignes
    }

# Run in {pane}
t27e0e0f9 = Exécuter dans { $pane }

# Connect a tab in the main window to run it there.
tc580324f = Connectez un onglet dans la fenêtre principale pour l'y exécuter.

# {n} byte | {n} bytes
te8f231ba =
    { $n ->
        [one] { $n } octet
       *[other] { $n } octets
    }

# {n} MB
t3258fa2a = { $n } Mo

# {n} KB
te253ff0c = { $n } Ko

# The file's text
t7fb1322b = Le texte du fichier

# What it is, such as kube prod
t2c4b7067 = Ce que c'est, par exemple kube prod

# It is not text, or longer than {max} KB: replace it from a file instead.
t70f95162 = Ce n'est pas du texte, ou il dépasse { $max } Ko : remplacez-le plutôt à partir d'un fichier.

# Where it goes: a path from / or from ~/, such as ~/.kube/config.
t2b706ff4 = Où il va : un chemin commençant par / ou par ~/, par exemple ~/.kube/config.

# Where it goes: a file's path, not a folder's.
t0038f509 = Où il va : le chemin d'un fichier, pas d'un dossier.

# Permissions: three octal digits, such as 600.
t5dde13fd = Permissions : trois chiffres octaux, par exemple 600.

# {size}, not text
t5956f56a = { $size }, pas du texte

# Edit…
t8e7efcd7 = Modifier…

# It goes from the vault, and from your other devices once they sync. Where it was placed, it stays.
t9903435f = Il est retiré du coffre, et de vos autres appareils dès leur synchronisation. Là où il a été déposé, il reste.

# Choose a file…
t28a576c9 = Choisir un fichier…

# {file}: {size}, kept as it is
t9e564235 = { $file } : { $size }, pris tel quel

# Content
tc1679f62 = Contenu

# Text up to {edited} is edited here; any file up to {max} can be taken from this computer.
t992520da = Un texte jusqu'à { $edited } se modifie ici ; tout fichier jusqu'à { $max } peut être pris sur cet ordinateur.

# Until the tab closes
t5ad5ff54 = Jusqu'à la fermeture de l'onglet

# To stay
t89fb6375 = Pour qu'il reste

# When placed
t82fcea82 = Au dépôt

# What placing it offers first, for Enter: taken away when the tab closes, or left on the host.
t9867bbe6 = Ce que le dépôt propose d'abord, pour Enter : retiré à la fermeture de l'onglet, ou laissé sur le serveur.

# The palette offers to place it in panes of those hosts only.
tdc9acac2 = La palette ne le propose que dans les volets de ces serveurs.

# Where it goes on the host
taf38972d = Où il va sur le serveur

# Permissions
t8700fd83 = Permissions

# New config file
td0fa9fed = Nouveau fichier de configuration

# Edit config file
t56c9aeed = Modifier le fichier de configuration

# Category
tafb3e591 = Catégorie

# The vault's passphrase, to show the values
teecb1d4f = Phrase secrète du coffre, pour afficher les valeurs

# No passphrase guards the vault, so anyone at this device can show them. Show the values?
tc7928fa4 = Aucune phrase secrète ne protège le coffre : toute personne devant cet appareil peut les afficher. Afficher les valeurs ?

# value
t425ed3ca = valeur

# What they are for, such as AWS production
tb620b1e5 = À quoi ils servent, par exemple AWS production

# {name} is not a variable's name.
tdd2c4c4b = { $name } n'est pas un nom de variable valide.

# {name} is there twice.
te1458d84 = { $name } apparaît deux fois.

# {name} has no value.
t387a8908 = { $name } n'a pas de valeur.

# Add a variable: a name and its value.
t6150163b = Ajoutez une variable : un nom et sa valeur.

# The clipboard holds no NAME=value lines.
tbf497c49 = Le presse-papiers ne contient aucune ligne NAME=value.

# Not NAME=value: {e}
t65a67e1e = Pas de la forme NAME=value : { $e }

# needed by {n} snippet | needed by {n} snippets
t79d75da2 =
    { $n ->
        [one] requis par { $n } extrait
       *[other] requis par { $n } extraits
    }

# Its variables go from the vault, and from your other devices once they sync. Shells it is loaded in keep them until unloaded.
td2d90383 = Ses variables sont retirées du coffre, et de vos autres appareils dès leur synchronisation. Les shells où il est chargé les gardent jusqu'au déchargement.

# The palette offers to load it in panes of those hosts only.
t67715aad = La palette propose de le charger uniquement dans les panneaux de ces serveurs.

# Variables
t7996f062 = Variables

# Add a variable
tf53dee25 = Ajouter une variable

# Paste a .env file
tf0c57252 = Coller un fichier .env

# A value can take several lines: Enter starts another, {save} saves.
ta46f6540 = Une valeur peut tenir sur plusieurs lignes : Entrée en commence une autre, { $save } enregistre.

# New environment
tf3955dbc = Nouvel environnement

# Edit environment
t79646cbc = Modifier l'environnement

# sensitive
ta2bd2f4f = sensible

# Start from the library
t401f9cb9 = Partez de la bibliothèque

# {n} ready commands for {tools} and more: check a server, back it up, clean it, test it. Pick the ones you want; they become your own snippets, to edit as you like.
tffb7b170 = { $n } commandes prêtes pour { $tools } et d'autres : vérifier un serveur, le sauvegarder, le nettoyer, le tester. Choisissez celles que vous voulez ; elles deviennent vos propres extraits, à modifier à votre guise.

# Open the library
t79d7b3ad = Ouvrir la bibliothèque

# from the library
td908f0d1 = de la bibliothèque

# from {client}
t541be172 = de { $client }

# typed, not run
td4e41905 = saisi, non exécuté

# with {envs}
tba31f3bb = avec { $envs }

# None yet.
t786bc275 = Aucun pour l'instant.

# Library…
t3d769c8c = Bibliothèque…

# New snippet…
tec3111a4 = Nouvel extrait…

# New environment…
t0c42d278 = Nouvel environnement…

# New config file…
t58dfdc93 = Nouveau fichier de configuration…

# New note…
tdad71f9d = Nouvelle note…

# Variables for the shell, such as an API's keys, kept encrypted in the vault and synced with it. Load one into a pane from the palette ({chord}, under Environments) or the pane's menu, and unload it when done; or let a snippet that needs it have it for itself alone.
t7baa8160 = Des variables pour le shell, comme les clés d'une API, conservées chiffrées dans le coffre et synchronisées avec lui. Chargez-en une dans un volet depuis la palette ({ $chord }, sous Environnements) ou le menu du volet, et déchargez-la quand vous avez fini ; ou laissez un extrait qui en a besoin l'avoir pour lui seul.

# Commands you run often. Run one from the palette ({chord}, then type its name): Enter runs it in the pane, {alt} in every pane of the tab. Kept in the vault, so they sync with your hosts.
tb1ca142d = Les commandes que vous exécutez souvent. Exécutez-en une depuis la palette ({ $chord }, puis saisissez son nom) : Enter l'exécute dans le volet, { $alt } dans chaque volet de l'onglet. Conservés dans le coffre, les extraits se synchronisent avec vos serveurs.

# Free text, kept encrypted in the vault and synced with it: what a server is for, how to restart it, codes to keep. Each opens in a window of its own, from here or the palette ({chord}, under Notes); plain text or Markdown, saved as you type.
t5a3830ee = Du texte libre, chiffré dans le coffre et synchronisé avec lui : à quoi sert un serveur, comment le redémarrer, des codes à garder. Chaque note s'ouvre dans sa propre fenêtre, d'ici ou depuis la palette ({ $chord }, sous Notes) ; texte brut ou Markdown, enregistré au fil de la frappe.

# Files to place on hosts, such as ~/.kube/config or ~/.aws/credentials, kept encrypted in the vault and synced with it. Place one from the palette ({chord}, under Config files) or the pane's menu: until the tab closes, or to stay.
ta84c0f04 = Des fichiers à déposer sur les serveurs, comme ~/.kube/config ou ~/.aws/credentials, conservés chiffrés dans le coffre et synchronisés avec lui. Déposez-en un depuis la palette ({ $chord }, sous Fichiers de configuration) ou le menu du volet : jusqu'à la fermeture de l'onglet, ou pour qu'il reste.

# More in the library: {n} not added yet › | More in the library: {n} not added yet ›
tf7e18b27 =
    { $n ->
        [one] Encore { $n } dans la bibliothèque, pas encore ajoutée ›
       *[other] Encore { $n } dans la bibliothèque, pas encore ajoutées ›
    }

# While loaded, the server can read them
te60c8275 = Tant qu'ils sont chargés, le serveur peut les lire

# Values are sent with the echo off and kept out of the shell's history, but a shell that has them holds them in its memory: whoever has root on that server, or runs as your user there, can read them until they are unloaded or the shell ends.
t87b5db80 = Les valeurs sont envoyées avec l'écho désactivé et ne sont pas gardées dans l'historique du shell, mais un shell qui les a les conserve en mémoire : quiconque a root sur ce serveur, ou s'y exécute sous votre utilisateur, peut les lire jusqu'à leur déchargement ou la fin du shell.

# Load them on servers you trust, unload them when done, and prefer keys that expire or can do little, such as short-lived tokens or a role with only what the work needs.
t16991c40 = Chargez-les sur des serveurs de confiance, déchargez-les ensuite et préférez des clés qui expirent ou qui permettent peu, comme des jetons de courte durée ou un rôle limité à ce que le travail exige.

# A placed file is on the server's disk, with its permissions: whoever has root there can read it until it is removed. Place secrets on servers you trust, until the tab closes.
t1d5d16cc = Un fichier déposé se trouve sur le disque du serveur, avec ses permissions : quiconque y est root peut le lire tant qu'il n'est pas supprimé. Ne déposez des secrets que sur des serveurs de confiance, et jusqu'à la fermeture de l'onglet.

# {{host}}, {{user}} and {{address}} are filled in for the pane's host; any other {{name}} is asked for when the snippet runs.
t95cfcc45 = {"{{"}host{"}}"}, {"{{"}user{"}}"} et {"{{"}address{"}}"} sont remplis pour le serveur du volet ; tout autre {"{{"}name{"}}"} est demandé à l'exécution de l'extrait.

# The App Store has no subscription of yours to link.
t9dee58ba = L'App Store n'a aucun abonnement à vous à associer.

# {n} password | {n} passwords
tf07ec59c =
    { $n ->
        [one] { $n } mot de passe
       *[other] { $n } mots de passe
    }

# {n} snippet | {n} snippets
t4a5f7c7a =
    { $n ->
        [one] { $n } extrait
       *[other] { $n } extraits
    }

# {n} environment | {n} environments
t97db2cda =
    { $n ->
        [one] { $n } environnement
       *[other] { $n } environnements
    }

# {n} config file | {n} config files
tc9aa46c2 =
    { $n ->
        [one] { $n } fichier de configuration
       *[other] { $n } fichiers de configuration
    }

# {n} note | {n} notes
t9adc29da =
    { $n ->
        [one] { $n } note
       *[other] { $n } notes
    }

# NOT SYNCING
t7c7f0ba3 = PAS DE SYNCHRONISATION

# Your hosts on every device. Just sign in.
t88dd5f11 = Vos serveurs sur chaque appareil. Il suffit de vous connecter.

# Hosts, passwords, keys and snippets stay on this computer for now.
td2cff7db = Les serveurs, mots de passe, clés et extraits restent pour l'instant sur cet ordinateur.

# See shellwing cloud
t88cbb4e0 = Découvrir shellwing cloud

# A folder, WebDAV, S3 or Git of your own:
t42ad626a = Un dossier, WebDAV, S3 ou Git à vous :

# Settings › Sync
t6790eaeb = Réglages › Synchronisation

# SYNC
t476c685a = SYNCHRONISATION

# Open Settings › Sync
tbef0fba1 = Ouvrir Réglages › Synchronisation

# With {place} · {how}
t9b0b52b1 = Avec { $place } · { $how }

# With {place}
t6c9fa51a = Avec { $place }

# Synced · {when}
ta250b3ba = Synchronisé · { $when }

# Set up
t43c06abc = Configurer

# Syncing…
t8ad2ae06 = Synchronisation…

# Not synced
t4d1a6724 = Non synchronisé

# Paused: the vault is locked
tfff0fb2a = En pause : le coffre est verrouillé

# With {place}, once it is open
tf75bc464 = Avec { $place }, une fois le coffre ouvert

# Sync through {service} needs Plus
t62388dc7 = La synchronisation par { $service } nécessite Plus

# Nothing syncs until a key is back. The vault and {place} are left as they are.
t5f79de7f = Rien n'est synchronisé tant qu'une clé n'est pas de retour. Le coffre et { $place } restent tels quels.

# Renew
t9a23808e = Renouveler

# Sync now
ta34dd8fe = Synchroniser maintenant

# Hosts, saved passwords, keys and snippets follow you to every computer.
t025d99af = Serveurs, mots de passe enregistrés, clés et extraits vous suivent sur chaque ordinateur.

# Nothing to set up: no folder, no server, no key to type on a new device.
tde7b1d58 = Rien à configurer : aucun dossier, aucun serveur, aucune clé à saisir sur un nouvel appareil.

# Encrypted on your devices: shellwing never sees your secrets.
t35aecaf3 = Chiffré sur vos appareils : shellwing ne voit jamais vos secrets.

# Create an account
td7f6c093 = Créer un compte

# or continue with
t2f60c9bf = ou continuer avec

# Your hosts on every device, through a place you choose.
t4c93dc54 = Vos serveurs sur chaque appareil, par un emplacement que vous choisissez.

# Hosts, saved passwords, keys and snippets follow you to every device.
t692b2012 = Serveurs, mots de passe enregistrés, clés et extraits vous suivent sur chaque appareil.

# End-to-end encrypted: everything is encrypted on your device, with your vault's key, before it leaves.
t8c0f4059 = Chiffré de bout en bout : tout est chiffré sur votre appareil, avec la clé du coffre, avant d'en partir.

# The place keeps only encrypted files: neither it nor whoever runs it sees a host, a password or a key.
tfb9f74c2 = L'emplacement ne garde que des fichiers chiffrés : ni lui ni qui le gère ne voit un serveur, un mot de passe ou une clé.

# Rather not keep it yourself?
t616f184a = Vous préférez ne pas l'héberger vous-même ?

# shellwing cloud keeps it for you: sign in on each device, and that is all. Still end-to-end encrypted.
t81dee99e = shellwing cloud s'en charge pour vous : connectez-vous sur chaque appareil, c'est tout. Toujours chiffré de bout en bout.

# shellwing cloud is coming: signing in opens with it.
t8de35792 = shellwing cloud arrive bientôt : la connexion au compte ouvrira avec lui.

# {n} host · coming soon | {n} hosts · coming soon
t08904d1a =
    { $n ->
        [one] { $n } serveur · bientôt disponible
       *[other] { $n } serveurs · bientôt disponible
    }

# unlimited · coming soon
t7c4d88dd = illimité · bientôt disponible

# just now
ta715ef0f = à l'instant

# a minute ago
t85ac693d = il y a une minute

# {n} minute ago | {n} minutes ago
t6c7302d6 =
    { $n ->
        [one] il y a { $n } minute
       *[other] il y a { $n } minutes
    }

# an hour ago
t84377069 = il y a une heure

# {n} hour ago | {n} hours ago
t137b052e =
    { $n ->
        [one] il y a { $n } heure
       *[other] il y a { $n } heures
    }

# {n} day ago | {n} days ago
tb9fa7744 =
    { $n ->
        [one] il y a { $n } jour
       *[other] il y a { $n } jours
    }

# Find a tab: host, user, title
t187bd0b5 = Cherchez un onglet : serveur, utilisateur, titre

# {n} tab | {n} tabs
t09a24eca =
    { $n ->
        [one] { $n } onglet
       *[other] { $n } onglets
    }

# {n} pane | {n} panes
tb53e7b62 =
    { $n ->
        [one] { $n } volet
       *[other] { $n } volets
    }

# this tab
tfd01d10a = cet onglet

# Tab {number}
te154cf6f = Onglet { $number }

# No tab matches.
t9b01e94e = Aucun onglet ne correspond.

# ↑↓ choose
t983339a6 = ↑↓ choisir

# Enter go to it
td90b12ab = Enter y aller

# Cmd+W close it
t6246d272 = Cmd+W le fermer

# Ctrl+W close it
t82a6adaf = Ctrl+W le fermer

# Find
t3e1cd17a = Rechercher

# Invalid pattern
t5b9dcaca = Motif non valide

# No results
tdd4785bc = Aucun résultat

# {current} of {total}{more}
ta6206114 = { $current } sur { $total }{ $more }

# {total} found{more}
t59fb4764 = Résultats : { $total }{ $more }

# ↓ Back to bottom (Shift+End)
t5a2b7304 = ↓ Revenir en bas (Shift+End)

# A full-screen program is running in this pane: leave it, then try again.
t20301272 = Un programme plein écran s'exécute dans ce panneau : quittez-le, puis réessayez.

# Removed {n} file. | Removed {n} files.
t0f179fa4 =
    { $n ->
        [one] { $n } fichier supprimé.
       *[other] { $n } fichiers supprimés.
    }

# Not kept: {e}
tc12e4203 = Non conservée : { $e }

# {path} stays when the tab closes.
t4d349d57 = { $path } reste à la fermeture de l'onglet.

# {n} file stays when the tab closes. | {n} files stay when the tab closes.
t500558bd =
    { $n ->
        [one] { $n } fichier reste à la fermeture de l'onglet.
       *[other] { $n } fichiers restent à la fermeture de l'onglet.
    }

# What was there before is {path}.
td07a4718 = Ce qui s'y trouvait avant est maintenant { $path }.

# {name} is loaded into this shell.
t5bc879d1 = { $name } est chargé dans ce shell.

# Log saved: {path}
tcc43a8d9 = Journal enregistré : { $path }

# Logging to {path}
td2342a94 = Journalisation dans { $path }

# Cannot log: {e}
tb673f869 = Journalisation impossible : { $e }

# Saved as HTML: {path}
t21558f46 = Enregistré en HTML : { $path }

# Saved as text: {path}
t17977298 = Enregistré en texte : { $path }

# Keep
t555cbe68 = Garder

# logging
t897ecb9e = journalisation

# listening
t77104bea = en écoute

# Installing {key} on {host}…
t9e6d8462 = Installation de { $key } sur { $host }…

# the connection ended
t36d02558 = la connexion s'est terminée

# {key} is installed on {host}.
t4ae79143 = { $key } est installée sur { $host }.

# {host} has {key} already.
t12a2b3c2 = { $host } a déjà { $key }.

# {key} was not installed on {host}: {why}
t25610553 = { $key } n'a pas été installée sur { $host } : { $why }

# Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this computer: allow it only if you trust them.
t108152c1 = Connecté sans ce que demandent ces serveurs de la collection d'une organisation. Ce sont les personnes pouvant modifier la collection qui le définissent, et cela agit sur cet ordinateur : ne l'autorisez que si vous leur faites confiance.

# Not now
t2c3d6fce = Pas maintenant

# Allow and reconnect
t6f3784ee = Autoriser et se reconnecter

# {key} is installed on {host}. Sign in to {host} with it from now on?
ta04e62fb = { $key } est installée sur { $host }. Se connecter désormais à { $host } avec elle ?

# Use it for {host}
t704df588 = L'utiliser pour { $host }

# Match case (Alt+C)
t692d685e = Respecter la casse (Alt+C)

# Regular expression (Alt+R)
tc1b10302 = Expression régulière (Alt+R)

# Drop to type their paths
t65840017 = Déposez pour taper leurs chemins

# Drop to upload to {dir}
ta7f589b0 = Déposez pour téléverser dans { $dir }

# Drop to upload to the home folder
t1514f805 = Déposez pour téléverser dans le dossier personnel

# The Files panel browses a server over SFTP; this pane is a shell on this computer.
t0e83f1c9 = Le panneau Fichiers parcourt un serveur via SFTP ; ce volet est un shell sur cet ordinateur.

# Saved in the vault.
t0d69c4e6 = Enregistré dans le coffre.

# Save the password for {target} in the vault?
tceb19137 = Enregistrer le mot de passe de { $target } dans le coffre ?

# Save the passphrase of {key_path} in the vault?
tc75d3456 = Enregistrer la phrase secrète de { $key_path } dans le coffre ?

# The host key for {host} has changed.
t1e510d66 = La clé du serveur { $host } a changé.

# If the server was reinstalled or its key replaced, trust the new key. If you do not know why it changed, do not: someone may be between you and the server, reading what you send.
t26f8b8a1 = Si le serveur a été réinstallé ou sa clé remplacée, faites confiance à la nouvelle clé. Si vous ne savez pas pourquoi elle a changé, ne le faites pas : quelqu'un pourrait se trouver entre vous et le serveur et lire ce que vous envoyez.

# Known
t3f42d62c = Connue

# {old}  (known_hosts line {line})
t8797a1b8 = { $old }  (ligne { $line } de known_hosts)

# Now
t8b3dc597 = Actuelle

# Trust the new key and connect
t48aebd90 = Faire confiance à la nouvelle clé et se connecter

# Not trusted: {e}
tdfcff622 = Non approuvée : { $e }

# Connection lost. Trying again in {seconds} s (attempt {attempt} of {attempts}).
t63f1b6c3 = Connexion perdue. Nouvelle tentative dans { $seconds } s (tentative { $attempt } sur { $attempts }).

# Gave up after {n} attempt. Enter tries again. | Gave up after {n} attempts. Enter tries again.
t446dfb2c =
    { $n ->
        [one] Abandon après { $n } tentative. Enter réessaie.
       *[other] Abandon après { $n } tentatives. Enter réessaie.
    }

# Connection lost. Enter tries again.
t1ca41f48 = Connexion perdue. Enter réessaie.

# {why}. Enter starts it again.
tcad1f44f = { $why }. Enter le relance.

# {why}. Enter reconnects.
t9788f089 = { $why }. Enter reconnecte.

# Could not connect. Enter tries again.
tfbba91f8 = Connexion impossible. Enter réessaie.

# Stop (Esc)
t47aaed65 = Arrêter (Esc)

# Start again (Enter)
tbfd489be = Relancer (Enter)

# Reconnect (Enter)
t06029ac3 = Reconnecter (Enter)

# Font size {size}
t3fc7bcbc = Taille de police { $size }

# The pasted text could run commands. Paste again within 5 s to send it anyway.
t6e9aeddb = Le texte collé pourrait exécuter des commandes. Collez de nouveau dans les 5 s pour l'envoyer quand même.

# Logging stopped: {e}
t435e7ac0 = Journalisation arrêtée : { $e }

# Command Palette…
t14aa6ff7 = Palette de commandes…

# Snippets…
t2b3c5b61 = Extraits…

# Load Environment…
td34b2cc0 = Charger un environnement…

# Place Config File…
t49f82f0c = Déposer un fichier de configuration…

# Keep a File in the Vault…
t25c07703 = Conserver un fichier dans le coffre…

# Keep {names} on the host
t80142336 = Garder { $names } sur le serveur

# Remove {names}
t4efeb00b = Supprimer { $names }

# Unload {names}
t362b9a48 = Décharger { $names }

# Find…
t1ecb565a = Rechercher…

# Hide Files
t55bc30ae = Masquer les fichiers

# Browse Files (SFTP)
tf41b1da0 = Parcourir les fichiers (SFTP)

# Forward a Port…
te7550adc = Rediriger un port…

# Save Output as Text…
tffbf1682 = Enregistrer la sortie en texte…

# Save Output as HTML…
t30c151b0 = Enregistrer la sortie en HTML…

# with colors
te0d866bb = avec les couleurs

# Stop Logging
td281e470 = Arrêter la journalisation

# Start Logging
t72c41b76 = Démarrer la journalisation

# Stop AI Reading This Pane
t9880e65f = Arrêter la lecture de ce volet par l'AI

# Let AI Read This Pane…
ta9b9606a = Laisser l'AI lire ce volet…

# Split Right
t50db06c1 = Diviser à droite

# Split Down
t1165de29 = Diviser vers le bas

# Close Pane
t21a947cf = Fermer le volet

# {client} may read this pane · {n} min left
ta9958111 = { $client } peut lire ce volet · encore { $n } min

# {client} wants to reach {host}, whose host key is not in known_hosts: AI activity has it, waiting for you.
tb7c4470c = { $client } veut joindre { $host }, dont la clé de serveur est absente de known_hosts : cela vous attend dans Activité AI.

# {client} wants to run a command on {host}: AI activity has it, waiting for you.
tc4369c9f = { $client } veut exécuter une commande sur { $host } : elle vous attend dans Activité AI.

# Paused: {client} waits until you let it go on.
t56154080 = En pause : { $client } attend que vous le laissiez continuer.

# {client} is using this tab: {n} command so far. | {client} is using this tab: {n} commands so far.
ta805a0f4 =
    { $n ->
        [one] { $client } utilise cet onglet : { $n } commande jusqu'ici.
       *[other] { $client } utilise cet onglet : { $n } commandes jusqu'ici.
    }

# Let it go on
t6f36d148 = Laisser continuer

# Take access back
td619baa7 = Retirer l'accès

# No AI client is let in yet: Settings › AI adds one.
tdabeeb56 = Aucun client d'AI pour l'instant : Réglages › AI en ajoute un.

# Let an AI client read this pane for {n} minutes?
t5bc3e821 = Laisser un client d'AI lire ce volet pendant { $n } minutes ?

# It reads the pane's text: what programs printed, and what you typed at the prompt. It types nothing. You can stop it at any time.
tbabe0f81 = Il lit le texte du volet : ce que les programmes ont affiché et ce que vous avez tapé à l'invite. Il ne tape rien. Vous pouvez l'arrêter à tout moment.

# Config files · {category}
t59edc3e9 = Fichiers de configuration · { $category }

# placed: Enter places it again
taf8f6d41 = déposé : Enter le dépose de nouveau

# {name} · {size} · permissions {mode}
ta22bb64e = { $name } · { $size } · permissions { $mode }

# Where on {host}
t0f76d445 = Où sur { $host }

# Cannot place {name}: {e}
t1383f29b = Impossible de déposer { $name } : { $e }

# Replace the one placed here until the tab closes
t5ca1c37e = Remplacer celui déposé ici jusqu'à la fermeture de l'onglet

# What was there before still comes back when the tab closes.
t55130ddc = Ce qui était là avant revient à la fermeture de l'onglet.

# Keep the one placed here
t840a8b5a = Garder celui déposé ici

# It stays when the tab closes.
tb2bc8f3b = Il reste à la fermeture de l'onglet.

# {path} holds it already.
t3ec4172b = { $path } le contient déjà.

# Place it to stay
t698a38cf = Le déposer pour qu'il reste

# Place it until the tab closes
t19537c52 = Le déposer jusqu'à la fermeture de l'onglet

# Then it is taken away.
t1302797a = Il est ensuite retiré.

# Replace it, keeping the old one
tc95f7291 = Le remplacer en gardant l'ancien

# As {path}
tfb10a76a = Sous { $path }

# Replace it
t1e17fc0c = Le remplacer

# The one there now is gone.
t7fa127b9 = Celui d'à présent disparaît.

# Replace the file there until the tab closes
t7e646019 = Remplacer le fichier là jusqu'à la fermeture de l'onglet

# The one there now is set aside, and comes back when the tab closes.
t8c121382 = Celui d'à présent est mis de côté, et revient à la fermeture de l'onglet.

# {path} is there already…
td716b366 = { $path } existe déjà…

# Place at {path}…
tdcc97a76 = Déposer sous { $path }…

# Placed {name} at {path} until the tab closes.
t59328aae = { $name } déposé sous { $path } jusqu'à la fermeture de l'onglet.

# Placed {name} at {path}.
tfce33e2b = { $name } déposé sous { $path }.

# Took away {n} config file left here from before. | Took away {n} config files left here from before.
ta674430e =
    { $n ->
        [one] { $n } fichier de configuration laissé auparavant a été retiré.
       *[other] { $n } fichiers de configuration laissés auparavant ont été retirés.
    }

# Left {path} as it is: it changed since it was placed.
tccbb9d92 = { $path } laissé tel quel : il a changé depuis son dépôt.

# Kept encrypted as a config file, for this host, up to {max} KB.
tf7742770 = Conservé chiffré comme fichier de configuration, pour ce serveur, jusqu'à { $max } Ko.

# A file on {host} to keep in the vault
t63904f7b = Un fichier sur { $host } à conserver dans le coffre

# Kept {path} in the vault: see Settings › Config files.
t8589664d = { $path } conservé dans le coffre : voir Réglages › Fichiers de configuration.

# Removing the config files placed…
tbd123099 = Suppression des fichiers de configuration déposés…

# shellwing {plan} is yours on this device.
t747af1aa = shellwing { $plan } est à vous sur cet appareil.

# The license key is removed from this device.
t30d0a5c0 = La clé de licence est retirée de cet appareil.

# The vault is not open: open it to keep a license key.
tf741233b = Le coffre n'est pas ouvert : ouvrez-le pour garder une clé de licence.

# Cannot keep the license key: {e}
t38dd3fb5 = Impossible de garder la clé de licence : { $e }

# Open a tab first
t6460fddf = Ouvrez d'abord un onglet

# Connect first
t0b55252f = Connectez-vous d'abord

# Notes for {host}
ta77bd589 = Notes pour { $host }

# Notes · {category}
tbb112cdf = Notes · { $category }

# The window closed.
t26993482 = La fenêtre s'est fermée.

# its collection's settings for {names} wait until you allow them, on a tab to it
t3306232b = les réglages de sa collection pour { $names } attendent que vous les autorisiez, dans un onglet vers lui

# Stop and close
tb789bdac = Arrêter et fermer

# Close the tab?
tc626ae98 = Fermer l'onglet ?

# It is still running: closing stops it on the hosts it has not ended on.
t853369a2 = Il est toujours en cours : fermer l'arrête sur les serveurs où il n'est pas terminé.

# the system's package manager
t11465c20 = le gestionnaire de paquets du système

# the App Store
ta8cbd72e = l'App Store

# the Microsoft Store
t1df799a1 = le Microsoft Store

# shellwing {version} is out: {by} updates it ({command}).
t270e30ba = shellwing { $version } est disponible : mise à jour via { $by } ({ $command }).

# shellwing {version} is out: {by} updates it.
t34c8e3f2 = shellwing { $version } est disponible : mise à jour via { $by }.

# No folder to download to.
t2bfc1370 = Aucun dossier où télécharger.

# shellwing {version} is ready: it is installed when you quit, or now with Restart.
t4cc4357e = shellwing { $version } est prêt : il s'installe quand vous quittez, ou maintenant avec Redémarrer.

# Restart to update
tbbbbda26 = Redémarrer pour mettre à jour

# Update available
t676409df = Mise à jour disponible

# Downloading… {got} of {total}
taee668c2 = Téléchargement… { $got } sur { $total }

# Downloading… {got}
t4873b921 = Téléchargement… { $got }

# New host…
t13806b73 = Nouveau serveur…

# Manage access…
t4003f650 = Gérer l'accès…

# Give its key…
t5f2231e7 = Donner sa clé…

# Secrets to change…
tdba41f83 = Secrets à changer…

# shellwing reads your SSH config and keys from this folder, and adds the hosts you trust to known_hosts.
tca1caced = shellwing lit votre configuration SSH et vos clés dans ce dossier, et ajoute à known_hosts les hôtes auxquels vous faites confiance.

# shellwing syncs your vault through this folder.
t43080182 = shellwing synchronise votre coffre par ce dossier.

# shellwing keeps session logs in this folder.
t376f3374 = shellwing garde les journaux de session dans ce dossier.

# shellwing copies your hosts, settings and vault from this folder, shellwing.app's. shellwing.app keeps them too.
tf6a02287 = shellwing copie vos hôtes, vos réglages et votre coffre depuis ce dossier, celui de shellwing.app. shellwing.app les garde aussi.

# Copied. Quit shellwing and open it again: it opens with the vault from shellwing.app.
t3d64bce0 = Copié. Quittez shellwing et rouvrez-le : il s'ouvrira avec le coffre de shellwing.app.

# Copied, without its key: quit shellwing and open it again, then open the vault with its passphrase or recovery key.
tc0528c95 = Copié, sans sa clé : quittez shellwing et rouvrez-le, puis ouvrez le coffre avec sa phrase secrète ou sa clé de récupération.

# Over SSH only
t14e43465 = Par SSH uniquement

# Snippets · {category}
t85f58d76 = Extraits · { $category }

# Enter · Alt+Enter: {n} pane | Enter · Alt+Enter: {n} panes
t3bbceccc =
    { $n ->
        [one] Enter · Alt+Enter : { $n } volet
       *[other] Enter · Alt+Enter : { $n } volets
    }

# Snippet library…
tff254ce3 = Bibliothèque d'extraits…

# {n} ready command to add | {n} ready commands to add
t134e12f0 =
    { $n ->
        [one] { $n } commande prête à ajouter
       *[other] { $n } commandes prêtes à ajouter
    }

# Open a tab first · Alt+Enter: add…
tcd0bb8f7 = Ouvrez d'abord un onglet · Alt+Enter : ajouter…

# Enter types it · Alt+Enter: add…
t7556b445 = Enter la saisit · Alt+Enter : ajouter…

# Library · {tool}
t8f5c1ee7 = Bibliothèque · { $tool }

# Open a tab first: a snippet runs in the focused pane.
t45260fd2 = Ouvrez d'abord un onglet : un extrait s'exécute dans le volet sélectionné.

# in this pane
t57139bb8 = dans ce volet

# in {n} pane | in {n} panes
tca97c422 =
    { $n ->
        [one] dans { $n } volet
       *[other] dans { $n } volets
    }

# {snippet} · {panes} · {name} ({at} of {total})
t6748f755 = { $snippet } · { $panes } · { $name } ({ $at } sur { $total })

# Will run
teaaf5750 = Sera exécuté

# An environment this needs was deleted: edit the snippet.
tb37e7456 = Un environnement requis par celui-ci a été supprimé : modifiez l'extrait.

# loaded: Enter loads it again
t1a97d76a = chargé : Entrée le recharge

# Split the tab first: there is one pane to type in.
t72699bd1 = Divisez d'abord l'onglet : il n'y a qu'un volet où saisir.

# Close the pane?
tf2b43783 = Fermer le volet ?

# The connection to {one} is open; closing ends it.
t7958d376 = La connexion à { $one } est ouverte ; fermer y met fin.

# {n} connection is open; closing ends it. | {n} connections are open; closing ends them.
tbac763bb =
    { $n ->
        [one] { $n } connexion est ouverte ; fermer y met fin.
       *[other] { $n } connexions sont ouvertes ; fermer y met fin.
    }

# Not allowed: {e}
t839d4e8b = Non autorisé : { $e }

# Cannot open a terminal: {e}
t3ffc1c98 = Impossible d'ouvrir un terminal : { $e }

# shellwing cannot lock here: this system has no way to ask that it is you.
t222eeef4 = shellwing ne peut pas se verrouiller ici : ce système n'a aucun moyen de confirmer que c'est vous.

# A connection is open; quitting closes it.
tf3732b18 = Une connexion est ouverte ; quitter la ferme.

# {n} connection is open; quitting closes it. | {n} connections are open; quitting closes them.
td41065cb =
    { $n ->
        [one] { $n } connexion est ouverte ; quitter la ferme.
       *[other] { $n } connexions sont ouvertes ; quitter les ferme.
    }

# Restart
t2f44ed8c = Redémarrer

# Restart to install the update?
tdab4b0cf = Redémarrer pour installer la mise à jour ?

# Quit shellwing?
tfa31f588 = Quitter shellwing ?

# Syncing the notes before quitting…
tb66945de = Synchronisation des notes avant de quitter…

# Choose a host on the left to connect.
tf7759ebb = Choisissez un serveur à gauche pour vous connecter.

# Unlock the vault…
tdf659182 = Déverrouiller le coffre…

# Snippets, environments and config files are in it.
t1646a763 = Les extraits, environnements et fichiers de configuration y sont.

# Another tab to {title}
ta46c00f0 = Un autre onglet vers { $title }

# Split right, to {title}
tef0930dc = Diviser à droite, vers { $title }

# Split down, to {title}
tfe6ae2e4 = Diviser vers le bas, vers { $title }

# Close the tab
t1c6c1637 = Fermer l'onglet

# Stop typing in every pane
tfa86f71a = Arrêter la saisie dans tous les volets

# Type in every pane of this tab
t047bdf97 = Saisir dans tous les volets de cet onglet

# All {count} tabs, by host…
t4780291e = Les { $count } onglets, par serveur…

# Find in {title}…
t9f86553f = Rechercher dans { $title }…

# Save the output of {title} as text…
t8947128e = Enregistrer la sortie de { $title } en texte…

# Save the output of {title} as HTML, with colors…
t1c2d8b8c = Enregistrer la sortie de { $title } en HTML, avec les couleurs…

# Stop logging {title}
t87730020 = Arrêter la journalisation de { $title }

# Log {title} to a file
t2f1b2b25 = Journaliser { $title } dans un fichier

# Hide the files
td567c539 = Masquer les fichiers

# Files on {title}
t13c5bc91 = Fichiers sur { $title }

# Forward a port through {title}…
t9f033387 = Rediriger un port via { $title }…

# Unload environment: {names}
tbe80f7b5 = Décharger l'environnement : { $names }

# Run on hosts…
t8ceaeff0 = Exécuter sur des serveurs…

# Change theme…
t85a401b4 = Changer de thème…

# Hide the host list
td7560c88 = Masquer la liste des serveurs

# Show the host list
t4754a8f9 = Afficher la liste des serveurs

# Saved passwords and passphrases…
tdfc17c92 = Mots de passe et phrases secrètes enregistrés…

# Lock the vault
tc05449a1 = Verrouiller le coffre

# Lock shellwing
ta4580143 = Verrouiller shellwing

# Sync now with {place}
t8aad97ad = Synchroniser maintenant avec { $place }

# Secrets to change in {name}…
t6dbdbc5f = Secrets à changer dans { $name }…

# Somebody who lost access could read them
t19bcc0de = Une personne qui a perdu l'accès pouvait les lire

# Manage access to {name}…
t56bf0afe = Gérer l'accès à { $name }…

# Who may connect, edit or manage it
t63fb49f5 = Qui peut s'y connecter, la modifier ou la gérer

# Give the key of {name}…
t57ffca8e = Donner la clé de { $name }…

# To the people granted it who wait for it
tee158d1d = Aux personnes autorisées qui l'attendent

# Sync passwords with a folder…
t74de6b57 = Synchroniser les mots de passe avec un dossier…

# Sync passwords with a server…
tc73a9bf6 = Synchroniser les mots de passe avec un serveur…

# Restart to install shellwing {version}
taadea299 = Redémarrer pour installer shellwing { $version }

# shellwing {version} is out…
tab699ac8 = shellwing { $version } est disponible…

# Check for updates
t70ad7706 = Rechercher des mises à jour

# New group…
t2c0113fa = Nouveau groupe…

# Undo import from {app}
t971f8deb = Annuler l'import depuis { $app }

# Edit host {name}…
te6b404e6 = Modifier le serveur { $name }…

# Edit hosts.toml
tbfa1762c = Modifier hosts.toml

# Edit config.toml
tf108a14d = Modifier config.toml

# No snippet for this host: add one in Settings › Snippets.
tdd2847bb = Aucun extrait pour ce serveur : ajoutez-en un dans Réglages › Extraits.

# No config file for this host: add one in Settings › Config files.
t4b38a37d = Aucun fichier de configuration pour ce serveur : ajoutez-en un dans Réglages › Fichiers de configuration.

# No environment for this host: add one in Settings › Environments.
t1b95315b = Aucun environnement pour ce serveur : ajoutez-en un dans Réglages › Environnements.

# This host uses the theme `{t}` from hosts.toml; change it there.
td55512c8 = Ce serveur utilise le thème `{ $t }` de hosts.toml ; modifiez-le là.

# Synced {n} change from other devices. | Synced {n} changes from other devices.
tffe9e6a0 =
    { $n ->
        [one] { $n } modification synchronisée depuis d'autres appareils.
       *[other] { $n } modifications synchronisées depuis d'autres appareils.
    }

# A note was changed on two devices: the other version is kept as {title}.
t9024ea9c = Une note a été modifiée sur deux appareils : l'autre version est conservée sous le nom { $title }.

# {n} note was changed on two devices: the other version is kept beside it. | {n} notes were changed on two devices: the other versions are kept beside them.
tbe970732 =
    { $n ->
        [one] { $n } note a été modifiée sur deux appareils : l'autre version est conservée à côté.
       *[other] { $n } notes ont été modifiées sur deux appareils : les autres versions sont conservées à côté.
    }

# Somebody lost access to {name}: its key is replaced. Change what they could read: Secrets to change in {name}, in the palette.
t6b22b8e8 = Une personne a perdu l'accès à { $name } : sa clé a été remplacée. Changez ce qu'elle pouvait lire : Secrets à changer dans { $name }, dans la palette.

# Somebody lost access to {name}: its key is replaced.
t189f91dc = Une personne a perdu l'accès à { $name } : sa clé a été remplacée.

# Another device started over at {place}: this device stopped syncing there. Connect again in Settings › Sync to join the vault there.
tc6181798 = Un autre appareil a recommencé à { $place } : cet appareil a arrêté d’y synchroniser. Reconnectez-vous dans Réglages › Synchronisation pour rejoindre le coffre qui s’y trouve.

# Sync: {e}
t8cb8c8c3 = Synchronisation : { $e }

# The other device refused to let this one in.
t1d4ed983 = L'autre appareil a refusé l'ajout de celui-ci.

# No device let this one in within 10 minutes. Ask again, or use the recovery key.
t410f845d = Aucun appareil n'a accepté celui-ci dans les 10 minutes. Redemandez, ou utilisez la clé de récupération.

# Pairing: {e}
te7df26f8 = Association : { $e }

# Let {device} into this vault?
tfab743ab = Ajouter { $device } à ce coffre ?

# It gets everything the vault holds: passwords, keys, snippets and hosts. Approve only if {device} shows the code {code}.
tc6029096 = Il obtient tout ce que contient le coffre : mots de passe, clés, extraits et serveurs. N'approuvez que si { $device } affiche le code { $code }.

# Approve
te6edf55a = Approuver

# The vault is locked
t78b7a6ee = Le coffre est verrouillé

# Its passphrase opens it, or its recovery key (13 groups of four). Esc leaves it locked: Unlock the vault, in the palette, asks again.
t5eb207c8 = Sa phrase secrète l'ouvre, ou sa clé de récupération (13 groupes de quatre). Esc le laisse verrouillé : Déverrouiller le coffre, dans la palette, redemande.

# The system keychain lost the vault's key
t444b9525 = Le trousseau du système a perdu la clé du coffre

# Its recovery key (13 groups of four) opens it, and puts the key back in the keychain.
ta628efeb = Sa clé de récupération (13 groupes de quatre) l'ouvre, et remet la clé dans le trousseau.

# {name} is asking
ta753cd6b = { $name } demande

# Or type the passphrase here.
tb78be92d = Ou saisissez la phrase secrète ici.

# The vault's passphrase, or its recovery key
t81044cdb = La phrase secrète du coffre, ou sa clé de récupération

# The recovery key
tbaa8dc18 = La clé de récupération

# The vault is open.
t3773d56a = Le coffre est ouvert.

# Not opened that way: {e}
t7693053c = Non ouvert de cette façon : { $e }

# Type it again
ta4c19926 = Saisissez-la de nouveau

# To be sure of it.
te7d01782 = Pour en être sûr.

# There is no system keychain to keep the vault's key
t04970b55 = Il n'y a pas de trousseau du système pour conserver la clé du coffre

# A passphrase keeps it instead: you type it when shellwing starts. At least {min} characters. Esc: no saved passwords, keys or sync this time.
t2fd0f1b3 = Une phrase secrète la conserve à la place : vous la saisissez au démarrage de shellwing. Au moins { $min } caractères. Esc : pas de mots de passe enregistrés, de clés ni de synchronisation cette fois.

# A passphrase for the vault
t25841dd8 = Une phrase secrète pour le coffre

# It opens the vault where the system keychain cannot. At least {min} characters.
tf7ebf632 = Elle ouvre le coffre là où le trousseau du système ne le peut pas. Au moins { $min } caractères.

# Easy to guess: strength {strength} of 4
tfef8d16e = Facile à deviner : force { $strength } sur 4

# Someone with this computer's files could find it and open the vault. Type it again to keep it, or type a stronger one instead: several unrelated words work well.
t1c53c624 = Quiconque obtient les fichiers de cet ordinateur pourrait la trouver et ouvrir le coffre. Saisissez-la à nouveau pour la garder, ou saisissez-en une plus forte à la place : plusieurs mots sans rapport conviennent bien.

# For this computer only
t74f54351 = Pour cet ordinateur uniquement

# It keeps the vault's key here, and never leaves it. What syncs is sealed with other keys: the recovery key, and the sync passphrase if one is set.
t2b0ec831 = Elle garde ici la clé du coffre et ne quitte jamais cet ordinateur. Ce qui est synchronisé est scellé par d'autres clés : la clé de récupération et, si elle est définie, la phrase secrète de synchronisation.

# A passphrase
tf2500b30 = Une phrase secrète

# That does not open it: {e}.
tdcd34ef8 = Cela ne l'ouvre pas : { $e }.

# The vault stays locked: {e}
t05ea3b39 = Le coffre reste verrouillé : { $e }

# Too short: at least {min} characters.
tff7b3675 = Trop courte : au moins { $min } caractères.

# The two were not the same.
t60aece29 = Les deux ne sont pas identiques.

# Recovery key
t02904a59 = Clé de récupération

# Enter copies
t4cc7b1ae = Enter copie

# Write this key down and keep it safe.
t86925e9b = Notez cette clé et conservez-la en lieu sûr.

# It opens the vault if the passphrase is forgotten; Settings › Vault shows it again.
t1de04861 = Elle ouvre le coffre si la phrase secrète est oubliée ; Réglages › Coffre l'affiche de nouveau.

# The vault is ready; its passphrase keeps it.
t41eb3235 = Le coffre est prêt ; sa phrase secrète le protège.

# The passphrase opens the vault too now.
tb612b2c2 = La phrase secrète ouvre désormais aussi le coffre.

# No passphrase set: {e}
t41c038bf = Aucune phrase secrète définie : { $e }

# A passphrase that joins new devices
tde75a705 = Une phrase secrète pour ajouter de nouveaux appareils

# Typed on a new device that syncs the same folder, instead of the recovery key. Anyone who can read the folder can try to guess it: four or more unrelated words, at least {min} characters.
t703339bb = Saisie sur un nouvel appareil qui synchronise le même dossier, au lieu de la clé de récupération. Quiconque peut lire le dossier peut tenter de la deviner : quatre mots sans rapport ou plus, au moins { $min } caractères.

# A sync passphrase
ta0a73805 = Une phrase secrète de synchronisation

# {place} lets a passphrase join its vault
t2ac4c55f = { $place } permet d'ajouter des appareils à son coffre avec une phrase secrète

# The one set on a device that syncs (Settings › Sync). Secrets saved here are kept and merged.
t14a40721 = Celle définie sur un appareil qui synchronise (Réglages › Synchronisation). Les secrets enregistrés ici sont conservés et fusionnés.

# The sync passphrase
t9fb2f5f5 = La phrase secrète de synchronisation

# Too easy to guess (strength {strength} of 4; 3 is needed). Several unrelated words work well.
tb51562c6 = Trop facile à deviner (force { $strength } sur 4 ; 3 est requis). Plusieurs mots sans rapport conviennent bien.

# Not set: this device does not sync.
t3aadb1e5 = Non définie : cet appareil ne synchronise pas.

# Setting the sync passphrase…
tbf6d3ccf = Définition de la phrase secrète de synchronisation…

# New devices can join with the sync passphrase now.
t2bd178bc = Les nouveaux appareils peuvent désormais être ajoutés avec la phrase secrète de synchronisation.

# Not set: {e}
t8229a0e7 = Non définie : { $e }

# Joining…
taa884c51 = Ajout de l'appareil…

# Cannot join: {e}
t6d9d6813 = Ajout impossible : { $e }

# Approve it on a device that syncs
t70c052c8 = L'approuver sur un appareil qui synchronise

# That device asks whether to let this one in; you check both show the same code.
tb533a5e4 = Cet appareil demande s'il faut ajouter celui-ci ; vous vérifiez que les deux affichent le même code.

# Type the recovery key
te9ca27fa = Saisir la clé de récupération

# The 13 groups of four from when syncing started.
t23f96b77 = Les 13 groupes de quatre fournis au début de la synchronisation.

# Type the sync passphrase
t8cd53b17 = Saisir la phrase secrète de synchronisation

# The one a device that syncs set to let new devices join.
taf23bf2b = Celle qu'un appareil qui synchronise a définie pour permettre l'ajout de nouveaux appareils.

# Start over here
taae11fcb = Recommencer ici

# Delete the vault there, for every device, and sync this one instead.
t2f052f15 = Supprimer le coffre là-bas, pour chaque appareil, et synchroniser celui-ci à la place.

# {folder} holds a vault from another device: join it
t3ef84906 = { $folder } contient un coffre d'un autre appareil : le rejoindre

# It is deleted for every device. The devices that sync there stop syncing, and join the vault from here again. What each device holds stays on it.
t4724ef65 = Il est supprimé pour chaque appareil. Les appareils qui y synchronisent s’arrêtent et rejoignent le coffre d’ici. Ce que chaque appareil contient y reste.

# Delete and start over
t09c44b27 = Supprimer et recommencer

# Delete the vault at {place}?
tf1213c1e = Supprimer le coffre de { $place } ?

# Starting over…
t977f653f = Recommencement…

# Cannot sync: {e}
td3aecb42 = Synchronisation impossible : { $e }

# Code {code}
t0e7c074b = Code { $code }

# {device} asks whether to let this device in. Approve there if it shows this same code.
t24c15ff5 = { $device } demande s'il faut ajouter cet appareil. Approuvez là-bas s'il affiche ce même code.

# Waiting for a device that syncs
t6e41520f = En attente d'un appareil qui synchronise

# Open shellwing on a device that syncs this folder: it asks whether to let this one in. Esc cancels.
ted2b04ee = Ouvrez shellwing sur un appareil qui synchronise ce dossier : il demande s'il faut ajouter celui-ci. Esc annule.

# Sync with this folder
t8eb0599a = Synchroniser avec ce dossier

# Cannot keep the password: {e}
tcf7fa2ce = Impossible de conserver le mot de passe : { $e }

# it is still opening
tdc19bf2a = il est encore en cours d'ouverture

# Cannot sync: the vault: {why}.
tad5847da = Synchronisation impossible : le coffre : { $why }.

# This vault synced with another Microsoft account here
t2a5f6a77 = Ce coffre se synchronisait ici avec un autre compte Microsoft

# Your devices sync through one Microsoft account's OneDrive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t09c91085 = Vos appareils se synchronisent par le OneDrive d’un seul compte Microsoft. Si vous pensiez à celui utilisé auparavant, connectez-vous plutôt avec lui ; { $account } en est un autre, où vos autres appareils ne sont pas.

# Not connected: another Microsoft account.
teaa1105d = Non connecté : un autre compte Microsoft.

# This vault synced with another Dropbox account here
t6eac4fcd = Ce coffre se synchronisait ici avec un autre compte Dropbox

# Your devices sync through one Dropbox account. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t6eefe9fd = Vos appareils se synchronisent par un seul compte Dropbox. Si vous pensiez à celui utilisé auparavant, connectez-vous plutôt avec lui ; { $account } en est un autre, où vos autres appareils ne sont pas.

# Not connected: another Dropbox account.
t50118333 = Non connecté : un autre compte Dropbox.

# This vault synced with another Google account here
t034ab2ca = Ce coffre se synchronisait ici avec un autre compte Google

# Your devices sync through one Google account's Drive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t081948c0 = Vos appareils se synchronisent par le Drive d’un seul compte Google. Si vous pensiez à celui utilisé auparavant, connectez-vous plutôt avec lui ; { $account } en est un autre, où vos autres appareils ne sont pas.

# Not connected: another Google account.
t49ca10e8 = Non connecté : un autre compte Google.

# Use {account}
t6031bd93 = Utiliser { $account }

# Connecting to {place}…
tea99befd = Connexion à { $place }…

# What the vault keeps there is encrypted, but anyone can see how many hosts it holds and when your devices sync. A private repository is safer.
t5376e59a = Ce que le coffre y conserve est chiffré, mais tout le monde peut voir combien de serveurs il contient et quand vos appareils se synchronisent. Un dépôt privé est plus sûr.

# Use another repository
tbbd1ade5 = Utiliser un autre dépôt

# Anyone can read this repository
t8df04abb = Tout le monde peut lire ce dépôt

# Not connected: anyone can read this repository.
t649a5b7d = Non connecté : tout le monde peut lire ce dépôt.

# Connecting…
t4d2cf951 = Connexion…

# The vault: {why}.
t775cecf8 = Le coffre : { $why }.

# Joined: this device syncs with {place}.
t8992145b = Appareil ajouté : il se synchronise avec { $place }.

# Cannot save where the vault syncs: {e}
t7eec807c = Impossible d'enregistrer là où le coffre se synchronise : { $e }

# {folder} holds a vault from another device.
tccddb8cb = { $folder } contient un coffre d'un autre appareil.

# Type its recovery key to share it. Secrets saved here are kept and merged.
t7915bff9 = Saisissez sa clé de récupération pour le partager. Les secrets enregistrés ici sont conservés et fusionnés.

# That recovery key does not open it.
t2418fa69 = Cette clé de récupération ne l'ouvre pas.

# Check each group of four; letters and case do not need to be exact.
t6a984230 = Vérifiez chaque groupe de quatre ; les lettres et la casse n'ont pas besoin d'être exactes.

# Recovery key: XXXX-XXXX-…
t931d6f73 = Clé de récupération : XXXX-XXXX-…

# Connected
t7bf69370 = Connectés

# Other hosts · connected first
t63758b2c = Autres serveurs · connectés en premier

# Install {key} on…
t80b2a794 = Installer { $key } sur…

# {key} goes on here once connected.
t02f786c3 = { $key } est installée ici une fois connecté.

# no config directory
t33e2c7cb = aucun dossier de configuration

# {host} signs in with {key} from now on.
t054dfae0 = { $host } se connecte désormais avec { $key }.

# Cannot edit hosts.toml: {e}
t917924da = Impossible de modifier hosts.toml : { $e }

# Saved {name}.
t966c9f6d = { $name } enregistré.

# Collections need syncing with a shellwing server.
t2c569ab8 = Les collections doivent être synchronisées avec un serveur shellwing.

# Cannot list who waits: {e}
t27666c65 = Impossible de lister qui attend : { $e }

# Fingerprint {fingerprint}: compare it with the one on their Profile page, then give.
te5720513 = Empreinte { $fingerprint } : comparez-la à celle de sa page Profil, puis donnez la clé.

# Suspended in the organization: they can have it once they are back.
t52d41370 = Suspendu dans l'organisation : la personne pourra l'avoir à son retour.

# Has no encryption key yet: they sync the shellwing app with the server once.
t7c7319f3 = Pas encore de clé de chiffrement : la personne doit synchroniser une fois l'application shellwing avec le serveur.

# Everybody with access holds the key.
td9e661ee = Toutes les personnes ayant accès détiennent la clé.

# Give the key of {name} to whom?
t2cdda213 = Donner la clé de { $name } à qui ?

# Cannot read who has access: {e}
t5566362d = Impossible de lire qui a accès : { $e }

# {permission}, a group
t7a59c6dc = { $permission }, un groupe

# Grant somebody…
td007775d = Accorder l'accès à quelqu'un…

# A person or a group of the organization
tf1974207 = Une personne ou un groupe de l'organisation

# Who has access to {name}
t7a73df49 = Qui a accès à { $name }

# Owner: has Manage already
t430fba35 = Propriétaire : a déjà « Gérer »

# Suspended: has it once active again
td816223c = Suspendu : l'aura dès qu'il sera de nouveau actif

# A group: everybody in it
t185fe798 = Un groupe : tous ses membres

# Everybody of the organization has access already.
t65fbe8e5 = Toute l'organisation a déjà accès.

# Grant {name} to whom?
tc1a460bb = Accorder l'accès à { $name } à qui ?

# {detail} · now
t9ca9aebd = { $detail } · actuel

# Take access away
t095b309e = Retirer l'accès

# The collection gets a new key, which they never have
tf16d52b6 = La collection reçoit une nouvelle clé, que cette personne n'aura jamais

# What may {who} do in {name}?
tcfce5912 = Que peut faire { $who } dans { $name } ?

# {who} no longer has access to {name}.
tc39eb663 = { $who } n'a plus accès à { $name }.

# {who} has {permission} on {name} now.
tf84e42da = { $who } a maintenant « { $permission } » sur { $name }.

# {who} has {permission} on {name}. Give them its key once they wait for it: Give the key of {name}, in the palette.
t73393a50 = { $who } a « { $permission } » sur { $name }. Donnez-lui sa clé dès qu'il l'attend : Donner la clé de { $name }, dans la palette.

# Access was not changed: {e}
tdf3aeb2c = L'accès n'a pas été modifié : { $e }

# All changed: take this list away
tc0346301 = Tout est changé : retirer cette liste

# Change each where it is used, then here in the collection.
t4e94b74c = Changez chacun là où il est utilisé, puis ici dans la collection.

# Somebody who lost access to {name} could read these: change them
t4bd96d3f = Une personne qui a perdu l'accès à { $name } pouvait lire ceux-ci : changez-les

# {name} has the key of {collection} now.
t4dd83f7b = { $name } a maintenant la clé de { $collection }.

# The key was not given: {e}
t9260982f = La clé n'a pas été donnée : { $e }

# Saved the group {name}.
t58507cbd = Groupe { $name } enregistré.

# Deleted the group {name}.
t2dbe70db = Groupe { $name } supprimé.

# Imported {n} host from {app}. | Imported {n} hosts from {app}.
t57e0e370 =
    { $n ->
        [one] { $n } serveur importé depuis { $app }.
       *[other] { $n } serveurs importés depuis { $app }.
    }

# {n} left out. | {n} left out.
t96ae7881 =
    { $n ->
        [one] { $n } laissé de côté.
       *[other] { $n } laissés de côté.
    }

# The palette can undo it.
t21bfdf84 = La palette peut l'annuler.

# The import from {app} is undone.
t5f37b9b7 = L'import depuis { $app } est annulé.

# Session logs need Plus.
t02e04eec = Les journaux de session nécessitent Plus.

# Port 8080 here reaches localhost:80 as the server sees it.
t51796bc3 = Le port 8080 ici atteint localhost:80 tel que le serveur le voit.

# Port 9000 on the server reaches localhost:3000 here.
t79226dc9 = Le port 9000 du serveur atteint localhost:3000 ici.

# A SOCKS proxy on port 1080 here; connections go out from the server.
t8be5905e = Un proxy SOCKS sur le port 1080 ici ; les connexions sortent depuis le serveur.

# For this tab, until it is closed
tfe049b9e = Pour cet onglet, jusqu'à sa fermeture

# To forward on every connection, add it to the host's forward list in hosts.toml.
te97c1f00 = Pour rediriger à chaque connexion, ajoutez-la à la liste des redirections du serveur dans hosts.toml.

# Syncing. Write this key down and keep it safe.
t967ce868 = Synchronisation en cours. Notez cette clé et conservez-la en lieu sûr.

# The key of the synced vault.
te0a56fe7 = La clé du coffre synchronisé.

# Another device needs it to join; it also opens the vault if this device is lost.
ta32e11fd = Un autre appareil en a besoin pour être ajouté ; elle ouvre aussi le coffre si cet appareil est perdu.

# the vault is still opening
t0cf7277a = le coffre est encore en cours d'ouverture

# No saved passwords: {why}.
tf97d3647 = Aucun mot de passe enregistré : { $why }.

# Password for {target}
t2cd4c302 = Mot de passe de { $target }

# Enter to forget
t7512451f = Enter pour oublier

# Passphrase of {key_path}
t328fcceb = Phrase secrète de { $key_path }

# Cannot read the vault: {e}
taee646ba = Impossible de lire le coffre : { $e }

# Nothing saved yet: after a password works, the pane offers to save it.
t586cd916 = Rien d'enregistré pour l'instant : quand un mot de passe fonctionne, le volet propose de l'enregistrer.

# Pairing cancelled.
t9bf01ace = Association annulée.

# Cannot take the list away: {e}
t65900621 = Impossible de retirer la liste : { $e }

# Forgotten.
te8ff7bb9 = Oublié.

# Theme: {name}
ted8446cd = Thème : { $name }

# Cannot read the key: {e}
t744465b3 = Impossible de lire la clé : { $e }

# the system keychain does not hold the vault's key: without a passphrase, only the recovery key would open it
td554dbfe = le trousseau du système ne contient pas la clé du coffre : sans phrase secrète, seule la clé de récupération pourrait l'ouvrir

# The vault opens with the system keychain alone now.
t5426fdee = Le coffre s'ouvre désormais avec le trousseau du système seul.

# Passphrase kept: {e}.
tcc4fe4d2 = Phrase secrète conservée : { $e }.

# Presence
t834965a4 = Présence

# {name} opens the vault now, as its passphrase does.
t30f109d1 = { $name } ouvre désormais le coffre, comme sa phrase secrète.

# {name} no longer opens the vault.
t92f8fdac = { $name } n'ouvre plus le coffre.

# The vault is locked.
tc91b8040 = Le coffre est verrouillé.

# The vault cannot lock: the system keychain opens it, or it has no passphrase.
t2e6801fd = Le coffre ne peut pas se verrouiller : le trousseau du système l'ouvre, ou il n'a pas de phrase secrète.

# The vault's key is out of the system keychain: each start asks for the passphrase.
tc8dd0fb9 = La clé du coffre est retirée du trousseau du système : chaque démarrage demande la phrase secrète.

# The key stays in the keychain: {e}.
tdbb24cfc = La clé reste dans le trousseau : { $e }.

# New devices join with the recovery key, or by approving them.
t4b5eba19 = Les nouveaux appareils sont ajoutés avec la clé de récupération, ou en les approuvant.

# Not stopped: {e}
t3ea0b584 = Non arrêté : { $e }

# The system keychain keeps the vault's key now.
tbdfd4327 = Le trousseau du système conserve désormais la clé du coffre.

# Stopped syncing. What is there and the secrets here are kept.
t4ba0ed42 = Synchronisation arrêtée. Ce qui s'y trouve et les secrets d'ici sont conservés.

# Cannot create the file: {e}
te92446ce = Impossible de créer le fichier : { $e }

# No config directory.
t16df9b1f = Aucun dossier de configuration.

# The vault locked: {n} minute without use. | The vault locked: {n} minutes without use.
t9abc648a =
    { $n ->
        [one] Le coffre s'est verrouillé : { $n } minute sans utilisation.
       *[other] Le coffre s'est verrouillé : { $n } minutes sans utilisation.
    }

# Passwords cannot be saved: {p}
t1ce3459e = Les mots de passe ne peuvent pas être enregistrés : { $p }

# this computer
t7d16e2ca = cet ordinateur

# Local terminal
t50537e20 = Terminal local

# Typing goes to {listening} of {n} pane. Click a pane's badge to leave it out or bring it back. | Typing goes to {listening} of {n} panes. Click a pane's badge to leave it out or bring it back.
t3023d2ae =
    { $n ->
        [one] La saisie va à { $listening } volet sur { $n }. Cliquez sur le badge d'un volet pour l'exclure ou le réintégrer.
       *[other] La saisie va à { $listening } volets sur { $n }. Cliquez sur le badge d'un volet pour l'exclure ou le réintégrer.
    }

# Stop ({keys})
t6ae11828 = Arrêter ({ $keys })

# This computer
tfa0d176a = Cet ordinateur

# Favorites
t7c2c53ba = Favoris

# read only
t0d7ec241 = lecture seule

# waiting for its key
tb827ed42 = en attente de sa clé

# Shared · {org}
t280d0e57 = Partagés · { $org }

# Shared
teb0bbef4 = Partagés

# find a host, connect, run an action
t4b795631 = trouver un serveur, se connecter, lancer une action

# a new tab
t8ed35e75 = un nouvel onglet

# close the tab
teb891a97 = fermer l'onglet

# next tab
ta7702de7 = onglet suivant

# go to a tab
tf70ede40 = aller à un onglet

# show or hide the host list
t9489dcc2 = afficher ou masquer la liste des serveurs

# Choose a host on the left to connect
t8354c717 = Choisissez un serveur à gauche pour vous connecter

# or press {keys} to find one, or to connect to user@host
t4f67c373 = ou appuyez sur { $keys } pour en trouver un, ou pour vous connecter à user@host

# Added by {client}, {date}
t54bde893 = Ajouté par { $client }, le { $date }

# Connects to its hosts; cannot change them
t316bd4ec = Se connecte à ses serveurs ; ne peut pas les modifier

# Changes its hosts
t8d9014d3 = Modifie ses serveurs

# Manage
td7aff116 = Gérer

# Edits, grants access and gives the key
t7c52884e = Modifie, accorde l'accès et donne la clé

# Shared in {org}: everybody granted it sees its hosts, end-to-end encrypted.
t2b0a441e = Partagée dans { $org } : toutes les personnes ayant accès voient ses serveurs, chiffré de bout en bout.

# Shared in an organization: everybody granted it sees its hosts, end-to-end encrypted.
tb7742f20 = Partagée dans une organisation : toutes les personnes ayant accès voient ses serveurs, chiffré de bout en bout.

# Runs a command on this computer to connect: {command}
tb315c6bd = Exécute une commande sur cet ordinateur pour se connecter : { $command }

# Goes through {hosts} first, as this computer knows them
t819b0018 = Passe d'abord par { $hosts }, tels que cet ordinateur les connaît

# Forwards ports: {forward}
tde2adb5a = Redirige des ports : { $forward }

# Lets the host use your ssh-agent while connected
t848bef88 = Laisse le serveur utiliser votre ssh-agent pendant la connexion

# Lets its programs open windows here and read your keyboard (trusted X11)
ted3d4c0e = Laisse ses programmes ouvrir des fenêtres ici et lire votre clavier (X11 de confiance)

# Lets its programs open windows here (X11)
t7d003faa = Laisse ses programmes ouvrir des fenêtres ici (X11)

# Takes the host's key the first time without asking you
tbda4f1d9 = Accepte la clé du serveur la première fois sans vous demander

# Types a command into its shell once connected: {command}
t0a40f947 = Tape une commande dans son shell une fois connecté : { $command }

# Name: another host has this name.
tcf956656 = Nom : un autre serveur porte ce nom.

# Alias: another host uses this.
t6d4194b8 = Alias : un autre serveur l'utilise.

# The command is {size} KB; {max} KB at most.
ta78b9fbd = La commande fait { $size } Ko ; { $max } Ko au maximum.

# {name}: a name takes {max} characters at most.
t190cce46 = { $name } : un nom compte { $max } caractères au maximum.

# {name} is {size} KB; a value takes {max} KB at most.
t8a0064ca = { $name } fait { $size } Ko ; une valeur fait { $max } Ko au maximum.

# {count} variables; {max} at most.
t1c9f770c = { $count } variables ; { $max } au maximum.

# The variables come to {size} KB; {max} KB at most.
tdbf76954 = Les variables font { $size } Ko ; { $max } Ko au maximum.

# The file is {size} KB; {max} KB at most.
tf2bc7ef2 = Le fichier fait { $size } Ko ; { $max } Ko au maximum.

# The note is {size} KB; {max} KB at most.
td5e1ea7c = La note fait { $size } Ko ; { $max } Ko au maximum.

# The image is {size} KB; {max} KB at most.
t7bb41ed9 = L'image fait { $size } Ko ; { $max } Ko au maximum.

# The note's images come to {size} MB; {max} MB at most.
t085c57f3 = Les images de la note font { $size } Mo ; { $max } Mo au maximum.

# Not an image that can be kept: a PNG or a JPEG.
tccae79a4 = Ce n'est pas une image qui peut être gardée : un PNG ou un JPEG.

# The shell did not take the variables: it is not at its prompt, or not a POSIX shell (sh, bash, zsh).
ta1a9b215 = Le shell n'a pas pris les variables : il n'est pas à son invite, ou n'est pas un shell POSIX (sh, bash, zsh).

# It has no variables.
t0993a534 = Il n'a pas de variables.

# With the ones loaded, that comes to {size} KB; a shell takes {max} KB at most: unload one first.
t3883bd87 = Avec ceux déjà chargés, cela fait { $size } Ko ; un shell en accepte { $max } Ko au maximum : déchargez-en un d'abord.

# Server
t6d7302f2 = Serveur

# Database
tf09430d8 = Base de données

# Web
t72645431 = Web

# Container
tb23d4718 = Conteneur

# Firewall
tce907b11 = Pare-feu

# Router
t922ed124 = Routeur

# Storage
t34eddf06 = Stockage

# Home network
t674f73a8 = Réseau domestique

# Compute
t5bc0161a = Calcul

# Mail
t53707c4e = Messagerie

# Desktop
t64215c53 = Poste de travail

# Bastion
tad4e4b8f = Bastion

# Test
t2ffcbe05 = Test

# Sync through a folder, WebDAV, S3, Git or a shellwing server; up to {count} hosts given to AI.
tdb330614 = Synchronisation par un dossier, WebDAV, S3, Git ou un serveur shellwing ; jusqu'à { $count } serveurs accordés à l'AI.

# Sync through Google Drive, OneDrive, iCloud and Dropbox too, and AI and session logs without limits.
t6ac3c7f4 = Synchronisation aussi par Google Drive, OneDrive, iCloud et Dropbox, et AI et journaux de session sans limites.

# Plus, with shellwing cloud.
tec960429 = Tout Plus, avec shellwing cloud.

# Pro for an organization, by the person.
td589724e = Pro pour les organisations, par personne.

# Trial, until {day}
te47bf0ad = Essai, jusqu'au { $day }

# Until {day}
t78539927 = Jusqu'au { $day }

# Ended {day}: it keeps working until {until}.
taa03ef53 = Terminée le { $day } : elle fonctionne encore jusqu'au { $until }.

# Ended {day}: Free since {since}.
t2339fb55 = Terminée le { $day } : Free depuis le { $since }.

# This is not a valid shellwing license key.
tb120175c = Ce n'est pas une clé de licence shellwing valide.

# this device syncs with no shellwing server: connect one in Settings › Sync
t10561845 = cet appareil ne se synchronise avec aucun serveur shellwing : connectez-en un dans Réglages › Synchronisation

# this device is not signed in to the server: connect again in Settings › Sync
t0ce953a7 = cet appareil n'est pas connecté au serveur : reconnectez-vous dans Réglages › Synchronisation

# every host
t444612de = tous les serveurs

# changes arrive at once
tef9f1437 = les modifications arrivent tout de suite

# connecting; checked every minute meanwhile
t58ac831c = connexion ; vérifié chaque minute en attendant

# checked every 30 seconds while open
t2933ae50 = vérifié toutes les 30 secondes tant qu’il est ouvert

# busy; checked again in {n} minute | busy; checked again in {n} minutes
tb198727a =
    { $n ->
        [one] occupé ; nouvelle vérification dans { $n } minute
       *[other] occupé ; nouvelle vérification dans { $n } minutes
    }

# checked every minute
tb90fdfdb = vérifié chaque minute

# its password is not saved on this device: connect again in Settings › Sync
td2fdfc60 = son mot de passe n'est pas enregistré sur cet appareil : reconnectez-vous dans Réglages › Synchronisation

# {title} (from {device})
t63a0d436 = { $title } (de { $device })

# {title} (from another device)
t0e55da75 = { $title } (d'un autre appareil)

# hosts not synced: {e}
te7d5212e = serveurs non synchronisés : { $e }

# settings not synced: {e}
tf8592ea2 = réglages non synchronisés : { $e }

# settings not written: {e}
t60f438b7 = réglages non écrits : { $e }

# hosts not written: {e}
t00f3a4eb = serveurs non écrits : { $e }

# Where it goes: a file's path from / or from ~/, such as ~/.kube/config.
t37ca034c = Où il va : le chemin d'un fichier commençant par / ou par ~/, par exemple ~/.kube/config.

# Nothing is at {path}.
ta5cf42ea = Il n'y a rien à { $path }.

# This host is not one of yours to change.
t0f1f752a = Ce serveur ne fait pas partie des vôtres : vous ne pouvez pas le modifier.

# This host runs a command after connecting: add tmux to it in the host's settings.
t0885207b = Ce serveur exécute une commande après la connexion : ajoutez-y tmux dans les réglages du serveur.

# They do not wait for its key any more.
tf982de37 = Cette personne n'attend plus sa clé.

# Address: an address is needed.
t3f9c8dd7 = Adresse : une adresse est requise.

# Address: no spaces.
t1a9d2c69 = Adresse : sans espaces.

# Alias: no spaces.
t240468fd = Alias : sans espaces.

# Port: 1 to 65535.
t48e7bff2 = Port : de 1 à 65535.

# User: no spaces.
t7b146164 = Utilisateur : sans espaces.

# Key: choose a key.
t96503d0f = Clé : choisissez une clé.

# Keepalive: seconds, 0 to 3600 (0: none).
t868fa0cd = Maintien de connexion : secondes, de 0 à 3600 (0 : aucun).

# Jump: a host cannot jump through itself.
tf5b576a7 = Rebond : un serveur ne peut pas passer par lui-même.

# Forward {forward}: {e}
t575e8c34 = Redirection { $forward } : { $e }

# the password for {target}
t33a923dd = le mot de passe de { $target }

# the passphrase of {path}
t847f4536 = la phrase secrète de { $path }

# A full-screen program is running: leave it, then try again.
t1dca493f = Un programme plein écran s'exécute : quittez-le, puis réessayez.

# iCloud did not send a sign-in back: sign in again.
t74f14cc8 = iCloud n’a renvoyé aucune connexion : reconnectez-vous.

# Another device started over at {place}: this phone stopped syncing there. Connect again to join the vault there.
tcf615a6b = Un autre appareil a recommencé à { $place } : ce téléphone a arrêté d’y synchroniser. Reconnectez-vous pour rejoindre le coffre qui s’y trouve.

# iCloud is not available here.
t7f6937e9 = iCloud n'est pas disponible ici.

# The vault is locked: open it in Settings, under Vault.
t7c6654d9 = Le coffre est verrouillé : ouvrez-le dans Réglages, sous Coffre.

# A native SSH client for iPhone, iPad, Android, Linux, macOS and Windows.
tbe5acf9e = Un client SSH natif pour iPhone, iPad, Android, Linux, macOS et Windows.

# Copied
t8dc21305 = Copié

# Unlock shellwing
t25d6e4bc = Déverrouiller shellwing

# {biometry} or your passcode unlocks it.
t22b7de26 = { $biometry } ou votre code le déverrouille.

# Your passcode unlocks it.
t22c93782 = Votre code le déverrouille.

# {n} session stays connected underneath. | {n} sessions stay connected underneath.
t8f2f0709 =
    { $n ->
        [one] { $n } session reste connectée en dessous.
       *[other] { $n } sessions restent connectées en dessous.
    }

# iCloud is restricted on this device.
tbb1215bb = iCloud est restreint sur cet appareil.

# iCloud is not available right now: check that you are signed in, in the Settings app.
t5bc6f50e = iCloud n'est pas disponible pour le moment : vérifiez dans l'app Réglages que vous êtes connecté.

# This device is not signed in to iCloud: sign in in the Settings app, then try again.
t5e3a886e = Cet appareil n'est pas connecté à iCloud : connectez-vous dans l'app Réglages, puis réessayez.

# No config files yet: files kept in the vault (a kubeconfig, an .npmrc), placed on a host from a session.
t773e80be = Aucun fichier de configuration pour l'instant : des fichiers conservés dans le coffre (un kubeconfig, un .npmrc), déposés sur un serveur depuis une session.

# stays
t6210bca9 = reste

# Placed to stay
t326d488a = Déposé pour rester

# Placed, it stays when the session ends.
t596dc3ba = Une fois déposé, il reste à la fin de la session.

# Placed, it is taken away when the session ends.
tcb169849 = Une fois déposé, il est retiré à la fin de la session.

# Binary, {size}: kept as it is.
td3506722 = Binaire, { $size } : conservé tel quel.

# Replace from Files…
t910b03ca = Remplacer depuis Fichiers…

# Only a text file can be imported here.
t94955dee = Seul un fichier texte peut être importé ici.

# Permissions: three digits from 0 to 7, such as 600.
tad710134 = Permissions : trois chiffres de 0 à 7, par exemple 600.

# No config files for this host. Keep them in Library › Files.
t31aa06de = Aucun fichier de configuration pour ce serveur. Conservez-les dans Bibliothèque › Fichiers.

# Place a config file
t2bd139bb = Déposer un fichier de configuration

# Replace the one placed until the session ends
t72427900 = Remplacer celui déposé jusqu'à la fin de la session

# Place it until the session ends
tf442be28 = Le déposer jusqu'à la fin de la session

# Replace it until the session ends
t96406163 = Le remplacer jusqu'à la fin de la session

# Cannot place {name}: {error}
t816e11b0 = Impossible de déposer { $name } : { $error }

# {name} is at {path} until the session ends.
t10182ed5 = { $name } est déposé sous { $path } jusqu'à la fin de la session.

# {name} is at {path}.
t3b2e2230 = { $name } est déposé sous { $path }.

# If the vault syncs, it goes from your other devices too.
t3c800198 = Si le coffre est synchronisé, il disparaît aussi de vos autres appareils.

# The folder and everything in it are deleted on {host}.
t200fdede = Le dossier et tout son contenu sont supprimés sur { $host }.

# It is deleted on {host}.
td57ed776 = Il est supprimé sur { $host }.

# Upload from Files…
t3efaa7bd = Téléverser depuis Fichiers…

# Hidden files
t3f0de492 = Fichiers masqués

# Add
t9dc3aa14 = Ajouter

# Make
t486bedcf = Créer

# Download the folder
t1c6b8ca2 = Télécharger le dossier

# Keep in the vault
t08dcb490 = Conserver dans le coffre

# Copy the path
t095d064e = Copier le chemin

# A name without /, please.
t7055c52a = Un nom sans /, s'il vous plaît.

# Making {name}…
t431597d3 = Création de { $name }…

# Renaming…
t87125000 = Renommage…

# Deleting {name}…
ta17d02e6 = Suppression de { $name }…

# {name} deleted.
tf36570a5 = { $name } supprimé.

# Downloading {name}…
t49917320 = Téléchargement de { $name }…

# Opening {name}…
t24b03450 = Ouverture de { $name }…

# Uploading {name}…
t763593ef = Téléversement de { $name }…

# Uploading {n} item… | Uploading {n} items…
t4d21b20c =
    { $n ->
        [one] Téléversement de { $n } élément…
       *[other] Téléversement de { $n } éléments…
    }

# {name} uploaded.
t0b81da1e = { $name } téléversé.

# {n} item uploaded. | {n} items uploaded.
tbf7cc840 =
    { $n ->
        [one] { $n } élément téléversé.
       *[other] { $n } éléments téléversés.
    }

# Keeping {name}…
tbb0f5ffb = Conservation de { $name } dans le coffre…

# {name} is in the vault: Library › Files.
t71be4d4c = { $name } est dans le coffre : Bibliothèque › Fichiers.

# {path} changed on {host} since it was opened.
ta4924204 = { $path } a été modifié sur { $host } depuis son ouverture.

# Replace it with this
tf329d9b0 = Le remplacer par celui-ci

# Not saved: {error}
t2fe29775 = Non enregistré : { $error }

# A host's own theme wins over its group's. Choose the group in a host's editor to put the host in it.
t3ff468c2 = Le thème propre d'un serveur l'emporte sur celui de son groupe. Choisissez le groupe dans l'éditeur d'un serveur pour y placer ce serveur.

# Delete {group}?
t6801beba = Supprimer { $group } ?

# Delete {group}? Its {n} host stays, in no group. | Delete {group}? Its {n} hosts stay, in no group.
t8d5eff39 =
    { $n ->
        [one] Supprimer { $group } ? Son serveur ({ $n }) est conservé, sans groupe.
       *[other] Supprimer { $group } ? Ses { $n } serveurs sont conservés, sans groupe.
    }

# No color
te96206b1 = Aucune couleur

# as the server says
ta204abe7 = selon le serveur

# Alias
t22e1f2f7 = Alias

# Make a key for this host
tfc47113a = Générer une clé pour ce serveur

# Make a key for {host}
tc4091336 = Générer une clé pour { $host }

# {name} is new: the host does not have it yet. Connect once another way (a password), then install it from the session's menu.
t14c6a565 = { $name } est nouvelle : le serveur ne l'a pas encore. Connectez-vous une fois autrement (par mot de passe), puis installez-la depuis le menu de la session.

# Tries the keys in the vault, then asks for a password, like ssh.
t4c5dd8b2 = Essaie les clés du coffre, puis demande un mot de passe, comme ssh.

# A key file of another device: this phone signs in with the vault's keys.
t85abc601 = Un fichier de clé d'un autre appareil : ce téléphone se connecte avec les clés du coffre.

# Uses the keys in an ssh-agent: a desktop's; a phone has none.
t4b96b415 = Utilise les clés d'un ssh-agent : celui d'un ordinateur ; un téléphone n'en a pas.

# Add a jump
t16c79e2d = Ajouter un rebond

# Straight to the host. A jump goes through another host first (a bastion).
t31e98c98 = Directement vers le serveur. Un rebond passe d'abord par un autre serveur (un bastion).

# Favorite: listed first
t7bd2a9c8 = Favori : listé en premier

# Keep the shell on the host (tmux)
ta3e2fb16 = Garder le shell sur le serveur (tmux)

# In tmux, a connection made again finds the same shell, its programs still running: the phone may lose it in the background. tmux has to be on the host; without it, the shell is as usual.
t6b4d9cba = Avec tmux, une connexion refaite retrouve le même shell, ses programmes toujours en cours : le téléphone peut perdre la connexion en arrière-plan. tmux doit être installé sur le serveur ; sans lui, le shell reste habituel.

# Host keys
t2f5a3205 = Clés de serveur

# As in Settings
t46210079 = Comme dans Réglages

# Accept new ones
tc99d0b88 = Accepter les nouvelles

# Known ones only
t2234971d = Connues uniquement

# Keepalive (s)
t13e524f5 = Maintien de connexion (s)

# as in Settings
tf8e77e19 = comme dans Réglages

# Another session
t4d6f66b8 = Une autre session

# Edit {name}
t4688b082 = Modifier { $name }

# Waiting for somebody who manages it to give you its key.
t42b71640 = En attente qu'une personne qui la gère vous donne sa clé.

# Add a host
t38d39c8f = Ajouter un serveur

# A collection has a new key
t0dc9c1a6 = Une collection a une nouvelle clé

# Somebody lost access to {name}: its key is replaced. Change what they could read: they are listed above your hosts.
t4672bd05 = Une personne a perdu l'accès à { $name } : sa clé a été remplacée. Changez ce qu'elle pouvait lire : la liste figure au-dessus de vos serveurs.

# Add one with +, or sync the hosts of your other devices.
tceb03600 = Ajoutez-en un avec +, ou synchronisez les serveurs de vos autres appareils.

# Give
t1978793c = Donner

# Give the key to {name}?
t51bb693b = Donner la clé à { $name } ?

# Permission
t9bc44a22 = Autorisation

# Access saved. Anybody newly granted waits for the key: give it from the key button.
tffdfd275 = Accès enregistré. Toute personne nouvellement autorisée attend la clé : donnez-la depuis le bouton de la clé.

# Access saved.
t59c55f0a = Accès enregistré.

# The connection was lost: the shell it opened again is a new one, and what ran in the old one has stopped.
tdd6ae665 = La connexion a été perdue : le shell rouvert est un nouveau shell, et ce qui tournait dans l'ancien s'est arrêté.

# Turn it on for this host
tc65b7761 = L'activer pour ce serveur

# On {host}, with its package manager:
t835c083f = Sur { $host }, avec son gestionnaire de paquets :

# On the host, as its system installs it:
t8201e0c7 = Sur le serveur, selon la façon dont son système l'installe :

# Type it into the shell
t6e43a7cd = La saisir dans le shell

# Type the first one into the shell
ta492c163 = Saisir la première dans le shell

# Typed into the shell: press Enter to run it.
td263f566 = Saisie dans le shell : appuyez sur Enter pour l'exécuter.

# Install tmux
tb7e0554e = Installer tmux

# Or another program
tffd505cb = Ou un autre programme

# Put its command in the host's Run after connecting.
t90547ea2 = Met sa commande dans « Exécuter après la connexion » du serveur.

# Don't suggest it for this host
t7fbbe969 = Ne pas le suggérer pour ce serveur

# From the next connection, {host} opens in tmux.
t79539125 = Dès la prochaine connexion, { $host } s'ouvre dans tmux.

# the Keychain said {status}
tc1738579 = le trousseau a répondu { $status }

# Envs
tf645a165 = Env.

# Part
te3596034 = Section

# Library
ta8532270 = Bibliothèque

# No snippets yet. Make one with +, or sync those of your other devices.
tf81b77f9 = Aucun extrait pour l'instant. Créez-en un avec +, ou synchronisez ceux de vos autres appareils.

# No snippets for this host.
tbf3767c5 = Aucun extrait pour ce serveur.

# Browse the snippet library
t63787b2e = Parcourir la bibliothèque d'extraits

# Filter snippets
tbb9b10c7 = Filtrer les extraits

# Offered
t2bd643c4 = Proposé

# Everywhere
t327a596f = Partout

# Group: {group}
t0d904ce9 = Groupe : { $group }

# Host: {host}
t3fb3f6b3 = Serveur : { $host }

# Press Enter after it
te4ce8331 = Appuyer sur Enter après

# Command
tc67c8f52 = Commande

# {{name}} asks for a value when it runs; {{host}}, {{user}} and {{address}} come from the session.
td02256f4 = {"{{"}name{"}}"} demande une valeur à l'exécution ; {"{{"}host{"}}"}, {"{{"}user{"}}"} et {"{{"}address{"}}"} viennent de la session.

# Runs with
te90c2175 = S'exécute avec

# Their variables are given to it alone, in a subshell, without showing their values.
t4ef64333 = Leurs variables lui sont données à lui seul, dans un sous-shell, sans afficher leurs valeurs.

# No environments yet: variables kept in the vault, loaded into a session's shell without showing their values.
tbcdba796 = Aucun environnement pour l'instant : des variables conservées dans le coffre, chargées dans le shell d'une session sans afficher leurs valeurs.

# Hide values
tab6d76ed = Masquer les valeurs

# Show values
t68f568ba = Afficher les valeurs

# NAME=value, a line. A name with nothing after = keeps the value it has.
tae47acf2 = NOM=valeur, une par ligne. Un nom sans rien après = garde sa valeur actuelle.

# Values shown hide again after a minute, or when you leave the app.
t9608e14a = Les valeurs affichées sont masquées à nouveau au bout d'une minute, ou quand vous quittez l'app.

# Not shown, of several lines: {names}. The desktop shows them.
tf0ef55de = Non affichées, car sur plusieurs lignes : { $names }. L'app de bureau les affiche.

# Show the values of {name}
t02678451 = Afficher les valeurs de { $name }

# No notes yet.
t4be168d5 = Aucune note pour l'instant.

# Untitled
t2e35a678 = Sans titre

# this host
t4b4cbe3d = ce serveur

# Delete this note?
t9d3e3253 = Supprimer cette note ?

# Filter notes
tde67183a = Filtrer les notes

# Markdown
tf651116c = Markdown

# Show a sensitive note
t905684dd = Afficher une note sensible

# For hosts…
t4d6ecc3d = Pour les serveurs…

# Insert an image…
t2d3653b2 = Insérer une image…

# Note
t1440c15d = Note

# That image cannot be read.
tc5fceb9b = Cette image est illisible.

# For hosts
t350fa483 = Pour les serveurs

# Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your Mac counts here too.
t19519013 = Payé avec votre compte Apple, et renouvelé jusqu'à ce que vous l'annuliez dans l'App Store. Plus acheté sur votre Mac compte aussi ici.

# Bold
t45768d96 = Gras

# Italic
t8db0c08d = Italique

# Strikethrough
t2504f1e4 = Barré

# Code
t795db914 = Code

# Link
t8e08e589 = Lien

# Heading
tfc3003b5 = Titre

# Table
td70ceb7f = Tableau

# Outdent
ta6a77b16 = Désindenter

# Indent
t5f8d60db = Indenter

# Undo
t71fd4acf = Annuler

# Redo
t7412e5e9 = Rétablir

# Hide the keyboard
t5cadc433 = Masquer le clavier

# Not done
t0f88a146 = Pas fait

# Image
t590ca79a = Image

# Tip
t1d97162a = Astuce

# Important
tc93c9dc5 = Important

# Warning
t37c4fc8f = Avertissement

# Caution
tec06ed06 = Attention

# No sessions open
t483ac645 = Aucune session ouverte

# Open one from Hosts.
t7a72807e = Ouvrez-en une depuis Serveurs.

# Sessions
tb69a8aec = Sessions

# Connect again
t05dc6981 = Se reconnecter

# {n} minute | {n} minutes
tf77c9aaa =
    { $n ->
        [one] { $n } minute
       *[other] { $n } minutes
    }

# Lock
t71b42d62 = Verrouillage

# When shellwing starts, and after this long in the background, it hides until {biometry} or your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
taaa2c58c = Au démarrage de shellwing, et après ce délai en arrière-plan, il est masqué jusqu'à ce que { $biometry } ou votre code confirme que c'est vous. Une protection légère pour un téléphone resté déverrouillé : les sessions continuent en dessous.

# When shellwing starts, and after this long in the background, it hides until your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
t5b7bea20 = Au démarrage de shellwing, et après ce délai en arrière-plan, il est masqué jusqu'à ce que votre code confirme que c'est vous. Une protection légère pour un téléphone resté déverrouillé : les sessions continuent en dessous.

# This phone has no passcode, so nothing could ask that it is you.
td366e372 = Ce téléphone n'a pas de code : rien ne pourrait donc confirmer que c'est vous.

# As the phone
t8ad2f046 = Comme le téléphone

# Text size
t2c041143 = Taille du texte

# History
t7d96597f = Historique

# Sessions opened after a change take it. A pinch on the terminal sizes its text too; the size is this phone's own.
tde3581cd = Les sessions ouvertes après une modification l'appliquent. Un pincement sur le terminal règle aussi la taille du texte ; cette taille est propre à ce téléphone.

# New host keys
t48a98987 = Nouvelles clés de serveur

# Accept them
t2dd33559 = Les accepter

# Refuse them
t2483aa25 = Les refuser

# Every {n} second | Every {n} seconds
t0877f108 =
    { $n ->
        [one] Toutes les { $n } seconde
       *[other] Toutes les { $n } secondes
    }

# Connections
t25db363e = Connexions

# A host's own, in its editor, wins. A key that changed is always refused: forget the host in Known hosts to accept its new one.
t25360db5 = Le réglage propre d'un serveur, dans son éditeur, l'emporte. Une clé modifiée est toujours refusée : oubliez le serveur dans Serveurs connus pour accepter sa nouvelle clé.

# iOS stops an app soon after it leaves the screen, and its connections with it. Reconnect makes a lost one again by itself, waiting longer each time, and at once when you come back; a host's shell kept in tmux (in its editor) is found as it was.
t8012e2b7 = iOS arrête une app peu après qu'elle quitte l'écran, et ses connexions avec elle. « Reconnecter » rétablit tout seul une connexion perdue, en attendant plus longtemps à chaque fois, et aussitôt à votre retour ; le shell d'un serveur gardé dans tmux (dans l'éditeur du serveur) est retrouvé tel quel.

# SSH keys
t7e7cad2b = Clés SSH

# Saved passwords
tcdae5fca = Mots de passe enregistrés

# The vault is opening…
t12986dd4 = Ouverture du coffre…

# Passwords and keys, encrypted on this phone; its key is in the iOS Keychain, on this phone only.
t8cae68cf = Mots de passe et clés, chiffrés sur ce téléphone ; sa clé est dans le trousseau iOS, sur ce téléphone uniquement.

# Configuration
t1a5ee459 = Configuration

# hosts.toml, in the app's own folder
tcdaeae19 = hosts.toml, dans le dossier propre à l'application

# Problem
t448c5c7c = Problème

# No host keys known yet: a host's is kept the first time you connect.
ta5bda1d5 = Aucune clé de serveur connue pour l'instant : celle d'un serveur est conservée à la première connexion.

# A hashed name
t97c138ac = Un nom haché

# Forget the key of {host}?
t25034152 = Oublier la clé de { $host } ?

# It is shown to check again the next time you connect.
t51c13890 = Elle vous sera montrée pour vérification à la prochaine connexion.

# Filter by name
tbcb12ca7 = Filtrer par nom

# {n} snippet added: run it from a session's Snippets key. | {n} snippets added: run them from a session's Snippets key.
tcc9793a7 =
    { $n ->
        [one] { $n } extrait ajouté : lancez-le depuis la touche Extraits d'une session.
       *[other] { $n } extraits ajoutés : lancez-les depuis la touche Extraits d'une session.
    }

# Asked when it runs: {names}. Once added, it is yours to edit.
t2b67b8d3 = Demandé à l'exécution : { $names }. Une fois ajouté, il est à vous et vous pouvez le modifier.

# None yet: add one in Library › Envs.
te4d214e4 = Aucun pour l'instant : ajoutez-en un dans Bibliothèque › Env.

# Picked
t71962a99 = Coché

# shellwing may not use that folder.
t39f14b58 = shellwing n'a pas le droit d'utiliser ce dossier.

# This phone syncs there now. The recovery key opens the vault on your other devices: write it down.
t237ca793 = Ce téléphone s'y synchronise désormais. La clé de récupération ouvre le coffre sur vos autres appareils : notez-la.

# Place
t9ad2489c = Emplacement

# Last synced
t2d4f851d = Dernière synchronisation

# not yet
t6d9d33dc = pas encore

# End-to-end encrypted: the place holds only what the vault's key opens. It syncs every minute while shellwing is open, and when something changes.
tac696b8b = Chiffré de bout en bout : l'emplacement ne contient que ce que la clé du coffre ouvre. La synchronisation a lieu chaque minute tant que shellwing est ouvert, et à chaque modification.

# {device} asks to join
tf44b389c = { $device } demande à rejoindre le coffre

# Approve only if it shows {code}. It gets everything the vault holds: passwords, keys, snippets and hosts.
t329319cf = N'approuvez que s'il affiche { $code }. Il obtient tout ce que contient le coffre : mots de passe, clés, extraits et serveurs.

# Devices asking
t49658daf = Appareils en attente

# Stop syncing on this phone?
t7ca0b094 = Arrêter la synchronisation sur ce téléphone ?

# The vault stays here, and the copy at the place stays for your other devices.
t7b47ff6d = Le coffre reste ici, et la copie à l'emplacement reste pour vos autres appareils.

# Waiting for a device that syncs there…
tb119de8b = En attente d'un appareil qui s'y synchronise…

# Open shellwing on it: it asks whether to let this phone in.
t5b4d0d2f = Ouvrez shellwing sur celui-ci : il demande s'il faut ajouter ce téléphone.

# {device} answered
t89d183da = { $device } a répondu

# Approve on {device} if it shows the same code.
tbc9bc44d = Approuvez sur { $device } s'il affiche le même code.

# Joined: this phone syncs there now.
tfb82a94e = Ajouté : ce téléphone s'y synchronise désormais.

# Where
t91dad0f8 = Où

# Password or app password
t9cc53273 = Mot de passe ou mot de passe d'application

# Endpoint: https://s3.eu-west-1.amazonaws.com
t9deef30d = Endpoint : https://s3.eu-west-1.amazonaws.com

# Region (empty: auto)
t6689bdf6 = Région (vide : auto)

# Folder in the bucket (optional)
t7c04f452 = Dossier dans le bucket (facultatif)

# Choose another folder…
tcba15eff = Choisir un autre dossier…

# Sync the vault
tff5adbd9 = Synchroniser le coffre

# Another device's vault is there. Join it to get its hosts, keys, passwords and snippets on this phone.
tfd5abd9b = Le coffre d'un autre appareil s'y trouve. Rejoignez-le pour obtenir ses serveurs, clés, mots de passe et extraits sur ce téléphone.

# Pair with a device that syncs there
tb3c83579 = S'associer à un appareil qui s'y synchronise

# Join
t30025399 = Rejoindre

# XXXX-XXXX-…, 13 groups of 4
t1d59283c = XXXX-XXXX-…, 13 groupes de 4

# Join with the recovery key
t20a260d4 = Rejoindre avec la clé de récupération

# The passphrase set on the other device
t71d27652 = La phrase secrète définie sur l'autre appareil

# Join with the passphrase
t97bef16c = Rejoindre avec la phrase secrète

# To start over instead
tbeb79b84 = Pour recommencer à la place

# shellwing did not start.
td364ab30 = shellwing n'a pas démarré.

# shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. On Windows, Linux and Android, use Google Drive.
t0b506582 = Un espace propre à shellwing dans votre iCloud : vos Mac, iPhone et iPad connectés au même identifiant Apple s'y synchronisent. shellwing ne voit rien d'autre dans votre iCloud, et ce qu'il y garde est chiffré. Sous Windows, Linux et Android, utilisez Google Drive.

# A hidden folder of shellwing's own in your Google account's Drive: every device signs in with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t6ffb5a15 = Un dossier caché propre à shellwing dans le Drive de votre compte Google : chaque appareil se connecte avec le même compte. shellwing ne voit rien d’autre dans votre Drive, et ce qu’il y garde est chiffré.

# A folder another device syncs in too, such as shellwing's in iCloud Drive.
t679b365b = Un dossier où un autre appareil se synchronise aussi, comme celui de shellwing dans iCloud Drive.

# A private repository on GitHub, GitLab, Gitea or your own server, by its https:// address, with a token that may push there (on GitHub, a fine-grained token with Contents: read and write). Each change is a commit. The token is kept in this phone's vault.
t9526bd07 = Un dépôt privé sur GitHub, GitLab, Gitea ou votre propre serveur, par son adresse https://, avec un token autorisé à y pousser (sur GitHub, un token à granularité fine avec Contents : lecture et écriture). Chaque modification est un commit. Le token est conservé dans le coffre de ce téléphone.

# The password is kept in this phone's vault, never in the place.
t76c422df = Le mot de passe est conservé dans le coffre de ce téléphone, jamais à l'emplacement.

# Column {n}
tb3578e13 = Colonne { $n }

# Row {n}
tf0d5ffc7 = Ligne { $n }

# Load an environment
tfd1fc961 = Charger un environnement

# Keep it there
t3cd7dd37 = Le laisser là

# Take it away now
te025e6eb = Le retirer maintenant

# {name}, placed until the session ends
t7fad2b94 = { $name }, déposé jusqu'à la fin de la session

# Unload {name}
t4f418d0b = Décharger { $name }

# {path} stays when the session ends.
t3ef97d99 = { $path } reste à la fin de la session.

# {path} taken away.
tb65f4b23 = { $path } retiré.

# Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this device: allow it only if you trust them.
t5e57676a = Connecté sans ce que demandent ces serveurs de la collection d'une organisation. Ce sont les personnes pouvant modifier la collection qui le définissent, et cela agit sur cet appareil : ne l'autorisez que si vous leur faites confiance.

# Save {offer} in the vault? It is tried first next time.
t3fd5ca20 = Enregistrer { $offer } dans le coffre ? La prochaine fois, shellwing l'essaie en premier.

# Files (SFTP)…
tf423ea3c = Fichiers (SFTP)…

# Load an environment…
t8b267127 = Charger un environnement…

# Notes…
te20662aa = Notes…

# Place a config file…
tdc9941e5 = Déposer un fichier de configuration…

# Install a key on this host…
te5f3e2ad = Installer une clé sur ce serveur…

# Left
t92773890 = Gauche

# Up
t42f35940 = Haut

# Down
ta4995035 = Bas

# Right
t1e9e9f85 = Droite

# Show the keyboard
t6884a1b4 = Afficher le clavier

# Keys in the vault
t9c92000f = Clés du coffre

# Make an Ed25519 key and install it
t1913ae2f = Générer une clé Ed25519 et l'installer

# A new key
t93b96abd = Une nouvelle clé

# Kept in the vault, encrypted; only its public line goes to {host}.
teb44b03c = Conservée dans le coffre, chiffrée ; seule sa ligne publique est envoyée à { $host }.

# Install a key
td8f1fd20 = Installer une clé

# {name} is on {host}: it signs in from now on.
tcc1f38f4 = { $name } est sur { $host } : elle sert désormais à se connecter.

# {name} was on {host} already.
t1b42e91e = { $name } était déjà sur { $host }.

# Its passphrase opens it, or its recovery key (13 groups of four).
td54cf94c = Sa phrase secrète l'ouvre, ou sa clé de récupération (13 groupes de quatre).

# No keys yet. Make one, then install it on a host from a session's menu: it signs in from then on, without a password.
td823bccd = Aucune clé pour l'instant. Générez-en une, puis installez-la sur un serveur depuis le menu d'une session : elle sert ensuite à se connecter, sans mot de passe.

# Share
t4f856dd8 = Partager

# Hosts that sign in with it need another way in.
te6d5f68b = Les serveurs qui s'y connectent avec elle devront passer par un autre moyen.

# Make a key
ta2572fcb = Générer une clé

# A new Ed25519 key
t97812638 = Une nouvelle clé Ed25519

# Kept in the vault, encrypted, with your other secrets.
t698b5927 = Conservée dans le coffre, chiffrée, avec vos autres secrets.

# Nothing saved yet. When a password typed in a session works, shellwing offers to keep it.
t8e21fd8c = Rien d'enregistré pour l'instant. Quand un mot de passe saisi dans une session fonctionne, shellwing propose de le conserver.

# A key's passphrase
tdf0a144f = La phrase secrète d'une clé

# Forget {name}?
t5b101fa2 = Oublier { $name } ?

# It is asked for again next time.
t736fd9ad = Il sera redemandé la prochaine fois.

# Write it down and keep it apart from this phone. It opens the vault where nothing else can.
t91c53986 = Notez-la et conservez-la loin de ce téléphone. Elle ouvre le coffre là où rien d'autre ne le peut.

# Show the vault's recovery key
t45dffa07 = Afficher la clé de récupération du coffre

# Not confirmed: the key stays hidden.
t899a4de3 = Non confirmé : la clé reste masquée.

# shellwing was not allowed its folder in Google Drive: sign in again and leave its box ticked
t795937df = shellwing n’a pas été autorisé à utiliser son dossier dans Google Drive : reconnectez-vous et laissez sa case cochée

# Google did not give a token: {e}
t3897e44e = Google n’a pas donné de jeton : { $e }

# Google wants you to sign in again: Settings › Sync
tdc03152b = Google vous demande de vous reconnecter : Réglages › Synchronisation

# {n} session open | {n} sessions open
t113905d0 =
    { $n ->
        [one] { $n } session ouverte
       *[other] { $n } sessions ouvertes
    }

# Close all
td20a2320 = Tout fermer

# Your fingerprint, face or screen lock unlocks it.
t218f9703 = Votre empreinte, votre visage ou le verrouillage de l'écran le déverrouille.

# Keep sessions connected
t0bc12e52 = Garder les sessions connectées

# While a session is open, a notification shows it and Android keeps it connected.
t1bfce276 = Tant qu'une session est ouverte, une notification l'affiche et Android la garde connectée.

# Battery use
taa2fc90d = Utilisation de la batterie

# Unrestricted: Android leaves the sessions alone.
tbc0972ef = Non restreinte : Android laisse les sessions tranquilles.

# Optimized: Android may close the sessions in the background. Tap to allow unrestricted use.
tfabc103e = Optimisée : Android peut fermer les sessions en arrière-plan. Touchez pour autoriser une utilisation non restreinte.

# Choose the place your other devices sync with. Another place starts a vault of its own there, which they do not see.
te5bb2bfe = Choisissez l'emplacement avec lequel vos autres appareils se synchronisent. Un autre emplacement y crée un coffre à part, qu'ils ne voient pas.

# A folder another app keeps in step with your other devices, such as Syncthing or Nextcloud: shellwing keeps its files in a shellwing folder in it, encrypted.
tc61cfef5 = Un dossier qu'une autre app tient à jour avec vos autres appareils, comme Syncthing ou Nextcloud : shellwing y range ses fichiers dans un dossier shellwing, chiffrés.

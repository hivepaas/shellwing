# shellwing in es. Each message is found by its English, the
# comment above it; scripts/i18n.py keeps this file in step with the code.

# shellwing saves the files you download from your hosts in this folder.
te769830e = shellwing guarda en esta carpeta los archivos que descargas de tus hosts.

# Allow
t546d19d2 = Permitir

# unknown client
t2b53b71c = cliente desconocido

# over stdio
t33a24392 = por stdio

# over HTTP
tca59252d = por HTTP

# {n} call refused: no token, or one not known | {n} calls refused: no token, or one not known
t5601443e =
    { $n ->
        [one] { $n } llamada rechazada: sin token, o con uno desconocido
       *[other] { $n } llamadas rechazadas: sin token, o con uno desconocido
    }

# token not known
tea390748 = token desconocido

# waiting for you
t49268f5c = esperándote

# running
t147eb74c = en ejecución

# exit 0
tf83c441d = código de salida 0

# exit {code}
te0c7c2fc = código de salida { $code }

# ended by a signal
t450a0cd5 = terminado por una señal

# did not run
tf05d1c4a = no se ejecutó

# stopped
t6ee2f34e = detenido

# may still run on its host
t7962a4e6 = puede que siga en el servidor

# refused by you
t2fd484b3 = rechazado por ti

# All
t75afe364 = Todos

# Waiting for you
te8233afc = Esperándote

# Running
t452925ec = En ejecución

# Failed
t5579c3d4 = Con error

# No AI client has run a command yet.
td29d28d8 = Ningún cliente AI ha ejecutado aún un comando.

# Nothing here.
ta7006e9a = Aquí no hay nada.

# Stop all AI
tddf9c9cc = Detener toda la AI

# {size} of {most} MB kept on this computer
te9de4c17 = { $size } de { $most } MB guardados en este equipo

# Show in folder
t63890d31 = Mostrar en la carpeta

# Clear…
t725be072 = Vaciar…

# Clear activity
t80bab37b = Vaciar actividad

# Cancel
t35afca3b = Cancelar

# Clear AI activity?
t1d96272a = ¿Vaciar la actividad AI?

# The commands AI ran and what they printed go, from this computer too. Those running or waiting for you stay.
t812504dc = Los comandos que ejecutó la AI y lo que imprimieron desaparecen, también de este equipo. Los que están en marcha o esperándote se quedan.

# {place} · from {from} to {to}
tc55cf2fb = { $place } · de { $from } a { $to }

# A client called shellwing with no token, or with one shellwing does not know: most often a client removed in Settings › AI whose config still has its old token, or a session started before its client was added again. Copy the client's config into it again and start it again, or take shellwing out of its config. Refused calls are kept here once a minute at most.
ta15d479a = Un cliente llamó a shellwing sin token, o con uno que shellwing no conoce: casi siempre un cliente quitado en Ajustes › AI cuya configuración aún tiene su token antiguo, o una sesión iniciada antes de que su cliente se añadiera de nuevo. Vuelve a copiar la configuración del cliente en él y reinícialo, o quita shellwing de su configuración. Las llamadas rechazadas se guardan aquí una vez por minuto como mucho.

# {client} · {host} · started {when} · {job}
tafbed557 = { $client } · { $host } · iniciado a las { $when } · { $job }

# The snippet {name}
t6e8860fa = El fragmento { $name }

# {client} wants to reach {host}, and {shows} shows a host key not in known_hosts. Trust it only if it is that host's key, as its owner gave it to you: it is kept in known_hosts, and what waits for it goes on.
t8595135e = { $client } quiere llegar a { $host }, y { $shows } muestra una clave del servidor que no está en known_hosts. Confía en ella solo si es la clave de ese servidor, tal como te la dio su responsable: se guarda en known_hosts y lo que la espera continúa.

# {client} wants to read your pane on {host}: the text programs printed, and what you typed at the prompt. Allowed, it may read it for {n} minutes; it types nothing.
taeedb0b4 = { $client } quiere leer tu panel en { $host }: el texto que imprimieron los programas y lo que escribiste en el prompt. Permitido, puede leerlo durante { $n } minutos; no escribe nada.

# {client} wants to run this on {host} with sudo's password. It waits for you every time: type the password, which {client} never sees.
tb61899bb = { $client } quiere ejecutar esto en { $host } con la contraseña de sudo. Te espera cada vez: escribe la contraseña, que { $client } nunca ve.

# {client} suggests this snippet for {host}. It waits for you: where risky ones wait, every snippet suggested does. Added, it is typed without Enter, for you to read before it runs.
tccc5ba87 = { $client } sugiere este fragmento para { $host }. Te espera: donde los de riesgo esperan, toda sugerencia espera. Añadido, se escribe sin Enter, para que lo leas antes de que se ejecute.

# {client} wants to add this to the notes about {host}. It waits for you: where risky ones wait, every addition to a note does.
tf83dfd33 = { $client } quiere añadir esto a las notas sobre { $host }. Te espera: donde los de riesgo esperan, toda adición a una nota espera.

# {client} wants to run this snippet on {host}, with the environments {envs}. It waits for you every time: their values go in, though {client} never sees them, and what it prints goes back.
tc50e2e47 = { $client } quiere ejecutar este fragmento en { $host }, con los entornos { $envs }. Te espera cada vez: sus valores entran, aunque { $client } nunca los ve, y lo que imprime vuelve.

# {client} wants to run this snippet on {host}. It waits for you every time: it is typed without Enter, to be read first.
t67420739 = { $client } quiere ejecutar este fragmento en { $host }. Te espera cada vez: se escribe sin Enter, para leerlo antes.

# {client} wants to copy this between this computer and {host}. It waits for you: where risky ones wait, every copy does.
tadb87f1e = { $client } quiere copiar esto entre este equipo y { $host }. Te espera: donde los de riesgo esperan, toda copia espera.

# {client} wants to write this on {host}. It waits for you: where risky ones wait, every write does.
t2b63bd77 = { $client } quiere escribir esto en { $host }. Te espera: donde los de riesgo esperan, toda escritura espera.

# {client} wants to run this on {host}. It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t4a3d83a5 = { $client } quiere ejecutar esto en { $host }. Te espera: shellwing no puede saber qué ejecuta, porque su programa viene de una variable, de otro comando o de una tubería.

# {client} wants to run this on {host}. It waits for you: its grant asks for every command.
t2a306810 = { $client } quiere ejecutar esto en { $host }. Te espera: su acceso concedido pide permiso para cada comando.

# {client} wants to run this on {host}. It waits for you: it has {words}, from the risky list.
t85e6d49e = { $client } quiere ejecutar esto en { $host }. Te espera: contiene { $words }, de la lista de palabras de riesgo.

# Trust and go on
tc457169b = Confiar y continuar

# Refuse it
tbea0b112 = Rechazar

# Add it
t6cac0f01 = Añadir

# Remember it for {n} minute | Remember it for {n} minutes
t4f9d0788 =
    { $n ->
        [one] Recordarla { $n } minuto
       *[other] Recordarla { $n } minutos
    }

# Run it
t72430853 = Ejecutar

# Use the saved password
ta3f63985 = Usar la contraseña guardada

# Allow for 15 minutes
t6bdfbaf4 = Permitir 15 minutos

# Run it, and this command again this session
t2efebee7 = Ejecutar, y este comando de nuevo en esta sesión

# Stop
t4b7f7705 = Detener

# Copy output
t64749f61 = Copiar salida

# connected over stdio and HTTP
t97b6d512 = conectado por stdio y HTTP

# connected over HTTP
td155a9e6 = conectado por HTTP

# connected over stdio
tbe5f3c4f = conectado por stdio

# Not connected yet: Claude Code reads its MCP servers when a session starts. Start a new session, or run /mcp in an open one and reconnect shellwing.
tafc1b3da = Aún no conectado: Claude Code lee sus servidores MCP al iniciar una sesión. Inicia una sesión nueva, o ejecuta /mcp en una abierta y vuelve a conectar shellwing.

# Not connected yet: a client reads its MCP servers when it starts. Start it again once this config is in.
t46c09cc3 = Aún no conectado: un cliente lee sus servidores MCP al iniciarse. Reinícialo una vez puesta esta configuración.

# Not connected yet: {client} reads its MCP servers when it starts. Start it again once this config is in.
t2551707a = Aún no conectado: { $client } lee sus servidores MCP al iniciarse. Reinícialo una vez puesta esta configuración.

# Add this to {file}:
t314ece69 = Añade esto a { $file }:

# Add this to {file}, then press refresh in Customize › MCPs:
tca9c40e7 = Añade esto a { $file } y luego pulsa actualizar en Customize › MCPs:

# Run this once in a terminal:
t2a18fdaf = Ejecuta esto una vez en una terminal:

# In Claude Desktop, Settings › Developer › Edit Config, add this to claude_desktop_config.json:
td57f67eb = En Claude Desktop, Settings › Developer › Edit Config, añade esto a claude_desktop_config.json:

# In Cline, MCP Servers › Configure, add this to cline_mcp_settings.json:
t0ff991db = En Cline, MCP Servers › Configure, añade esto a cline_mcp_settings.json:

# A client that starts its MCP server itself, over stdio:
td4ff0be4 = Un cliente que inicia él mismo su servidor MCP, por stdio:

# A client that takes an MCP server's address, over Streamable HTTP:
t5f0eb008 = Un cliente que recibe la dirección de un servidor MCP, por Streamable HTTP:

# Port {port} is used by another shellwing (its config: {config}): AI clients cannot reach this one over HTTP.
tb0328ba4 = El puerto { $port } lo usa otro shellwing (su configuración: { $config }): los clientes AI no pueden llegar a este por HTTP.

# Port {port} is used by another program: AI clients cannot reach shellwing over HTTP.
t82d31e03 = El puerto { $port } lo usa otro programa: los clientes AI no pueden llegar a shellwing por HTTP.

# AI clients cannot reach shellwing over HTTP, on port {port}: {why}
t559ddcef = Los clientes AI no pueden llegar a shellwing por HTTP, en el puerto { $port }: { $why }

# Run freely
t77cb7aab = Ejecutar libremente

# Commands run at once. Each is kept in AI activity, as it runs.
t1bfe0ae2 = Los comandos se ejecutan al momento. Cada uno se guarda en Actividad AI, mientras se ejecuta.

# Ask for risky ones
td43721d0 = Preguntar por los de riesgo

# A command with words from the list below waits for you; the rest run.
t846e6005 = Un comando con palabras de la lista de abajo te espera; el resto se ejecuta.

# Ask every time
t26ab736e = Preguntar siempre

# Each command waits until you allow it, or allow it for the session.
tdcef213b = Cada comando espera hasta que lo permitas, o lo permitas para la sesión.

# Find a host
t5f515591 = Busca un servidor

# A command with these words waits
t1678b953 = Un comando con estas palabras espera

# Try a command: sudo rm -f -r /srv/old
teae21d5e = Prueba un comando: sudo rm -f -r /srv/old

# Local folders
t285839dd = Carpetas locales

# none: it copies no file to or from this computer
tffc89e05 = ninguna: no copia ningún archivo a este equipo ni desde él

# Add folder…
t85f0d8d4 = Añadir carpeta…

# Let the AI client use this folder
tf5add2cf = Permitir al cliente de AI usar esta carpeta

# AI clients
ta302119f = Clientes AI

# Agents that reach your hosts through shellwing, over MCP. They never see a key, a password or a passphrase: shellwing signs in for them.
t6c56bef3 = Agentes que llegan a tus servidores a través de shellwing, por MCP. Nunca ven una clave, una contraseña ni una frase de contraseña: shellwing inicia sesión por ellos.

# Add client
td53111fb = Añadir cliente

# Which client?
t278d359e = ¿Qué cliente?

# No client yet: Add client lets one in.
t6815a21c = Aún no hay clientes: Añadir cliente deja entrar uno.

# token …{end}
t4a145d1b = token …{ $end }

# its config changed: copy it again
t7717ce5b = su configuración cambió: cópiala de nuevo

# paused
t0a1997cb = en pausa

# last seen {when}
ta3577b28 = visto por última vez · { $when }

# not connected
tb83f675d = no conectado

# Resume
t454d1d8a = Reanudar

# Pause
t44f9bf2d = Pausar

# Config
t6a12e0e7 = Configuración

# Remove
t21a5901d = Quitar

# Pause stops a client for now, and keeps its token and the hosts given it. Remove takes its token back.
t00a3399a = Pausar detiene un cliente por ahora y conserva su token y los servidores que tiene concedidos. Quitar retira su token.

# (the token shown when it was added)
t9375386f = (el token mostrado al añadirlo)

# Connection
t09ea4ff9 = Conexión

# Started by the client (stdio)
t382762d3 = Iniciado por el cliente (stdio)

# Over HTTP, shellwing has to be open when the client starts: if it is not, the client has no shellwing tools until it reconnects. Started by the client (stdio), it always has them, and is told to open shellwing.
t18e68d3c = Por HTTP, shellwing tiene que estar abierto cuando el cliente se inicia: si no lo está, el cliente no tiene las herramientas de shellwing hasta que se vuelva a conectar. Iniciado por el cliente (stdio), siempre las tiene, y se le pide abrir shellwing.

# The HTTP endpoint is off: no client reaches it until it is on.
t4fd418c8 = El endpoint HTTP está desactivado: ningún cliente llega a él hasta que se active.

# Turn it on
t931c2d84 = Activarlo

# Copy
t658f3664 = Copiar

# The token shows this once: shellwing keeps only its hash. Remove takes it back.
t6ebf1609 = El token se muestra solo esta vez: shellwing guarda solo su hash. Quitar lo revoca.

# The token is not kept, only its hash: to see one again, remove the client and add it again.
tf69e6847 = El token no se guarda, solo su hash: para volver a ver uno, quita el cliente y añádelo de nuevo.

# Listening at {url}
td11f0ae6 = Escuchando en { $url }

# Off: AI clients reach shellwing over stdio only.
ta723113b = Desactivado: los clientes AI llegan a shellwing solo por stdio.

# Starting…
t73727cef = Iniciando…

# HTTP endpoint
t47bbeda2 = Endpoint HTTP

# For a client that takes a URL, or that runs where shellwing cannot be started (WSL, a container): MCP over HTTP, at this computer's 127.0.0.1. Each client still needs its token.
tedf80962 = Para un cliente que recibe una URL, o que se ejecuta donde shellwing no se puede iniciar (WSL, un contenedor): MCP por HTTP, en el 127.0.0.1 de este equipo. Cada cliente sigue necesitando su token.

# Off
t0dc6b4aa = Desactivado

# On
t60e47df0 = Activado

# Try again
t213e90fa = Volver a intentar

# Use another port
t2f3ad9d6 = Usar otro puerto

# Port
te2c53cc6 = Puerto

# Use it
t1e77da81 = Usarla

# A port from 1024 to 65535.
tfd235465 = Un puerto de 1024 a 65535.

# On a computer shared with others, use stdio: any program here can reach a port, while only you can open stdio's socket.
t0658f1b7 = En un equipo compartido con otras personas, usa stdio: cualquier programa de aquí puede llegar a un puerto, mientras que solo tú puedes abrir el socket de stdio.

# Port {port} is in use: it was not kept.
ta354086e = El puerto { $port } está en uso: no se ha guardado.

# {given} of {most} hosts on Free
t6f4267ba = { $given } de { $most } servidores con Free

# Hosts given
t1ef9da69 = Servidores concedidos

# A client reaches only these. Its commands run in the background, on a connection of their own, and each is kept in AI activity.
t396f69c1 = Un cliente solo llega a estos. Sus comandos se ejecutan en segundo plano, en una conexión propia, y cada uno se guarda en Actividad AI.

# AI activity
t07e2f764 = Actividad AI

# Take every one back
tb3911aec = Retirar todos

# Give hosts…
t30b956e9 = Conceder servidores…

# No host is given to an AI client.
t654696aa = Ningún servidor está concedido a un cliente AI.

# {n} host | {n} hosts
t2489674e =
    { $n ->
        [one] { $n } servidor
       *[other] { $n } servidores
    }

# {n} paused | {n} paused
t7fb84985 =
    { $n ->
        [one] { $n } en pausa
       *[other] { $n } en pausa
    }

# Client paused
te9192f58 = Cliente en pausa

# Take all back
t4a2d0a34 = Retirar todos

# in the background
t04874b67 = en segundo plano

# through a tab
t6bca7a6e = por una pestaña

# reads files
te3f10929 = lee archivos

# writes files
t0a7257de = escribe archivos

# reads notes
tf5190423 = lee notas

# adds to notes
tc82ac79b = añade a notas

# uses snippets
ta3eb0945 = usa fragmentos

# while shellwing stays open
t938960ff = mientras shellwing siga abierto

# until taken back
tba10b16b = hasta que se retire

# ended
t1a30bf3b = terminado

# for {n} min more
t955674cd = { $n } min más

# Paused
tde281feb = En pausa

# Take back
t0650c681 = Retirar

# Clear group
tc2447199 = Deseleccionar grupo

# Select all
t6af21072 = Seleccionar todos

# given already
t0912be5e = ya concedido

# No host chosen yet.
t99637c8e = Aún no hay ningún servidor elegido.

# {n} host chosen | {n} hosts chosen
tf9b0b9a0 =
    { $n ->
        [one] { $n } servidor elegido
       *[other] { $n } servidores elegidos
    }

# Clear
t04a57fc2 = Deseleccionar

# Keep the time left: {n} min
t3825b051 = Mantener el tiempo restante: { $n } min

# Until I take it back
taacfb8db = Hasta que lo retire

# While shellwing stays open
tdb1d179f = Mientras shellwing siga abierto

# 1 hour
t0c43fb4a = 1 hora

# 8 hours
t63affd14 = 8 horas

# Save
t4d2d5d68 = Guardar

# Give access
te96c4c6e = Dar acceso

# Give access to {n} host | Give access to {n} hosts
t58ec7fe6 =
    { $n ->
        [one] Dar acceso a { $n } servidor
       *[other] Dar acceso a { $n } servidores
    }

# Hosts
tcf9aefb4 = Servidores

# To
t41f59644 = Para

# For
t0f7e1b30 = Duración

# How
t644e442d = Modo

# In the background
t206da987 = En segundo plano

# On a connection of its own, with no tab. Each command and its output are in AI activity.
t4353fb5e = En una conexión propia, sin pestaña. Cada comando y su salida están en Actividad AI.

# Through a tab
tfe61838e = Por una pestaña

# Typed into a tab to the host, in its shell, where you see it; a tab opens if none is. A password the host asks for there is yours to type.
ta797f7de = Se escriben en una pestaña al servidor, en su shell, donde los ves; si no hay ninguna, se abre una. Una contraseña que el servidor pida ahí la escribes tú.

# It may
t5c846351 = Puede

# Run commands
t65b79874 = Ejecutar comandos

# and see what they print
tef4e221a = y ver lo que muestran

# Read files
te1736866 = Leer archivos

# list folders and read files, over SFTP
tf3b3e2e7 = listar carpetas y leer archivos, por SFTP

# Write files
tc9796e43 = Escribir archivos

# over SFTP; where risky ones wait, every write waits for you
t2d9c8c34 = por SFTP; donde los de riesgo esperan, toda escritura te espera

# Read notes
t199095f4 = Leer notas

# the notes about the host, but never a sensitive one
t422cccaf = las notas sobre el host, pero nunca una confidencial

# Add to notes
tb80fd9c4 = Añadir a notas

# a new note about the host, or more at the end of one; never changes what is there
tb972781e = una nota nueva sobre el host, o más al final de una; nunca cambia lo que ya hay

# Use snippets
t7dbb24e6 = Usar fragmentos

# list the snippets offered for the host, and run one where it may run commands
t7b7c08af = listar los fragmentos del host y ejecutar uno, donde puede ejecutar comandos

# Commands
t971550f3 = Comandos

# Given to {client} already: {hosts}. Giving them again replaces what they had; to change one alone, click it under Hosts given.
tbe5d1d91 = Ya concedidos a { $client }: { $hosts }. Concederlos de nuevo reemplaza lo que tenían; para cambiar solo uno, haz clic en él en Servidores concedidos.

# It never sees a key, a password or a passphrase: a host that would ask for one is refused, and one whose key is not known yet waits for you to trust it. A host's output can carry words meant to steer an agent: give hosts to one you trust with them.
t37801a34 = Nunca ve una clave, una contraseña ni una frase de contraseña: se rechaza un servidor que la pediría, y uno cuya clave aún no se conoce espera a que confíes en ella. La salida de un servidor puede llevar palabras pensadas para dirigir a un agente: da servidores solo a uno en el que confíes para ello.

# {given} of {most} hosts on Free: take one back, or get Plus to give AI as many as you like.
td4cda0c4 = { $given } de { $most } servidores con Free: retira uno, o consigue Plus para conceder a AI todos los que quieras.

# Subscribe
t006ab0a3 = Suscribirse

# Buy Plus
tafc5ca81 = Comprar Plus

# When AI runs a command
tc94fc353 = Cuando la AI ejecuta un comando

# For hosts given from now on; each can be set apart in the table above. Every command is kept in AI activity, whichever this is.
t608375b2 = Para los servidores concedidos a partir de ahora; cada uno se puede ajustar aparte en la tabla de arriba. Todo comando se guarda en Actividad AI, sea cual sea este ajuste.

# Risky: a command with any of these, a line each, waits for you
te371b0dd = De riesgo: un comando con cualquiera de estas palabras, una por línea, te espera

# The usual list
tcc58d242 = La lista habitual

# Lines of the usual list this one does not have: a click puts one in where the cursor is in the list, or at its end.
t99899f7d = Líneas de la lista habitual que esta no tiene: un clic pone una donde está el cursor en la lista, o al final.

# Add them
t2ad0d606 = Añadirlas

# It runs at once where risky ones wait: no line of the list is in it.
t3bec247c = Donde los comandos de riesgo esperan, se ejecuta al momento: no contiene ninguna línea de la lista.

# It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t8810b528 = Te espera: shellwing no puede saber qué ejecuta, porque su programa viene de una variable, de otro comando o de una tubería.

# It waits for you: it has {words}, from the risky list.
tf2b709df = Te espera: contiene { $words }, de la lista de palabras de riesgo.

# Kept on this computer, as plain text, in parts of {part} MB: what each command printed, its first 64 KB. When they are more than this, the oldest part goes. AI activity shows the last 1000, and clears them all.
tc60b799b = Se guarda en este equipo, como texto sin cifrar, en partes de { $part } MB: lo que imprimió cada comando, sus primeros 64 KB. Cuando son más que esto, se va la parte más antigua. La Actividad AI muestra los últimos 1000 y los vacía todos.

# At least {least} MB: {mb} MB is kept until then.
t4a3240e4 = Al menos { $least } MB: hasta entonces se mantienen { $mb } MB.

# sudo's password
t056c2757 = Contraseña de sudo

# An agent's command that needs sudo's password waits for you to type it, every time; it never sees it. Allowed, it may be kept for that agent on that host this long, at most {most} minutes; 0: never kept.
t1f477160 = Un comando de un agente que necesita la contraseña de sudo espera a que la escribas, cada vez; el agente nunca la ve. Permitida, puede recordarse para ese agente en ese host este tiempo, como mucho { $most } minutos; 0: nunca se recuerda.

# minutes
tadbcc5ee = minutos

# unlock its windows
t7c69953e = desbloquear sus ventanas

# Confirm it is you to unlock shellwing.
t31ace1f1 = Confirma que eres tú para desbloquear shellwing.

# Checking…
t87f62cb7 = Comprobando…

# Not confirmed: shellwing stays locked.
t1db04c44 = No confirmado: shellwing sigue bloqueado.

# That is not the password.
t06b4bdb7 = Esa no es la contraseña.

# Cannot confirm it is you: {e}
t0a90c137 = No se puede confirmar que eres tú: { $e }

# Windows Hello or your Windows password unlocks it.
tfe68d2e0 = Windows Hello o tu contraseña de Windows lo desbloquean.

# Touch ID or your Mac's password unlocks it.
tdd855245 = Touch ID o la contraseña de tu Mac lo desbloquean.

# Your login password unlocks it.
t8eeb5228 = Tu contraseña de inicio de sesión lo desbloquea.

# Unlock
t9c799975 = Desbloquear

# Quit shellwing
t8857c967 = Salir de shellwing

# shellwing is locked
t665c7b6c = shellwing está bloqueado

# Your login password
t2348e42c = Tu contraseña de inicio de sesión

# shellwing is locked: unlock it in its main window.
tf4ae07e3 = shellwing está bloqueado: desbloquéalo en su ventana principal.

# {what} is not in the App Store's shellwing.
t26a3e825 = { $what } no está en el shellwing de la App Store.

# The local terminal
t3c0a6ff9 = El terminal local

# Daylight
t29cc3b47 = Luz de día

# Paper
tfea8bfd9 = Papel

# Soft gray
t6d3b9d7c = Gris suave

# High contrast
tdc2a9fd1 = Alto contraste

# Mist
td071b28c = Niebla

# Sage
t5152348d = Salvia

# Lavender
t40f6ad0e = Lavanda

# Sand
t3e40cd83 = Arena

# Dusk
t44655688 = Atardecer

# Neutral
te9330778 = Neutro

# Graphite
tcc5f9dad = Grafito

# Midnight
tfc321421 = Medianoche

# Slate
t9637e38e = Pizarra

# Dim
t35691dd9 = Atenuado

# Deep sea
t372a2e54 = Mar profundo

# Espresso
t77f4d515 = Espresso

# Forest
t953ca480 = Bosque

# Plum
t1d8d478b = Ciruela

# An edit of {remote} was not written back to the server; the file is kept as {path}.
t62769e5b = Una edición de { $remote } no se guardó en el servidor; el archivo se conserva como { $path }.

# {n} edited file was not written back to the server; it is kept in Downloads: {files}. | {n} edited files were not written back to the server; they are kept in Downloads: {files}.
td8a345bd =
    { $n ->
        [one] { $n } archivo editado no se guardó en el servidor; se conserva en Downloads: { $files }.
       *[other] { $n } archivos editados no se guardaron en el servidor; se conservan en Downloads: { $files }.
    }

# no editor command
tbf2a5d3a = sin comando de editor

# no text editor found
t6256b3da = no se encontró ningún editor de texto

# Name
t0fe07306 = Nombre

# The connection ended.
tc85117e2 = La conexión terminó.

# The connection ended while writing back.
t424caf2a = La conexión terminó mientras se guardaba en el servidor.

# Not connected.
tc9ec8929 = Sin conexión.

# Cannot make a folder to edit in: {err}
t4d82727e = No se puede crear una carpeta para editar: { $err }

# the text editor
t91cdab0c = el editor de texto

# Cannot start {who}: {e}
tc39185d1 = No se puede iniciar { $who }: { $e }

# Not connected: written back once it is.
t8345869d = Sin conexión: se guardará en el servidor al conectarse.

# Not written back: {e}
t6b172035 = No se guardó en el servidor: { $e }

# Cannot move it to Downloads: {e}
t33407575 = No se puede mover a Downloads: { $e }

# not written back to the server: discard your changes?
t1adcdad0 = no se guardó en el servidor: ¿descartar tus cambios?

# opening…
t185c4e41 = abriendo…

# in the editor; each save is written back
tcf8122af = en el editor; cada vez que guardas se envía al servidor

# written back at {t}
t4a0a44e2 = guardado en el servidor a las { $t }

# writing back…
ta2088cca = guardando en el servidor…

# changed on the server since you opened it
tf8056821 = cambió en el servidor desde que lo abriste

# not on the server; moved to Downloads as {name}
tbc889b90 = no está en el servidor; movido a Downloads como { $name }

# Open
t538b10e9 = Abrir

# Discard
t1e706c21 = Descartar

# Keep in Downloads
t3052af2e = Conservar en Downloads

# Show
t29742e5c = Mostrar

# Overwrite
t78ff0e92 = Sobrescribir

# Retry
t8036af59 = Reintentar

# Upload
t826f7f7c = Subir

# Not deleted: {err}
t74196840 = No se eliminó: { $err }

# Edit in text editor
td8d39fb8 = Editar en el editor de texto

# Edit in {editor}
te44cd57b = Editar en { $editor }

# Open with default app
t5ef80ec5 = Abrir con la app predeterminada

# Download
t6964bb19 = Descargar

# Download As…
t955e4fd1 = Descargar como…

# New folder…
t4f4860f1 = Nueva carpeta…

# Upload…
tb19d9b38 = Subir…

# Refresh
t0815aad4 = Actualizar

# Copy path
tf165cb2b = Copiar ruta

# Rename…
t8628af0d = Cambiar nombre…

# Delete…
t2fed07aa = Eliminar…

# link
t0ddb0669 = enlace

# {percent}% · {rate}/s
td8a3a0d4 = { $percent }% · { $rate }/s

# starting…
t1a0ebe8f = iniciando…

# already there
te2f6c72d = ya existe

# Merge
t8b725bc7 = Combinar

# Replace
te4d54f63 = Reemplazar

# Skip
tc197c7e2 = Omitir

# done · {size}
t38ca2d3b = listo · { $size }

# Files
te71d1b30 = Archivos

# Home
t52f50eae = Inicio

# New folder
t1926d127 = Nueva carpeta

# Rename {old}
t2a3708da = Cambiar nombre de { $old }

# Enter to save · Esc to cancel
t9abaa44e = Enter para guardar · Esc para cancelar

# Delete the folder {name} and everything in it?
t219d4be7 = ¿Eliminar la carpeta { $name } y todo su contenido?

# Delete {name}?
t4397aaa4 = ¿Eliminar { $name }?

# Delete
t5797ea6a = Eliminar

# Opening SFTP…
t6c4d75a4 = Abriendo SFTP…

# Loading…
tc4e2f181 = Cargando…

# Empty folder.
t56515154 = Carpeta vacía.

# Right-click a file or folder for its actions; drop files here to upload them.
t1377d961 = Haz clic derecho en un archivo o carpeta para ver sus acciones; suelta archivos aquí para subirlos.

# Production
t89cb4f3a = Producción

# A name is needed.
tad1c356c = Se necesita un nombre.

# Another group has this name.
tc0f2f206 = Otro grupo tiene este nombre.

# There is no config directory to save in.
t24dff34a = No hay un directorio de configuración donde guardar.

# This group cannot be found in hosts.toml.
tbc9872ca = Este grupo no se encuentra en hosts.toml.

# New group
tb7b3f75a = Nuevo grupo

# Group in hosts.toml
tfc009326 = Grupo en hosts.toml

# Not saved yet
t8662a2eb = Aún sin guardar

# Same as the app
tf3e994b9 = Igual que la app

# Theme for its hosts
t9d045818 = Tema para sus servidores

# None
t304ff7fb = Ninguno

# Certificates from
te7ecc3f7 = Certificados de

# No hosts yet. Choose this group in a host's editor.
t73e08796 = Aún no hay servidores. Elige este grupo en el editor de un servidor.

# Choose the group in a host's editor to put the host in it.
t880fbefc = Elige el grupo en el editor de un servidor para incluir ese servidor en él.

# {n} host: {names} | {n} hosts: {names}
t79084a5c =
    { $n ->
        [one] { $n } servidor: { $names }
       *[other] { $n } servidores: { $names }
    }

# Group
t0574902c = Grupo

# Color
te5b43cf8 = Color

# A host's own theme wins over its group's.
tad991bdd = El tema propio de un servidor prevalece sobre el de su grupo.

# Its hosts sign in with a certificate from this organization on your shellwing server, good for a few hours. Its admins choose the accounts you may log in as.
t441237fe = Sus servidores inician sesión con un certificado de esta organización en tu servidor shellwing, válido unas horas. Sus administradores eligen las cuentas con las que puedes entrar.

# Delete {title}?
ta14ea5b3 = ¿Eliminar { $title }?

# Delete {title}? Its {n} host stay. | Delete {title}? Its {n} hosts stay.
t7eb2e426 =
    { $n ->
        [one] ¿Eliminar { $title }? Su { $n } servidor se conserva.
       *[other] ¿Eliminar { $title }? Sus { $n } servidores se conservan.
    }

# Automatic
t616a6784 = Automático

# Key file
t6ed7c612 = Archivo de clave

# Password
t2cc30838 = Contraseña

# Agent only
t80e1a754 = Solo el agente

# optional
t49c5d8f9 = opcional

# 10.0.0.5 or host.example.com
t685963cf = 10.0.0.5 o host.example.com

# your login name
t62d0236a = tu nombre de usuario

# a host here, an ssh alias, or user@host
tdcf5544b = un servidor de aquí, un alias de ssh o user@host

# Staging
tcb81d7c6 = Staging

# Search icons
t024abc2b = Buscar iconos

# Another host has this name.
te27e50cd = Otro servidor tiene este nombre.

# No spaces.
t02933ecd = Sin espacios.

# Another host uses this.
t946bf8e8 = Otro servidor ya lo usa.

# An address is needed.
t140a0aeb = Se necesita una dirección.

# 1 to 65535.
t1bbc0d91 = De 1 a 65535.

# Choose a key.
t6e8ece2a = Elige una clave.

# Seconds, 0 to 3600 (0: none).
tc0567af7 = Segundos, de 0 a 3600 (0: ninguno).

# A host cannot jump through itself.
t272071b9 = Un servidor no puede saltar a través de sí mismo.

# Jump hosts or a command: one of them, not both.
t1a129586 = Servidores de salto o un comando: uno de los dos, no ambos.

# new key
t2aaac45a = clave nueva

# the vault is not open
t97a4b927 = la bóveda no está abierta

# No key made: {e}
t4e14e42b = No se creó la clave: { $e }

# A full path, such as /root/.ssh/id_ed25519.
ta80b048d = Una ruta completa, como /root/.ssh/id_ed25519.

# Its passphrase
t279e8bbb = Su frase de contraseña

# That passphrase does not open it.
t05c6a9c1 = Esa frase de contraseña no la abre.

# {path} is not an OpenSSH private key.
te16bf944 = { $path } no es una clave privada de OpenSSH.

# Not copied: {e}
t03370a6b = No se copió: { $e }

# Waiting for the password…
tc4be2aeb = Esperando la contraseña…

# Add to the vault
t236cfbb2 = Añadir a la bóveda

# Read as administrator
t44c7c72e = Leer como administrador

# Key file, read as administrator
t023daf07 = Archivo de clave, leído como administrador

# The system asks for an administrator's password, once. The key then goes into the vault as one of your own: from then on your vault keeps it, not the file's owner, and it syncs to your other devices.
tfd88dc14 = El sistema pide una vez la contraseña de un administrador. Después la clave pasa a la bóveda como una de las tuyas: desde entonces la guarda tu bóveda, no el dueño del archivo, y se sincroniza con tus otros dispositivos.

# This host cannot be found in hosts.toml.
ta0e18527 = Este servidor no se encuentra en hosts.toml.

# You may connect to the hosts of {name}, not change them.
t90a5554d = Puedes conectarte a los servidores de { $name }, pero no cambiarlos.

# This host's collection is no longer synced here.
tdd3d6aa3 = La colección de este servidor ya no se sincroniza aquí.

# {name} copy
t0d616a81 = { $name } copia

# Choose
t73c66160 = Elegir

# Chosen here: the host is not asked which system it runs.
tcef39ba0 = Elegido aquí: no se pregunta al servidor qué sistema ejecuta.

# Automatic: {system}
td31d5fc9 = Automático: { $system }

# Seen on the host, which is asked again at most once a day.
tfafb596b = Indicado por el servidor, al que se vuelve a preguntar como mucho una vez al día.

# The host would not say which system it runs. It is asked again at most once a day.
t65649443 = El servidor no indicó qué sistema ejecuta. Se le vuelve a preguntar como mucho una vez al día.

# Shows the system the host runs, once it has connected.
t1cc0e6ad = Muestra el sistema que ejecuta el servidor, una vez que se ha conectado.

# Icon
t68e6cb10 = Icono

# Change
ta1de2fdd = Cambiar

# Systems
t39f411dd = Sistemas

# Cloud
tc0821b1e = Nube

# Themes
tbf419633 = Temas

# No icon matches.
t23c804ac = Ningún icono coincide.

# host name
t8465975e = nombre del servidor

# Reaches
t9a71395c = Llega a

# Key
tcd1ac90c = Clave

# Through
t2e38a41a = A través de

# Forwards
t5567756b = Reenvíos

# It could not be read.
t54886f1b = No se pudo leer.

# From ~/.ssh/config
t85f5968b = De ~/.ssh/config

# Host from ~/.ssh/config
t6a7dc843 = Servidor de ~/.ssh/config

# shellwing reads this file but never writes to it. Edit it in your editor, or make a copy here to add a group, a theme, forwards or a saved password.
t509e342f = shellwing lee este archivo pero nunca escribe en él. Edítalo en tu editor, o haz una copia aquí para añadir un grupo, un tema, reenvíos o una contraseña guardada.

# Open config file
t54ea8995 = Abrir archivo de configuración

# Copy to my hosts
t72c32fa6 = Copiar a mis servidores

# New host
t5c18d08d = Nuevo servidor

# Saved in hosts.toml
teae7befe = Guardado en hosts.toml

# Alias for the command line
ted5013c8 = Alias para la línea de comandos

# Address
t700560f3 = Dirección

# User
te0a63e12 = Usuario

# Sign in
t744be623 = Inicio de sesión

# {name} · in the vault · {kind}
tbf1c044e = { $name } · en la bóveda · { $kind }

# Choose a key
t32d1fb40 = Elige una clave

# {name}   in the vault · {kind}
ta6d50f9b = { $name }   en la bóveda · { $kind }

# Another key file…
t6f4497c1 = Otro archivo de clave…

# Key file as administrator…
t7c2b0195 = Archivo de clave como administrador…

# + Generate a key for this host
ta1a39e38 = + Generar una clave para este servidor

# + Generate a key for {host}
t2065d130 = + Generar una clave para { $host }

# the host
t39dac2c6 = el servidor

# {name} is new: {host} does not have it yet. Saving and installing signs in once another way (a password, say), then adds it.
t7ecf0d6d = { $name } es nueva: { $host } aún no la tiene. Al guardar e instalar, se inicia sesión una vez de otro modo (con una contraseña, por ejemplo) y luego se añade.

# Save and install on {host}
t1707b1d3 = Guardar e instalar en { $host }

# This key is in your own vault: the others with access to {name} cannot sign in with it. Choose a key file they have, a password, or the organization's certificates.
t123028f6 = Esta clave está en tu propia bóveda: las demás personas con acceso a { $name } no pueden iniciar sesión con ella. Elige un archivo de clave que tengan, una contraseña o los certificados de la organización.

# Tries the agent, then your keys in ~/.ssh and the vault, then asks for a password, like ssh.
t786a9bff = Prueba el agente, luego tus claves en ~/.ssh y en la bóveda, y después pide una contraseña, como ssh.

# Kept in the vault: no passphrase to ask for.
t74ee0f69 = Guardada en la bóveda: no hay frase de contraseña que pedir.

# Passphrase: asked for when needed, and can be saved in the vault.
tbdfc0bf6 = Frase de contraseña: se pide cuando hace falta y se puede guardar en la bóveda.

# Asked for when connecting, and can be saved in the vault.
ta6140863 = Se pide al conectar y se puede guardar en la bóveda.

# Uses the keys in your ssh-agent.
t3a4ba988 = Usa las claves de tu ssh-agent.

# {name} (from the group)
t5d454f47 = { $name } (del grupo)

# Same as the group
t046bf19d = Igual que el grupo

# A certificate from the organization is tried first, before the way above.
t07c38387 = Primero se prueba un certificado de la organización, antes del método de arriba.

# + Add jump
t3f09cb93 = + Añadir salto

# Route
td7d630be = Ruta

# Jump through, in order
tfc8a9b1f = Saltar a través de, en orden

# Enter adds what you typed · Esc stops adding
ta13c2c20 = Enter añade lo que escribiste · Esc deja de añadir

# Or through a command
t7ba76a07 = O a través de un comando

# Its input and output carry the connection, as ssh's ProxyCommand: %h, %p, %r and %n are the host, port, user and name. It runs on computers, not phones.
t011a46a2 = Su entrada y salida llevan la conexión, como ProxyCommand de ssh: %h, %p, %r y %n son el servidor, el puerto, el usuario y el nombre. Se ejecuta en ordenadores, no en teléfonos.

# + Add forward
tcfdf6ef4 = + Añadir reenvío

# Port forwarding
tb033f949 = Reenvío de puertos

# Set up every time this host connects.
t0d74aaf9 = Se configura cada vez que este servidor se conecta.

# Sync
t89a71bba = Sincronización

# Keep on this device only
t20b0191f = Conservar solo en este dispositivo

# Not synced: other devices do not see this host.
t657130a6 = Sin sincronizar: los demás dispositivos no ven este servidor.

# Synced with your other devices when sync is on.
tb80f1c8f = Se sincroniza con tus otros dispositivos cuando la sincronización está activada.

# {n} (this host only)
tb6562d26 = { $n } (solo este servidor)

# Organize
t6ddb17ec = Organizar

# My hosts
tcb6506f0 = Mis servidores

# Saved in
tf3fe99c3 = Guardado en

# Everybody with access to the collection sees it, end-to-end encrypted.
t4152ce3a = Todas las personas con acceso a la colección lo ven, cifrado de extremo a extremo.

# Only you see it, on your devices.
t6f22a0a3 = Solo tú lo ves, en tus dispositivos.

# Saving moves it from {from} to {to}: it is deleted for everybody with access to {from}.
t4c0827d7 = Al guardar se mueve de { $from } a { $to }: se elimina para todas las personas con acceso a { $from }.

# Saving moves it from {from} to {to}.
taf4375c8 = Al guardar se mueve de { $from } a { $to }.

# In the collection {name}: everybody with access to it sees it.
t98d877a2 = En la colección { $name }: todas las personas con acceso a ella lo ven.

# Tags
t76bda0c0 = Etiquetas

# + New group…
t9d11ac85 = + Nuevo grupo…

# New group's name
t2e4cb82f = Nombre del nuevo grupo

# Made when you save this host.
taf695c2c = Se crea al guardar este servidor.

# Shown on the tab and the pane border
t090fc8f1 = Se muestra en la pestaña y en el borde del panel

# Favorite: listed first in the host list
t527b0c5e = Favorito: aparece primero en la lista de servidores

# Terminal
t93c562d1 = Terminal

# Theme
t4eaf7c92 = Tema

# Run after connecting
t2b3c50ce = Ejecutar al conectar

# Typed into the shell once it is ready, after every connect and reconnect.
t2ac048fc = Se escribe en la shell cuando está lista, tras cada conexión y reconexión.

# App setting
t4e528c40 = Ajuste de la app

# Ask
t7cfd61b2 = Preguntar

# Accept new
ta6e1de9b = Aceptar nuevas

# Strict
t6d561894 = Estricto

# Always
tad4bbd04 = Siempre

# Never
tb2ff2b29 = Nunca

# none
tada7afdb = ninguno

# {s} s
te78896af = { $s } s

# Advanced
t60f3de7b = Avanzado

# Unknown host key
t57114866 = Clave del servidor desconocida

# The app's setting is {app_key} now. A changed key is always refused.
t6669805b = El ajuste de la app es ahora { $app_key }. Una clave cambiada siempre se rechaza.

# Session log
t54c8d181 = Registro de sesión

# Always: each session is logged to a file from its start. Never: not even when the app logs every session. The app logs {logs} now.
t9ccf92c6 = Siempre: cada sesión se registra en un archivo desde su inicio. Nunca: ni siquiera cuando la app registra todas las sesiones. Ahora la app registra { $logs }.

# every session
t4dbfb628 = todas las sesiones

# Keepalive
t3d5b35a9 = Keepalive

# Seconds between checks; 0: none. Empty: the app's setting ({app_alive}).
t66f5835d = Segundos entre comprobaciones; 0: ninguno. Vacío: el ajuste de la app ({ $app_alive }).

# Forward my agent to this host
t80664148 = Reenviar mi agente a este servidor

# While you are connected, whoever is root on this host can sign in elsewhere with your keys too. Only for hosts you trust.
t741afb89 = Mientras estés conectado, quien sea root en este servidor también puede iniciar sesión en otros sitios con tus claves. Solo para servidores de confianza.

# From this host you could then git push or ssh further with the keys on this computer; they are never copied there.
t01f5f399 = Desde este servidor podrías hacer git push o ssh a otros con las claves de este equipo; nunca se copian allí.

# X11 windows
td33b1f40 = Ventanas X11

# As ~/.ssh/config
tff363503 = Como ~/.ssh/config

# Untrusted
tb69519d9 = No confiable

# Trusted
t102c70dc = Confiable

# Lets programs on the host open windows here, on an X server. Untrusted ones are kept from your other windows and keyboard; trusted ones are not, so only for hosts you trust.
t07477a92 = Permite que los programas del servidor abran ventanas aquí, en un servidor X. Los no confiables quedan aislados de tus otras ventanas y del teclado; los confiables no, así que úsalo solo con servidores de confianza.

# Some fields need a look.
teaa35f1a = Revisa algunos campos.

# Delete {title} for everybody with access to {collection}?
t29fd2554 = ¿Eliminar { $title } para todas las personas con acceso a { $collection }?

# Delete {title} from hosts.toml?
t596a83da = ¿Eliminar { $title } de hosts.toml?

# Duplicate
tfc330336 = Duplicar

# Save and connect
t83731197 = Guardar y conectar

# Command palette
td54729b1 = Paleta de comandos

# New tab
td3a5555a = Nueva pestaña

# Close the pane
tc4b0686e = Cerrar el panel

# Split right
t7c661b21 = Dividir a la derecha

# Split down
t8ebf2909 = Dividir hacia abajo

# Pane to the left
tbf1cdf5c = Panel de la izquierda

# Pane to the right
tddc060a9 = Panel de la derecha

# Pane above
t842141d6 = Panel de arriba

# Pane below
t46005f86 = Panel de abajo

# Next tab
tb7610e87 = Pestaña siguiente

# Previous tab
t2908a747 = Pestaña anterior

# Go to tab 1–9
t412f3292 = Ir a la pestaña 1–9

# Every tab, by host
td3226d58 = Todas las pestañas, por servidor

# Host list
t2c78c1d9 = Lista de servidores

# Find in the pane
t9dcfe91c = Buscar en el panel

# Type in every pane
t5938c30b = Escribir en todos los paneles

# Settings
t4b058728 = Ajustes

# Next theme
t9f747e2d = Tema siguiente

# Previous theme
t4c4139ed = Tema anterior

# Quit
tc7b3d356 = Salir

# Paste
tb34a0288 = Pegar

# Larger text
t0acf4d25 = Texto más grande

# Smaller text
t3c9ae792 = Texto más pequeño

# Text at its set size
tfd1aa132 = Texto al tamaño configurado

# Scroll up a page
t3904cd21 = Subir una página

# Scroll down a page
t6cd6ecda = Bajar una página

# Back to the bottom
t8f497cc3 = Volver al final

# {key} alone is for typing: hold Cmd, Ctrl or Option with it.
ta81ce4ca = { $key } sola es para escribir: mantén pulsado Cmd, Ctrl u Option a la vez.

# {key} alone is for typing: hold Ctrl or Alt with it.
t834f7024 = { $key } sola es para escribir: mantén pulsado Ctrl o Alt a la vez.

# {key} belongs to the system: it never reaches Shellwing.
tcf75feb6 = { $key } pertenece al sistema: nunca llega a Shellwing.

# {key} is {what}, which cannot be changed.
t01906ac3 = { $key } es «{ $what }», que no se puede cambiar.

# config.toml, [shortcuts]: no shortcut is named `{name}`.
t331b3467 = config.toml, [shortcuts]: no hay ningún atajo llamado `{ $name }`.

# config.toml, [shortcuts] {name}: `{key}`: {error}
tb915b010 = config.toml, [shortcuts] { $name }: `{ $key }`: { $error }

# config.toml, [shortcuts] {name}: {why}
t71adda1f = config.toml, [shortcuts] { $name }: { $why }

# config.toml, [shortcuts]: `{key}` is given to both {kept} and {lost}; {kept} keeps it.
te833da37 = config.toml, [shortcuts]: `{ $key }` está asignado a { $kept } y a { $lost }; { $kept } lo conserva.

# config.toml, [shortcuts] {name}: `{key}` does not fit; only go_to_tab takes `digit` (1 to 9), and it takes nothing else.
ta357f31b = config.toml, [shortcuts] { $name }: `{ $key }` no encaja; solo go_to_tab acepta `digit` (del 1 al 9), y no acepta nada más.

# Import
t573e0af4 = Importar

# No hosts in it.
tbb05fee9 = No contiene servidores.

# Looking for other SSH apps…
tb71f4415 = Buscando otras apps SSH…

# No other SSH app with hosts was found here.
tecba4271 = No se encontró aquí ninguna otra app SSH con servidores.

# Import hosts
t956d1e67 = Importar servidores

# Found on this computer
td811df9d = Encontrado en este equipo

# Or a file another app exported
t9e7f0266 = O un archivo exportado por otra app

# Choose a file or folder…
t379a2c2c = Elegir un archivo o una carpeta…

# PuTTY or KiTTY .reg, MobaXterm .mxtsessions, SecureCRT's XML or Sessions folder, Xshell .xts or Sessions folder, Tabby's config.yaml, an ssh config, or CSV with a header.
tf846074b = .reg de PuTTY o KiTTY, .mxtsessions de MobaXterm, el XML o la carpeta Sessions de SecureCRT, .xts o la carpeta Sessions de Xshell, el config.yaml de Tabby, una configuración de ssh o un CSV con encabezado.

# Passwords are not imported: a host asks for its own the first time, and offers to keep it in the vault.
t1b7a0685 = Las contraseñas no se importan: cada servidor pide la suya la primera vez y ofrece guardarla en la bóveda.

# Import from {app}
tb591e273 = Importar desde { $app }

# {n} host checked, of {total}. | {n} hosts checked, of {total}.
t18f6360c =
    { $n ->
        [one] { $n } servidor marcado de { $total }.
       *[other] { $n } servidores marcados de { $total }.
    }

# {was} here is another host: named apart.
t3dd0ab4e = Aquí ya hay otro servidor llamado { $was }: recibe otro nombre.

# Already here as {name}.
t536acaec = Ya está aquí como { $name }.

# Added: other hosts go through it.
te8d2ba16 = Añadido: otros servidores pasan por él.

# No group
t2721e1c1 = Sin grupo

# {n} left out | {n} left out
t1e072c4b =
    { $n ->
        [one] { $n } omitido
       *[other] { $n } omitidos
    }

# This is not a file hosts can be imported from.
tad56c9e9 = No se pueden importar servidores de este archivo.

# {app} keeps this file encrypted, so it cannot be read here.
t63a77bb5 = { $app } guarda este archivo cifrado, así que no se puede leer aquí.

# Cannot read it: {e}
t4fd94e68 = No se puede leer: { $e }

# Its key is PuTTY's .ppk: convert it with puttygen (OpenSSH format) to sign in with it.
t484769a7 = Su clave es un .ppk de PuTTY: conviértela con puttygen (formato OpenSSH) para iniciar sesión con ella.

# Its key {name} is in {app}'s own store: export it there, then add it under Keys.
t09682d64 = Su clave { $name } está en el almacén propio de { $app }: expórtala allí y luego añádela en Claves.

# Its jump host {name} is not among the hosts: left out.
t00d9e5b4 = Su servidor de salto { $name } no está entre los servidores: omitido.

# {name}: not SSH ({protocol})
te0c47344 = { $name }: no es SSH ({ $protocol })

# {name}: no address
t9f701d25 = { $name }: sin dirección

# Reading…
t6aad8485 = Leyendo…

# Back
tc2954bc2 = Atrás

# Import {n} host | Import {n} hosts
t040b2da6 =
    { $n ->
        [one] Importar { $n } servidor
       *[other] Importar { $n } servidores
    }

# Hide the password
te44ecfcb = Ocultar la contraseña

# Show the password
t6d746fd8 = Mostrar la contraseña

# Not read: the password was not given.
tf6b727a9 = No se leyó: no se dio la contraseña.

# Not read: the system did not allow it.
t0def7028 = No se leyó: el sistema no lo permitió.

# This system cannot ask for an administrator's password.
t8f851e9c = Este sistema no puede pedir la contraseña de un administrador.

# Not read: {why}
t9133669c = No se leyó: { $why }

# Ed25519 (recommended)
t7294b934 = Ed25519 (recomendado)

# A name, to tell your keys apart
t6c2bbece = Un nombre, para distinguir tus claves

# Copied the public key.
t66ef7116 = Clave pública copiada.

# Not renamed: {e}
t836adf69 = No se cambió el nombre: { $e }

# Servers that have its public key will not let it in from here any more, from any of your devices.
tf9cc53bc = Los servidores que tienen su clave pública ya no la aceptarán desde aquí, desde ninguno de tus dispositivos.

# {hosts} sign in with it: they will try the other ways (the agent, ~/.ssh, a password) instead. Servers that have its public key keep it until you remove it there.
t20cb489a = { $hosts } inician sesión con ella: en su lugar probarán los otros métodos (el agente, ~/.ssh, una contraseña). Los servidores que tienen su clave pública la conservan hasta que la quites allí.

# Deleted {name}.
t0c7abd07 = Se eliminó { $name }.

# Not deleted: {e}
t12e9b880 = No se eliminó: { $e }

# The two passphrases differ.
teb0402b1 = Las dos frases de contraseña no coinciden.

# the key is not in the vault
t7ab0b044 = la clave no está en la bóveda

# the key does not read
t25447ed3 = la clave no se puede leer

# Written to {path} and its .pub.
td30d7d74 = Se escribió en { $path } y su .pub.

# Not written: {e}
t3ccd278a = No se escribió: { $e }

# Cannot read {path}: {e}
t7b24cd24 = No se puede leer { $path }: { $e }

# Saved the passphrase of {file_name}: it is not asked for again.
t181d393f = Se guardó la frase de contraseña de { $file_name }: no se volverá a pedir.

# Not saved: {e}
ta9354472 = No se guardó: { $e }

# {name} is in the vault now, and syncs to your other devices.
td3d8b162 = { $name } está ahora en la bóveda y se sincroniza con tus otros dispositivos.

# {name} is in the ssh-agent now, until it stops.
tf6d081d4 = { $name } está ahora en el ssh-agent, hasta que se detenga.

# Not added: {e}
t6ff07db9 = No se añadió: { $e }

# {name} is out of the ssh-agent.
t5ed55b5e = { $name } ya no está en el ssh-agent.

# Not removed: {e}
t7b4feb23 = No se quitó: { $e }

# The key is not in the vault.
t16ca2ffe = La clave no está en la bóveda.

# Forgot the passphrase of {path}: it is asked for again.
t4b242af5 = Se olvidó la frase de contraseña de { $path }: se volverá a pedir.

# Not forgotten: {e}
t0e3fb3a1 = No se olvidó: { $e }

# not used by a host yet
t7a67a5ad = aún sin usar en ningún servidor

# used by {one}
tefe52e8f = usada por { $one }

# used by {a}, {b}
t72e17f0a = usada por { $a }, { $b }

# used by {n} host | used by {n} hosts
tb629858a =
    { $n ->
        [one] usada por { $n } servidor
       *[other] usada por { $n } servidores
    }

# Copy public key
tccf653ee = Copiar clave pública

# Install on…
t0dfc84df = Instalar en…

# no passphrase
ta9025922 = sin frase de contraseña

# passphrase saved in the vault
t2c083e8e = frase de contraseña guardada en la bóveda

# passphrase
t643fc8a5 = frase de contraseña

# also in the vault
t867e5d66 = también en la bóveda

# the same key as {path}
t0e1c7d80 = la misma clave que { $path }

# the same key as {name} in the vault
tdfa4ba60 = la misma clave que { $name } en la bóveda

# only in the agent
t3c2bc198 = solo en el agente

# the agent's key
t7e7cc13c = la clave del agente

# (no comment)
t786863d8 = (sin comentario)

# Export to file…
t7b929ace = Exportar a archivo…

# A passphrase, or none
t79f95085 = Una frase de contraseña, o ninguna

# The passphrase again
tc3b3d2cc = La frase de contraseña otra vez

# Remove from ssh-agent
td745f8e9 = Quitar del ssh-agent

# Add to ssh-agent
t44341cdb = Añadir al ssh-agent

# Copy to vault
t7ac5f049 = Copiar a la bóveda

# Save its passphrase…
tf91e6d9a = Guardar su frase de contraseña…

# Forget its saved passphrase
tc70cfa3b = Olvidar su frase de contraseña guardada

# Generate a key
t1824e4f6 = Generar una clave

# Only for you, to tell your keys apart.
te5c40fac = Solo para ti, para distinguir tus claves.

# Type
td155d06d = Tipo

# Ed25519 is short, fast and taken by OpenSSH 6.5 and later. RSA for very old servers.
t4146388b = Ed25519 es corta, rápida y la aceptan OpenSSH 6.5 y posteriores. RSA para servidores muy antiguos.

# Comment
t984f9ffe = Comentario

# Written at the end of the public key: what a server's authorized_keys shows.
t2a1f71fd = Se escribe al final de la clave pública: lo que muestra el authorized_keys de un servidor.

# Kept in the vault, encrypted, and synced to your other devices, so it needs no passphrase. To use it with ssh or git too, export it to a file, with a passphrase if you like.
t504dc243 = Se guarda en la bóveda, cifrada, y se sincroniza con tus otros dispositivos, así que no necesita frase de contraseña. Para usarla también con ssh o git, expórtala a un archivo, con frase de contraseña si quieres.

# Generating…
t12235a6b = Generando…

# Generate
tc75562b2 = Generar

# {name} is ready
t17060a6b = { $name } está lista

# A server lets this key in once its public key is in the server's ~/.ssh/authorized_keys. Install it on a host from here, or copy it into a web console (GitHub, GitLab, a cloud provider).
tb989d6aa = Un servidor acepta esta clave cuando su clave pública está en el ~/.ssh/authorized_keys del servidor. Instálala en un servidor desde aquí, o cópiala en una consola web (GitHub, GitLab, un proveedor de nube).

# Public key
t9981f45f = Clave pública

# Done
t8dd31791 = Listo

# Install on a host…
ta8313af0 = Instalar en un servidor…

# Import a key file as administrator
t74d1b96b = Importar un archivo de clave como administrador

# Rename the key
t2c552c07 = Cambiar el nombre de la clave

# Rename
tc80631f3 = Cambiar nombre

# Export {name}
t78124df8 = Exportar { $name }

# Written as an OpenSSH key file, for ssh, git and other tools, with its .pub beside it. A passphrase locks the file; the key in the vault stays as it is.
teb4d5edb = Se escribe como archivo de clave de OpenSSH, para ssh, git y otras herramientas, con su .pub al lado. Una frase de contraseña protege el archivo; la clave de la bóveda queda como está.

# Passphrase
t191a2dc5 = Frase de contraseña

# Again
t58fb56ef = Repetir

# Choose where…
t65990425 = Elegir dónde…

# Unlock {path}
ta8940d72 = Desbloquear { $path }

# This key file has a passphrase. Type it to copy the key into the vault, where it needs none; the file stays as it is.
tc1aba63d = Este archivo de clave tiene frase de contraseña. Escríbela para copiar la clave a la bóveda, donde no necesita ninguna; el archivo queda como está.

# This key file has a passphrase. Type it to hand the key to the ssh-agent; the file stays as it is.
td51093f3 = Este archivo de clave tiene frase de contraseña. Escríbela para pasar la clave al ssh-agent; el archivo queda como está.

# Save the passphrase of {path}
ta6e38b23 = Guardar la frase de contraseña de { $path }

# Kept in the vault, encrypted, and synced: shellwing then signs in with this key without asking, here and on your other devices.
tf45d84f1 = Se guarda en la bóveda, cifrada, y se sincroniza: así shellwing inicia sesión con esta clave sin preguntar, aquí y en tus otros dispositivos.

# Asking the agent…
tabb2eee4 = Consultando al agente…

# No agent, or it holds no keys.
tcad7e01e = No hay agente, o no tiene claves.

# Keys
t602b32ed = Claves

# Import key file…
t68acce01 = Importar archivo de clave…

# As administrator…
t51b1ff28 = Como administrador…

# Generate key…
t0d000853 = Generar clave…

# Keys for signing in to servers. Keys you generate or import here are kept in the vault, encrypted, and sync to your other devices.
t9da1da72 = Claves para iniciar sesión en servidores. Las claves que generas o importas aquí se guardan en la bóveda, cifradas, y se sincronizan con tus otros dispositivos.

# The vault cannot be read: {p}
t650c9448 = No se puede leer la bóveda: { $p }

# In the vault
ta13ebcfd = En la bóveda

# synced · used only by shellwing
t0714e99d = sincronizadas · solo las usa shellwing

# None yet: generate one, or copy one of your key files here.
t95a0c0ba = Aún no hay ninguna: genera una, o copia aquí uno de tus archivos de clave.

# In ~/.ssh
t6420c141 = En ~/.ssh

# key files on this computer, shared with ssh and git
t77dbc96f = archivos de clave en este equipo, compartidos con ssh y git

# No key files.
t4c7991a8 = No hay archivos de clave.

# In ssh-agent
t98288f7c = En ssh-agent

# offered first when connecting
tc83ab408 = se ofrecen primero al conectar

# Hosts set to Automatic try the agent, then ~/.ssh, then the vault, then ask for a password.
t0d28103e = Los servidores en Automático prueban el agente, luego ~/.ssh, luego la bóveda, y después piden una contraseña.

# Find a host, or type one to find hashed lines
te7877ac6 = Busca un servidor, o escribe uno para buscar líneas con hash

# Cannot read known_hosts: {e}
t57b65f0a = No se puede leer known_hosts: { $e }

# Removed line {line}: the next connection to it asks about its key. The file as it was is known_hosts.old.
tcea0bcc6 = Se quitó la línea { $line }: la próxima conexión a ese servidor preguntará por su clave. El archivo anterior está en known_hosts.old.

# No hosts yet: each one you trust is added here.
t72b46d71 = Aún no hay servidores: cada uno en el que confíes se añade aquí.

# None matches.
tc9b5b29c = Ninguno coincide.

# a hashed name
t87a3980c = un nombre con hash

# {typed} (hashed)
t63339ce3 = { $typed } (con hash)

# {names} and {hashed} hashed
ta6fa2480 = { $names } y { $hashed } con hash

# revoked
tb4e706f5 = revocada

# certificate authority
t5299ff65 = autoridad de certificación

# {fingerprint} · line {line}
t25339948 = { $fingerprint } · línea { $line }

# Known hosts
tc951355f = Servidores conocidos

# Open known_hosts
t61ed7186 = Abrir known_hosts

# The servers you trust, and their keys, from {path}: the same file ssh reads. A server showing another key is refused, and its pane says what changed. Removing one makes the next connection ask about it again.
tfb280692 = Los servidores en los que confías, y sus claves, de { $path }: el mismo archivo que lee ssh. Un servidor que muestre otra clave se rechaza, y su panel indica qué cambió. Al quitar uno, la próxima conexión vuelve a preguntar por él.

# {n} key | {n} keys
tc219ff12 =
    { $n ->
        [one] { $n } clave
       *[other] { $n } claves
    }

# Snippet library
t1212f75d = Biblioteca de fragmentos

# Its tool (PostgreSQL)
tff6e50ee = Su herramienta (PostgreSQL)

# Its task (Backup)
t301e1817 = Su tarea (Copia de seguridad)

# Both (PostgreSQL · Backup)
t116d70a6 = Ambas (PostgreSQL · Copia de seguridad)

# Find a command: a tool, a task, a word…
tc13a8368 = Busca un comando: una herramienta, una tarea, una palabra…

# The vault is locked: unlock it in the main window.
te327c98e = La bóveda está bloqueada: desbloquéala en la ventana principal.

# {n} snippet added: run it from the palette. | {n} snippets added: run them from the palette.
t10cc86d5 =
    { $n ->
        [one] { $n } fragmento añadido: ejecútalo desde la paleta.
       *[other] { $n } fragmentos añadidos: ejecútalos desde la paleta.
    }

# Every task
t27417099 = Todas las tareas

# Not added yet
t18e34a9e = Aún sin añadir

# Every tool
t72ff8f76 = Todas las herramientas

# Added
tb35c3185 = Añadidos

# Nothing here: try other words, or every task.
ta46c06a7 = No hay nada: prueba otras palabras o todas las tareas.

# Pick the {n} not added yet | Pick all {n} not added yet
tb7c21d1f =
    { $n ->
        [one] Seleccionar el { $n } aún sin añadir
       *[other] Seleccionar los { $n } aún sin añadir
    }

# Pick the {n} shown | Pick all {n} shown
tbaef77d7 =
    { $n ->
        [one] Seleccionar el { $n } mostrado
       *[other] Seleccionar los { $n } mostrados
    }

# Makes changes
te471188d = Hace cambios

# Added ✓
t27d1ed36 = Añadido ✓

# Added ×{n}
t9e411fdf = Añadido ×{ $n }

# Click a command to see it, and adjust it before adding. Tick those to add.
t72e679a1 = Haz clic en un comando para verlo y ajustarlo antes de añadirlo. Marca los que quieras añadir.

# Docs ↗
tffd1857b = Documentación ↗

# Options
t353e0d45 = Opciones

# Run with sudo
tf1d67ebb = Ejecutar con sudo

# it needs root
t992a8383 = necesita root

# Runs
t9a5f395b = Ejecución

# On the host
t1842b6cb = En el servidor

# In a Docker container: asks which
te04a8531 = En un contenedor Docker: pregunta cuál

# The files it reads or writes are the container's.
t33082a7c = Los archivos que lee o escribe son los del contenedor.

# None: it asks, or goes without
tfc99399b = Ninguno: pide la contraseña o sigue sin ella

# It reads {var}: give it an environment that has it.
t1a1c7252 = Lee { $var }: dale un entorno que la tenga.

# has {var}
t4d81af7a = tiene { $var }

# None yet: add one in Settings › Environments.
t769ef9f6 = Ninguno todavía: añade uno en Ajustes › Entornos.

# Asked when it runs: {names}. Once added, it is yours: edit it in its window.
tfc64bf52 = Se pregunta al ejecutarlo: { $names }. Una vez añadido, es tuyo: edítalo en su ventana.

# It makes changes: added, it is typed and waits for you to press Enter.
t4d1e2e14 = Hace cambios: al añadirlo, solo se escribe y espera a que pulses Enter.

# In your snippets once. | In your snippets {n} times.
t028f555a =
    { $n ->
        [one] { $n } vez en tus fragmentos.
       *[other] { $n } veces en tus fragmentos.
    }

# {n} picked | {n} picked
tf375b5ad =
    { $n ->
        [one] { $n } seleccionado
       *[other] { $n } seleccionados
    }

# Tick the commands to add; each becomes a snippet of your own.
t71ce4a51 = Marca los comandos que quieras añadir; cada uno será un fragmento tuyo.

# Add {n} to my snippets | Add {n} to my snippets
t9489b24d =
    { $n ->
        [one] Añadir { $n } a mis fragmentos
       *[other] Añadir { $n } a mis fragmentos
    }

# Add to my snippets
tacccc61d = Añadir a mis fragmentos

# File under
t7be2ad59 = Clasificar en

# No config directory to save to.
ta5f37ee4 = No hay directorio de configuración donde guardar.

# Theme `{want}` not found; using the default.
t1cda442a = No se encontró el tema `{ $want }`; se usa el predeterminado.

# {host} sets its own theme in hosts.toml; change it there.
tec1b7d01 = { $host } define su propio tema en hosts.toml; cámbialo allí.

# Theme `{id}` not found.
tbae3cb18 = No se encontró el tema `{ $id }`.

# Blue and slate
t35054fdd = Azul y pizarra

# Purple and pink
t6bae17ce = Morado y rosa

# Green and teal
tfc91f0a1 = Verde y turquesa

# Warm
t04a11b58 = Cálido

# Gradient
t993c73c5 = Degradado

# Gradient, light
td685ec1b = Degradado, claro

# Light, cool
tf5e42e16 = Claro, frío

# Light, warm
tdd571ace = Claro, cálido

# Your themes
tb2e83d5c = Tus temas

# About shellwing
t884dc61f = Acerca de shellwing

# Settings…
t64d0d0b4 = Ajustes…

# Services
t63b30055 = Servicios

# Hide shellwing
t0b646e04 = Ocultar shellwing

# Hide Others
tb1ea29d0 = Ocultar otros

# Show All
ta23c130f = Mostrar todo

# Edit
tc2c76cb1 = Editar

# Cut
t58e25863 = Cortar

# Select All
tcd7e3b12 = Seleccionar todo

# Window
te78631fd = Ventana

# Minimize
tf0ffec5d = Minimizar

# Zoom
t62399752 = Zoom

# Help
tb89df01a = Ayuda

# shellwing Website
t2900a847 = Sitio web de shellwing

# Image from {host}
t4b45629c = Imagen de { $host }

# Loading the image…
t457184d7 = Cargando la imagen…

# Image not synced yet
tf2f8e6ad = Imagen aún no sincronizada

# The image cannot be shown
teac0ac18 = No se puede mostrar la imagen

# The pasted image
t10124f90 = La imagen pegada

# {name} is too large to be an image here.
t6bd6209b = { $name } es demasiado grande para ser una imagen aquí.

# {name} cannot be read: {e}
teff3eb8d = No se puede leer { $name }: { $e }

# {name} is not an image that can be read.
t53d0e31f = { $name } no es una imagen que se pueda leer.

# {name} is too large an image ({width} × {height}).
tad4a609d = { $name } es una imagen demasiado grande ({ $width } × { $height }).

# {host} is on a private network: its image was not downloaded.
tf2d8cf64 = { $host } está en una red privada: su imagen no se descargó.

# {name} could not be downloaded: {e}
t66ad539b = No se pudo descargar { $name }: { $e }

# New note
t788c7123 = Nota nueva

# Title
t24d471a9 = Título

# No category
t44662d06 = Sin categoría

# Write here; Markdown shows as you type.
t117b6c23 = Escribe aquí; el Markdown se ve mientras escribes.

# Copy Image
tf77eb889 = Copiar imagen

# Save Image As…
t4504c6b5 = Guardar imagen como…

# It is not in the vault any more.
td11af590 = Ya no está en la bóveda.

# Images show in Markdown notes; this note is plain text.
tb31ba949 = Las imágenes se muestran en notas Markdown; esta nota es texto sin formato.

# Images go in while the note is edited.
t6f2c9191 = Las imágenes se añaden mientras se edita la nota.

# shellwing downloads them from {hosts}, which learn your address. They are then kept in the vault, encrypted, and the links in the note are replaced.
t4f35c5e2 = shellwing las descarga de { $hosts }, que conocen tu dirección. Luego se guardan en la bóveda, cifradas, y se reemplazan los enlaces de la nota.

# Some come over plain http: they could be altered on the way.
tfe0055bd = Algunas llegan por http sin cifrar: podrían alterarse por el camino.

# Download the note's image from the web? | Download the note's {n} images from the web?
t81c8cf06 =
    { $n ->
        [one] ¿Descargar de la web la imagen de la nota?
       *[other] ¿Descargar de la web las { $n } imágenes de la nota?
    }

# Export
te86349d3 = Exportar

# Export the note?
t3fc8daf1 = ¿Exportar la nota?

# The note and its images are written as files, not encrypted: anyone who can read the folder can read them.
t599b6331 = La nota y sus imágenes se escriben como archivos, sin cifrar: quien pueda leer la carpeta podrá leerlas.

# Exported without an image not synced yet. | Exported without {n} images not synced yet.
t9b7fcb65 =
    { $n ->
        [one] Exportada sin una imagen aún no sincronizada.
       *[other] Exportada sin { $n } imágenes aún no sincronizadas.
    }

# Not exported: {e}
t9d93dffa = No se exportó: { $e }

# Insert
t0f317948 = Insertar

# this note
t4545c373 = esta nota

# It goes from the vault, and from your other devices once they sync.
t3c6666da = Se elimina de la bóveda, y de tus otros dispositivos cuando se sincronicen.

# The vault's passphrase
tb66334ea = Frase de contraseña de la bóveda

# Wrong passphrase.
t2ebec270 = Frase de contraseña incorrecta.

# For a host ▾
tfa622581 = Para un servidor ▾

# No hosts yet.
t71734b03 = Aún no hay servidores.

# Saving…
tbd79b37d = Guardando…

# Saved
t8a6979e4 = Guardadas

# Plain text
tb7fc0ade = Texto sin formato

# Preview
tfdda4cf7 = Vista previa

# Sensitive
tf603feef = Confidencial

# Show to AI
t2c763301 = Mostrar a la AI

# Download Image | Download {n} Images
t2594894c =
    { $n ->
        [one] Descargar imagen
       *[other] Descargar { $n } imágenes
    }

# Export…
tc8865b2d = Exportar…

# Sensitive: its text shows once it is you.
tb81fab1b = Confidencial: su texto se muestra al confirmar que eres tú.

# Show the text
t0ff690fe = Mostrar el texto

# Confirm it is you in the system's prompt…
t3ab56316 = Confirma que eres tú en el diálogo del sistema…

# No passphrase guards the vault, so anyone at this device can show it.
t41e36c52 = Ninguna frase de contraseña protege la bóveda, así que cualquiera en este dispositivo puede mostrarlo.

# Insert into {pane}
t3d5eaffc = Insertar en { $pane }

# No shell to insert into
t825e7370 = No hay shell donde insertar

# Insert Image…
t012e861b = Insertar imagen…

# Copy as Markdown
t944799cd = Copiar como Markdown

# Turn into
t10726570 = Convertir en

# Text
t3e142d5e = Texto

# Heading 1
ta590c41a = Encabezado 1

# Heading 2
ta490c287 = Encabezado 2

# Heading 3
ta390c0f4 = Encabezado 3

# Bulleted list
t1721be78 = Lista con viñetas

# Numbered list
t910847bb = Lista numerada

# To-do
t082e6fd6 = Tarea

# Quote
t5abe5677 = Cita

# Callout
t10591ec3 = Aviso

# Code block
t3026e515 = Bloque de código

# Insert row above
t2f1931cd = Insertar fila arriba

# Insert row below
t870e8f41 = Insertar fila abajo

# Duplicate row
te898fcce = Duplicar fila

# Insert column left
tb49d3fc3 = Insertar columna a la izquierda

# Insert column right
t60f12dcc = Insertar columna a la derecha

# Align left
tbdd22217 = Alinear a la izquierda

# Align center
t76127b0f = Centrar

# Align right
t1a76ce88 = Alinear a la derecha

# Grid style
t531d1674 = Estilo cuadrícula

# Striped style
t10b52f0d = Estilo rayado

# Header style
te7eb6c45 = Estilo con encabezado

# Minimal style
t70f1e7d5 = Estilo mínimo

# Delete row
t33de1b52 = Eliminar fila

# Delete column
tea682d34 = Eliminar columna

# Delete table
t29ccb392 = Eliminar tabla

# Untitled note
t4ce277c4 = Nota sin título

# Recent
t50e888fe = Recientes

# Snippets
t648fcbf7 = Fragmentos

# Environments
t273b1ccb = Entornos

# Config files
t16261310 = Archivos de configuración

# Notes
t0ff01b6a = Notas

# Actions
te65fb504 = Acciones

# Find a host, or type user@host
t18f005c7 = Busca un servidor, o escribe user@host

# Find a saved password or passphrase
t8452d3bc = Busca una contraseña o frase de contraseña guardada

# Find a theme
ta5e61028 = Busca un tema

# Connect
tdb89a899 = Conectar

# Connect to {typed}
t51c5c888 = Conectar a { $typed }

# a new address; a Host block in ~/.ssh/config applies
t69b58e6c = una dirección nueva; se aplica un bloque Host de ~/.ssh/config

# {n} more in the snippet library… | {n} more in the snippet library…
t51d15edf =
    { $n ->
        [one] { $n } más en la biblioteca de fragmentos…
       *[other] { $n } más en la biblioteca de fragmentos…
    }

# Enter again to forget
t850e9777 = Enter otra vez para olvidar

# Nothing matches.
tf8e003c3 = No hay coincidencias.

# ↑↓ move   Tab next group   Enter go to   {new_tab} new tab   Esc close   type > for actions only
tb494b680 = ↑↓ mover   Tab siguiente grupo   Enter ir   { $new_tab } nueva pestaña   Esc cerrar   escribe > para ver solo acciones

# ↑↓ preview   Enter keep   Esc go back
t60259b3c = ↑↓ previsualizar   Enter conservar   Esc volver

# ↑↓ move   Enter twice forget   Esc close   secrets are never shown
tbc202ae0 = ↑↓ mover   Enter dos veces olvidar   Esc cerrar   los secretos nunca se muestran

# Enter copies   Esc close
t39061ccf = Enter copiar   Esc cerrar

# Enter answers   Esc cancels
tbfdc091c = Enter responder   Esc cancelar

# ↑↓ move   Enter choose   Esc cancel
te39c67c2 = ↑↓ mover   Enter elegir   Esc cancelar

# Find hosts
t1f19b271 = Busca servidores

# sudo password
t6f1147fd = Contraseña de sudo

# Run on hosts
t20ee87e4 = Ejecutar en servidores

# Choose at least one host.
t98a361a0 = Elige al menos un servidor.

# Type a command or a script first.
tc08b2b46 = Escribe primero un comando o un script.

# The script is larger than {kb} KB.
t3c583c57 = El script ocupa más de { $kb } KB.

# none chosen
t23b63bc7 = ninguno elegido

# {picked} of {all}
tb6c0f13d = { $picked } de { $all }

# No hosts yet: add one in the host list.
tb1cb1380 = Aún no hay servidores: añade uno en la lista de servidores.

# chosen
t88efc3c3 = elegido

# from #!
te59619bf = según #!

# default
t933b5bde = predeterminado

# Command or script
t9263b49e = Comando o script

# Open file…
teb1476db = Abrir archivo…

# From a snippet…
t5b2e9f81 = Desde un fragmento…

# From the first line
t4eea1d86 = Según la primera línea

# No snippets yet.
ta1f34f58 = Aún no hay fragmentos.

# At most
tc4220f87 = Como máximo

# at once
t73078e59 = a la vez

# Give up after
t72dfc173 = Abandonar tras

# seconds
t66b6cdea = segundos

# One host first, the rest when you say
t2dc320ca = Primero un servidor, el resto cuando lo digas

# Cmd+Enter runs
tc5c50a00 = Cmd+Enter ejecutar

# Ctrl+Enter runs
t1e0dc7f1 = Ctrl+Enter ejecutar

# Run
t8d57e66a = Ejecutar

# Run on {n} host | Run on {n} hosts
t9f3562b2 =
    { $n ->
        [one] Ejecutar en { $n } servidor
       *[other] Ejecutar en { $n } servidores
    }

# Run it on {first} first, then the other {n}?
tdeeed76d = ¿Ejecutarlo primero en { $first } y luego en los otros { $n }?

# Run it on {n} host? | Run it on {n} hosts?
t15434ee6 =
    { $n ->
        [one] ¿Ejecutarlo en { $n } servidor?
       *[other] ¿Ejecutarlo en { $n } servidores?
    }

# {interpreter}, {n} line | {interpreter}, {n} lines
t8077e5da =
    { $n ->
        [one] { $interpreter }, { $n } línea
       *[other] { $interpreter }, { $n } líneas
    }

# signing in to {n} of {all}…
t6d7d8e5a = iniciando sesión en { $n } de { $all }…

# {n} of {all} signed in
t11ab0d58 = { $n } de { $all } con sesión iniciada

# at most {n} at once
td03e9105 = como máximo { $n } a la vez

# Signing in: asked now, once
t41418846 = Inicio de sesión: se pide ahora, una sola vez

# {target}'s password, again: that one was refused
t39e81801 = Contraseña de { $target }, otra vez: esa fue rechazada

# {target}'s password
t8989af6d = Contraseña de { $target }

# The passphrase of {key}
tb9a076ee = Frase de contraseña de { $key }

# A host key never seen before: {algorithm} {fingerprint}
t064ebede = Una clave de servidor nunca vista: { $algorithm } { $fingerprint }

# Leave it out
taaff8ec9 = Excluirlo

# Trust it
tf80adc72 = Confiar en ella

# OK
t85e4b82f = Aceptar

# {host} is left out: {why}
ta0fb8060 = { $host } queda excluido: { $why }

# sudo password, for every host
tf9f4ad8f = Contraseña de sudo, para todos los servidores

# The same on every host
t09beea56 = La misma en todos los servidores

# The script uses sudo: the password goes to each host with it, for sudo there to read, never on a command line, in a file or in what is shown. It is forgotten once the run starts.
t893beb5f = El script usa sudo: la contraseña va con él a cada servidor, para que sudo la lea allí, nunca en una línea de comandos, en un archivo ni en lo que se muestra. Se olvida en cuanto empieza la ejecución.

# Run on {host}
t53629f2b = Ejecutar en { $host }

# started {when}
t0addf546 = iniciado a las { $when }

# ran at {when}
tc1949fbd = ejecutado a las { $when }

# Again on the {n} that failed | Again on the {n} that failed
t40c7552d =
    { $n ->
        [one] Otra vez en el { $n } que falló
       *[other] Otra vez en los { $n } que fallaron
    }

# Run again
t7e879b86 = Ejecutar otra vez

# {n} ok
t230daddb = { $n } OK

# {n} failed
t747c50a8 = { $n } con error

# {n} to go
t9b6bf176 = { $n } sin terminar

# {n} stopped
td3275eca = { $n } detenidos

# By output
t58a5f0b1 = Por salida

# By host
ta32dd06e = Por servidor

# The first host is done. The other {n} wait for you.
tdc76953e = El primer servidor ha terminado. Los otros { $n } te esperan.

# Run on the other {n} | Run on the other {n}
t4cc1f343 =
    { $n ->
        [one] Ejecutar en el { $n } restante
       *[other] Ejecutar en los { $n } restantes
    }

# Still going
t1099eee7 = Aún en marcha

# Stopped before they ended
t0c0b45b9 = Detenidos antes de terminar

# It printed more than {mb} MB: the rest is not kept.
t3b5e54ea = La salida superó los { $mb } MB: el resto no se guarda.

# Open a tab
t85019429 = Abrir una pestaña

# Given up on after {s} seconds.
tf245d128 = Abandonado tras { $s } segundos.

# sudo did not take the password
tb2c3fb01 = sudo no aceptó la contraseña

# sudo asked for a password
t31a388e9 = sudo pidió una contraseña

# did not connect
t7efff279 = no se conectó

# given up on
t4eec5298 = abandonado

# signing in
t727e0a33 = iniciando sesión

# asks something
tf96d1b57 = pregunta algo

# signed in
t1a42c214 = sesión iniciada

# left out
t73aeedd4 = excluido

# waiting
teeda06a8 = esperando

# sudo refused
tdd8b1f54 = sudo rechazado

# sudo takes no askpass
teac38fc7 = sudo no admite askpass

# An old sudo-rs: the password cannot reach it. The host's classic sudo takes it.
tb15d7c10 = Un sudo-rs antiguo: la contraseña no puede llegarle. El sudo clásico del host sí la acepta.

# What each host says shows here, grouped by output.
taede9a2c = Lo que dice cada servidor aparece aquí, agrupado por salida.

# It runs as ssh host 'command' would, with no terminal, read whole before it starts, so nothing in it reads the rest of it. sudo's password is asked once, before it runs; anything else that asks (a y/n) gets no answer.
t82319ee2 = Se ejecuta como lo haría ssh host 'command', sin terminal, leído entero antes de empezar, así que nada en él lee el resto. La contraseña de sudo se pide una vez, antes de ejecutarlo; cualquier otra cosa que pregunte (un y/n) no recibe respuesta.

# About
t58e096de = Acerca de

# © {year} HivePaaS. The shellwing name and logo are trademarks of HivePaaS.
ta956e96f = © { $year } HivePaaS. El nombre y el logotipo de shellwing son marcas de HivePaaS.

# A native SSH client for Linux, macOS and Windows.
t182e3bec = Un cliente SSH nativo para Linux, macOS y Windows.

# Version {version} · {os} {arch}
t6bead5ae = Versión { $version } · { $os } { $arch }

# Copy version info
t3d37483c = Copiar datos de la versión

# Copied: {info}
t183c7f9f = Copiado: { $info }

# Updates
t483075a5 = Actualizaciones

# The App Store keeps shellwing up to date.
tdd0bcfd9 = El App Store mantiene shellwing al día.

# Rate shellwing
t6ed327fe = Valorar shellwing

# This build has no release keys, so it cannot tell of updates.
t378182cb = Esta compilación no tiene claves de publicación, así que no puede avisar de actualizaciones.

# shellwing {version} is ready
t3f4cfe3f = shellwing { $version } está listo

# It is installed when you quit, or now with Restart.
t6fecac86 = Se instala al salir, o ahora con Reiniciar.

# Restart now
t54001a7c = Reiniciar ahora

# shellwing {version}
tfc977e10 = shellwing { $version }

# Looking for a newer version…
tf1905fe9 = Buscando una versión más reciente…

# shellwing {version} is out
t5b33836c = shellwing { $version } está disponible

# Run these in a terminal. They check the download against the signed list of releases, and sudo asks for your password.
t98b9753c = Ejecuta estos comandos en un terminal. Comprueban la descarga con la lista firmada de versiones, y sudo te pedirá la contraseña.

# Copied.
t53842cb1 = Copiado.

# Open in a local terminal
t556d080c = Abrir en un terminal local

# Skip this version
t2c33d756 = Omitir esta versión

# How to update
t3603428f = Cómo actualizar

# Download and install
t1a99173f = Descargar e instalar

# {by} updates it: {command}
tdf2cab9c = Se actualiza con { $by }: { $command }

# {by} updates it.
t84b27295 = Se actualiza con { $by }.

# It is downloaded and checked, then installed when you quit.
tb46c0678 = Se descarga y se comprueba, y se instala al salir.

# Download the package for your system, and install it with {tool}.
tb4036d6e = Descarga el paquete para tu sistema e instálalo con { $tool }.

# Download it, and install it in place of this one.
t39312eae = Descárgala e instálala en lugar de esta.

# The download failed: {why}
t5e96c075 = La descarga falló: { $why }

# The last look failed: {why}
td122a092 = La última comprobación falló: { $why }

# Up to date (looked {when}).
t4665ef60 = Al día (comprobado { $when }).

# Not looked yet.
t5a3ba058 = Aún no se ha comprobado.

# This is a beta: you are told of newer betas, and of the release that follows them.
t1d6a96bc = Esta es una beta: se te avisa de las betas más recientes y de la versión estable que las sigue.

# This is a release: you are told of newer releases, not of betas.
t9d2d8250 = Esta es una versión estable: se te avisa de las versiones estables más recientes, no de las betas.

# Check now
t4f0e0677 = Comprobar ahora

# Look for updates once a day
tcc27ace1 = Buscar actualizaciones una vez al día

# It reads the list of releases from GitHub, and believes it only when its signatures verify. Nothing is downloaded or installed without you.
t258cdfd9 = Lee la lista de versiones desde GitHub y solo la cree si sus firmas son válidas. No se descarga ni se instala nada sin ti.

# Visit shellwing.app
t1d2ed540 = Visitar shellwing.app

# Report a problem
t7b1728e7 = Informar de un problema

# Release notes
tc52ab62f = Notas de la versión

# Open source
ta04619ce = Código abierto

# shellwing is free and open source, under the GPL-3.0-or-later license. Read the code, build it yourself, report a problem or send a fix.
tcde8081b = shellwing es software libre y de código abierto, con licencia GPL-3.0-or-later. Lee el código, compílalo tú mismo, informa de un problema o envía una corrección.

# A native HTTP(S) debugging proxy that keeps up with big sessions.
t86e5ad3e = Un proxy de depuración HTTP(S) nativo que aguanta sesiones grandes.

# See, pause and change every request your apps make: mobile and desktop apps, servers and AI agents.
tb382bdc2 = Mira, pausa y cambia cada petición que hacen tus apps: apps móviles y de escritorio, servidores y agentes de IA.

# Visit tracewing.app
t4668641f = Visitar tracewing.app

# A file archiver that puts every core to work and opens archives safely.
t5d2a9fa0 = Un archivador de archivos que pone a trabajar todos los núcleos y abre los archivos comprimidos con seguridad.

# ZIP, 7z, RAR, tar and more, on macOS, Windows and Linux.
tc05c7ec9 = ZIP, 7z, RAR, tar y más, en macOS, Windows y Linux.

# Visit packwing.app
t11cbc28f = Visitar packwing.app

# From the same author
te0bcddcb = Del mismo autor

# Open source · Apache-2.0
tf33a768c = Código abierto · Apache-2.0

# A self-hosted platform for your apps, built on Docker Swarm
t92f3d8ce = Una plataforma autoalojada para tus aplicaciones, basada en Docker Swarm

# On your servers
te5da903f = En tus servidores

# Deploy from Git or a Docker image, with domains and automatic TLS, logs, metrics and scaling across a cluster.
t1671a837 = Despliega desde Git o una imagen de Docker, con dominios y TLS automático, logs, métricas y escalado en un clúster.

# On your own computer
t75086b1c = En tu propio ordenador

# Install it on your own computer in place of Docker Desktop or Portainer, and still get full app management on top.
te7416212 = Instálalo en tu ordenador en lugar de Docker Desktop o Portainer y obtén además una gestión completa de aplicaciones.

# 300+ one-click apps
t6a770b0a = Más de 300 aplicaciones con un clic

# Deploy on push
tb0bfc3e9 = Despliegue con cada push

# Pull request previews
t4e4180fc = Vistas previas de pull requests

# Automatic TLS
t9e9776ed = TLS automático

# Live logs and metrics
tebe3a172 = Logs y métricas en vivo

# Functions
t69d796ee = Funciones

# Visit hivepaas.com
t0632975a = Visitar hivepaas.com

# You might also like HivePaaS, from the same author: an open-source, self-hosted alternative to Heroku, Render and Coolify.
t1f5d9e97 = Quizá te interese HivePaaS, del mismo autor: una alternativa autoalojada y de código abierto a Heroku, Render y Coolify.

# Press a digit from 1 to 9 with the keys to hold, such as {example}: the digit picks the tab.
t78f1fce3 = Pulsa un dígito del 1 al 9 junto con las teclas que se mantienen, como { $example }: el dígito elige la pestaña.

# Reset
t0ac8a560 = Restablecer

# Every shortcut back to its own keys?
t0990da9d = ¿Devolver cada atajo a sus teclas predeterminadas?

# Reset all
t3c3d9373 = Restablecer todo

# Keyboard
t27d1a714 = Teclado

# Window shortcuts never reach the remote host. Click a key to change it and press the new one (Esc stops); + gives a shortcut one more key, × takes one away. They are kept in config.toml, under [shortcuts].
t1bbd6fbd = Los atajos de la ventana nunca llegan al servidor remoto. Haz clic en una tecla para cambiarla y pulsa la nueva (Esc cancela); + da a un atajo una tecla más, × le quita una. Se guardan en config.toml, en [shortcuts].

# In a pane, cannot be changed
t8cb028d3 = En un panel, no se pueden cambiar

# Use it anyway
t52386b1a = Usar de todos modos

# Swap
te519d36e = Intercambiar

# {key} is {what}'s. Swap: {what} gets {old}.
t6f1711d7 = { $key } es de «{ $what }». Intercambiar: «{ $what }» recibe { $old }.

# Move it here
t8c848ead = Mover aquí

# {key} is {what}'s. Move it here: {what} loses it.
t010b909d = { $key } es de «{ $what }». Mover aquí: «{ $what }» pierde { $key }.

# Programs in the terminal use {key} (as Ctrl+R searches the shell's history, Alt+B goes back a word): taken here, they never get it.
t13aa6dfa = Los programas de la terminal usan { $key } (Ctrl+R busca en el historial de la shell, Alt+B retrocede una palabra): si se asigna aquí, nunca les llega.

# Press keys…
t2b545ab4 = Pulsa las teclas…

# License
t38e70ee4 = Licencia

# Plus, monthly, from the App Store
tbaef90af = Plus, mensual, de la App Store

# Plus, yearly, from the App Store
t0c9b32d6 = Plus, anual, de la App Store

# Renews {day}
t83e9c94f = Se renueva el { $day }

# Ends {day}
t34a7f3d3 = Termina el { $day }

# Current
tb3d0c37a = Activa

# Your subscription
t28aa1e33 = Tu suscripción

# Manage Subscription
t11820d57 = Gestionar suscripción

# Your other devices
t347df3d7 = Tus otros dispositivos

# Link the subscription to an account on the portal, in your browser: its key then works in shellwing on your other devices, and renews with the subscription. Only the App Store's record of the subscription is sent.
tde84d8f9 = Vincula la suscripción a una cuenta del portal, en tu navegador: su clave funcionará en shellwing en tus otros dispositivos, y se renueva con la suscripción. Solo se envía el registro de la suscripción que lleva la App Store.

# Use Plus on your other devices
tecf0e2cd = Usar Plus en tus otros dispositivos

# Not linked: {why}
taa104503 = No vinculada: { $why }

# {yearly} a year, or {monthly} a month
t4341aaa0 = { $yearly } al año, o { $monthly } al mes

# Not sold in your country's App Store
t589a9b3c = No se vende en la App Store de tu país

# Subscribe for a year
tbd520104 = Suscribirse por un año

# Subscribe for a month
tf3cf4d6d = Suscribirse por un mes

# Waiting for approval: Plus is yours once it is given.
t1916aaf7 = Esperando aprobación: Plus será tuyo en cuanto se dé.

# The App Store found no subscription of yours to restore.
ta4460358 = La App Store no encontró ninguna suscripción tuya que restaurar.

# The App Store said: {why}
t63db2287 = La App Store dijo: { $why }

# Plans
t88c56053 = Planes

# Coming soon
t91ee7fb9 = Próximamente

# Restore Purchases
t8ade61c5 = Restaurar compras

# Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your iPhone counts here too.
t92e6e85d = Se paga con tu cuenta de Apple y se renueva hasta que la canceles en la App Store. Plus comprado en tu iPhone también cuenta aquí.

# shellwing {plan}, a trial
tba91ceb2 = shellwing { $plan }, de prueba

# shellwing {plan}
t1473b1a3 = shellwing { $plan }

# Your key
tef1ffe45 = Tu clave

# Issued to
t44ef5cad = A nombre de

# Valid
td2661011 = Validez

# Seats
t8f706321 = Usuarios

# Manage subscription
ta4d53e37 = Gestionar suscripción

# Asking for a newer key…
t4f3129ec = Pidiendo una clave más reciente…

# The last refresh failed: {why}
t983c8222 = La última actualización falló: { $why }

# Ask for a newer key once a day
te0f1a844 = Pedir una clave más reciente una vez al día

# It sends the key alone to the portal it came from, so that a renewal, a change of plan or a cancel reaches this device within a day. Off, the key lasts to its end.
tea0c1e7d = Envía solo la clave al portal del que vino, para que una renovación, un cambio de plan o una cancelación lleguen a este dispositivo en un día. Desactivado, la clave dura hasta su fin.

# $1.99 a month, or $19.99 a year
t2b071dec = $1.99 al mes, o $19.99 al año

# Or try it free for 14 days, once, from the same page.
tc858f7b6 = O pruébalo gratis 14 días, una vez, desde la misma página.

# Enter a key
tcff591bd = Introducir una clave

# The key was emailed to you, and is on your account's page. Paste it whole: line breaks do not matter. It stays on this device: each of yours takes it once.
td0b781e2 = Recibiste la clave por correo electrónico, y está en la página de tu cuenta. Pégala entera: los saltos de línea no importan. Se queda en este dispositivo: cada uno de los tuyos la recibe una vez.

# Activate
t3b8f0190 = Activar

# Open the vault to keep a key on this device.
t72582353 = Abre la bóveda para guardar una clave en este dispositivo.

# Paste your license key first.
t3a7a91f5 = Pega primero tu clave de licencia.

# General
t5561fd0b = General

# Appearance
t31018b9f = Apariencia

# SSH and security
t699a801a = SSH y seguridad

# Vault
td432914f = Bóveda

# AI
t23d5135f = AI

# Off Apple devices, iCloud asks more: you sign in to your Apple ID in the browser, with its password and code, and again whenever Apple ends the sign-in. It syncs slower than on a Mac or iPhone, and a first sync of a big vault takes minutes.
t607f81d5 = Fuera de los dispositivos Apple, iCloud pide más: inicias sesión con tu Apple ID en el navegador, con su contraseña y código, y de nuevo cada vez que Apple cierra la sesión. Sincroniza más despacio que en un Mac o iPhone, y la primera sincronización de una bóveda grande tarda minutos.

# Its password (an app password, where it has them)
t22e462e2 = Su contraseña (una contraseña de aplicación, si las tiene)

# none: the top of the bucket
t863402f7 = ninguna: la raíz del bucket

# Its secret
t5709e2db = Su secreto

# https://github.com/you/vault.git, or git@github.com:you/vault.git
t367f2cde = https://github.com/you/vault.git, o git@github.com:you/vault.git

# its default
t7a9ad2ec = la predeterminada

# one that may push there
t4399d721 = uno que pueda hacer push allí

# none: git signs in as it does for you
ta76cffea = ninguno: git inicia sesión como lo hace para ti

# any (Gitea: yours)
t97f35ca8 = cualquiera (Gitea: el tuyo)

# The address the browser shows
te5cbb3fd = La dirección que muestra el navegador

# choose a folder
tcaf5dc69 = elige una carpeta

# Fill in the server's address.
tce72be65 = Escribe la dirección del servidor.

# The address starts with https://.
t2ed84724 = La dirección empieza con https://.

# Fill in the address, the user and the password.
t164fba4d = Completa la dirección, el usuario y la contraseña.

# Fill in the endpoint, the bucket, the access key and its secret.
t03a28947 = Completa el endpoint, el bucket, la clave de acceso y su secreto.

# The endpoint starts with https://.
t64b883b1 = El endpoint empieza con https://.

# Fill in the repository's address.
t5a34e5a8 = Completa la dirección del repositorio.

# The git built into shellwing reaches a repository over HTTPS: its https:// address.
tc591a707 = El git integrado en shellwing llega a un repositorio por HTTPS: por su dirección https://.

# Fill in a token: the git built into shellwing signs in with one.
tbeeaf8d8 = Completa un token: el git integrado en shellwing inicia sesión con él.

# {shell} (yours)
tb016dc00 = { $shell } (la tuya)

# e.g. code -n, or /path/to/editor --flag
t455dc834 = p. ej., code -n, o /path/to/editor --flag

# Paste your license key
t3c4da5cf = Pega tu clave de licencia

# Keep logs here
t18df5c77 = Guardar los registros aquí

# Cannot sign in: {e}
tf98212fb = No se puede iniciar sesión: { $e }

# That is another Apple ID than the one this vault syncs with: sign in with that one.
t313429f3 = Ese es otro Apple ID distinto del que usa esta bóveda para sincronizar: inicia sesión con ese.

# No iCloud sign-in in that: paste the whole address the browser shows after signing in.
tbe35dd99 = Ahí no hay ningún inicio de sesión de iCloud: pega la dirección completa que muestra el navegador después de iniciar sesión.

# If the browser did not come back to shellwing after you signed in, copy the address it shows and paste it here.
t7822a154 = Si el navegador no volvió a shellwing después de iniciar sesión, copia la dirección que muestra y pégala aquí.

# git {version} is installed: Connect again.
t92082827 = git { $version } está instalado: pulsa Conectar otra vez.

# When Apple's installer is done, Connect again.
t2a710b03 = Cuando termine el instalador de Apple, pulsa Conectar otra vez.

# git was not installed: {e}
t7a63a93e = git no se instaló: { $e }

# Default ({font})
ta4f51a30 = Predeterminada ({ $font })

# Default (the system's)
te8f5418b = Predeterminada (la del sistema)

# Font
ta77a5eb0 = Fuente

# App text
t3b9aa6d3 = Texto de la app

# Tabs, the host list, the palette, panels and this page.
t494aba4f = Pestañas, la lista de servidores, la paleta, los paneles y esta página.

# Size
ta6478e7c = Tamaño

# Given
t6aa6fc16 = Concedida

# Not given
t36c438c3 = No concedida

# Forget
t6e3fab8c = Olvidar

# Forgotten: shellwing asks for it again at its next start.
t1e7b87f0 = Olvidada: shellwing la pedirá de nuevo en su próximo inicio.

# Give access…
t2944867e = Dar acceso…

# Folders
t542fed8a = Carpetas

# The App Store's shellwing reaches only the folders you give it, and keeps them from one start to the next.
t7b03139b = El shellwing de la App Store solo llega a las carpetas que le das, y las conserva de un inicio al siguiente.

# Downloads
t539307de = Descargas

# The system's
t520575b7 = El del sistema

# Custom…
ta391dade = Personalizado…

# The file's path is added at the end. Enter saves.
tdd20b80e = La ruta del archivo se añade al final. Enter guarda.

# As the system ({language})
t4956cc50 = Como el sistema ({ $language })

# Language
t9a73db9b = Idioma

# shellwing's own words: menus, Settings, questions and notices. What the terminal shows is the server's. This device's own: it does not sync.
t74b71048 = Los textos propios de shellwing: menús, Ajustes, preguntas y avisos. Lo que muestra la terminal viene del servidor. Propio de este dispositivo: no se sincroniza.

# Text editor for remote files
tdc31a941 = Editor de texto para archivos remotos

# Edit in text editor, in the Files panel, opens a copy with it and writes the file back each time you save. The system's is the desktop's app for plain text.
t3110b5e8 = Editar en el editor de texto, en el panel Archivos, abre una copia con él y guarda el archivo en el servidor cada vez que guardas. El del sistema es la app de texto plano del escritorio.

# Open the last tabs at start
tf7087aa7 = Abrir las últimas pestañas al iniciar

# When shellwing starts without a host, it opens the tabs and splits it had.
t2b27326b = Cuando shellwing se inicia sin un servidor, abre las pestañas y divisiones que tenía.

# Hosts from another app
tffafddac = Servidores de otra app

# PuTTY, KiTTY, MobaXterm, SecureCRT, Xshell, Tabby, ~/.ssh/config or a CSV file: their hosts, groups, jump hosts and forwards, shown first to choose from. Passwords are not imported.
tdd2c4842 = PuTTY, KiTTY, MobaXterm, SecureCRT, Xshell, Tabby, ~/.ssh/config o un archivo CSV: sus servidores, grupos, servidores de salto y redirecciones, mostrados primero para elegir. Las contraseñas no se importan.

# Import…
tecc08160 = Importar…

# These settings, for this device. Edits in the file apply at once.
ta0344de9 = Estos ajustes, para este dispositivo. Los cambios en el archivo se aplican al instante.

# Hosts and groups. Synced. No secrets.
t4f70346f = Servidores y grupos. Se sincroniza. Sin secretos.

# Your own themes.
t69ba4c4a = Tus propios temas.

# Passwords and passphrases, encrypted.
te7f92b47 = Contraseñas y frases de contraseña, cifradas.

# System keychain
t6e83d178 = Llavero del sistema

# The vault's unlock key.
tdda85be9 = La clave de desbloqueo de la bóveda.

# Where settings live
tf63ebef5 = Dónde se guardan los ajustes

# Open folder
t713a842f = Abrir carpeta

# System
t8f3184bc = Sistema

# Dark
t45570065 = Oscuro

# Light
t8ad2f8cf = Claro

# Block
tbd074002 = Bloque

# Bar
tdbbc7dba = Barra

# Underline
t9a85011f = Subrayado

# When scrolling
t3d08a81e = Al desplazarse

# Terminal text
t77332e04 = Texto de la terminal

# Line height
t64697aa2 = Altura de línea

# Cursor
t558a502f = Cursor

# Scrollbar
ta18bd919 = Barra de desplazamiento

# Padding at the sides
tb8eb2bd4 = Margen a los lados

# Top and bottom
t56cbbc10 = Arriba y abajo

# Mode
t534e7732 = Modo

# The system is light now.
t50316f27 = El sistema está en modo claro ahora.

# The system is dark now.
t03050ee1 = El sistema está en modo oscuro ahora.

# App colors
tfb1bbe48 = Colores de la app

# The app's own: the title bar, the host list, panels and menus. The terminal takes its theme's.
t04d02208 = Los propios de la app: la barra de título, la lista de servidores, los paneles y los menús. El terminal usa los de su tema.

# Terminal theme, light
t7d52a2a4 = Tema del terminal, claro

# Terminal theme, dark
tf112a1cc = Tema del terminal, oscuro

# The terminal's, while the app is light; the dark mode keeps its own. A host can have its own in its editor.
t0b71dd99 = El de la terminal, mientras la app está en modo claro; el modo oscuro conserva el suyo. Un servidor puede tener el suyo en su editor.

# The terminal's, while the app is dark; the light mode keeps its own. A host can have its own in its editor.
te0303bcd = El de la terminal, mientras la app está en modo oscuro; el modo claro conserva el suyo. Un servidor puede tener el suyo en su editor.

# Open themes folder
t64678e0b = Abrir carpeta de temas

# A .toml file there is a theme of your own.
t39d886ba = Cada archivo .toml de ahí es un tema propio.

# The app's accent from the theme
t44bdb829 = El color de acento de la app, del tema

# The logo, what is chosen and the main buttons take the theme's accent color, in place of the app's blue. One too close to the app's background is not taken.
tb5bd008b = El logo, lo seleccionado y los botones principales toman el color de acento del tema, en lugar del azul de la app. Si se parece demasiado al fondo de la app, no se usa.

# {k} k
t450902df = { $k } k

# Reconnect
tcf289b06 = Reconectar

# Close
tcd86acc3 = Cerrar

# Scrollback
tc94c2be7 = Historial

# Lines kept per pane, now {lines}. More uses more memory; new tabs get it.
tc5513217 = Líneas que se guardan por panel, ahora { $lines }. Más líneas usan más memoria; se aplica a las pestañas nuevas.

# When a connection drops
ted68d834 = Cuando se cae una conexión

# Reconnect tries again by itself, waiting longer each time. After exit, Enter connects again.
t0b750ede = Reconectar lo intenta de nuevo por sí solo, esperando más cada vez. Después de salir, Enter vuelve a conectar.

# Local shell
tef7cec6a = Shell local

# The App Store's shellwing has no local terminal: macOS keeps it in a sandbox, where a shell would not see this Mac's files. The shellwing downloaded from shellwing.app has one.
tba8e7b20 = El shellwing de la App Store no tiene terminal local: macOS lo mantiene en un sandbox, donde un shell no vería los archivos de este Mac. El shellwing descargado de shellwing.app sí lo tiene.

# Not in the App Store's shellwing
tabc20fb7 = No está en el shellwing de la App Store

# What a local terminal runs (This computer, in the host list), with its arguments. Empty: your own shell. Enter saves; new local tabs get it.
t235223ca = Lo que ejecuta una terminal local (Este equipo, en la lista de servidores), con sus argumentos. Vacío: tu propia shell. Enter guarda; se aplica a las pestañas locales nuevas.

# Raw
ta689aa91 = Sin procesar

# Change…
t16f90b63 = Cambiar…

# Use the default
tb4d20336 = Usar el predeterminado

# Session logs
t6a227ff6 = Registros de sesión

# Log every session
t31c190d6 = Registrar todas las sesiones

# From its start, to a file of its own. A host can say otherwise in its editor, and Start Logging in a pane's menu logs it from then on.
t8375a4d9 = Desde su inicio, en un archivo propio. Un servidor puede indicar otra cosa en su editor, e Iniciar registro, en el menú de un panel, lo registra desde ese momento.

# Format
tffb0ff72 = Formato

# Text: the lines as they were left, colors gone; what full-screen programs (vim, htop) draw is left out. Raw: every byte as it came, which cat or less -R shows in color.
taebfec38 = Texto: las líneas como quedaron, sin colores; lo que dibujan los programas de pantalla completa (vim, htop) se omite. Sin procesar: cada byte tal como llegó, que cat o less -R muestran en color.

# The time on each line
t2324a143 = La hora en cada línea

# Each line of a text log starts with the date and time it was written.
taf5ab76c = Cada línea de un registro de texto empieza con la fecha y hora en que se escribió.

# Folder
t06357afd = Carpeta

# Logs go to {folder}. Only you can read them: they hold whatever the sessions showed.
t6395d795 = Los registros van a { $folder }. Solo tú puedes leerlos: contienen todo lo que mostraron las sesiones.

# No folder for logs: choose one.
tc4affc27 = No hay carpeta para los registros: elige una.

# Found. Its keys are tried first.
tc1d15743 = Encontrado. Sus claves se prueban primero.

# Not found (SSH_AUTH_SOCK is not set).
tb9e9f472 = No encontrado (SSH_AUTH_SOCK no está definido).

# Refuse
t9bcada35 = Rechazar

# Unknown host keys
t2534790f = Claves de servidor desconocidas

# Ask shows the fingerprint and sends nothing until you accept it. Accept new records it and goes on; Refuse turns it away. A changed key is always refused. A host can have its own in its editor.
t2abc37ff = Preguntar muestra la huella y no envía nada hasta que la aceptes. Aceptar nuevas la registra y continúa; Rechazar la descarta. Una clave cambiada siempre se rechaza. Un servidor puede tener su propio ajuste en su editor.

# A check every so often, so idle connections are not dropped and dead ones are noticed after 3 misses. Now {now}. A host's own (or its ServerAliveInterval) wins.
t1b853e51 = Una comprobación periódica, para que las conexiones inactivas no se corten y las caídas se detecten tras 3 fallos. Ahora: { $now }. Prevalece el ajuste propio de un servidor (o su ServerAliveInterval).

# off
tab3a8a0a = desactivado

# known_hosts file
t2e38efc6 = Archivo known_hosts

# Shared with ssh. shellwing adds the keys you trust.
t43d70395 = Compartido con ssh. shellwing añade las claves en las que confías.

# ssh config file
t70767f0d = Archivo de configuración de ssh

# Read only. Its hosts show in the host list.
tc5c7d789 = Solo lectura. Sus servidores aparecen en la lista de servidores.

# Agent
tf5a4f646 = Agente

# Keys in ssh-agent (Pageant or the OpenSSH agent on Windows).
t28b5b26a = Claves en ssh-agent (Pageant o el agente de OpenSSH en Windows).

# Sync settings too
ta578f67d = Sincronizar también los ajustes

# The look (dark or light, themes, fonts), the terminal's and SSH's defaults, and logging. Each device keeps its own sync folder, log folder, local shell, editor and keyboard shortcuts.
t27d3016a = La apariencia (oscura o clara, temas, fuentes), los valores predeterminados de la terminal y de SSH, y los registros. Cada dispositivo conserva su propia carpeta de sincronización, carpeta de registros, shell local, editor y atajos de teclado.

# Let a passphrase join new devices
t6906cf2c = Permitir unir dispositivos nuevos con una frase de contraseña

# A new device that syncs the same place types it instead of the recovery key or being approved here. It is kept there, sealed by the passphrase: anyone who can read the place can try to guess it, so it has to be hard to guess.
t637858c5 = Un dispositivo nuevo que sincroniza el mismo lugar la escribe en lugar de la clave de recuperación o de ser aprobado aquí. Se guarda allí, sellado con la frase de contraseña: cualquiera que pueda leer ese lugar puede intentar adivinarla, así que debe ser difícil de adivinar.

# Hosts kept on this device only (in their editor) stay out of it.
t06079f7b = Los servidores que se conservan solo en este dispositivo (en su editor) quedan fuera.

# Where to sync
taa6d7944 = Dónde sincronizar

# When it syncs
t4849994e = Al sincronizar

# Or a place of your own
t7b88a644 = O un lugar propio

# Hosts, saved passwords, keys and snippets travel through a folder another app syncs (iCloud Drive, Syncthing, Dropbox), a WebDAV server, S3-compatible storage or Git. Everything there is encrypted with your recovery key; the server never sees a secret.
t99dee6c8 = Los servidores, las contraseñas guardadas, las claves y los fragmentos viajan a través de una carpeta que sincroniza otra app (iCloud Drive, Syncthing, Dropbox), un servidor WebDAV, un almacenamiento compatible con S3 o Git. Todo lo que hay allí se cifra con tu clave de recuperación; el servidor nunca ve un secreto.

# With {shown}
tabf6bc68 = Con { $shown }

# Sign in to iCloud again
t1bb0a9e4 = Volver a iniciar sesión en iCloud

# Show the recovery key
t16f62979 = Mostrar la clave de recuperación

# Stop syncing
t59fdbd70 = Dejar de sincronizar

# Your place
t63cb5f41 = Tu lugar

# A folder
te84ceb50 = Una carpeta

# S3-compatible
tdfb04144 = Compatible con S3

# shellwing server
t5fee1d8d = Servidor shellwing

# Sign in to iCloud
tdce120f8 = Iniciar sesión en iCloud

# Use iCloud
tffdd46ac = Usar iCloud

# Sign in with Google
t5f146018 = Iniciar sesión con Google

# Sign in with Microsoft
t6f1ccc7d = Iniciar sesión con Microsoft

# Sign in with Dropbox
t3d35f56b = Iniciar sesión con Dropbox

# iCloud Drive, Syncthing, a Dropbox or OneDrive folder, a network share.
tc7eed334 = iCloud Drive, Syncthing, una carpeta de Dropbox o OneDrive, una carpeta de red compartida.

# Choose a folder…
t6268d49f = Elegir una carpeta…

# Nextcloud, ownCloud, Synology, Koofr, Fastmail: the address of a folder there.
t5f763441 = Nextcloud, ownCloud, Synology, Koofr, Fastmail: la dirección de una carpeta allí.

# AWS S3, Cloudflare R2, Backblaze B2, MinIO, Wasabi: a bucket, and a key that can read and write it.
t179167f5 = AWS S3, Cloudflare R2, Backblaze B2, MinIO, Wasabi: un bucket y una clave que pueda leerlo y escribir en él.

# Endpoint
t27e7d69c = Endpoint

# Region (if it asks for one)
t23e4c7d3 = Región (si la pide)

# Bucket
te34e3557 = Bucket

# Folder in the bucket
t4c3f6707 = Carpeta en el bucket

# Access key
t837b43b8 = Clave de acceso

# Secret key
t47252d7a = Clave secreta

# A hidden folder of shellwing's own in your Google account's Drive: you sign in in the browser, on each device with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t1497df80 = Una carpeta oculta propia de shellwing en el Drive de tu cuenta de Google: inicias sesión en el navegador, en cada dispositivo con la misma cuenta. shellwing no ve nada más de tu Drive, y lo que guarda allí está cifrado.

# On the phones too: Android and iPhone.
t1edf3b7f = También en los teléfonos: Android y iPhone.

# A folder of shellwing's own in your OneDrive, Apps › shellwing: you sign in in the browser, on each device with the same Microsoft account. shellwing sees nothing else in your OneDrive, and what it keeps there is encrypted.
t0b6ce2b1 = Una carpeta propia de shellwing en tu OneDrive, Apps › shellwing: inicias sesión en el navegador, en cada dispositivo con la misma cuenta Microsoft. shellwing no ve nada más de tu OneDrive, y lo que guarda allí está cifrado.

# A personal Microsoft account; work and school accounts are not supported yet.
t494d4ea3 = Una cuenta Microsoft personal; las cuentas profesionales y educativas aún no son compatibles.

# A folder of shellwing's own in your Dropbox, Apps › shellwing: you sign in in the browser, on each device with the same Dropbox account. shellwing sees nothing else in your Dropbox, and what it keeps there is encrypted.
tb2cb90fd = Una carpeta propia de shellwing en tu Dropbox, Apps › shellwing: inicias sesión en el navegador, en cada dispositivo con la misma cuenta de Dropbox. shellwing no ve nada más de tu Dropbox, y lo que guarda allí está cifrado.

# shellwing's own storage in your iCloud, reached through Apple's web service: your Macs, iPhones and iPads signed in to the same Apple ID sync there too. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted.
t7bc8c95e = Un almacenamiento propio de shellwing en tu iCloud, al que se llega a través del servicio web de Apple: tus Mac, iPhone y iPad con el mismo Apple ID también se sincronizan allí. shellwing no ve nada más de tu iCloud, y lo que guarda allí está cifrado.

# shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. Windows and Linux reach it too, signing in in the browser.
t2589344a = Un almacenamiento propio de shellwing en tu iCloud: tus Mac, iPhone y iPad con el mismo Apple ID se sincronizan allí. shellwing no ve nada más de tu iCloud, y lo que guarda allí está cifrado. Windows y Linux también llegan a él, iniciando sesión en el navegador.

# A shellwing server your company or you run: you sign in in the browser. It keeps your data encrypted and never has your keys.
t16c496e4 = Un servidor shellwing que gestionas tú o tu empresa: inicias sesión en el navegador. Guarda tus datos cifrados y nunca tiene tus claves.

# This computer's git ({version})
t3d37179d = El git de este equipo ({ $version })

# This computer's git
t9fe8b3ac = El git de este equipo

# Built into shellwing
tf9b92fd6 = Integrado en shellwing

# A private repository on GitHub, GitLab, Gitea or your own server. Each change is a commit.
t71022442 = Un repositorio privado en GitHub, GitLab, Gitea o tu propio servidor. Cada cambio es un commit.

# Git keeps every version: images in notes stay in the repository's history, encrypted, even after they are removed, so it only grows.
t7d448954 = Git conserva todas las versiones: las imágenes de las notas quedan cifradas en el historial del repositorio, incluso después de quitarlas, así que solo crece.

# Git
tb6b5540b = Git

# shellwing's own git: over HTTPS, signed in with a token. The system's git is not used, even where there is one, nor its sign-ins and SSH keys.
t1f77937d = El git propio de shellwing: por HTTPS, iniciando sesión con un token. No se usa el git del sistema, aunque lo haya, ni sus inicios de sesión ni sus claves SSH.

# It signs in as it does for you: its credential manager, your SSH keys and agent.
tc7858704 = Inicia sesión como lo hace para ti: su gestor de credenciales, tus claves SSH y tu agente.

# Repository
te763c8b5 = Repositorio

# Branch
ta3e27665 = Rama

# Token
t3a355bd2 = Token

# Token (if git cannot sign in by itself)
t7919b94b = Token (si git no puede iniciar sesión por sí solo)

# The token's user
tb1ad1226 = Usuario del token

# The password, secret key or token stays on this device, in the vault; other devices sign in with their own.
t2527393b = La contraseña, la clave secreta o el token se quedan en este dispositivo, en la bóveda; los demás dispositivos inician sesión con los suyos.

# Installing git…
t77685894 = Instalando git…

# Sign in in your browser, then come back here.
t53007abd = Inicia sesión en el navegador y vuelve aquí.

# Session logs need Plus: on Free, no session is logged, whatever is set here. Logs written before stay.
t0f6a434c = Los registros de sesión necesitan Plus: con Free no se registra ninguna sesión, se configure lo que se configure aquí. Los registros ya escritos se conservan.

# See the plans
td4a315e7 = Ver los planes

# Syncing through {service} needs Plus. Free syncs through a folder, WebDAV, S3, Git or a shellwing server.
tc5d1e980 = Sincronizar mediante { $service } necesita Plus. Free sincroniza mediante una carpeta, WebDAV, S3, Git o un servidor shellwing.

# macOS installs it with Apple's Command Line Tools, in a dialog of its own.
t4d2669ba = macOS lo instala con las Command Line Tools de Apple, en su propio cuadro de diálogo.

# Install git…
te826846c = Instalar git…

# Windows installs it with winget, and asks to allow it.
t1f4d87c1 = Windows lo instala con winget y pide permiso.

# Download git
te5143d09 = Descargar git

# Install it in a terminal, then Connect again:
t6e62c13a = Instálalo en una terminal y pulsa Conectar otra vez:

# Install a newer git (git-scm.com), then Connect again.
t9a84a209 = Instala un git más reciente (git-scm.com) y pulsa Conectar otra vez.

# None saved yet.
t0c60ecfc = Aún no hay nada guardado.

# {n} saved. | {n} saved.
t2764bcb7 =
    { $n ->
        [one] { $n } guardada.
       *[other] { $n } guardadas.
    }

# The vault is not open.
t3636924b = La bóveda no está abierta.

# Locked: its passphrase or recovery key opens it.
t351c2ed0 = Bloqueada: la abre su frase de contraseña o su clave de recuperación.

# Not open.
tcd6d61d0 = No está abierta.

# In the system keychain, and kept by a passphrase too.
tc986f88d = En el llavero del sistema, y también protegida por una frase de contraseña.

# Kept by its passphrase: typed when shellwing starts.
t31c62b2e = Protegida por su frase de contraseña: se escribe al iniciar shellwing.

# In the system keychain.
te1cb09c0 = En el llavero del sistema.

# Open, but nothing keeps its key: set a passphrase.
teba6e9a1 = Abierta, pero nada protege su clave: define una frase de contraseña.

# Unlock…
tc671ed6b = Desbloquear…

# Change the passphrase…
t9653b30a = Cambiar la frase de contraseña…

# Set a passphrase…
tc40202f8 = Definir una frase de contraseña…

# Lock now
t1aa78686 = Bloquear ahora

# Ask for it at every start
t1535bdfc = Pedirla en cada inicio

# Remove the passphrase
tc153db4a = Quitar la frase de contraseña

# Keep it in the system keychain
tc01bbcf0 = Guardarla en el llavero del sistema

# {m} min
t7eebb6a4 = { $m } min

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until Touch ID or your Mac's password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
ta9231ed4 = Al iniciarse shellwing, y tras este tiempo sin pulsar una tecla ni hacer clic, sus ventanas se ocultan hasta que Touch ID o la contraseña de tu Mac confirmen que eres tú. Una protección ligera para una pantalla que quedó sin bloquear: las sesiones siguen debajo.

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until Windows Hello or your Windows password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
t34186d03 = Al iniciarse shellwing, y tras este tiempo sin pulsar una tecla ni hacer clic, sus ventanas se ocultan hasta que Windows Hello o tu contraseña de Windows confirmen que eres tú. Una protección ligera para una pantalla que quedó sin bloquear: las sesiones siguen debajo.

# When shellwing starts, and after this long without a key pressed or a click, its windows hide until your login password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
teb40e26b = Al iniciarse shellwing, y tras este tiempo sin pulsar una tecla ni hacer clic, sus ventanas se ocultan hasta que tu contraseña de inicio de sesión confirme que eres tú. Una protección ligera para una pantalla que quedó sin bloquear: las sesiones siguen debajo.

# Lock shellwing when away
t7ad7e7d1 = Bloquear shellwing en tu ausencia

# Saved passwords and passphrases
t4b07c4a2 = Contraseñas y frases de contraseña guardadas

# Offered for saving after you type one that works, and tried before asking next time. Kept in vault.db, encrypted.
ta9eeda13 = Se ofrece guardarlas cuando escribes una que funciona, y se prueban antes de preguntar la próxima vez. Se guardan en vault.db, cifradas.

# Manage…
t4f2e18b6 = Administrar…

# The vault's key
td09ac71d = La clave de la bóveda

# What opens vault.db. A passphrase keeps it where there is no system keychain (or as well as one); the recovery key always opens it, if the passphrase is forgotten or the keychain loses it.
t6a54a5a7 = Lo que abre vault.db. Una frase de contraseña la protege donde no hay llavero del sistema (o además de este); la clave de recuperación siempre la abre, si se olvida la frase de contraseña o el llavero la pierde.

# From shellwing.app
te789423d = Desde shellwing.app

# Copies the hosts, settings and vault of the shellwing downloaded from shellwing.app on this Mac: they take the place of what is here when shellwing starts again, and what is here is kept beside them. shellwing.app keeps its own.
t6052b22d = Copia los hosts, los ajustes y la bóveda del shellwing descargado de shellwing.app en este Mac: ocupan el lugar de lo que hay aquí cuando shellwing vuelve a abrirse, y lo que hay aquí se guarda al lado. shellwing.app conserva los suyos.

# Use the vault from shellwing.app…
t070f28a3 = Usar la bóveda de shellwing.app…

# When the vault is locked, {name} opens it, as its passphrase does (which still works). The fingers enrolled now: adding one stops it, until it is turned on again. Needs a signed build of shellwing.
t056f7fb9 = Cuando la bóveda está bloqueada, { $name } la abre, igual que su frase de contraseña (que sigue funcionando). Solo los dedos registrados ahora: añadir uno lo desactiva hasta que se vuelva a activar. Requiere una versión firmada de shellwing.

# When the vault is locked, {name} (a fingerprint, the face or this device's PIN) opens it, as its passphrase does (which still works). The key is kept by this device's security chip.
t0baa8f35 = Cuando la bóveda está bloqueada, { $name } (una huella, el rostro o el PIN de este dispositivo) la abre, igual que su frase de contraseña (que sigue funcionando). La clave la guarda el chip de seguridad de este dispositivo.

# Unlock with {name}
t7c964cc4 = Desbloquear con { $name }

# Lock when idle
ta18da274 = Bloquear por inactividad

# After this long without a key pressed or a click, the vault locks until its passphrase is typed. Only while the system keychain does not hold its key: each start asks for the passphrase then.
tf6c5f76d = Tras este tiempo sin pulsar una tecla ni hacer clic, la bóveda se bloquea hasta que se escriba su frase de contraseña. Solo mientras el llavero del sistema no guarde su clave: en ese caso, cada inicio pide la frase de contraseña.

# Open config.toml
t07a52335 = Abrir config.toml

# Filter by name, tag or address
t84bd523e = Filtrar por nombre, etiqueta o dirección

# connected
t54eed4d0 = conectado

# connecting
t5fb60aa7 = conectando

# connection lost
te76d62e9 = conexión perdida

# could not connect
t87553579 = no se pudo conectar

# closed
tebee50c5 = cerrado

# One command, many hosts
t05dcb762 = Un comando, muchos servidores

# What AI clients run
t81fb801a = Lo que ejecutan los clientes AI

# ACTIONS
t62d7de84 = ACCIONES

# Cmd+click to add or take away
t36133970 = Cmd+click para añadir o quitar

# Ctrl+click to add or take away
t47785603 = Ctrl+click para añadir o quitar

# Give to AI…
ta74a1e27 = Conceder a la AI…

# Run on the {n} host of {group} | Run on the {n} hosts of {group}
t4ecd858a =
    { $n ->
        [one] Ejecutar en el { $n } servidor de { $group }
       *[other] Ejecutar en los { $n } servidores de { $group }
    }

# No hosts yet
ta58f36ff = Aún no hay servidores

# No host matches.
t2a8f8871 = Ningún servidor coincide.

# No hosts yet. Add one, or Host blocks to ~/.ssh/config.
tbbe50baa = Aún no hay servidores. Añade uno, o bloques Host a ~/.ssh/config.

# Import hosts from another app…
tb00d665f = Importar servidores de otra app…

# Give access to ~/.ssh…
te934cb9e = Dar acceso a ~/.ssh…

# + Host
t0e963f08 = + Servidor

# + Group
t9585c651 = + Grupo

# HOSTS
t0d325d34 = SERVIDORES

# New snippet
tff3f7838 = Nuevo fragmento

# What it does, to find it in the palette
td9b8e02f = Qué hace, para encontrarlo en la paleta

# A name and a command are needed.
t7f4c69bb = Se necesitan un nombre y un comando.

# this snippet
t155d1e08 = este fragmento

# Every host
t77846bfe = Todos los servidores

# A group ▾
tcd864ec5 = Un grupo ▾

# One host ▾
t1864f915 = Un servidor ▾

# Offered for
tbafebe63 = Disponible para

# No groups yet: make one in the host list.
t31c54e54 = Aún no hay grupos: crea uno en la lista de servidores.

# The palette lists it in panes of those hosts only.
t66336218 = La paleta lo muestra solo en paneles de esos servidores.

# (deleted)
tb7bba50b = (eliminado)

# + Add
ta0ef59dd = + Añadir

# Environments it needs
tebd9fda9 = Entornos que necesita

# {n} variable | {n} variables
te4598f62 =
    { $n ->
        [one] { $n } variable
       *[other] { $n } variables
    }

# It runs in a subshell that has their variables; they go when it ends.
td5ccd9da = Se ejecuta en una subshell que tiene sus variables; desaparecen cuando termina.

# Values
t8d4d225b = Valores

# from the pane's host
t0607dcd8 = del servidor del panel

# asked when it runs
t8ee70b94 = se pregunta al ejecutarlo

# {{host}}, {{user}} and {{address}} are filled in; any other {{name}} is asked for when it runs.
t482910da = {"{{"}host{"}}"}, {"{{"}user{"}}"} y {"{{"}address{"}}"} se rellenan; cualquier otro {"{{"}name{"}}"} se pide al ejecutarlo.

# Run it: press Enter after typing it
t32122ee4 = Ejecutarlo: pulsar Enter después de escribirlo

# Off: it is typed, and waits for you to read it.
t2ccc04b4 = Desactivado: solo se escribe y espera a que lo leas.

# {n} line | {n} lines
t5c4bb67a =
    { $n ->
        [one] { $n } línea
       *[other] { $n } líneas
    }

# Run in {pane}
t27e0e0f9 = Ejecutar en { $pane }

# Connect a tab in the main window to run it there.
tc580324f = Conecta una pestaña en la ventana principal para ejecutarlo allí.

# {n} byte | {n} bytes
te8f231ba =
    { $n ->
        [one] { $n } byte
       *[other] { $n } bytes
    }

# {n} MB
t3258fa2a = { $n } MB

# {n} KB
te253ff0c = { $n } KB

# The file's text
t7fb1322b = El texto del archivo

# What it is, such as kube prod
t2c4b7067 = Qué es, por ejemplo kube prod

# It is not text, or longer than {max} KB: replace it from a file instead.
t70f95162 = No es texto, o supera los { $max } KB: reemplázalo con un archivo.

# Where it goes: a path from / or from ~/, such as ~/.kube/config.
t2b706ff4 = Dónde va: una ruta que empiece por / o por ~/, por ejemplo ~/.kube/config.

# Where it goes: a file's path, not a folder's.
t0038f509 = Dónde va: la ruta de un archivo, no de una carpeta.

# Permissions: three octal digits, such as 600.
t5dde13fd = Permisos: tres dígitos octales, por ejemplo 600.

# {size}, not text
t5956f56a = { $size }, no es texto

# Edit…
t8e7efcd7 = Editar…

# It goes from the vault, and from your other devices once they sync. Where it was placed, it stays.
t9903435f = Se elimina de la bóveda, y de tus otros dispositivos cuando se sincronicen. Donde ya se colocó, se queda.

# Choose a file…
t28a576c9 = Elegir un archivo…

# {file}: {size}, kept as it is
t9e564235 = { $file }: { $size }, tal cual

# Content
tc1679f62 = Contenido

# Text up to {edited} is edited here; any file up to {max} can be taken from this computer.
t992520da = El texto de hasta { $edited } se edita aquí; cualquier archivo de hasta { $max } puede tomarse de este equipo.

# Until the tab closes
t5ad5ff54 = Hasta que se cierre la pestaña

# To stay
t89fb6375 = Para que se quede

# When placed
t82fcea82 = Al colocarlo

# What placing it offers first, for Enter: taken away when the tab closes, or left on the host.
t9867bbe6 = Lo que colocarlo ofrece primero, para Enter: se quita al cerrar la pestaña, o se queda en el servidor.

# The palette offers to place it in panes of those hosts only.
tdc9acac2 = La paleta solo lo ofrece en los paneles de esos servidores.

# Where it goes on the host
taf38972d = Dónde va en el servidor

# Permissions
t8700fd83 = Permisos

# New config file
td0fa9fed = Nuevo archivo de configuración

# Edit config file
t56c9aeed = Editar archivo de configuración

# Category
tafb3e591 = Categoría

# The vault's passphrase, to show the values
teecb1d4f = Frase de contraseña de la bóveda, para mostrar los valores

# No passphrase guards the vault, so anyone at this device can show them. Show the values?
tc7928fa4 = Ninguna frase de contraseña protege la bóveda, así que cualquiera en este dispositivo puede mostrarlos. ¿Mostrar los valores?

# value
t425ed3ca = valor

# What they are for, such as AWS production
tb620b1e5 = Para qué sirven, por ejemplo AWS producción

# {name} is not a variable's name.
tdd2c4c4b = { $name } no es un nombre de variable válido.

# {name} is there twice.
te1458d84 = { $name } aparece dos veces.

# {name} has no value.
t387a8908 = { $name } no tiene valor.

# Add a variable: a name and its value.
t6150163b = Añade una variable: un nombre y su valor.

# The clipboard holds no NAME=value lines.
tbf497c49 = El portapapeles no tiene líneas NAME=value.

# Not NAME=value: {e}
t65a67e1e = No es NAME=value: { $e }

# needed by {n} snippet | needed by {n} snippets
t79d75da2 =
    { $n ->
        [one] necesario para { $n } fragmento
       *[other] necesario para { $n } fragmentos
    }

# Its variables go from the vault, and from your other devices once they sync. Shells it is loaded in keep them until unloaded.
td2d90383 = Sus variables se eliminan de la bóveda, y de tus otros dispositivos cuando se sincronicen. Las shells en las que está cargado las conservan hasta que se descargue.

# The palette offers to load it in panes of those hosts only.
t67715aad = La paleta ofrece cargarlo solo en los paneles de esos servidores.

# Variables
t7996f062 = Variables

# Add a variable
tf53dee25 = Añadir variable

# Paste a .env file
tf0c57252 = Pegar un archivo .env

# A value can take several lines: Enter starts another, {save} saves.
ta46f6540 = Un valor puede tener varias líneas: Enter empieza otra, { $save } guarda.

# New environment
tf3955dbc = Nuevo entorno

# Edit environment
t79646cbc = Editar entorno

# sensitive
ta2bd2f4f = confidencial

# Start from the library
t401f9cb9 = Empieza con la biblioteca

# {n} ready commands for {tools} and more: check a server, back it up, clean it, test it. Pick the ones you want; they become your own snippets, to edit as you like.
tffb7b170 = { $n } comandos listos para { $tools } y más: revisar un servidor, hacer una copia de seguridad, limpiarlo, probarlo. Elige los que quieras; se convierten en tus propios fragmentos, para editarlos a tu gusto.

# Open the library
t79d7b3ad = Abrir la biblioteca

# from the library
td908f0d1 = de la biblioteca

# from {client}
t541be172 = de { $client }

# typed, not run
td4e41905 = se escribe, no se ejecuta

# with {envs}
tba31f3bb = con { $envs }

# None yet.
t786bc275 = Aún no hay ninguno.

# Library…
t3d769c8c = Biblioteca…

# New snippet…
tec3111a4 = Nuevo fragmento…

# New environment…
t0c42d278 = Nuevo entorno…

# New config file…
t58dfdc93 = Nuevo archivo de configuración…

# New note…
tdad71f9d = Nota nueva…

# Variables for the shell, such as an API's keys, kept encrypted in the vault and synced with it. Load one into a pane from the palette ({chord}, under Environments) or the pane's menu, and unload it when done; or let a snippet that needs it have it for itself alone.
t7baa8160 = Variables para el shell, como las claves de una API, guardadas cifradas en la bóveda y sincronizadas con ella. Carga una en un panel desde la paleta ({ $chord }, en Entornos) o desde el menú del panel, y descárgala cuando termines; o deja que un fragmento que la necesite la tenga solo para él.

# Commands you run often. Run one from the palette ({chord}, then type its name): Enter runs it in the pane, {alt} in every pane of the tab. Kept in the vault, so they sync with your hosts.
tb1ca142d = Comandos que ejecutas a menudo. Ejecuta uno desde la paleta ({ $chord } y escribe su nombre): Enter lo ejecuta en el panel, { $alt } en todos los paneles de la pestaña. Se guardan en la bóveda, así que se sincronizan con tus servidores.

# Free text, kept encrypted in the vault and synced with it: what a server is for, how to restart it, codes to keep. Each opens in a window of its own, from here or the palette ({chord}, under Notes); plain text or Markdown, saved as you type.
t5a3830ee = Texto libre, cifrado en la bóveda y sincronizado con ella: para qué sirve un servidor, cómo reiniciarlo, códigos que guardar. Cada una se abre en su propia ventana, desde aquí o desde la paleta ({ $chord }, en Notas); texto sin formato o Markdown, guardado al escribir.

# Files to place on hosts, such as ~/.kube/config or ~/.aws/credentials, kept encrypted in the vault and synced with it. Place one from the palette ({chord}, under Config files) or the pane's menu: until the tab closes, or to stay.
ta84c0f04 = Archivos para colocar en servidores, como ~/.kube/config o ~/.aws/credentials, guardados cifrados en la bóveda y sincronizados con ella. Coloca uno desde la paleta ({ $chord }, en Archivos de configuración) o desde el menú del panel: hasta que se cierre la pestaña, o para que se quede.

# More in the library: {n} not added yet › | More in the library: {n} not added yet ›
tf7e18b27 =
    { $n ->
        [one] Más en la biblioteca: { $n } sin añadir aún ›
       *[other] Más en la biblioteca: { $n } sin añadir aún ›
    }

# While loaded, the server can read them
te60c8275 = Mientras están cargadas, el servidor puede leerlas

# Values are sent with the echo off and kept out of the shell's history, but a shell that has them holds them in its memory: whoever has root on that server, or runs as your user there, can read them until they are unloaded or the shell ends.
t87b5db80 = Los valores se envían con el eco desactivado y no quedan en el historial de la shell, pero una shell que las tiene las guarda en su memoria: quien tenga root en ese servidor, o se ejecute como tu usuario allí, puede leerlas hasta que se descarguen o termine la shell.

# Load them on servers you trust, unload them when done, and prefer keys that expire or can do little, such as short-lived tokens or a role with only what the work needs.
t16991c40 = Cárgalas en servidores de confianza, descárgalas al terminar y prefiere claves que caduquen o que puedan hacer poco, como tokens de corta duración o un rol con solo lo que el trabajo necesita.

# A placed file is on the server's disk, with its permissions: whoever has root there can read it until it is removed. Place secrets on servers you trust, until the tab closes.
t1d5d16cc = Un archivo colocado está en el disco del servidor, con sus permisos: quien tenga root allí puede leerlo hasta que se elimine. Coloca los secretos solo en servidores de confianza, y hasta que se cierre la pestaña.

# {{host}}, {{user}} and {{address}} are filled in for the pane's host; any other {{name}} is asked for when the snippet runs.
t95cfcc45 = {"{{"}host{"}}"}, {"{{"}user{"}}"} y {"{{"}address{"}}"} se rellenan con los del servidor del panel; cualquier otro {"{{"}name{"}}"} se pide cuando se ejecuta el fragmento.

# The App Store has no subscription of yours to link.
t9dee58ba = La App Store no tiene ninguna suscripción tuya que vincular.

# {n} password | {n} passwords
tf07ec59c =
    { $n ->
        [one] { $n } contraseña
       *[other] { $n } contraseñas
    }

# {n} snippet | {n} snippets
t4a5f7c7a =
    { $n ->
        [one] { $n } fragmento
       *[other] { $n } fragmentos
    }

# {n} environment | {n} environments
t97db2cda =
    { $n ->
        [one] { $n } entorno
       *[other] { $n } entornos
    }

# {n} config file | {n} config files
tc9aa46c2 =
    { $n ->
        [one] { $n } archivo de configuración
       *[other] { $n } archivos de configuración
    }

# {n} note | {n} notes
t9adc29da =
    { $n ->
        [one] { $n } nota
       *[other] { $n } notas
    }

# NOT SYNCING
t7c7f0ba3 = SIN SINCRONIZAR

# Your hosts on every device. Just sign in.
t88dd5f11 = Tus servidores en todos tus dispositivos. Solo inicia sesión.

# Hosts, passwords, keys and snippets stay on this computer for now.
td2cff7db = Los servidores, contraseñas, claves y fragmentos se quedan por ahora en este equipo.

# See shellwing cloud
t88cbb4e0 = Ver shellwing cloud

# A folder, WebDAV, S3 or Git of your own:
t42ad626a = Una carpeta, WebDAV, S3 o Git propios:

# Settings › Sync
t6790eaeb = Ajustes › Sincronización

# SYNC
t476c685a = SINCRONIZACIÓN

# Open Settings › Sync
tbef0fba1 = Abrir Ajustes › Sincronización

# With {place} · {how}
t9b0b52b1 = Con { $place } · { $how }

# With {place}
t6c9fa51a = Con { $place }

# Synced · {when}
ta250b3ba = Sincronizado · { $when }

# Set up
t43c06abc = Configurar

# Syncing…
t8ad2ae06 = Sincronizando…

# Not synced
t4d1a6724 = Sin sincronizar

# Paused: the vault is locked
tfff0fb2a = En pausa: la bóveda está bloqueada

# With {place}, once it is open
tf75bc464 = Con { $place }, cuando esté abierta

# Sync through {service} needs Plus
t62388dc7 = Sincronizar mediante { $service } necesita Plus

# Nothing syncs until a key is back. The vault and {place} are left as they are.
t5f79de7f = No se sincroniza nada hasta que vuelva a haber una clave. La bóveda y { $place } quedan como están.

# Renew
t9a23808e = Renovar

# Sync now
ta34dd8fe = Sincronizar ahora

# Hosts, saved passwords, keys and snippets follow you to every computer.
t025d99af = Los servidores, las contraseñas guardadas, las claves y los fragmentos te acompañan en cada equipo.

# Nothing to set up: no folder, no server, no key to type on a new device.
tde7b1d58 = Nada que configurar: ni carpeta, ni servidor, ni clave que escribir en un dispositivo nuevo.

# Encrypted on your devices: shellwing never sees your secrets.
t35aecaf3 = Cifrado en tus dispositivos: shellwing nunca ve tus secretos.

# Create an account
td7f6c093 = Crear una cuenta

# or continue with
t2f60c9bf = o continúa con

# Your hosts on every device, through a place you choose.
t4c93dc54 = Tus servidores en todos tus dispositivos, a través de un lugar que tú eliges.

# Hosts, saved passwords, keys and snippets follow you to every device.
t692b2012 = Los servidores, las contraseñas guardadas, las claves y los fragmentos te acompañan en cada dispositivo.

# End-to-end encrypted: everything is encrypted on your device, with your vault's key, before it leaves.
t8c0f4059 = Cifrado de extremo a extremo: todo se cifra en tu dispositivo, con la clave de la bóveda, antes de salir de él.

# The place keeps only encrypted files: neither it nor whoever runs it sees a host, a password or a key.
tfb9f74c2 = El lugar solo guarda archivos cifrados: ni él ni quien lo gestiona ve un servidor, una contraseña o una clave.

# Rather not keep it yourself?
t616f184a = ¿Prefieres no encargarte tú?

# shellwing cloud keeps it for you: sign in on each device, and that is all. Still end-to-end encrypted.
t81dee99e = shellwing cloud lo guarda por ti: inicia sesión en cada dispositivo y listo. Sigue cifrado de extremo a extremo.

# shellwing cloud is coming: signing in opens with it.
t8de35792 = shellwing cloud llega pronto: el inicio de sesión se habilitará con él.

# {n} host · coming soon | {n} hosts · coming soon
t08904d1a =
    { $n ->
        [one] { $n } servidor · próximamente
       *[other] { $n } servidores · próximamente
    }

# unlimited · coming soon
t7c4d88dd = ilimitado · próximamente

# just now
ta715ef0f = ahora mismo

# a minute ago
t85ac693d = hace un minuto

# {n} minute ago | {n} minutes ago
t6c7302d6 =
    { $n ->
        [one] hace { $n } minuto
       *[other] hace { $n } minutos
    }

# an hour ago
t84377069 = hace una hora

# {n} hour ago | {n} hours ago
t137b052e =
    { $n ->
        [one] hace { $n } hora
       *[other] hace { $n } horas
    }

# {n} day ago | {n} days ago
tb9fa7744 =
    { $n ->
        [one] hace { $n } día
       *[other] hace { $n } días
    }

# Find a tab: host, user, title
t187bd0b5 = Buscar una pestaña: servidor, usuario, título

# {n} tab | {n} tabs
t09a24eca =
    { $n ->
        [one] { $n } pestaña
       *[other] { $n } pestañas
    }

# {n} pane | {n} panes
tb53e7b62 =
    { $n ->
        [one] { $n } panel
       *[other] { $n } paneles
    }

# this tab
tfd01d10a = esta pestaña

# Tab {number}
te154cf6f = Pestaña { $number }

# No tab matches.
t9b01e94e = Ninguna pestaña coincide.

# ↑↓ choose
t983339a6 = ↑↓ elegir

# Enter go to it
td90b12ab = Enter ir a ella

# Cmd+W close it
t6246d272 = Cmd+W cerrarla

# Ctrl+W close it
t82a6adaf = Ctrl+W cerrarla

# Find
t3e1cd17a = Buscar

# Invalid pattern
t5b9dcaca = Patrón no válido

# No results
tdd4785bc = Sin resultados

# {current} of {total}{more}
ta6206114 = { $current } de { $total }{ $more }

# {total} found{more}
t59fb4764 = { $total } encontrados{ $more }

# ↓ Back to bottom (Shift+End)
t5a2b7304 = ↓ Volver al final (Shift+End)

# A full-screen program is running in this pane: leave it, then try again.
t20301272 = Hay un programa de pantalla completa en este panel: sal de él y vuelve a intentarlo.

# Removed {n} file. | Removed {n} files.
t0f179fa4 =
    { $n ->
        [one] Se eliminó { $n } archivo.
       *[other] Se eliminaron { $n } archivos.
    }

# Not kept: {e}
tc12e4203 = No se guardó: { $e }

# {path} stays when the tab closes.
t4d349d57 = { $path } se queda al cerrar la pestaña.

# {n} file stays when the tab closes. | {n} files stay when the tab closes.
t500558bd =
    { $n ->
        [one] { $n } archivo se queda al cerrar la pestaña.
       *[other] { $n } archivos se quedan al cerrar la pestaña.
    }

# What was there before is {path}.
td07a4718 = Lo que había antes ahora es { $path }.

# {name} is loaded into this shell.
t5bc879d1 = { $name } está cargado en esta shell.

# Log saved: {path}
tcc43a8d9 = Registro guardado: { $path }

# Logging to {path}
td2342a94 = Registrando en { $path }

# Cannot log: {e}
tb673f869 = No se puede registrar: { $e }

# Saved as HTML: {path}
t21558f46 = Guardado como HTML: { $path }

# Saved as text: {path}
t17977298 = Guardado como texto: { $path }

# Keep
t555cbe68 = Conservar

# logging
t897ecb9e = registrando

# listening
t77104bea = escuchando

# Installing {key} on {host}…
t9e6d8462 = Instalando { $key } en { $host }…

# the connection ended
t36d02558 = la conexión terminó

# {key} is installed on {host}.
t4ae79143 = { $key } está instalada en { $host }.

# {host} has {key} already.
t12a2b3c2 = { $host } ya tiene { $key }.

# {key} was not installed on {host}: {why}
t25610553 = { $key } no se instaló en { $host }: { $why }

# Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this computer: allow it only if you trust them.
t108152c1 = Conectado sin lo que piden estos servidores de la colección de una organización. Lo define quien puede editar la colección y actúa en este equipo: permítelo solo si confías en esas personas.

# Not now
t2c3d6fce = Ahora no

# Allow and reconnect
t6f3784ee = Permitir y reconectar

# {key} is installed on {host}. Sign in to {host} with it from now on?
ta04e62fb = { $key } está instalada en { $host }. ¿Iniciar sesión en { $host } con ella a partir de ahora?

# Use it for {host}
t704df588 = Usarla para { $host }

# Match case (Alt+C)
t692d685e = Distinguir mayúsculas (Alt+C)

# Regular expression (Alt+R)
tc1b10302 = Expresión regular (Alt+R)

# Drop to type their paths
t65840017 = Suelta para escribir sus rutas

# Drop to upload to {dir}
ta7f589b0 = Suelta para subir a { $dir }

# Drop to upload to the home folder
t1514f805 = Suelta para subir a la carpeta de inicio

# The Files panel browses a server over SFTP; this pane is a shell on this computer.
t0e83f1c9 = El panel Archivos explora un servidor por SFTP; este panel es una shell en este equipo.

# Saved in the vault.
t0d69c4e6 = Guardado en la bóveda.

# Save the password for {target} in the vault?
tceb19137 = ¿Guardar la contraseña de { $target } en la bóveda?

# Save the passphrase of {key_path} in the vault?
tc75d3456 = ¿Guardar la frase de contraseña de { $key_path } en la bóveda?

# The host key for {host} has changed.
t1e510d66 = La clave del servidor { $host } ha cambiado.

# If the server was reinstalled or its key replaced, trust the new key. If you do not know why it changed, do not: someone may be between you and the server, reading what you send.
t26f8b8a1 = Si el servidor se reinstaló o se reemplazó su clave, confía en la nueva. Si no sabes por qué cambió, no lo hagas: alguien podría estar entre tú y el servidor, leyendo lo que envías.

# Known
t3f42d62c = Conocida

# {old}  (known_hosts line {line})
t8797a1b8 = { $old }  (línea { $line } de known_hosts)

# Now
t8b3dc597 = Ahora

# Trust the new key and connect
t48aebd90 = Confiar en la clave nueva y conectar

# Not trusted: {e}
tdfcff622 = No se marcó como de confianza: { $e }

# Connection lost. Trying again in {seconds} s (attempt {attempt} of {attempts}).
t63f1b6c3 = Conexión perdida. Reintentando en { $seconds } s (intento { $attempt } de { $attempts }).

# Gave up after {n} attempt. Enter tries again. | Gave up after {n} attempts. Enter tries again.
t446dfb2c =
    { $n ->
        [one] Sin éxito tras { $n } intento. Enter vuelve a intentarlo.
       *[other] Sin éxito tras { $n } intentos. Enter vuelve a intentarlo.
    }

# Connection lost. Enter tries again.
t1ca41f48 = Conexión perdida. Enter vuelve a intentarlo.

# {why}. Enter starts it again.
tcad1f44f = { $why }. Enter lo inicia de nuevo.

# {why}. Enter reconnects.
t9788f089 = { $why }. Enter vuelve a conectar.

# Could not connect. Enter tries again.
tfbba91f8 = No se pudo conectar. Enter vuelve a intentarlo.

# Stop (Esc)
t47aaed65 = Detener (Esc)

# Start again (Enter)
tbfd489be = Iniciar de nuevo (Enter)

# Reconnect (Enter)
t06029ac3 = Reconectar (Enter)

# Font size {size}
t3fc7bcbc = Tamaño de fuente { $size }

# The pasted text could run commands. Paste again within 5 s to send it anyway.
t6e9aeddb = El texto pegado podría ejecutar comandos. Vuelve a pegar en menos de 5 s para enviarlo de todos modos.

# Logging stopped: {e}
t435e7ac0 = Registro detenido: { $e }

# Command Palette…
t14aa6ff7 = Paleta de comandos…

# Snippets…
t2b3c5b61 = Fragmentos…

# Load Environment…
td34b2cc0 = Cargar entorno…

# Place Config File…
t49f82f0c = Colocar archivo de configuración…

# Keep a File in the Vault…
t25c07703 = Guardar un archivo en la bóveda…

# Keep {names} on the host
t80142336 = Conservar { $names } en el servidor

# Remove {names}
t4efeb00b = Eliminar { $names }

# Unload {names}
t362b9a48 = Descargar { $names }

# Find…
t1ecb565a = Buscar…

# Hide Files
t55bc30ae = Ocultar archivos

# Browse Files (SFTP)
tf41b1da0 = Explorar archivos (SFTP)

# Forward a Port…
te7550adc = Reenviar un puerto…

# Save Output as Text…
tffbf1682 = Guardar salida como texto…

# Save Output as HTML…
t30c151b0 = Guardar salida como HTML…

# with colors
te0d866bb = con colores

# Stop Logging
td281e470 = Detener registro

# Start Logging
t72c41b76 = Iniciar registro

# Stop AI Reading This Pane
t9880e65f = Dejar de que la AI lea este panel

# Let AI Read This Pane…
ta9b9606a = Dejar que la AI lea este panel…

# Split Right
t50db06c1 = Dividir a la derecha

# Split Down
t1165de29 = Dividir hacia abajo

# Close Pane
t21a947cf = Cerrar panel

# {client} may read this pane · {n} min left
ta9958111 = { $client } puede leer este panel · quedan { $n } min

# {client} wants to reach {host}, whose host key is not in known_hosts: AI activity has it, waiting for you.
tb7c4470c = { $client } quiere llegar a { $host }, cuya clave del servidor no está en known_hosts: te espera en Actividad AI.

# {client} wants to run a command on {host}: AI activity has it, waiting for you.
tc4369c9f = { $client } quiere ejecutar un comando en { $host }: te espera en Actividad AI.

# Paused: {client} waits until you let it go on.
t56154080 = En pausa: { $client } espera hasta que lo dejes seguir.

# {client} is using this tab: {n} command so far. | {client} is using this tab: {n} commands so far.
ta805a0f4 =
    { $n ->
        [one] { $client } está usando esta pestaña: { $n } comando hasta ahora.
       *[other] { $client } está usando esta pestaña: { $n } comandos hasta ahora.
    }

# Let it go on
t6f36d148 = Dejarlo seguir

# Take access back
td619baa7 = Retirar el acceso

# No AI client is let in yet: Settings › AI adds one.
tdabeeb56 = Aún no hay ningún cliente de AI: Ajustes › AI añade uno.

# Let an AI client read this pane for {n} minutes?
t5bc3e821 = ¿Dejar que un cliente de AI lea este panel durante { $n } minutos?

# It reads the pane's text: what programs printed, and what you typed at the prompt. It types nothing. You can stop it at any time.
tbabe0f81 = Lee el texto del panel: lo que imprimieron los programas y lo que escribiste en el prompt. No escribe nada. Puedes detenerlo en cualquier momento.

# Config files · {category}
t59edc3e9 = Archivos de configuración · { $category }

# placed: Enter places it again
taf8f6d41 = colocado: Enter lo coloca de nuevo

# {name} · {size} · permissions {mode}
ta22bb64e = { $name } · { $size } · permisos { $mode }

# Where on {host}
t0f76d445 = Dónde en { $host }

# Cannot place {name}: {e}
t1383f29b = No se puede colocar { $name }: { $e }

# Replace the one placed here until the tab closes
t5ca1c37e = Reemplazar el colocado aquí hasta que se cierre la pestaña

# What was there before still comes back when the tab closes.
t55130ddc = Lo que había antes vuelve al cerrar la pestaña.

# Keep the one placed here
t840a8b5a = Conservar el colocado aquí

# It stays when the tab closes.
tb2bc8f3b = Se queda al cerrar la pestaña.

# {path} holds it already.
t3ec4172b = { $path } ya lo contiene.

# Place it to stay
t698a38cf = Colocarlo para que se quede

# Place it until the tab closes
t19537c52 = Colocarlo hasta que se cierre la pestaña

# Then it is taken away.
t1302797a = Después se quita.

# Replace it, keeping the old one
tc95f7291 = Reemplazarlo, conservando el anterior

# As {path}
tfb10a76a = Como { $path }

# Replace it
t1e17fc0c = Reemplazarlo

# The one there now is gone.
t7fa127b9 = El actual desaparece.

# Replace the file there until the tab closes
t7e646019 = Reemplazar el archivo de allí hasta que se cierre la pestaña

# The one there now is set aside, and comes back when the tab closes.
t8c121382 = El actual se aparta y vuelve al cerrar la pestaña.

# {path} is there already…
td716b366 = { $path } ya existe…

# Place at {path}…
tdcc97a76 = Colocar en { $path }…

# Placed {name} at {path} until the tab closes.
t59328aae = { $name } colocado en { $path } hasta que se cierre la pestaña.

# Placed {name} at {path}.
tfce33e2b = { $name } colocado en { $path }.

# Took away {n} config file left here from before. | Took away {n} config files left here from before.
ta674430e =
    { $n ->
        [one] Se quitó { $n } archivo de configuración que quedó de antes.
       *[other] Se quitaron { $n } archivos de configuración que quedaron de antes.
    }

# Left {path} as it is: it changed since it was placed.
tccbb9d92 = { $path } se dejó como está: cambió desde que se colocó.

# Kept encrypted as a config file, for this host, up to {max} KB.
tf7742770 = Guardado cifrado como archivo de configuración, para este servidor, hasta { $max } KB.

# A file on {host} to keep in the vault
t63904f7b = Un archivo de { $host } para guardar en la bóveda

# Kept {path} in the vault: see Settings › Config files.
t8589664d = { $path } guardado en la bóveda: consulta Ajustes › Archivos de configuración.

# Removing the config files placed…
tbd123099 = Quitando los archivos de configuración colocados…

# shellwing {plan} is yours on this device.
t747af1aa = shellwing { $plan } es tuyo en este dispositivo.

# The license key is removed from this device.
t30d0a5c0 = La clave de licencia se quitó de este dispositivo.

# The vault is not open: open it to keep a license key.
tf741233b = La bóveda no está abierta: ábrela para guardar una clave de licencia.

# Cannot keep the license key: {e}
t38dd3fb5 = No se puede guardar la clave de licencia: { $e }

# Open a tab first
t6460fddf = Abre una pestaña primero

# Connect first
t0b55252f = Conéctate primero

# Notes for {host}
ta77bd589 = Notas para { $host }

# Notes · {category}
tbb112cdf = Notas · { $category }

# The window closed.
t26993482 = La ventana se cerró.

# its collection's settings for {names} wait until you allow them, on a tab to it
t3306232b = los ajustes de su colección para { $names } esperan a que los permitas, en una pestaña hacia él

# Stop and close
tb789bdac = Detener y cerrar

# Close the tab?
tc626ae98 = ¿Cerrar la pestaña?

# It is still running: closing stops it on the hosts it has not ended on.
t853369a2 = Aún se está ejecutando: al cerrar, se detiene en los servidores donde no ha terminado.

# the system's package manager
t11465c20 = el gestor de paquetes del sistema

# the App Store
ta8cbd72e = la App Store

# the Microsoft Store
t1df799a1 = la Microsoft Store

# shellwing {version} is out: {by} updates it ({command}).
t270e30ba = shellwing { $version } está disponible: se actualiza con { $by } ({ $command }).

# shellwing {version} is out: {by} updates it.
t34c8e3f2 = shellwing { $version } está disponible: se actualiza con { $by }.

# No folder to download to.
t2bfc1370 = No hay ninguna carpeta donde descargar.

# shellwing {version} is ready: it is installed when you quit, or now with Restart.
t4cc4357e = shellwing { $version } está listo: se instala al salir, o ahora con Reiniciar.

# Restart to update
tbbbbda26 = Reiniciar para actualizar

# Update available
t676409df = Actualización disponible

# Downloading… {got} of {total}
taee668c2 = Descargando… { $got } de { $total }

# Downloading… {got}
t4873b921 = Descargando… { $got }

# New host…
t13806b73 = Nuevo servidor…

# Manage access…
t4003f650 = Administrar el acceso…

# Give its key…
t5f2231e7 = Dar su clave…

# Secrets to change…
tdba41f83 = Secretos que cambiar…

# shellwing reads your SSH config and keys from this folder, and adds the hosts you trust to known_hosts.
tca1caced = shellwing lee tu configuración SSH y tus claves de esta carpeta, y añade a known_hosts los hosts en los que confías.

# shellwing syncs your vault through this folder.
t43080182 = shellwing sincroniza tu bóveda a través de esta carpeta.

# shellwing keeps session logs in this folder.
t376f3374 = shellwing guarda los registros de sesión en esta carpeta.

# shellwing copies your hosts, settings and vault from this folder, shellwing.app's. shellwing.app keeps them too.
tf6a02287 = shellwing copia tus hosts, ajustes y bóveda de esta carpeta, la de shellwing.app. shellwing.app también los conserva.

# Copied. Quit shellwing and open it again: it opens with the vault from shellwing.app.
t3d64bce0 = Copiado. Cierra shellwing y vuelve a abrirlo: se abrirá con la bóveda de shellwing.app.

# Copied, without its key: quit shellwing and open it again, then open the vault with its passphrase or recovery key.
tc0528c95 = Copiado, sin su clave: cierra shellwing y vuelve a abrirlo, y abre la bóveda con su frase de contraseña o su clave de recuperación.

# Over SSH only
t14e43465 = Solo por SSH

# Snippets · {category}
t85f58d76 = Fragmentos · { $category }

# Enter · Alt+Enter: {n} pane | Enter · Alt+Enter: {n} panes
t3bbceccc =
    { $n ->
        [one] Enter · Alt+Enter: { $n } panel
       *[other] Enter · Alt+Enter: { $n } paneles
    }

# Snippet library…
tff254ce3 = Biblioteca de fragmentos…

# {n} ready command to add | {n} ready commands to add
t134e12f0 =
    { $n ->
        [one] { $n } comando listo para añadir
       *[other] { $n } comandos listos para añadir
    }

# Open a tab first · Alt+Enter: add…
tcd0bb8f7 = Abre una pestaña primero · Alt+Enter: añadir…

# Enter types it · Alt+Enter: add…
t7556b445 = Enter lo escribe · Alt+Enter: añadir…

# Library · {tool}
t8f5c1ee7 = Biblioteca · { $tool }

# Open a tab first: a snippet runs in the focused pane.
t45260fd2 = Abre una pestaña primero: un fragmento se ejecuta en el panel seleccionado.

# in this pane
t57139bb8 = en este panel

# in {n} pane | in {n} panes
tca97c422 =
    { $n ->
        [one] en { $n } panel
       *[other] en { $n } paneles
    }

# {snippet} · {panes} · {name} ({at} of {total})
t6748f755 = { $snippet } · { $panes } · { $name } ({ $at } de { $total })

# Will run
teaaf5750 = Se ejecutará

# An environment this needs was deleted: edit the snippet.
tb37e7456 = Se eliminó un entorno que esto necesita: edita el fragmento.

# loaded: Enter loads it again
t1a97d76a = cargado: Enter lo carga de nuevo

# Split the tab first: there is one pane to type in.
t72699bd1 = Divide primero la pestaña: solo hay un panel en el que escribir.

# Close the pane?
tf2b43783 = ¿Cerrar el panel?

# The connection to {one} is open; closing ends it.
t7958d376 = La conexión a { $one } está abierta; al cerrar, se terminará.

# {n} connection is open; closing ends it. | {n} connections are open; closing ends them.
tbac763bb =
    { $n ->
        [one] { $n } conexión está abierta; al cerrar, se terminará.
       *[other] { $n } conexiones están abiertas; al cerrar, se terminarán.
    }

# Not allowed: {e}
t839d4e8b = No permitido: { $e }

# Cannot open a terminal: {e}
t3ffc1c98 = No se puede abrir una terminal: { $e }

# shellwing cannot lock here: this system has no way to ask that it is you.
t222eeef4 = shellwing no puede bloquearse aquí: este sistema no tiene forma de confirmar que eres tú.

# A connection is open; quitting closes it.
tf3732b18 = Hay una conexión abierta; al salir, se cerrará.

# {n} connection is open; quitting closes it. | {n} connections are open; quitting closes them.
td41065cb =
    { $n ->
        [one] { $n } conexión está abierta; al salir, se cerrará.
       *[other] { $n } conexiones están abiertas; al salir, se cerrarán.
    }

# Restart
t2f44ed8c = Reiniciar

# Restart to install the update?
tdab4b0cf = ¿Reiniciar para instalar la actualización?

# Quit shellwing?
tfa31f588 = ¿Salir de shellwing?

# Syncing the notes before quitting…
tb66945de = Sincronizando las notas antes de salir…

# Choose a host on the left to connect.
tf7759ebb = Elige un servidor a la izquierda para conectarte.

# Unlock the vault…
tdf659182 = Desbloquear la bóveda…

# Snippets, environments and config files are in it.
t1646a763 = Los fragmentos, entornos y archivos de configuración están en ella.

# Another tab to {title}
ta46c00f0 = Otra pestaña a { $title }

# Split right, to {title}
tef0930dc = Dividir a la derecha, a { $title }

# Split down, to {title}
tfe6ae2e4 = Dividir hacia abajo, a { $title }

# Close the tab
t1c6c1637 = Cerrar la pestaña

# Stop typing in every pane
tfa86f71a = Dejar de escribir en todos los paneles

# Type in every pane of this tab
t047bdf97 = Escribir en todos los paneles de esta pestaña

# All {count} tabs, by host…
t4780291e = Las { $count } pestañas, por servidor…

# Find in {title}…
t9f86553f = Buscar en { $title }…

# Save the output of {title} as text…
t8947128e = Guardar la salida de { $title } como texto…

# Save the output of {title} as HTML, with colors…
t1c2d8b8c = Guardar la salida de { $title } como HTML, con colores…

# Stop logging {title}
t87730020 = Dejar de registrar { $title }

# Log {title} to a file
t2f1b2b25 = Registrar { $title } en un archivo

# Hide the files
td567c539 = Ocultar los archivos

# Files on {title}
t13c5bc91 = Archivos en { $title }

# Forward a port through {title}…
t9f033387 = Reenviar un puerto a través de { $title }…

# Unload environment: {names}
tbe80f7b5 = Descargar entorno: { $names }

# Run on hosts…
t8ceaeff0 = Ejecutar en servidores…

# Change theme…
t85a401b4 = Cambiar tema…

# Hide the host list
td7560c88 = Ocultar la lista de servidores

# Show the host list
t4754a8f9 = Mostrar la lista de servidores

# Saved passwords and passphrases…
tdfc17c92 = Contraseñas y frases de contraseña guardadas…

# Lock the vault
tc05449a1 = Bloquear la bóveda

# Lock shellwing
ta4580143 = Bloquear shellwing

# Sync now with {place}
t8aad97ad = Sincronizar ahora con { $place }

# Secrets to change in {name}…
t6dbdbc5f = Secretos que cambiar en { $name }…

# Somebody who lost access could read them
t19bcc0de = Alguien que perdió el acceso podía leerlos

# Manage access to {name}…
t56bf0afe = Administrar el acceso a { $name }…

# Who may connect, edit or manage it
t63fb49f5 = Quién puede conectarse, editarla o administrarla

# Give the key of {name}…
t57ffca8e = Dar la clave de { $name }…

# To the people granted it who wait for it
tee158d1d = A las personas con acceso que la esperan

# Sync passwords with a folder…
t74de6b57 = Sincronizar contraseñas con una carpeta…

# Sync passwords with a server…
tc73a9bf6 = Sincronizar contraseñas con un servidor…

# Restart to install shellwing {version}
taadea299 = Reiniciar para instalar shellwing { $version }

# shellwing {version} is out…
tab699ac8 = shellwing { $version } está disponible…

# Check for updates
t70ad7706 = Buscar actualizaciones

# New group…
t2c0113fa = Nuevo grupo…

# Undo import from {app}
t971f8deb = Deshacer la importación desde { $app }

# Edit host {name}…
te6b404e6 = Editar servidor { $name }…

# Edit hosts.toml
tbfa1762c = Editar hosts.toml

# Edit config.toml
tf108a14d = Editar config.toml

# No snippet for this host: add one in Settings › Snippets.
tdd2847bb = No hay ningún fragmento para este servidor: añade uno en Ajustes › Fragmentos.

# No config file for this host: add one in Settings › Config files.
t4b38a37d = Ningún archivo de configuración para este servidor: añade uno en Ajustes › Archivos de configuración.

# No environment for this host: add one in Settings › Environments.
t1b95315b = No hay ningún entorno para este servidor: añade uno en Ajustes › Entornos.

# This host uses the theme `{t}` from hosts.toml; change it there.
td55512c8 = Este servidor usa el tema `{ $t }` de hosts.toml; cámbialo allí.

# Synced {n} change from other devices. | Synced {n} changes from other devices.
tffe9e6a0 =
    { $n ->
        [one] Se sincronizó { $n } cambio de otros dispositivos.
       *[other] Se sincronizaron { $n } cambios de otros dispositivos.
    }

# A note was changed on two devices: the other version is kept as {title}.
t9024ea9c = Una nota se cambió en dos dispositivos: la otra versión se conserva como { $title }.

# {n} note was changed on two devices: the other version is kept beside it. | {n} notes were changed on two devices: the other versions are kept beside them.
tbe970732 =
    { $n ->
        [one] { $n } nota se cambió en dos dispositivos: la otra versión se conserva a su lado.
       *[other] { $n } notas se cambiaron en dos dispositivos: las otras versiones se conservan a su lado.
    }

# Somebody lost access to {name}: its key is replaced. Change what they could read: Secrets to change in {name}, in the palette.
t6b22b8e8 = Alguien perdió el acceso a { $name }: su clave se ha reemplazado. Cambia lo que podía leer: Secretos que cambiar en { $name }, en la paleta.

# Somebody lost access to {name}: its key is replaced.
t189f91dc = Alguien perdió el acceso a { $name }: su clave se ha reemplazado.

# Another device started over at {place}: this device stopped syncing there. Connect again in Settings › Sync to join the vault there.
tc6181798 = Otro dispositivo empezó de nuevo en { $place }: este dispositivo dejó de sincronizar allí. Vuelve a conectar en Ajustes › Sincronización para unirte a la bóveda de allí.

# Sync: {e}
t8cb8c8c3 = Sincronización: { $e }

# The other device refused to let this one in.
t1d4ed983 = El otro dispositivo no dejó entrar a este.

# No device let this one in within 10 minutes. Ask again, or use the recovery key.
t410f845d = Ningún dispositivo dejó entrar a este en 10 minutos. Vuelve a pedirlo o usa la clave de recuperación.

# Pairing: {e}
te7df26f8 = Emparejamiento: { $e }

# Let {device} into this vault?
tfab743ab = ¿Dejar entrar a { $device } en esta bóveda?

# It gets everything the vault holds: passwords, keys, snippets and hosts. Approve only if {device} shows the code {code}.
tc6029096 = Recibe todo lo que guarda la bóveda: contraseñas, claves, fragmentos y servidores. Aprueba solo si { $device } muestra el código { $code }.

# Approve
te6edf55a = Aprobar

# The vault is locked
t78b7a6ee = La bóveda está bloqueada

# Its passphrase opens it, or its recovery key (13 groups of four). Esc leaves it locked: Unlock the vault, in the palette, asks again.
t5eb207c8 = La abre su frase de contraseña o su clave de recuperación (13 grupos de cuatro). Esc la deja bloqueada: Desbloquear la bóveda, en la paleta, vuelve a preguntar.

# The system keychain lost the vault's key
t444b9525 = El llavero del sistema perdió la clave de la bóveda

# Its recovery key (13 groups of four) opens it, and puts the key back in the keychain.
ta628efeb = Su clave de recuperación (13 grupos de cuatro) la abre y vuelve a guardar la clave en el llavero.

# {name} is asking
ta753cd6b = { $name } lo solicita

# Or type the passphrase here.
tb78be92d = O escribe aquí la frase de contraseña.

# The vault's passphrase, or its recovery key
t81044cdb = La frase de contraseña de la bóveda, o su clave de recuperación

# The recovery key
tbaa8dc18 = La clave de recuperación

# The vault is open.
t3773d56a = La bóveda está abierta.

# Not opened that way: {e}
t7693053c = No se abrió de esa forma: { $e }

# Type it again
ta4c19926 = Escríbela otra vez

# To be sure of it.
te7d01782 = Para confirmarla.

# There is no system keychain to keep the vault's key
t04970b55 = No hay llavero del sistema para guardar la clave de la bóveda

# A passphrase keeps it instead: you type it when shellwing starts. At least {min} characters. Esc: no saved passwords, keys or sync this time.
t2fd0f1b3 = En su lugar, la protege una frase de contraseña: la escribes al iniciar shellwing. Al menos { $min } caracteres. Esc: sin contraseñas guardadas, claves ni sincronización esta vez.

# A passphrase for the vault
t25841dd8 = Una frase de contraseña para la bóveda

# It opens the vault where the system keychain cannot. At least {min} characters.
tf7ebf632 = Abre la bóveda donde el llavero del sistema no puede. Al menos { $min } caracteres.

# Easy to guess: strength {strength} of 4
tfef8d16e = Fácil de adivinar: seguridad { $strength } de 4

# Someone with this computer's files could find it and open the vault. Type it again to keep it, or type a stronger one instead: several unrelated words work well.
t1c53c624 = Quien tenga los archivos de este equipo podría descubrirla y abrir la bóveda. Escríbela de nuevo para conservarla, o escribe otra más segura: varias palabras sin relación funcionan bien.

# For this computer only
t74f54351 = Solo para este equipo

# It keeps the vault's key here, and never leaves it. What syncs is sealed with other keys: the recovery key, and the sync passphrase if one is set.
t2b0ec831 = Guarda aquí la clave de la bóveda y nunca sale de este equipo. Lo que se sincroniza está sellado con otras claves: la clave de recuperación y, si se ha definido, la frase de contraseña de sincronización.

# A passphrase
tf2500b30 = Una frase de contraseña

# That does not open it: {e}.
tdcd34ef8 = Eso no la abre: { $e }.

# The vault stays locked: {e}
t05ea3b39 = La bóveda sigue bloqueada: { $e }

# Too short: at least {min} characters.
tff7b3675 = Demasiado corta: al menos { $min } caracteres.

# The two were not the same.
t60aece29 = Las dos no coinciden.

# Recovery key
t02904a59 = Clave de recuperación

# Enter copies
t4cc7b1ae = Enter copia

# Write this key down and keep it safe.
t86925e9b = Anota esta clave y guárdala en un lugar seguro.

# It opens the vault if the passphrase is forgotten; Settings › Vault shows it again.
t1de04861 = Abre la bóveda si se olvida la frase de contraseña; Ajustes › Bóveda la vuelve a mostrar.

# The vault is ready; its passphrase keeps it.
t41eb3235 = La bóveda está lista; la protege su frase de contraseña.

# The passphrase opens the vault too now.
tb612b2c2 = Ahora la frase de contraseña también abre la bóveda.

# No passphrase set: {e}
t41c038bf = No se definió la frase de contraseña: { $e }

# A passphrase that joins new devices
tde75a705 = Una frase de contraseña para unir dispositivos nuevos

# Typed on a new device that syncs the same folder, instead of the recovery key. Anyone who can read the folder can try to guess it: four or more unrelated words, at least {min} characters.
t703339bb = Se escribe en un dispositivo nuevo que sincroniza la misma carpeta, en lugar de la clave de recuperación. Cualquiera que pueda leer la carpeta puede intentar adivinarla: cuatro o más palabras sin relación, al menos { $min } caracteres.

# A sync passphrase
ta0a73805 = Una frase de contraseña de sincronización

# {place} lets a passphrase join its vault
t2ac4c55f = { $place } permite unirse a su bóveda con una frase de contraseña

# The one set on a device that syncs (Settings › Sync). Secrets saved here are kept and merged.
t14a40721 = La que se definió en un dispositivo que sincroniza (Ajustes › Sincronización). Los secretos guardados aquí se conservan y se combinan.

# The sync passphrase
t9fb2f5f5 = La frase de contraseña de sincronización

# Too easy to guess (strength {strength} of 4; 3 is needed). Several unrelated words work well.
tb51562c6 = Demasiado fácil de adivinar (seguridad { $strength } de 4; se necesita 3). Varias palabras sin relación funcionan bien.

# Not set: this device does not sync.
t3aadb1e5 = No definida: este dispositivo no sincroniza.

# Setting the sync passphrase…
tbf6d3ccf = Definiendo la frase de contraseña de sincronización…

# New devices can join with the sync passphrase now.
t2bd178bc = Ahora los dispositivos nuevos pueden unirse con la frase de contraseña de sincronización.

# Not set: {e}
t8229a0e7 = No definida: { $e }

# Joining…
taa884c51 = Uniéndose…

# Cannot join: {e}
t6d9d6813 = No se puede unir: { $e }

# Approve it on a device that syncs
t70c052c8 = Apruébalo en un dispositivo que sincroniza

# That device asks whether to let this one in; you check both show the same code.
tb533a5e4 = Ese dispositivo pregunta si dejar entrar a este; comprueba que ambos muestran el mismo código.

# Type the recovery key
te9ca27fa = Escribe la clave de recuperación

# The 13 groups of four from when syncing started.
t23f96b77 = Los 13 grupos de cuatro de cuando empezó la sincronización.

# Type the sync passphrase
t8cd53b17 = Escribe la frase de contraseña de sincronización

# The one a device that syncs set to let new devices join.
taf23bf2b = La que definió un dispositivo que sincroniza para que se unan dispositivos nuevos.

# Start over here
taae11fcb = Empezar de nuevo aquí

# Delete the vault there, for every device, and sync this one instead.
t2f052f15 = Eliminar la bóveda de allí, para todos los dispositivos, y sincronizar esta en su lugar.

# {folder} holds a vault from another device: join it
t3ef84906 = { $folder } contiene una bóveda de otro dispositivo: únete a ella

# It is deleted for every device. The devices that sync there stop syncing, and join the vault from here again. What each device holds stays on it.
t4724ef65 = Se elimina para todos los dispositivos. Los dispositivos que sincronizan allí dejan de hacerlo y vuelven a unirse a la bóveda desde aquí. Lo que tiene cada dispositivo se queda en él.

# Delete and start over
t09c44b27 = Eliminar y empezar de nuevo

# Delete the vault at {place}?
tf1213c1e = ¿Eliminar la bóveda de { $place }?

# Starting over…
t977f653f = Empezando de nuevo…

# Cannot sync: {e}
td3aecb42 = No se puede sincronizar: { $e }

# Code {code}
t0e7c074b = Código { $code }

# {device} asks whether to let this device in. Approve there if it shows this same code.
t24c15ff5 = { $device } pregunta si dejar entrar a este dispositivo. Aprueba allí si muestra este mismo código.

# Waiting for a device that syncs
t6e41520f = Esperando un dispositivo que sincroniza

# Open shellwing on a device that syncs this folder: it asks whether to let this one in. Esc cancels.
ted2b04ee = Abre shellwing en un dispositivo que sincroniza esta carpeta: preguntará si dejar entrar a este. Esc cancela.

# Sync with this folder
t8eb0599a = Sincronizar con esta carpeta

# Cannot keep the password: {e}
tcf7fa2ce = No se puede guardar la contraseña: { $e }

# it is still opening
tdc19bf2a = aún se está abriendo

# Cannot sync: the vault: {why}.
tad5847da = No se puede sincronizar: la bóveda: { $why }.

# This vault synced with another Microsoft account here
t2a5f6a77 = Esta bóveda se sincronizaba aquí con otra cuenta Microsoft

# Your devices sync through one Microsoft account's OneDrive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t09c91085 = Tus dispositivos se sincronizan a través del OneDrive de una cuenta Microsoft. Si te referías a la que usaste antes, inicia sesión con ella; { $account } es otra, donde no están tus otros dispositivos.

# Not connected: another Microsoft account.
teaa1105d = Sin conexión: otra cuenta Microsoft.

# This vault synced with another Dropbox account here
t6eac4fcd = Esta bóveda se sincronizaba aquí con otra cuenta de Dropbox

# Your devices sync through one Dropbox account. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t6eefe9fd = Tus dispositivos se sincronizan a través de una cuenta de Dropbox. Si te referías a la que usaste antes, inicia sesión con ella; { $account } es otra, donde no están tus otros dispositivos.

# Not connected: another Dropbox account.
t50118333 = Sin conexión: otra cuenta de Dropbox.

# This vault synced with another Google account here
t034ab2ca = Esta bóveda se sincronizaba aquí con otra cuenta de Google

# Your devices sync through one Google account's Drive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.
t081948c0 = Tus dispositivos se sincronizan a través del Drive de una cuenta de Google. Si te referías a la que usaste antes, inicia sesión con ella; { $account } es otra, donde no están tus otros dispositivos.

# Not connected: another Google account.
t49ca10e8 = Sin conexión: otra cuenta de Google.

# Use {account}
t6031bd93 = Usar { $account }

# Connecting to {place}…
tea99befd = Conectando con { $place }…

# What the vault keeps there is encrypted, but anyone can see how many hosts it holds and when your devices sync. A private repository is safer.
t5376e59a = Lo que la bóveda guarda allí está cifrado, pero cualquiera puede ver cuántos servidores contiene y cuándo se sincronizan tus dispositivos. Un repositorio privado es más seguro.

# Use another repository
tbbd1ade5 = Usar otro repositorio

# Anyone can read this repository
t8df04abb = Cualquiera puede leer este repositorio

# Not connected: anyone can read this repository.
t649a5b7d = Sin conexión: cualquiera puede leer este repositorio.

# Connecting…
t4d2cf951 = Conectando…

# The vault: {why}.
t775cecf8 = La bóveda: { $why }.

# Joined: this device syncs with {place}.
t8992145b = Unido: este dispositivo se sincroniza con { $place }.

# Cannot save where the vault syncs: {e}
t7eec807c = No se puede guardar dónde se sincroniza la bóveda: { $e }

# {folder} holds a vault from another device.
tccddb8cb = { $folder } contiene una bóveda de otro dispositivo.

# Type its recovery key to share it. Secrets saved here are kept and merged.
t7915bff9 = Escribe su clave de recuperación para compartirla. Los secretos guardados aquí se conservan y se combinan.

# That recovery key does not open it.
t2418fa69 = Esa clave de recuperación no la abre.

# Check each group of four; letters and case do not need to be exact.
t6a984230 = Revisa cada grupo de cuatro; las letras y las mayúsculas no tienen que ser exactas.

# Recovery key: XXXX-XXXX-…
t931d6f73 = Clave de recuperación: XXXX-XXXX-…

# Connected
t7bf69370 = Conectados

# Other hosts · connected first
t63758b2c = Otros servidores · conectados primero

# Install {key} on…
t80b2a794 = Instalar { $key } en…

# {key} goes on here once connected.
t02f786c3 = { $key } se instala aquí una vez conectado.

# no config directory
t33e2c7cb = sin directorio de configuración

# {host} signs in with {key} from now on.
t054dfae0 = { $host } inicia sesión con { $key } a partir de ahora.

# Cannot edit hosts.toml: {e}
t917924da = No se puede editar hosts.toml: { $e }

# Saved {name}.
t966c9f6d = Se guardó { $name }.

# Collections need syncing with a shellwing server.
t2c569ab8 = Las colecciones necesitan sincronizarse con un servidor shellwing.

# Cannot list who waits: {e}
t27666c65 = No se puede listar quién espera: { $e }

# Fingerprint {fingerprint}: compare it with the one on their Profile page, then give.
te5720513 = Huella { $fingerprint }: compárala con la de su página de Perfil y luego da la clave.

# Suspended in the organization: they can have it once they are back.
t52d41370 = Suspendido en la organización: podrá recibirla cuando vuelva.

# Has no encryption key yet: they sync the shellwing app with the server once.
t7c7319f3 = Aún no tiene clave de cifrado: debe sincronizar una vez la app shellwing con el servidor.

# Everybody with access holds the key.
td9e661ee = Todas las personas con acceso tienen la clave.

# Give the key of {name} to whom?
t2cdda213 = ¿A quién dar la clave de { $name }?

# Cannot read who has access: {e}
t5566362d = No se puede leer quién tiene acceso: { $e }

# {permission}, a group
t7a59c6dc = { $permission }, un grupo

# Grant somebody…
td007775d = Conceder acceso a alguien…

# A person or a group of the organization
tf1974207 = Una persona o un grupo de la organización

# Who has access to {name}
t7a73df49 = Quién tiene acceso a { $name }

# Owner: has Manage already
t430fba35 = Propietario: ya tiene «Administrar»

# Suspended: has it once active again
td816223c = Suspendido: lo tendrá cuando vuelva a estar activo

# A group: everybody in it
t185fe798 = Un grupo: todas las personas que lo forman

# Everybody of the organization has access already.
t65fbe8e5 = Todas las personas de la organización ya tienen acceso.

# Grant {name} to whom?
tc1a460bb = ¿A quién conceder acceso a { $name }?

# {detail} · now
t9ca9aebd = { $detail } · actual

# Take access away
t095b309e = Quitar el acceso

# The collection gets a new key, which they never have
tf16d52b6 = La colección recibe una clave nueva, que nunca tendrá

# What may {who} do in {name}?
tcfce5912 = ¿Qué puede hacer { $who } en { $name }?

# {who} no longer has access to {name}.
tc39eb663 = { $who } ya no tiene acceso a { $name }.

# {who} has {permission} on {name} now.
tf84e42da = { $who } ahora tiene «{ $permission }» en { $name }.

# {who} has {permission} on {name}. Give them its key once they wait for it: Give the key of {name}, in the palette.
t73393a50 = { $who } tiene «{ $permission }» en { $name }. Dale su clave cuando la espere: Dar la clave de { $name }, en la paleta.

# Access was not changed: {e}
tdf3aeb2c = No se cambió el acceso: { $e }

# All changed: take this list away
tc0346301 = Todo cambiado: quitar esta lista

# Change each where it is used, then here in the collection.
t4e94b74c = Cambia cada uno donde se usa y luego aquí, en la colección.

# Somebody who lost access to {name} could read these: change them
t4bd96d3f = Alguien que perdió el acceso a { $name } podía leer esto: cámbialo

# {name} has the key of {collection} now.
t4dd83f7b = { $name } ya tiene la clave de { $collection }.

# The key was not given: {e}
t9260982f = No se dio la clave: { $e }

# Saved the group {name}.
t58507cbd = Se guardó el grupo { $name }.

# Deleted the group {name}.
t2dbe70db = Se eliminó el grupo { $name }.

# Imported {n} host from {app}. | Imported {n} hosts from {app}.
t57e0e370 =
    { $n ->
        [one] Se importó { $n } servidor desde { $app }.
       *[other] Se importaron { $n } servidores desde { $app }.
    }

# {n} left out. | {n} left out.
t96ae7881 =
    { $n ->
        [one] { $n } omitido.
       *[other] { $n } omitidos.
    }

# The palette can undo it.
t21bfdf84 = La paleta puede deshacerlo.

# The import from {app} is undone.
t5f37b9b7 = Se deshizo la importación desde { $app }.

# Session logs need Plus.
t02e04eec = Los registros de sesión necesitan Plus.

# Port 8080 here reaches localhost:80 as the server sees it.
t51796bc3 = El puerto 8080 de aquí llega a localhost:80 tal como lo ve el servidor.

# Port 9000 on the server reaches localhost:3000 here.
t79226dc9 = El puerto 9000 del servidor llega a localhost:3000 de aquí.

# A SOCKS proxy on port 1080 here; connections go out from the server.
t8be5905e = Un proxy SOCKS en el puerto 1080 de aquí; las conexiones salen desde el servidor.

# For this tab, until it is closed
tfe049b9e = Para esta pestaña, hasta que se cierre

# To forward on every connection, add it to the host's forward list in hosts.toml.
te97c1f00 = Para reenviar en cada conexión, añádelo a la lista de reenvíos del servidor en hosts.toml.

# Syncing. Write this key down and keep it safe.
t967ce868 = Sincronizando. Anota esta clave y guárdala en un lugar seguro.

# The key of the synced vault.
te0a56fe7 = La clave de la bóveda sincronizada.

# Another device needs it to join; it also opens the vault if this device is lost.
ta32e11fd = Otro dispositivo la necesita para unirse; también abre la bóveda si pierdes este dispositivo.

# the vault is still opening
t0cf7277a = la bóveda aún se está abriendo

# No saved passwords: {why}.
tf97d3647 = Sin contraseñas guardadas: { $why }.

# Password for {target}
t2cd4c302 = Contraseña de { $target }

# Enter to forget
t7512451f = Enter para olvidar

# Passphrase of {key_path}
t328fcceb = Frase de contraseña de { $key_path }

# Cannot read the vault: {e}
taee646ba = No se puede leer la bóveda: { $e }

# Nothing saved yet: after a password works, the pane offers to save it.
t586cd916 = Aún no hay nada guardado: cuando una contraseña funciona, el panel ofrece guardarla.

# Pairing cancelled.
t9bf01ace = Emparejamiento cancelado.

# Cannot take the list away: {e}
t65900621 = No se puede quitar la lista: { $e }

# Forgotten.
te8ff7bb9 = Olvidada.

# Theme: {name}
ted8446cd = Tema: { $name }

# Cannot read the key: {e}
t744465b3 = No se puede leer la clave: { $e }

# the system keychain does not hold the vault's key: without a passphrase, only the recovery key would open it
td554dbfe = el llavero del sistema no guarda la clave de la bóveda: sin una frase de contraseña, solo la clave de recuperación la abriría

# The vault opens with the system keychain alone now.
t5426fdee = Ahora la bóveda se abre solo con el llavero del sistema.

# Passphrase kept: {e}.
tcc4fe4d2 = Se conserva la frase de contraseña: { $e }.

# Presence
t834965a4 = Presencia

# {name} opens the vault now, as its passphrase does.
t30f109d1 = { $name } abre ahora la bóveda, igual que su frase de contraseña.

# {name} no longer opens the vault.
t92f8fdac = { $name } ya no abre la bóveda.

# The vault is locked.
tc91b8040 = La bóveda está bloqueada.

# The vault cannot lock: the system keychain opens it, or it has no passphrase.
t2e6801fd = La bóveda no se puede bloquear: la abre el llavero del sistema, o no tiene frase de contraseña.

# The vault's key is out of the system keychain: each start asks for the passphrase.
tc8dd0fb9 = La clave de la bóveda ya no está en el llavero del sistema: cada inicio pide la frase de contraseña.

# The key stays in the keychain: {e}.
tdbb24cfc = La clave sigue en el llavero: { $e }.

# New devices join with the recovery key, or by approving them.
t4b5eba19 = Los dispositivos nuevos se unen con la clave de recuperación, o al aprobarlos.

# Not stopped: {e}
t3ea0b584 = No se detuvo: { $e }

# The system keychain keeps the vault's key now.
tbdfd4327 = Ahora el llavero del sistema guarda la clave de la bóveda.

# Stopped syncing. What is there and the secrets here are kept.
t4ba0ed42 = Se dejó de sincronizar. Se conservan lo que hay allí y los secretos de aquí.

# Cannot create the file: {e}
te92446ce = No se puede crear el archivo: { $e }

# No config directory.
t16df9b1f = No hay directorio de configuración.

# The vault locked: {n} minute without use. | The vault locked: {n} minutes without use.
t9abc648a =
    { $n ->
        [one] La bóveda se bloqueó: { $n } minuto sin uso.
       *[other] La bóveda se bloqueó: { $n } minutos sin uso.
    }

# Passwords cannot be saved: {p}
t1ce3459e = No se pueden guardar contraseñas: { $p }

# this computer
t7d16e2ca = este equipo

# Local terminal
t50537e20 = Terminal local

# Typing goes to {listening} of {n} pane. Click a pane's badge to leave it out or bring it back. | Typing goes to {listening} of {n} panes. Click a pane's badge to leave it out or bring it back.
t3023d2ae =
    { $n ->
        [one] La escritura va a { $listening } de { $n } panel. Haz clic en la insignia de un panel para excluirlo o volver a incluirlo.
       *[other] La escritura va a { $listening } de { $n } paneles. Haz clic en la insignia de un panel para excluirlo o volver a incluirlo.
    }

# Stop ({keys})
t6ae11828 = Detener ({ $keys })

# This computer
tfa0d176a = Este equipo

# Favorites
t7c2c53ba = Favoritos

# read only
t0d7ec241 = solo lectura

# waiting for its key
tb827ed42 = esperando su clave

# Shared · {org}
t280d0e57 = Compartidos · { $org }

# Shared
teb0bbef4 = Compartidos

# find a host, connect, run an action
t4b795631 = buscar un servidor, conectar, ejecutar una acción

# a new tab
t8ed35e75 = una pestaña nueva

# close the tab
teb891a97 = cerrar la pestaña

# next tab
ta7702de7 = pestaña siguiente

# go to a tab
tf70ede40 = ir a una pestaña

# show or hide the host list
t9489dcc2 = mostrar u ocultar la lista de servidores

# Choose a host on the left to connect
t8354c717 = Elige un servidor a la izquierda para conectarte

# or press {keys} to find one, or to connect to user@host
t4f67c373 = o pulsa { $keys } para buscar uno, o para conectarte a user@host

# Added by {client}, {date}
t54bde893 = Añadido por { $client }, { $date }

# Connects to its hosts; cannot change them
t316bd4ec = Se conecta a sus servidores; no puede cambiarlos

# Changes its hosts
t8d9014d3 = Cambia sus servidores

# Manage
td7aff116 = Administrar

# Edits, grants access and gives the key
t7c52884e = Edita, concede acceso y da la clave

# Shared in {org}: everybody granted it sees its hosts, end-to-end encrypted.
t2b0a441e = Compartida en { $org }: todas las personas con acceso ven sus servidores, cifrado de extremo a extremo.

# Shared in an organization: everybody granted it sees its hosts, end-to-end encrypted.
tb7742f20 = Compartida en una organización: todas las personas con acceso ven sus servidores, cifrado de extremo a extremo.

# Runs a command on this computer to connect: {command}
tb315c6bd = Ejecuta un comando en este equipo para conectarse: { $command }

# Goes through {hosts} first, as this computer knows them
t819b0018 = Pasa primero por { $hosts }, tal como los conoce este equipo

# Forwards ports: {forward}
tde2adb5a = Reenvía puertos: { $forward }

# Lets the host use your ssh-agent while connected
t848bef88 = Permite al servidor usar tu ssh-agent mientras estás conectado

# Lets its programs open windows here and read your keyboard (trusted X11)
ted3d4c0e = Permite a sus programas abrir ventanas aquí y leer tu teclado (X11 de confianza)

# Lets its programs open windows here (X11)
t7d003faa = Permite a sus programas abrir ventanas aquí (X11)

# Takes the host's key the first time without asking you
tbda4f1d9 = Acepta la clave del servidor la primera vez sin preguntarte

# Types a command into its shell once connected: {command}
t0a40f947 = Escribe un comando en su shell al conectarse: { $command }

# Name: another host has this name.
tcf956656 = Nombre: otro servidor tiene este nombre.

# Alias: another host uses this.
t6d4194b8 = Alias: otro servidor ya lo usa.

# The command is {size} KB; {max} KB at most.
ta78b9fbd = El comando ocupa { $size } KB; { $max } KB como máximo.

# {name}: a name takes {max} characters at most.
t190cce46 = { $name }: un nombre admite { $max } caracteres como máximo.

# {name} is {size} KB; a value takes {max} KB at most.
t8a0064ca = { $name } ocupa { $size } KB; un valor admite { $max } KB como máximo.

# {count} variables; {max} at most.
t1c9f770c = { $count } variables; { $max } como máximo.

# The variables come to {size} KB; {max} KB at most.
tdbf76954 = Las variables suman { $size } KB; { $max } KB como máximo.

# The file is {size} KB; {max} KB at most.
tf2bc7ef2 = El archivo ocupa { $size } KB; { $max } KB como máximo.

# The note is {size} KB; {max} KB at most.
td5e1ea7c = La nota ocupa { $size } KB; { $max } KB como máximo.

# The image is {size} KB; {max} KB at most.
t7bb41ed9 = La imagen ocupa { $size } KB; { $max } KB como máximo.

# The note's images come to {size} MB; {max} MB at most.
t085c57f3 = Las imágenes de la nota ocupan { $size } MB; { $max } MB como máximo.

# Not an image that can be kept: a PNG or a JPEG.
tccae79a4 = No es una imagen que se pueda guardar: un PNG o un JPEG.

# The shell did not take the variables: it is not at its prompt, or not a POSIX shell (sh, bash, zsh).
ta1a9b215 = La shell no aceptó las variables: no está en su prompt o no es una shell POSIX (sh, bash, zsh).

# It has no variables.
t0993a534 = No tiene variables.

# With the ones loaded, that comes to {size} KB; a shell takes {max} KB at most: unload one first.
t3883bd87 = Con los ya cargados, suman { $size } KB; una shell admite { $max } KB como máximo: descarga uno primero.

# Server
t6d7302f2 = Servidor

# Database
tf09430d8 = Base de datos

# Web
t72645431 = Web

# Container
tb23d4718 = Contenedor

# Firewall
tce907b11 = Cortafuegos

# Router
t922ed124 = Router

# Storage
t34eddf06 = Almacenamiento

# Home network
t674f73a8 = Red doméstica

# Compute
t5bc0161a = Cómputo

# Mail
t53707c4e = Correo

# Desktop
t64215c53 = Escritorio

# Bastion
tad4e4b8f = Bastión

# Test
t2ffcbe05 = Pruebas

# Sync through a folder, WebDAV, S3, Git or a shellwing server; up to {count} hosts given to AI.
tdb330614 = Sincronización mediante una carpeta, WebDAV, S3, Git o un servidor shellwing; hasta { $count } servidores concedidos a AI.

# Sync through Google Drive, OneDrive, iCloud and Dropbox too, and AI and session logs without limits.
t6ac3c7f4 = Sincronización también mediante Google Drive, OneDrive, iCloud y Dropbox, y AI y registros de sesión sin límites.

# Plus, with shellwing cloud.
tec960429 = Todo lo de Plus, con shellwing cloud.

# Pro for an organization, by the person.
td589724e = Pro para organizaciones, por persona.

# Trial, until {day}
te47bf0ad = Prueba, hasta el { $day }

# Until {day}
t78539927 = Hasta el { $day }

# Ended {day}: it keeps working until {until}.
taa03ef53 = Terminó el { $day }: sigue funcionando hasta el { $until }.

# Ended {day}: Free since {since}.
t2339fb55 = Terminó el { $day }: Free desde el { $since }.

# This is not a valid shellwing license key.
tb120175c = Esta no es una clave de licencia válida de shellwing.

# this device syncs with no shellwing server: connect one in Settings › Sync
t10561845 = este dispositivo no se sincroniza con ningún servidor shellwing: conecta uno en Ajustes › Sincronización

# this device is not signed in to the server: connect again in Settings › Sync
t0ce953a7 = este dispositivo no ha iniciado sesión en el servidor: vuelve a conectar en Ajustes › Sincronización

# every host
t444612de = todos los servidores

# changes arrive at once
tef9f1437 = los cambios llegan al instante

# connecting; checked every minute meanwhile
t58ac831c = conectando; se comprueba cada minuto mientras tanto

# checked every 30 seconds while open
t2933ae50 = se comprueba cada 30 segundos mientras está abierto

# busy; checked again in {n} minute | busy; checked again in {n} minutes
tb198727a =
    { $n ->
        [one] ocupado; se comprueba de nuevo en { $n } minuto
       *[other] ocupado; se comprueba de nuevo en { $n } minutos
    }

# checked every minute
tb90fdfdb = se comprueba cada minuto

# its password is not saved on this device: connect again in Settings › Sync
td2fdfc60 = su contraseña no está guardada en este dispositivo: vuelve a conectar en Ajustes › Sincronización

# {title} (from {device})
t63a0d436 = { $title } (de { $device })

# {title} (from another device)
t0e55da75 = { $title } (de otro dispositivo)

# hosts not synced: {e}
te7d5212e = servidores sin sincronizar: { $e }

# settings not synced: {e}
tf8592ea2 = ajustes sin sincronizar: { $e }

# settings not written: {e}
t60f438b7 = no se escribieron los ajustes: { $e }

# hosts not written: {e}
t00f3a4eb = no se escribieron los servidores: { $e }

# Where it goes: a file's path from / or from ~/, such as ~/.kube/config.
t37ca034c = Dónde va: la ruta de un archivo que empiece por / o por ~/, por ejemplo ~/.kube/config.

# Nothing is at {path}.
ta5cf42ea = No hay nada en { $path }.

# This host is not one of yours to change.
t0f1f752a = Este servidor no es uno de los tuyos: no puedes cambiarlo.

# This host runs a command after connecting: add tmux to it in the host's settings.
t0885207b = Este servidor ejecuta un comando al conectar: añade tmux a ese comando en los ajustes del servidor.

# They do not wait for its key any more.
tf982de37 = Ya no espera su clave.

# Address: an address is needed.
t3f9c8dd7 = Dirección: se necesita una dirección.

# Address: no spaces.
t1a9d2c69 = Dirección: sin espacios.

# Alias: no spaces.
t240468fd = Alias: sin espacios.

# Port: 1 to 65535.
t48e7bff2 = Puerto: de 1 a 65535.

# User: no spaces.
t7b146164 = Usuario: sin espacios.

# Key: choose a key.
t96503d0f = Clave: elige una clave.

# Keepalive: seconds, 0 to 3600 (0: none).
t868fa0cd = Keepalive: segundos, de 0 a 3600 (0: ninguno).

# Jump: a host cannot jump through itself.
tf5b576a7 = Salto: un servidor no puede saltar a través de sí mismo.

# Forward {forward}: {e}
t575e8c34 = Reenvío { $forward }: { $e }

# the password for {target}
t33a923dd = la contraseña de { $target }

# the passphrase of {path}
t847f4536 = la frase de contraseña de { $path }

# A full-screen program is running: leave it, then try again.
t1dca493f = Hay un programa de pantalla completa en ejecución: sal de él y vuelve a intentarlo.

# iCloud did not send a sign-in back: sign in again.
t74f14cc8 = iCloud no devolvió ningún inicio de sesión: vuelve a iniciar sesión.

# Another device started over at {place}: this phone stopped syncing there. Connect again to join the vault there.
tcf615a6b = Otro dispositivo empezó de nuevo en { $place }: este teléfono dejó de sincronizar allí. Vuelve a conectar para unirte a la bóveda de allí.

# iCloud is not available here.
t7f6937e9 = iCloud no está disponible aquí.

# The vault is locked: open it in Settings, under Vault.
t7c6654d9 = La bóveda está bloqueada: ábrela en Ajustes, en Bóveda.

# A native SSH client for iPhone, iPad, Android, Linux, macOS and Windows.
tbe5acf9e = Un cliente SSH nativo para iPhone, iPad, Android, Linux, macOS y Windows.

# Copied
t8dc21305 = Copiada

# Unlock shellwing
t25d6e4bc = Desbloquear shellwing

# {biometry} or your passcode unlocks it.
t22b7de26 = { $biometry } o tu código lo desbloquean.

# Your passcode unlocks it.
t22c93782 = Tu código lo desbloquea.

# {n} session stays connected underneath. | {n} sessions stay connected underneath.
t8f2f0709 =
    { $n ->
        [one] { $n } sesión sigue conectada debajo.
       *[other] { $n } sesiones siguen conectadas debajo.
    }

# iCloud is restricted on this device.
tbb1215bb = iCloud está restringido en este dispositivo.

# iCloud is not available right now: check that you are signed in, in the Settings app.
t5bc6f50e = iCloud no está disponible ahora: comprueba en la app Ajustes que hayas iniciado sesión.

# This device is not signed in to iCloud: sign in in the Settings app, then try again.
t5e3a886e = Este dispositivo no ha iniciado sesión en iCloud: inicia sesión en la app Ajustes y vuelve a intentarlo.

# No config files yet: files kept in the vault (a kubeconfig, an .npmrc), placed on a host from a session.
t773e80be = Aún no hay archivos de configuración: archivos guardados en la bóveda (un kubeconfig, un .npmrc) que se colocan en un servidor desde una sesión.

# stays
t6210bca9 = se queda

# Placed to stay
t326d488a = Colocado para que se quede

# Placed, it stays when the session ends.
t596dc3ba = Una vez colocado, se queda al terminar la sesión.

# Placed, it is taken away when the session ends.
tcb169849 = Una vez colocado, se quita al terminar la sesión.

# Binary, {size}: kept as it is.
td3506722 = Binario, { $size }: se conserva tal cual.

# Replace from Files…
t910b03ca = Reemplazar desde Archivos…

# Only a text file can be imported here.
t94955dee = Aquí solo se puede importar un archivo de texto.

# Permissions: three digits from 0 to 7, such as 600.
tad710134 = Permisos: tres dígitos del 0 al 7, por ejemplo 600.

# No config files for this host. Keep them in Library › Files.
t31aa06de = No hay archivos de configuración para este servidor. Guárdalos en Biblioteca › Archivos.

# Place a config file
t2bd139bb = Colocar un archivo de configuración

# Replace the one placed until the session ends
t72427900 = Reemplazar el colocado hasta que termine la sesión

# Place it until the session ends
tf442be28 = Colocarlo hasta que termine la sesión

# Replace it until the session ends
t96406163 = Reemplazarlo hasta que termine la sesión

# Cannot place {name}: {error}
t816e11b0 = No se puede colocar { $name }: { $error }

# {name} is at {path} until the session ends.
t10182ed5 = { $name } está en { $path } hasta que termine la sesión.

# {name} is at {path}.
t3b2e2230 = { $name } está en { $path }.

# If the vault syncs, it goes from your other devices too.
t3c800198 = Si la bóveda se sincroniza, también desaparece de tus otros dispositivos.

# The folder and everything in it are deleted on {host}.
t200fdede = La carpeta y todo su contenido se eliminan en { $host }.

# It is deleted on {host}.
td57ed776 = Se elimina en { $host }.

# Upload from Files…
t3efaa7bd = Subir desde Archivos…

# Hidden files
t3f0de492 = Archivos ocultos

# Add
t9dc3aa14 = Añadir

# Make
t486bedcf = Crear

# Download the folder
t1c6b8ca2 = Descargar la carpeta

# Keep in the vault
t08dcb490 = Guardar en la bóveda

# Copy the path
t095d064e = Copiar la ruta

# A name without /, please.
t7055c52a = Un nombre sin /, por favor.

# Making {name}…
t431597d3 = Creando { $name }…

# Renaming…
t87125000 = Cambiando el nombre…

# Deleting {name}…
ta17d02e6 = Eliminando { $name }…

# {name} deleted.
tf36570a5 = Se eliminó { $name }.

# Downloading {name}…
t49917320 = Descargando { $name }…

# Opening {name}…
t24b03450 = Abriendo { $name }…

# Uploading {name}…
t763593ef = Subiendo { $name }…

# Uploading {n} item… | Uploading {n} items…
t4d21b20c =
    { $n ->
        [one] Subiendo { $n } elemento…
       *[other] Subiendo { $n } elementos…
    }

# {name} uploaded.
t0b81da1e = Se subió { $name }.

# {n} item uploaded. | {n} items uploaded.
tbf7cc840 =
    { $n ->
        [one] Se subió { $n } elemento.
       *[other] Se subieron { $n } elementos.
    }

# Keeping {name}…
tbb0f5ffb = Guardando { $name }…

# {name} is in the vault: Library › Files.
t71be4d4c = { $name } está en la bóveda: Biblioteca › Archivos.

# {path} changed on {host} since it was opened.
ta4924204 = { $path } cambió en { $host } desde que se abrió.

# Replace it with this
tf329d9b0 = Reemplazarlo con esto

# Not saved: {error}
t2fe29775 = No se guardó: { $error }

# A host's own theme wins over its group's. Choose the group in a host's editor to put the host in it.
t3ff468c2 = El tema propio de un servidor prevalece sobre el de su grupo. Elige el grupo en el editor de un servidor para incluir ese servidor en él.

# Delete {group}?
t6801beba = ¿Eliminar { $group }?

# Delete {group}? Its {n} host stays, in no group. | Delete {group}? Its {n} hosts stay, in no group.
t8d5eff39 =
    { $n ->
        [one] ¿Eliminar { $group }? Su { $n } servidor se conserva, sin grupo.
       *[other] ¿Eliminar { $group }? Sus { $n } servidores se conservan, sin grupo.
    }

# No color
te96206b1 = Sin color

# as the server says
ta204abe7 = el que indique el servidor

# Alias
t22e1f2f7 = Alias

# Make a key for this host
tfc47113a = Crear una clave para este servidor

# Make a key for {host}
tc4091336 = Crear una clave para { $host }

# {name} is new: the host does not have it yet. Connect once another way (a password), then install it from the session's menu.
t14c6a565 = { $name } es nueva: el servidor aún no la tiene. Conéctate una vez de otro modo (con una contraseña) y luego instálala desde el menú de la sesión.

# Tries the keys in the vault, then asks for a password, like ssh.
t4c5dd8b2 = Prueba las claves de la bóveda y después pide una contraseña, como ssh.

# A key file of another device: this phone signs in with the vault's keys.
t85abc601 = Un archivo de clave de otro dispositivo: este teléfono inicia sesión con las claves de la bóveda.

# Uses the keys in an ssh-agent: a desktop's; a phone has none.
t4b96b415 = Usa las claves de un ssh-agent: el de un equipo de escritorio; un teléfono no tiene ninguno.

# Add a jump
t16c79e2d = Añadir un salto

# Straight to the host. A jump goes through another host first (a bastion).
t31e98c98 = Directo al servidor. Un salto pasa antes por otro servidor (un bastión).

# Favorite: listed first
t7bd2a9c8 = Favorito: aparece primero

# Keep the shell on the host (tmux)
ta3e2fb16 = Mantener la shell en el servidor (tmux)

# In tmux, a connection made again finds the same shell, its programs still running: the phone may lose it in the background. tmux has to be on the host; without it, the shell is as usual.
t6b4d9cba = Con tmux, al volver a conectar se encuentra la misma shell, con sus programas aún en marcha: el teléfono puede perder la conexión en segundo plano. tmux tiene que estar en el servidor; sin él, la shell es la de siempre.

# Host keys
t2f5a3205 = Claves del servidor

# As in Settings
t46210079 = Como en Ajustes

# Accept new ones
tc99d0b88 = Aceptar nuevas

# Known ones only
t2234971d = Solo las conocidas

# Keepalive (s)
t13e524f5 = Keepalive (s)

# as in Settings
tf8e77e19 = como en Ajustes

# Another session
t4d6f66b8 = Otra sesión

# Edit {name}
t4688b082 = Editar { $name }

# Waiting for somebody who manages it to give you its key.
t42b71640 = Esperando a que alguien que la administra te dé su clave.

# Add a host
t38d39c8f = Añadir un servidor

# A collection has a new key
t0dc9c1a6 = Una colección tiene una clave nueva

# Somebody lost access to {name}: its key is replaced. Change what they could read: they are listed above your hosts.
t4672bd05 = Alguien perdió el acceso a { $name }: su clave se ha reemplazado. Cambia lo que podía leer: aparece en una lista encima de tus servidores.

# Add one with +, or sync the hosts of your other devices.
tceb03600 = Añade uno con +, o sincroniza los servidores de tus otros dispositivos.

# Give
t1978793c = Dar

# Give the key to {name}?
t51bb693b = ¿Dar la clave a { $name }?

# Permission
t9bc44a22 = Permiso

# Access saved. Anybody newly granted waits for the key: give it from the key button.
tffdfd275 = Acceso guardado. Quien acaba de recibir acceso espera la clave: dásela desde el botón de la clave.

# Access saved.
t59c55f0a = Acceso guardado.

# The connection was lost: the shell it opened again is a new one, and what ran in the old one has stopped.
tdd6ae665 = Se perdió la conexión: la shell que se abrió otra vez es nueva, y lo que corría en la anterior se ha detenido.

# Turn it on for this host
tc65b7761 = Activarlo para este servidor

# On {host}, with its package manager:
t835c083f = En { $host }, con su gestor de paquetes:

# On the host, as its system installs it:
t8201e0c7 = En el servidor, según como lo instala su sistema:

# Type it into the shell
t6e43a7cd = Escribirlo en la shell

# Type the first one into the shell
ta492c163 = Escribir el primero en la shell

# Typed into the shell: press Enter to run it.
td263f566 = Escrito en la shell: pulsa Enter para ejecutarlo.

# Install tmux
tb7e0554e = Instalar tmux

# Or another program
tffd505cb = U otro programa

# Put its command in the host's Run after connecting.
t90547ea2 = Pone su comando en «Ejecutar al conectar» del servidor.

# Don't suggest it for this host
t7fbbe969 = No sugerirlo para este servidor

# From the next connection, {host} opens in tmux.
t79539125 = Desde la próxima conexión, { $host } se abre en tmux.

# the Keychain said {status}
tc1738579 = el Llavero respondió { $status }

# Envs
tf645a165 = Entornos

# Part
te3596034 = Sección

# Library
ta8532270 = Biblioteca

# No snippets yet. Make one with +, or sync those of your other devices.
tf81b77f9 = Aún no hay fragmentos. Crea uno con +, o sincroniza los de tus otros dispositivos.

# No snippets for this host.
tbf3767c5 = No hay fragmentos para este servidor.

# Browse the snippet library
t63787b2e = Explorar la biblioteca de fragmentos

# Filter snippets
tbb9b10c7 = Filtrar fragmentos

# Offered
t2bd643c4 = Disponible

# Everywhere
t327a596f = En todas partes

# Group: {group}
t0d904ce9 = Grupo: { $group }

# Host: {host}
t3fb3f6b3 = Servidor: { $host }

# Press Enter after it
te4ce8331 = Pulsar Enter después

# Command
tc67c8f52 = Comando

# {{name}} asks for a value when it runs; {{host}}, {{user}} and {{address}} come from the session.
td02256f4 = {"{{"}name{"}}"} pide un valor al ejecutarse; {"{{"}host{"}}"}, {"{{"}user{"}}"} y {"{{"}address{"}}"} vienen de la sesión.

# Runs with
te90c2175 = Se ejecuta con

# Their variables are given to it alone, in a subshell, without showing their values.
t4ef64333 = Sus variables se le dan solo a él, en una subshell, sin mostrar sus valores.

# No environments yet: variables kept in the vault, loaded into a session's shell without showing their values.
tbcdba796 = Aún no hay entornos: variables guardadas en la bóveda, que se cargan en la shell de una sesión sin mostrar sus valores.

# Hide values
tab6d76ed = Ocultar valores

# Show values
t68f568ba = Mostrar valores

# NAME=value, a line. A name with nothing after = keeps the value it has.
tae47acf2 = NAME=value, uno por línea. Un nombre sin nada después de = conserva el valor que tiene.

# Values shown hide again after a minute, or when you leave the app.
t9608e14a = Los valores mostrados se ocultan de nuevo al cabo de un minuto, o al salir de la app.

# Not shown, of several lines: {names}. The desktop shows them.
tf0ef55de = No se muestran, por tener varias líneas: { $names }. La app de escritorio los muestra.

# Show the values of {name}
t02678451 = Mostrar los valores de { $name }

# No notes yet.
t4be168d5 = Aún no hay notas.

# Untitled
t2e35a678 = Sin título

# this host
t4b4cbe3d = este servidor

# Delete this note?
t9d3e3253 = ¿Eliminar esta nota?

# Filter notes
tde67183a = Filtrar notas

# Markdown
tf651116c = Markdown

# Show a sensitive note
t905684dd = Mostrar una nota confidencial

# For hosts…
t4d6ecc3d = Para servidores…

# Insert an image…
t2d3653b2 = Insertar una imagen…

# Note
t1440c15d = Nota

# That image cannot be read.
tc5fceb9b = No se puede leer esa imagen.

# For hosts
t350fa483 = Para servidores

# Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your Mac counts here too.
t19519013 = Se paga con tu cuenta de Apple y se renueva hasta que la canceles en la App Store. Plus comprado en tu Mac también cuenta aquí.

# Bold
t45768d96 = Negrita

# Italic
t8db0c08d = Cursiva

# Strikethrough
t2504f1e4 = Tachado

# Code
t795db914 = Código

# Link
t8e08e589 = Enlace

# Heading
tfc3003b5 = Encabezado

# Table
td70ceb7f = Tabla

# Outdent
ta6a77b16 = Reducir sangría

# Indent
t5f8d60db = Aumentar sangría

# Undo
t71fd4acf = Deshacer

# Redo
t7412e5e9 = Rehacer

# Hide the keyboard
t5cadc433 = Ocultar el teclado

# Not done
t0f88a146 = Sin hacer

# Image
t590ca79a = Imagen

# Tip
t1d97162a = Consejo

# Important
tc93c9dc5 = Importante

# Warning
t37c4fc8f = Advertencia

# Caution
tec06ed06 = Precaución

# No sessions open
t483ac645 = No hay sesiones abiertas

# Open one from Hosts.
t7a72807e = Abre una desde Servidores.

# Sessions
tb69a8aec = Sesiones

# Connect again
t05dc6981 = Conectar otra vez

# {n} minute | {n} minutes
tf77c9aaa =
    { $n ->
        [one] { $n } minuto
       *[other] { $n } minutos
    }

# Lock
t71b42d62 = Bloqueo

# When shellwing starts, and after this long in the background, it hides until {biometry} or your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
taaa2c58c = Al iniciarse shellwing, y tras este tiempo en segundo plano, se oculta hasta que { $biometry } o tu código confirmen que eres tú. Una protección ligera para un teléfono que quedó sin bloquear: las sesiones siguen debajo.

# When shellwing starts, and after this long in the background, it hides until your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
t5b7bea20 = Al iniciarse shellwing, y tras este tiempo en segundo plano, se oculta hasta que tu código confirme que eres tú. Una protección ligera para un teléfono que quedó sin bloquear: las sesiones siguen debajo.

# This phone has no passcode, so nothing could ask that it is you.
td366e372 = Este teléfono no tiene código, así que nada podría pedirte que confirmes que eres tú.

# As the phone
t8ad2f046 = Como el teléfono

# Text size
t2c041143 = Tamaño del texto

# History
t7d96597f = Historial

# Sessions opened after a change take it. A pinch on the terminal sizes its text too; the size is this phone's own.
tde3581cd = Las sesiones abiertas tras un cambio lo aplican. Pellizcar la terminal también cambia el tamaño del texto; el tamaño es propio de este teléfono.

# New host keys
t48a98987 = Claves de servidor nuevas

# Accept them
t2dd33559 = Aceptarlas

# Refuse them
t2483aa25 = Rechazarlas

# Every {n} second | Every {n} seconds
t0877f108 =
    { $n ->
        [one] Cada { $n } segundo
       *[other] Cada { $n } segundos
    }

# Connections
t25db363e = Conexiones

# A host's own, in its editor, wins. A key that changed is always refused: forget the host in Known hosts to accept its new one.
t25360db5 = Prevalece el ajuste propio de un servidor, en su editor. Una clave que cambió siempre se rechaza: olvida el servidor en Servidores conocidos para aceptar la nueva.

# iOS stops an app soon after it leaves the screen, and its connections with it. Reconnect makes a lost one again by itself, waiting longer each time, and at once when you come back; a host's shell kept in tmux (in its editor) is found as it was.
t8012e2b7 = iOS detiene una app poco después de que sale de la pantalla, y con ella sus conexiones. «Reconectar» vuelve a abrir sola una conexión perdida, esperando más cada vez, y en el acto cuando vuelves; la shell de un servidor mantenida en tmux (en el editor del servidor) se encuentra como estaba.

# SSH keys
t7e7cad2b = Claves SSH

# Saved passwords
tcdae5fca = Contraseñas guardadas

# The vault is opening…
t12986dd4 = La bóveda se está abriendo…

# Passwords and keys, encrypted on this phone; its key is in the iOS Keychain, on this phone only.
t8cae68cf = Contraseñas y claves, cifradas en este teléfono; su clave está en el Llavero de iOS, solo en este teléfono.

# Configuration
t1a5ee459 = Configuración

# hosts.toml, in the app's own folder
tcdaeae19 = hosts.toml, en la carpeta propia de la app

# Problem
t448c5c7c = Problema

# No host keys known yet: a host's is kept the first time you connect.
ta5bda1d5 = Aún no hay claves de servidor conocidas: la de un servidor se guarda la primera vez que te conectas.

# A hashed name
t97c138ac = Un nombre con hash

# Forget the key of {host}?
t25034152 = ¿Olvidar la clave de { $host }?

# It is shown to check again the next time you connect.
t51c13890 = Se te mostrará para comprobarla la próxima vez que te conectes.

# Filter by name
tbcb12ca7 = Filtrar por nombre

# {n} snippet added: run it from a session's Snippets key. | {n} snippets added: run them from a session's Snippets key.
tcc9793a7 =
    { $n ->
        [one] { $n } fragmento añadido: ejecútalo desde la tecla Fragmentos de una sesión.
       *[other] { $n } fragmentos añadidos: ejecútalos desde la tecla Fragmentos de una sesión.
    }

# Asked when it runs: {names}. Once added, it is yours to edit.
t2b67b8d3 = Se pregunta al ejecutarlo: { $names }. Una vez añadido, es tuyo y puedes editarlo.

# None yet: add one in Library › Envs.
te4d214e4 = Ninguno todavía: añade uno en Biblioteca › Entornos.

# Picked
t71962a99 = Marcado

# shellwing may not use that folder.
t39f14b58 = shellwing no tiene permiso para usar esa carpeta.

# This phone syncs there now. The recovery key opens the vault on your other devices: write it down.
t237ca793 = Este teléfono ya sincroniza allí. La clave de recuperación abre la bóveda en tus otros dispositivos: anótala.

# Place
t9ad2489c = Lugar

# Last synced
t2d4f851d = Última sincronización

# not yet
t6d9d33dc = aún no

# End-to-end encrypted: the place holds only what the vault's key opens. It syncs every minute while shellwing is open, and when something changes.
tac696b8b = Cifrado de extremo a extremo: el lugar solo guarda lo que abre la clave de la bóveda. Se sincroniza cada minuto mientras shellwing está abierto, y cuando algo cambia.

# {device} asks to join
tf44b389c = { $device } pide unirse

# Approve only if it shows {code}. It gets everything the vault holds: passwords, keys, snippets and hosts.
t329319cf = Aprueba solo si muestra { $code }. Recibe todo lo que guarda la bóveda: contraseñas, claves, fragmentos y servidores.

# Devices asking
t49658daf = Dispositivos que piden unirse

# Stop syncing on this phone?
t7ca0b094 = ¿Dejar de sincronizar en este teléfono?

# The vault stays here, and the copy at the place stays for your other devices.
t7b47ff6d = La bóveda se queda aquí, y la copia del lugar se queda para tus otros dispositivos.

# Waiting for a device that syncs there…
tb119de8b = Esperando un dispositivo que sincroniza allí…

# Open shellwing on it: it asks whether to let this phone in.
t5b4d0d2f = Abre shellwing en él: preguntará si dejar entrar a este teléfono.

# {device} answered
t89d183da = { $device } respondió

# Approve on {device} if it shows the same code.
tbc9bc44d = Aprueba en { $device } si muestra el mismo código.

# Joined: this phone syncs there now.
tfb82a94e = Unido: este teléfono ya sincroniza allí.

# Where
t91dad0f8 = Dónde

# Password or app password
t9cc53273 = Contraseña o contraseña de aplicación

# Endpoint: https://s3.eu-west-1.amazonaws.com
t9deef30d = Endpoint: https://s3.eu-west-1.amazonaws.com

# Region (empty: auto)
t6689bdf6 = Región (vacío: automática)

# Folder in the bucket (optional)
t7c04f452 = Carpeta en el bucket (opcional)

# Choose another folder…
tcba15eff = Elegir otra carpeta…

# Sync the vault
tff5adbd9 = Sincronizar la bóveda

# Another device's vault is there. Join it to get its hosts, keys, passwords and snippets on this phone.
tfd5abd9b = Ahí hay una bóveda de otro dispositivo. Únete a ella para tener sus servidores, claves, contraseñas y fragmentos en este teléfono.

# Pair with a device that syncs there
tb3c83579 = Emparejar con un dispositivo que sincroniza allí

# Join
t30025399 = Unirse

# XXXX-XXXX-…, 13 groups of 4
t1d59283c = XXXX-XXXX-…, 13 grupos de 4

# Join with the recovery key
t20a260d4 = Unirse con la clave de recuperación

# The passphrase set on the other device
t71d27652 = La frase de contraseña definida en el otro dispositivo

# Join with the passphrase
t97bef16c = Unirse con la frase de contraseña

# To start over instead
tbeb79b84 = Para empezar de nuevo

# shellwing did not start.
td364ab30 = shellwing no se inició.

# shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. On Windows, Linux and Android, use Google Drive.
t0b506582 = Un almacenamiento propio de shellwing en tu iCloud: tus Mac, iPhone y iPad con el mismo Apple ID se sincronizan allí. shellwing no ve nada más de tu iCloud, y lo que guarda allí está cifrado. En Windows, Linux y Android, usa Google Drive.

# A hidden folder of shellwing's own in your Google account's Drive: every device signs in with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t6ffb5a15 = Una carpeta oculta propia de shellwing en el Drive de tu cuenta de Google: cada dispositivo inicia sesión con la misma cuenta. shellwing no ve nada más de tu Drive, y lo que guarda allí está cifrado.

# A folder another device syncs in too, such as shellwing's in iCloud Drive.
t679b365b = Una carpeta en la que también sincroniza otro dispositivo, como la de shellwing en iCloud Drive.

# A private repository on GitHub, GitLab, Gitea or your own server, by its https:// address, with a token that may push there (on GitHub, a fine-grained token with Contents: read and write). Each change is a commit. The token is kept in this phone's vault.
t9526bd07 = Un repositorio privado en GitHub, GitLab, Gitea o tu propio servidor, por su dirección https://, con un token que pueda hacer push allí (en GitHub, un token de grano fino con Contents: lectura y escritura). Cada cambio es un commit. El token se guarda en la bóveda de este teléfono.

# The password is kept in this phone's vault, never in the place.
t76c422df = La contraseña se guarda en la bóveda de este teléfono, nunca en el lugar.

# Column {n}
tb3578e13 = Columna { $n }

# Row {n}
tf0d5ffc7 = Fila { $n }

# Load an environment
tfd1fc961 = Cargar un entorno

# Keep it there
t3cd7dd37 = Dejarlo ahí

# Take it away now
te025e6eb = Quitarlo ahora

# {name}, placed until the session ends
t7fad2b94 = { $name }, colocado hasta que termine la sesión

# Unload {name}
t4f418d0b = Descargar { $name }

# {path} stays when the session ends.
t3ef97d99 = { $path } se queda al terminar la sesión.

# {path} taken away.
tb65f4b23 = Se quitó { $path }.

# Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this device: allow it only if you trust them.
t5e57676a = Conectado sin lo que piden estos servidores de la colección de una organización. Lo define quien puede editar la colección y actúa en este dispositivo: permítelo solo si confías en esas personas.

# Save {offer} in the vault? It is tried first next time.
t3fd5ca20 = ¿Guardar { $offer } en la bóveda? Se probará primero la próxima vez.

# Files (SFTP)…
tf423ea3c = Archivos (SFTP)…

# Load an environment…
t8b267127 = Cargar un entorno…

# Notes…
te20662aa = Notas…

# Place a config file…
tdc9941e5 = Colocar un archivo de configuración…

# Install a key on this host…
te5f3e2ad = Instalar una clave en este servidor…

# Left
t92773890 = Izquierda

# Up
t42f35940 = Arriba

# Down
ta4995035 = Abajo

# Right
t1e9e9f85 = Derecha

# Show the keyboard
t6884a1b4 = Mostrar el teclado

# Keys in the vault
t9c92000f = Claves en la bóveda

# Make an Ed25519 key and install it
t1913ae2f = Crear una clave Ed25519 e instalarla

# A new key
t93b96abd = Una clave nueva

# Kept in the vault, encrypted; only its public line goes to {host}.
teb44b03c = Se guarda en la bóveda, cifrada; solo su línea pública va a { $host }.

# Install a key
td8f1fd20 = Instalar una clave

# {name} is on {host}: it signs in from now on.
tcc1f38f4 = { $name } está en { $host }: desde ahora inicia sesión con ella.

# {name} was on {host} already.
t1b42e91e = { $name } ya estaba en { $host }.

# Its passphrase opens it, or its recovery key (13 groups of four).
td54cf94c = La abre su frase de contraseña o su clave de recuperación (13 grupos de cuatro).

# No keys yet. Make one, then install it on a host from a session's menu: it signs in from then on, without a password.
td823bccd = Aún no hay claves. Crea una y luego instálala en un servidor desde el menú de una sesión: desde entonces inicia sesión sin contraseña.

# Share
t4f856dd8 = Compartir

# Hosts that sign in with it need another way in.
te6d5f68b = Los servidores que inician sesión con ella necesitarán otra forma de entrar.

# Make a key
ta2572fcb = Crear una clave

# A new Ed25519 key
t97812638 = Una clave Ed25519 nueva

# Kept in the vault, encrypted, with your other secrets.
t698b5927 = Se guarda en la bóveda, cifrada, con tus otros secretos.

# Nothing saved yet. When a password typed in a session works, shellwing offers to keep it.
t8e21fd8c = Aún no hay nada guardado. Cuando una contraseña escrita en una sesión funciona, shellwing ofrece guardarla.

# A key's passphrase
tdf0a144f = La frase de contraseña de una clave

# Forget {name}?
t5b101fa2 = ¿Olvidar { $name }?

# It is asked for again next time.
t736fd9ad = Se volverá a pedir la próxima vez.

# Write it down and keep it apart from this phone. It opens the vault where nothing else can.
t91c53986 = Anótala y guárdala lejos de este teléfono. Abre la bóveda donde nada más puede.

# Show the vault's recovery key
t45dffa07 = Mostrar la clave de recuperación de la bóveda

# Not confirmed: the key stays hidden.
t899a4de3 = No confirmado: la clave sigue oculta.

# shellwing was not allowed its folder in Google Drive: sign in again and leave its box ticked
t795937df = shellwing no tiene permiso para usar su carpeta en Google Drive: vuelve a iniciar sesión y deja marcada su casilla

# Google did not give a token: {e}
t3897e44e = Google no dio un token: { $e }

# Google wants you to sign in again: Settings › Sync
tdc03152b = Google quiere que vuelvas a iniciar sesión: Ajustes › Sincronización

# {n} session open | {n} sessions open
t113905d0 =
    { $n ->
        [one] { $n } sesión abierta
       *[other] { $n } sesiones abiertas
    }

# Close all
td20a2320 = Cerrar todas

# Your fingerprint, face or screen lock unlocks it.
t218f9703 = Tu huella, tu cara o el bloqueo de pantalla lo desbloquean.

# Keep sessions connected
t0bc12e52 = Mantener las sesiones conectadas

# While a session is open, a notification shows it and Android keeps it connected.
t1bfce276 = Mientras haya una sesión abierta, una notificación la muestra y Android la mantiene conectada.

# Battery use
taa2fc90d = Uso de batería

# Unrestricted: Android leaves the sessions alone.
tbc0972ef = Sin restricciones: Android deja las sesiones en paz.

# Optimized: Android may close the sessions in the background. Tap to allow unrestricted use.
tfabc103e = Optimizado: Android puede cerrar las sesiones en segundo plano. Toca para permitir el uso sin restricciones.

# Choose the place your other devices sync with. Another place starts a vault of its own there, which they do not see.
te5bb2bfe = Elige el lugar con el que se sincronizan tus otros dispositivos. Otro lugar crea allí una bóveda propia, que ellos no ven.

# A folder another app keeps in step with your other devices, such as Syncthing or Nextcloud: shellwing keeps its files in a shellwing folder in it, encrypted.
tc61cfef5 = Una carpeta que otra app mantiene al día con tus otros dispositivos, como Syncthing o Nextcloud: shellwing guarda sus archivos en una carpeta shellwing dentro, cifrados.

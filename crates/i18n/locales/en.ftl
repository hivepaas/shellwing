# shellwing's English, from the code (scripts/i18n.py update writes it:
# do not edit). The source for translations.

te769830e = shellwing saves the files you download from your hosts in this folder.
t546d19d2 = Allow
t2b53b71c = unknown client
t33a24392 = over stdio
tca59252d = over HTTP
t5601443e =
    { $n ->
        [one] { $n } call refused: no token, or one not known
       *[other] { $n } calls refused: no token, or one not known
    }
tea390748 = token not known
t49268f5c = waiting for you
t147eb74c = running
tf83c441d = exit 0
te0c7c2fc = exit { $code }
t450a0cd5 = ended by a signal
tf05d1c4a = did not run
t6ee2f34e = stopped
t7962a4e6 = may still run on its host
t2fd484b3 = refused by you
t75afe364 = All
te8233afc = Waiting for you
t452925ec = Running
t5579c3d4 = Failed
td29d28d8 = No AI client has run a command yet.
ta7006e9a = Nothing here.
tddf9c9cc = Stop all AI
te9de4c17 = { $size } of { $most } MB kept on this computer
t63890d31 = Show in folder
t725be072 = Clear…
t80bab37b = Clear activity
t35afca3b = Cancel
t1d96272a = Clear AI activity?
t812504dc = The commands AI ran and what they printed go, from this computer too. Those running or waiting for you stay.
tc55cf2fb = { $place } · from { $from } to { $to }
ta15d479a = A client called shellwing with no token, or with one shellwing does not know: most often a client removed in Settings › AI whose config still has its old token, or a session started before its client was added again. Copy the client's config into it again and start it again, or take shellwing out of its config. Refused calls are kept here once a minute at most.
tafbed557 = { $client } · { $host } · started { $when } · { $job }
t6e8860fa = The snippet { $name }
t8595135e = { $client } wants to reach { $host }, and { $shows } shows a host key not in known_hosts. Trust it only if it is that host's key, as its owner gave it to you: it is kept in known_hosts, and what waits for it goes on.
taeedb0b4 = { $client } wants to read your pane on { $host }: the text programs printed, and what you typed at the prompt. Allowed, it may read it for { $n } minutes; it types nothing.
tb61899bb = { $client } wants to run this on { $host } with sudo's password. It waits for you every time: type the password, which { $client } never sees.
tccc5ba87 = { $client } suggests this snippet for { $host }. It waits for you: where risky ones wait, every snippet suggested does. Added, it is typed without Enter, for you to read before it runs.
tf83dfd33 = { $client } wants to add this to the notes about { $host }. It waits for you: where risky ones wait, every addition to a note does.
tc50e2e47 = { $client } wants to run this snippet on { $host }, with the environments { $envs }. It waits for you every time: their values go in, though { $client } never sees them, and what it prints goes back.
t67420739 = { $client } wants to run this snippet on { $host }. It waits for you every time: it is typed without Enter, to be read first.
tadb87f1e = { $client } wants to copy this between this computer and { $host }. It waits for you: where risky ones wait, every copy does.
t2b63bd77 = { $client } wants to write this on { $host }. It waits for you: where risky ones wait, every write does.
t4a3d83a5 = { $client } wants to run this on { $host }. It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
t2a306810 = { $client } wants to run this on { $host }. It waits for you: its grant asks for every command.
t85e6d49e = { $client } wants to run this on { $host }. It waits for you: it has { $words }, from the risky list.
tc457169b = Trust and go on
tbea0b112 = Refuse it
t6cac0f01 = Add it
t4f9d0788 =
    { $n ->
        [one] Remember it for { $n } minute
       *[other] Remember it for { $n } minutes
    }
t72430853 = Run it
ta3f63985 = Use the saved password
t6bdfbaf4 = Allow for 15 minutes
t2efebee7 = Run it, and this command again this session
t4b7f7705 = Stop
t64749f61 = Copy output
t97b6d512 = connected over stdio and HTTP
td155a9e6 = connected over HTTP
tbe5f3c4f = connected over stdio
tafc1b3da = Not connected yet: Claude Code reads its MCP servers when a session starts. Start a new session, or run /mcp in an open one and reconnect shellwing.
t46c09cc3 = Not connected yet: a client reads its MCP servers when it starts. Start it again once this config is in.
t2551707a = Not connected yet: { $client } reads its MCP servers when it starts. Start it again once this config is in.
t314ece69 = Add this to { $file }:
tca9c40e7 = Add this to { $file }, then press refresh in Customize › MCPs:
t2a18fdaf = Run this once in a terminal:
td57f67eb = In Claude Desktop, Settings › Developer › Edit Config, add this to claude_desktop_config.json:
t0ff991db = In Cline, MCP Servers › Configure, add this to cline_mcp_settings.json:
td4ff0be4 = A client that starts its MCP server itself, over stdio:
t5f0eb008 = A client that takes an MCP server's address, over Streamable HTTP:
tb0328ba4 = Port { $port } is used by another shellwing (its config: { $config }): AI clients cannot reach this one over HTTP.
t82d31e03 = Port { $port } is used by another program: AI clients cannot reach shellwing over HTTP.
t559ddcef = AI clients cannot reach shellwing over HTTP, on port { $port }: { $why }
t77cb7aab = Run freely
t1bfe0ae2 = Commands run at once. Each is kept in AI activity, as it runs.
td43721d0 = Ask for risky ones
t846e6005 = A command with words from the list below waits for you; the rest run.
t26ab736e = Ask every time
tdcef213b = Each command waits until you allow it, or allow it for the session.
t5f515591 = Find a host
t1678b953 = A command with these words waits
teae21d5e = Try a command: sudo rm -f -r /srv/old
t285839dd = Local folders
tffc89e05 = none: it copies no file to or from this computer
t85f0d8d4 = Add folder…
tf5add2cf = Let the AI client use this folder
ta302119f = AI clients
t6c56bef3 = Agents that reach your hosts through shellwing, over MCP. They never see a key, a password or a passphrase: shellwing signs in for them.
td53111fb = Add client
t278d359e = Which client?
t6815a21c = No client yet: Add client lets one in.
t4a145d1b = token …{ $end }
t7717ce5b = its config changed: copy it again
t0a1997cb = paused
ta3577b28 = last seen { $when }
tb83f675d = not connected
t454d1d8a = Resume
t44f9bf2d = Pause
t6a12e0e7 = Config
t21a5901d = Remove
t00a3399a = Pause stops a client for now, and keeps its token and the hosts given it. Remove takes its token back.
t9375386f = (the token shown when it was added)
t09ea4ff9 = Connection
t382762d3 = Started by the client (stdio)
t18e68d3c = Over HTTP, shellwing has to be open when the client starts: if it is not, the client has no shellwing tools until it reconnects. Started by the client (stdio), it always has them, and is told to open shellwing.
t4fd418c8 = The HTTP endpoint is off: no client reaches it until it is on.
t931c2d84 = Turn it on
t658f3664 = Copy
t6ebf1609 = The token shows this once: shellwing keeps only its hash. Remove takes it back.
tf69e6847 = The token is not kept, only its hash: to see one again, remove the client and add it again.
td11f0ae6 = Listening at { $url }
ta723113b = Off: AI clients reach shellwing over stdio only.
t73727cef = Starting…
t47bbeda2 = HTTP endpoint
tedf80962 = For a client that takes a URL, or that runs where shellwing cannot be started (WSL, a container): MCP over HTTP, at this computer's 127.0.0.1. Each client still needs its token.
t0dc6b4aa = Off
t60e47df0 = On
t213e90fa = Try again
t2f3ad9d6 = Use another port
te2c53cc6 = Port
t1e77da81 = Use it
tfd235465 = A port from 1024 to 65535.
t0658f1b7 = On a computer shared with others, use stdio: any program here can reach a port, while only you can open stdio's socket.
ta354086e = Port { $port } is in use: it was not kept.
t6f4267ba = { $given } of { $most } hosts on Free
t1ef9da69 = Hosts given
t396f69c1 = A client reaches only these. Its commands run in the background, on a connection of their own, and each is kept in AI activity.
t07e2f764 = AI activity
tb3911aec = Take every one back
t30b956e9 = Give hosts…
t654696aa = No host is given to an AI client.
t2489674e =
    { $n ->
        [one] { $n } host
       *[other] { $n } hosts
    }
t7fb84985 =
    { $n ->
        [one] { $n } paused
       *[other] { $n } paused
    }
te9192f58 = Client paused
t4a2d0a34 = Take all back
t04874b67 = in the background
t6bca7a6e = through a tab
te3f10929 = reads files
t0a7257de = writes files
tf5190423 = reads notes
tc82ac79b = adds to notes
ta3eb0945 = uses snippets
t938960ff = while shellwing stays open
tba10b16b = until taken back
t1a30bf3b = ended
t955674cd = for { $n } min more
tde281feb = Paused
t0650c681 = Take back
tc2447199 = Clear group
t6af21072 = Select all
t0912be5e = given already
t99637c8e = No host chosen yet.
tf9b0b9a0 =
    { $n ->
        [one] { $n } host chosen
       *[other] { $n } hosts chosen
    }
t04a57fc2 = Clear
t3825b051 = Keep the time left: { $n } min
taacfb8db = Until I take it back
tdb1d179f = While shellwing stays open
t0c43fb4a = 1 hour
t63affd14 = 8 hours
t4d2d5d68 = Save
te96c4c6e = Give access
t58ec7fe6 =
    { $n ->
        [one] Give access to { $n } host
       *[other] Give access to { $n } hosts
    }
tcf9aefb4 = Hosts
t41f59644 = To
t0f7e1b30 = For
t644e442d = How
t206da987 = In the background
t4353fb5e = On a connection of its own, with no tab. Each command and its output are in AI activity.
tfe61838e = Through a tab
ta797f7de = Typed into a tab to the host, in its shell, where you see it; a tab opens if none is. A password the host asks for there is yours to type.
t5c846351 = It may
t65b79874 = Run commands
tef4e221a = and see what they print
te1736866 = Read files
tf3b3e2e7 = list folders and read files, over SFTP
tc9796e43 = Write files
t2d9c8c34 = over SFTP; where risky ones wait, every write waits for you
t199095f4 = Read notes
t422cccaf = the notes about the host, but never a sensitive one
tb80fd9c4 = Add to notes
tb972781e = a new note about the host, or more at the end of one; never changes what is there
t7dbb24e6 = Use snippets
t7b7c08af = list the snippets offered for the host, and run one where it may run commands
t971550f3 = Commands
tbe5d1d91 = Given to { $client } already: { $hosts }. Giving them again replaces what they had; to change one alone, click it under Hosts given.
t37801a34 = It never sees a key, a password or a passphrase: a host that would ask for one is refused, and one whose key is not known yet waits for you to trust it. A host's output can carry words meant to steer an agent: give hosts to one you trust with them.
td4cda0c4 = { $given } of { $most } hosts on Free: take one back, or get Plus to give AI as many as you like.
t006ab0a3 = Subscribe
tafc5ca81 = Buy Plus
tc94fc353 = When AI runs a command
t608375b2 = For hosts given from now on; each can be set apart in the table above. Every command is kept in AI activity, whichever this is.
te371b0dd = Risky: a command with any of these, a line each, waits for you
tcc58d242 = The usual list
t99899f7d = Lines of the usual list this one does not have: a click puts one in where the cursor is in the list, or at its end.
t2ad0d606 = Add them
t3bec247c = It runs at once where risky ones wait: no line of the list is in it.
t8810b528 = It waits for you: shellwing cannot tell what it runs, its program coming from a variable, another command or a pipe.
tf2b709df = It waits for you: it has { $words }, from the risky list.
tc60b799b = Kept on this computer, as plain text, in parts of { $part } MB: what each command printed, its first 64 KB. When they are more than this, the oldest part goes. AI activity shows the last 1000, and clears them all.
t4a3240e4 = At least { $least } MB: { $mb } MB is kept until then.
t056c2757 = sudo's password
t1f477160 = An agent's command that needs sudo's password waits for you to type it, every time; it never sees it. Allowed, it may be kept for that agent on that host this long, at most { $most } minutes; 0: never kept.
tadbcc5ee = minutes
t7c69953e = unlock its windows
t31ace1f1 = Confirm it is you to unlock shellwing.
t87f62cb7 = Checking…
t1db04c44 = Not confirmed: shellwing stays locked.
t06b4bdb7 = That is not the password.
t0a90c137 = Cannot confirm it is you: { $e }
tfe68d2e0 = Windows Hello or your Windows password unlocks it.
tdd855245 = Touch ID or your Mac's password unlocks it.
t8eeb5228 = Your login password unlocks it.
t9c799975 = Unlock
t8857c967 = Quit shellwing
t665c7b6c = shellwing is locked
t2348e42c = Your login password
tf4ae07e3 = shellwing is locked: unlock it in its main window.
t26a3e825 = { $what } is not in the App Store's shellwing.
t3c0a6ff9 = The local terminal
t29cc3b47 = Daylight
tfea8bfd9 = Paper
t6d3b9d7c = Soft gray
tdc2a9fd1 = High contrast
td071b28c = Mist
t5152348d = Sage
t40f6ad0e = Lavender
t3e40cd83 = Sand
t44655688 = Dusk
te9330778 = Neutral
tcc5f9dad = Graphite
tfc321421 = Midnight
t9637e38e = Slate
t35691dd9 = Dim
t372a2e54 = Deep sea
t77f4d515 = Espresso
t953ca480 = Forest
t1d8d478b = Plum
t62769e5b = An edit of { $remote } was not written back to the server; the file is kept as { $path }.
td8a345bd =
    { $n ->
        [one] { $n } edited file was not written back to the server; it is kept in Downloads: { $files }.
       *[other] { $n } edited files were not written back to the server; they are kept in Downloads: { $files }.
    }
tbf2a5d3a = no editor command
t6256b3da = no text editor found
t0fe07306 = Name
tc85117e2 = The connection ended.
t424caf2a = The connection ended while writing back.
tc9ec8929 = Not connected.
t4d82727e = Cannot make a folder to edit in: { $err }
t91cdab0c = the text editor
tc39185d1 = Cannot start { $who }: { $e }
t8345869d = Not connected: written back once it is.
t6b172035 = Not written back: { $e }
t33407575 = Cannot move it to Downloads: { $e }
t1adcdad0 = not written back to the server: discard your changes?
t185c4e41 = opening…
tcf8122af = in the editor; each save is written back
t4a0a44e2 = written back at { $t }
ta2088cca = writing back…
tf8056821 = changed on the server since you opened it
tbc889b90 = not on the server; moved to Downloads as { $name }
t538b10e9 = Open
t1e706c21 = Discard
t3052af2e = Keep in Downloads
t29742e5c = Show
t78ff0e92 = Overwrite
t8036af59 = Retry
t826f7f7c = Upload
t74196840 = Not deleted: { $err }
td8d39fb8 = Edit in text editor
te44cd57b = Edit in { $editor }
t5ef80ec5 = Open with default app
t6964bb19 = Download
t955e4fd1 = Download As…
t4f4860f1 = New folder…
tb19d9b38 = Upload…
t0815aad4 = Refresh
tf165cb2b = Copy path
t8628af0d = Rename…
t2fed07aa = Delete…
t0ddb0669 = link
td8a3a0d4 = { $percent }% · { $rate }/s
t1a0ebe8f = starting…
te2f6c72d = already there
t8b725bc7 = Merge
te4d54f63 = Replace
tc197c7e2 = Skip
t38ca2d3b = done · { $size }
te71d1b30 = Files
t52f50eae = Home
t1926d127 = New folder
t2a3708da = Rename { $old }
t9abaa44e = Enter to save · Esc to cancel
t219d4be7 = Delete the folder { $name } and everything in it?
t4397aaa4 = Delete { $name }?
t5797ea6a = Delete
t6c4d75a4 = Opening SFTP…
tc4e2f181 = Loading…
t56515154 = Empty folder.
t1377d961 = Right-click a file or folder for its actions; drop files here to upload them.
t89cb4f3a = Production
tad1c356c = A name is needed.
tc0f2f206 = Another group has this name.
t24dff34a = There is no config directory to save in.
tbc9872ca = This group cannot be found in hosts.toml.
tb7b3f75a = New group
tfc009326 = Group in hosts.toml
t8662a2eb = Not saved yet
tf3e994b9 = Same as the app
t9d045818 = Theme for its hosts
t304ff7fb = None
te7ecc3f7 = Certificates from
t73e08796 = No hosts yet. Choose this group in a host's editor.
t880fbefc = Choose the group in a host's editor to put the host in it.
t79084a5c =
    { $n ->
        [one] { $n } host: { $names }
       *[other] { $n } hosts: { $names }
    }
t0574902c = Group
te5b43cf8 = Color
tad991bdd = A host's own theme wins over its group's.
t441237fe = Its hosts sign in with a certificate from this organization on your shellwing server, good for a few hours. Its admins choose the accounts you may log in as.
ta14ea5b3 = Delete { $title }?
t7eb2e426 =
    { $n ->
        [one] Delete { $title }? Its { $n } host stay.
       *[other] Delete { $title }? Its { $n } hosts stay.
    }
t616a6784 = Automatic
t6ed7c612 = Key file
t2cc30838 = Password
t80e1a754 = Agent only
t49c5d8f9 = optional
t685963cf = 10.0.0.5 or host.example.com
t62d0236a = your login name
tdcf5544b = a host here, an ssh alias, or user@host
tcb81d7c6 = Staging
t024abc2b = Search icons
te27e50cd = Another host has this name.
t02933ecd = No spaces.
t946bf8e8 = Another host uses this.
t140a0aeb = An address is needed.
t1bbc0d91 = 1 to 65535.
t6e8ece2a = Choose a key.
tc0567af7 = Seconds, 0 to 3600 (0: none).
t272071b9 = A host cannot jump through itself.
t1a129586 = Jump hosts or a command: one of them, not both.
t2aaac45a = new key
t97a4b927 = the vault is not open
t4e14e42b = No key made: { $e }
ta80b048d = A full path, such as /root/.ssh/id_ed25519.
t279e8bbb = Its passphrase
t05c6a9c1 = That passphrase does not open it.
te16bf944 = { $path } is not an OpenSSH private key.
t03370a6b = Not copied: { $e }
tc4be2aeb = Waiting for the password…
t236cfbb2 = Add to the vault
t44c7c72e = Read as administrator
t023daf07 = Key file, read as administrator
tfd88dc14 = The system asks for an administrator's password, once. The key then goes into the vault as one of your own: from then on your vault keeps it, not the file's owner, and it syncs to your other devices.
ta0e18527 = This host cannot be found in hosts.toml.
t90a5554d = You may connect to the hosts of { $name }, not change them.
tdd3d6aa3 = This host's collection is no longer synced here.
t0d616a81 = { $name } copy
t73c66160 = Choose
tcef39ba0 = Chosen here: the host is not asked which system it runs.
td31d5fc9 = Automatic: { $system }
tfafb596b = Seen on the host, which is asked again at most once a day.
t65649443 = The host would not say which system it runs. It is asked again at most once a day.
t1cc0e6ad = Shows the system the host runs, once it has connected.
t68e6cb10 = Icon
ta1de2fdd = Change
t39f411dd = Systems
tc0821b1e = Cloud
tbf419633 = Themes
t23c804ac = No icon matches.
t8465975e = host name
t9a71395c = Reaches
tcd1ac90c = Key
t2e38a41a = Through
t5567756b = Forwards
t54886f1b = It could not be read.
t85f5968b = From ~/.ssh/config
t6a7dc843 = Host from ~/.ssh/config
t509e342f = shellwing reads this file but never writes to it. Edit it in your editor, or make a copy here to add a group, a theme, forwards or a saved password.
t54ea8995 = Open config file
t72c32fa6 = Copy to my hosts
t5c18d08d = New host
teae7befe = Saved in hosts.toml
ted5013c8 = Alias for the command line
t700560f3 = Address
te0a63e12 = User
t744be623 = Sign in
tbf1c044e = { $name } · in the vault · { $kind }
t32d1fb40 = Choose a key
ta6d50f9b = { $name }   in the vault · { $kind }
t6f4497c1 = Another key file…
t7c2b0195 = Key file as administrator…
ta1a39e38 = + Generate a key for this host
t2065d130 = + Generate a key for { $host }
t39dac2c6 = the host
t7ecf0d6d = { $name } is new: { $host } does not have it yet. Saving and installing signs in once another way (a password, say), then adds it.
t1707b1d3 = Save and install on { $host }
t123028f6 = This key is in your own vault: the others with access to { $name } cannot sign in with it. Choose a key file they have, a password, or the organization's certificates.
t786a9bff = Tries the agent, then your keys in ~/.ssh and the vault, then asks for a password, like ssh.
t74ee0f69 = Kept in the vault: no passphrase to ask for.
tbdfc0bf6 = Passphrase: asked for when needed, and can be saved in the vault.
ta6140863 = Asked for when connecting, and can be saved in the vault.
t3a4ba988 = Uses the keys in your ssh-agent.
t5d454f47 = { $name } (from the group)
t046bf19d = Same as the group
t07c38387 = A certificate from the organization is tried first, before the way above.
t3f09cb93 = + Add jump
td7d630be = Route
tfc8a9b1f = Jump through, in order
ta13c2c20 = Enter adds what you typed · Esc stops adding
t7ba76a07 = Or through a command
t011a46a2 = Its input and output carry the connection, as ssh's ProxyCommand: %h, %p, %r and %n are the host, port, user and name. It runs on computers, not phones.
tcfdf6ef4 = + Add forward
tb033f949 = Port forwarding
t0d74aaf9 = Set up every time this host connects.
t89a71bba = Sync
t20b0191f = Keep on this device only
t657130a6 = Not synced: other devices do not see this host.
tb80f1c8f = Synced with your other devices when sync is on.
tb6562d26 = { $n } (this host only)
t6ddb17ec = Organize
tcb6506f0 = My hosts
tf3fe99c3 = Saved in
t4152ce3a = Everybody with access to the collection sees it, end-to-end encrypted.
t6f22a0a3 = Only you see it, on your devices.
t4c0827d7 = Saving moves it from { $from } to { $to }: it is deleted for everybody with access to { $from }.
taf4375c8 = Saving moves it from { $from } to { $to }.
t98d877a2 = In the collection { $name }: everybody with access to it sees it.
t76bda0c0 = Tags
t9d11ac85 = + New group…
t2e4cb82f = New group's name
taf695c2c = Made when you save this host.
t090fc8f1 = Shown on the tab and the pane border
t527b0c5e = Favorite: listed first in the host list
t93c562d1 = Terminal
t4eaf7c92 = Theme
t2b3c50ce = Run after connecting
t2ac048fc = Typed into the shell once it is ready, after every connect and reconnect.
t4e528c40 = App setting
t7cfd61b2 = Ask
ta6e1de9b = Accept new
t6d561894 = Strict
tad4bbd04 = Always
tb2ff2b29 = Never
tada7afdb = none
te78896af = { $s } s
t60f3de7b = Advanced
t57114866 = Unknown host key
t6669805b = The app's setting is { $app_key } now. A changed key is always refused.
t54c8d181 = Session log
t9ccf92c6 = Always: each session is logged to a file from its start. Never: not even when the app logs every session. The app logs { $logs } now.
t4dbfb628 = every session
t3d5b35a9 = Keepalive
t66f5835d = Seconds between checks; 0: none. Empty: the app's setting ({ $app_alive }).
t80664148 = Forward my agent to this host
t741afb89 = While you are connected, whoever is root on this host can sign in elsewhere with your keys too. Only for hosts you trust.
t01f5f399 = From this host you could then git push or ssh further with the keys on this computer; they are never copied there.
td33b1f40 = X11 windows
tff363503 = As ~/.ssh/config
tb69519d9 = Untrusted
t102c70dc = Trusted
t07477a92 = Lets programs on the host open windows here, on an X server. Untrusted ones are kept from your other windows and keyboard; trusted ones are not, so only for hosts you trust.
teaa35f1a = Some fields need a look.
t29fd2554 = Delete { $title } for everybody with access to { $collection }?
t596a83da = Delete { $title } from hosts.toml?
tfc330336 = Duplicate
t83731197 = Save and connect
td54729b1 = Command palette
td3a5555a = New tab
tc4b0686e = Close the pane
t7c661b21 = Split right
t8ebf2909 = Split down
tbf1cdf5c = Pane to the left
tddc060a9 = Pane to the right
t842141d6 = Pane above
t46005f86 = Pane below
tb7610e87 = Next tab
t2908a747 = Previous tab
t412f3292 = Go to tab 1–9
td3226d58 = Every tab, by host
t2c78c1d9 = Host list
t9dcfe91c = Find in the pane
t5938c30b = Type in every pane
t4b058728 = Settings
t9f747e2d = Next theme
t4c4139ed = Previous theme
tc7b3d356 = Quit
tb34a0288 = Paste
t0acf4d25 = Larger text
t3c9ae792 = Smaller text
tfd1aa132 = Text at its set size
t3904cd21 = Scroll up a page
t6cd6ecda = Scroll down a page
t8f497cc3 = Back to the bottom
ta81ce4ca = { $key } alone is for typing: hold Cmd, Ctrl or Option with it.
t834f7024 = { $key } alone is for typing: hold Ctrl or Alt with it.
tcf75feb6 = { $key } belongs to the system: it never reaches Shellwing.
t01906ac3 = { $key } is { $what }, which cannot be changed.
t331b3467 = config.toml, [shortcuts]: no shortcut is named `{ $name }`.
tb915b010 = config.toml, [shortcuts] { $name }: `{ $key }`: { $error }
t71adda1f = config.toml, [shortcuts] { $name }: { $why }
te833da37 = config.toml, [shortcuts]: `{ $key }` is given to both { $kept } and { $lost }; { $kept } keeps it.
ta357f31b = config.toml, [shortcuts] { $name }: `{ $key }` does not fit; only go_to_tab takes `digit` (1 to 9), and it takes nothing else.
t573e0af4 = Import
tbb05fee9 = No hosts in it.
tb71f4415 = Looking for other SSH apps…
tecba4271 = No other SSH app with hosts was found here.
t956d1e67 = Import hosts
td811df9d = Found on this computer
t9e7f0266 = Or a file another app exported
t379a2c2c = Choose a file or folder…
tf846074b = PuTTY or KiTTY .reg, MobaXterm .mxtsessions, SecureCRT's XML or Sessions folder, Xshell .xts or Sessions folder, Tabby's config.yaml, an ssh config, or CSV with a header.
t1b7a0685 = Passwords are not imported: a host asks for its own the first time, and offers to keep it in the vault.
tb591e273 = Import from { $app }
t18f6360c =
    { $n ->
        [one] { $n } host checked, of { $total }.
       *[other] { $n } hosts checked, of { $total }.
    }
t3dd0ab4e = { $was } here is another host: named apart.
t536acaec = Already here as { $name }.
te8d2ba16 = Added: other hosts go through it.
t2721e1c1 = No group
t1e072c4b =
    { $n ->
        [one] { $n } left out
       *[other] { $n } left out
    }
tad56c9e9 = This is not a file hosts can be imported from.
t63a77bb5 = { $app } keeps this file encrypted, so it cannot be read here.
t4fd94e68 = Cannot read it: { $e }
t484769a7 = Its key is PuTTY's .ppk: convert it with puttygen (OpenSSH format) to sign in with it.
t09682d64 = Its key { $name } is in { $app }'s own store: export it there, then add it under Keys.
t00d9e5b4 = Its jump host { $name } is not among the hosts: left out.
te0c47344 = { $name }: not SSH ({ $protocol })
t9f701d25 = { $name }: no address
t6aad8485 = Reading…
tc2954bc2 = Back
t040b2da6 =
    { $n ->
        [one] Import { $n } host
       *[other] Import { $n } hosts
    }
te44ecfcb = Hide the password
t6d746fd8 = Show the password
tf6b727a9 = Not read: the password was not given.
t0def7028 = Not read: the system did not allow it.
t8f851e9c = This system cannot ask for an administrator's password.
t9133669c = Not read: { $why }
t7294b934 = Ed25519 (recommended)
t6c2bbece = A name, to tell your keys apart
t66ef7116 = Copied the public key.
t836adf69 = Not renamed: { $e }
tf9cc53bc = Servers that have its public key will not let it in from here any more, from any of your devices.
t20cb489a = { $hosts } sign in with it: they will try the other ways (the agent, ~/.ssh, a password) instead. Servers that have its public key keep it until you remove it there.
t0c7abd07 = Deleted { $name }.
t12e9b880 = Not deleted: { $e }
teb0402b1 = The two passphrases differ.
t7ab0b044 = the key is not in the vault
t25447ed3 = the key does not read
td30d7d74 = Written to { $path } and its .pub.
t3ccd278a = Not written: { $e }
t7b24cd24 = Cannot read { $path }: { $e }
t181d393f = Saved the passphrase of { $file_name }: it is not asked for again.
ta9354472 = Not saved: { $e }
td3d8b162 = { $name } is in the vault now, and syncs to your other devices.
tf6d081d4 = { $name } is in the ssh-agent now, until it stops.
t6ff07db9 = Not added: { $e }
t5ed55b5e = { $name } is out of the ssh-agent.
t7b4feb23 = Not removed: { $e }
t16ca2ffe = The key is not in the vault.
t4b242af5 = Forgot the passphrase of { $path }: it is asked for again.
t0e3fb3a1 = Not forgotten: { $e }
t7a67a5ad = not used by a host yet
tefe52e8f = used by { $one }
t72e17f0a = used by { $a }, { $b }
tb629858a =
    { $n ->
        [one] used by { $n } host
       *[other] used by { $n } hosts
    }
tccf653ee = Copy public key
t0dfc84df = Install on…
ta9025922 = no passphrase
t2c083e8e = passphrase saved in the vault
t643fc8a5 = passphrase
t867e5d66 = also in the vault
t0e1c7d80 = the same key as { $path }
tdfa4ba60 = the same key as { $name } in the vault
t3c2bc198 = only in the agent
t7e7cc13c = the agent's key
t786863d8 = (no comment)
t7b929ace = Export to file…
t79f95085 = A passphrase, or none
tc3b3d2cc = The passphrase again
td745f8e9 = Remove from ssh-agent
t44341cdb = Add to ssh-agent
t7ac5f049 = Copy to vault
tf91e6d9a = Save its passphrase…
tc70cfa3b = Forget its saved passphrase
t1824e4f6 = Generate a key
te5c40fac = Only for you, to tell your keys apart.
td155d06d = Type
t4146388b = Ed25519 is short, fast and taken by OpenSSH 6.5 and later. RSA for very old servers.
t984f9ffe = Comment
t2a1f71fd = Written at the end of the public key: what a server's authorized_keys shows.
t504dc243 = Kept in the vault, encrypted, and synced to your other devices, so it needs no passphrase. To use it with ssh or git too, export it to a file, with a passphrase if you like.
t12235a6b = Generating…
tc75562b2 = Generate
t17060a6b = { $name } is ready
tb989d6aa = A server lets this key in once its public key is in the server's ~/.ssh/authorized_keys. Install it on a host from here, or copy it into a web console (GitHub, GitLab, a cloud provider).
t9981f45f = Public key
t8dd31791 = Done
ta8313af0 = Install on a host…
t74d1b96b = Import a key file as administrator
t2c552c07 = Rename the key
tc80631f3 = Rename
t78124df8 = Export { $name }
teb4d5edb = Written as an OpenSSH key file, for ssh, git and other tools, with its .pub beside it. A passphrase locks the file; the key in the vault stays as it is.
t191a2dc5 = Passphrase
t58fb56ef = Again
t65990425 = Choose where…
ta8940d72 = Unlock { $path }
tc1aba63d = This key file has a passphrase. Type it to copy the key into the vault, where it needs none; the file stays as it is.
td51093f3 = This key file has a passphrase. Type it to hand the key to the ssh-agent; the file stays as it is.
ta6e38b23 = Save the passphrase of { $path }
tf45d84f1 = Kept in the vault, encrypted, and synced: shellwing then signs in with this key without asking, here and on your other devices.
tabb2eee4 = Asking the agent…
tcad7e01e = No agent, or it holds no keys.
t602b32ed = Keys
t68acce01 = Import key file…
t51b1ff28 = As administrator…
t0d000853 = Generate key…
t9da1da72 = Keys for signing in to servers. Keys you generate or import here are kept in the vault, encrypted, and sync to your other devices.
t650c9448 = The vault cannot be read: { $p }
ta13ebcfd = In the vault
t0714e99d = synced · used only by shellwing
t95a0c0ba = None yet: generate one, or copy one of your key files here.
t6420c141 = In ~/.ssh
t77dbc96f = key files on this computer, shared with ssh and git
t4c7991a8 = No key files.
t98288f7c = In ssh-agent
tc83ab408 = offered first when connecting
t0d28103e = Hosts set to Automatic try the agent, then ~/.ssh, then the vault, then ask for a password.
te7877ac6 = Find a host, or type one to find hashed lines
t57b65f0a = Cannot read known_hosts: { $e }
tcea0bcc6 = Removed line { $line }: the next connection to it asks about its key. The file as it was is known_hosts.old.
t72b46d71 = No hosts yet: each one you trust is added here.
tc9b5b29c = None matches.
t87a3980c = a hashed name
t63339ce3 = { $typed } (hashed)
ta6fa2480 = { $names } and { $hashed } hashed
tb4e706f5 = revoked
t5299ff65 = certificate authority
t25339948 = { $fingerprint } · line { $line }
tc951355f = Known hosts
t61ed7186 = Open known_hosts
tfb280692 = The servers you trust, and their keys, from { $path }: the same file ssh reads. A server showing another key is refused, and its pane says what changed. Removing one makes the next connection ask about it again.
tc219ff12 =
    { $n ->
        [one] { $n } key
       *[other] { $n } keys
    }
t1212f75d = Snippet library
tff6e50ee = Its tool (PostgreSQL)
t301e1817 = Its task (Backup)
t116d70a6 = Both (PostgreSQL · Backup)
tc13a8368 = Find a command: a tool, a task, a word…
te327c98e = The vault is locked: unlock it in the main window.
t10cc86d5 =
    { $n ->
        [one] { $n } snippet added: run it from the palette.
       *[other] { $n } snippets added: run them from the palette.
    }
t27417099 = Every task
t18e34a9e = Not added yet
t72ff8f76 = Every tool
tb35c3185 = Added
ta46c06a7 = Nothing here: try other words, or every task.
tb7c21d1f =
    { $n ->
        [one] Pick the { $n } not added yet
       *[other] Pick all { $n } not added yet
    }
tbaef77d7 =
    { $n ->
        [one] Pick the { $n } shown
       *[other] Pick all { $n } shown
    }
te471188d = Makes changes
t27d1ed36 = Added ✓
t9e411fdf = Added ×{ $n }
t72e679a1 = Click a command to see it, and adjust it before adding. Tick those to add.
tffd1857b = Docs ↗
t353e0d45 = Options
tf1d67ebb = Run with sudo
t992a8383 = it needs root
t9a5f395b = Runs
t1842b6cb = On the host
te04a8531 = In a Docker container: asks which
t33082a7c = The files it reads or writes are the container's.
tfc99399b = None: it asks, or goes without
t1a1c7252 = It reads { $var }: give it an environment that has it.
t4d81af7a = has { $var }
t769ef9f6 = None yet: add one in Settings › Environments.
tfc64bf52 = Asked when it runs: { $names }. Once added, it is yours: edit it in its window.
t4d1e2e14 = It makes changes: added, it is typed and waits for you to press Enter.
t028f555a =
    { $n ->
        [one] In your snippets once.
       *[other] In your snippets { $n } times.
    }
tf375b5ad =
    { $n ->
        [one] { $n } picked
       *[other] { $n } picked
    }
t71ce4a51 = Tick the commands to add; each becomes a snippet of your own.
t9489b24d =
    { $n ->
        [one] Add { $n } to my snippets
       *[other] Add { $n } to my snippets
    }
tacccc61d = Add to my snippets
t7be2ad59 = File under
ta5f37ee4 = No config directory to save to.
t1cda442a = Theme `{ $want }` not found; using the default.
tec1b7d01 = { $host } sets its own theme in hosts.toml; change it there.
tbae3cb18 = Theme `{ $id }` not found.
t35054fdd = Blue and slate
t6bae17ce = Purple and pink
tfc91f0a1 = Green and teal
t04a11b58 = Warm
t993c73c5 = Gradient
td685ec1b = Gradient, light
tf5e42e16 = Light, cool
tdd571ace = Light, warm
tb2e83d5c = Your themes
t884dc61f = About shellwing
t64d0d0b4 = Settings…
t63b30055 = Services
t0b646e04 = Hide shellwing
tb1ea29d0 = Hide Others
ta23c130f = Show All
tc2c76cb1 = Edit
t58e25863 = Cut
tcd7e3b12 = Select All
te78631fd = Window
tf0ffec5d = Minimize
t62399752 = Zoom
tb89df01a = Help
t2900a847 = shellwing Website
t4b45629c = Image from { $host }
t457184d7 = Loading the image…
tf2f8e6ad = Image not synced yet
teac0ac18 = The image cannot be shown
t10124f90 = The pasted image
t6bd6209b = { $name } is too large to be an image here.
teff3eb8d = { $name } cannot be read: { $e }
t53d0e31f = { $name } is not an image that can be read.
tad4a609d = { $name } is too large an image ({ $width } × { $height }).
tf2d8cf64 = { $host } is on a private network: its image was not downloaded.
t66ad539b = { $name } could not be downloaded: { $e }
t788c7123 = New note
t24d471a9 = Title
t44662d06 = No category
t117b6c23 = Write here; Markdown shows as you type.
tf77eb889 = Copy Image
t4504c6b5 = Save Image As…
td11af590 = It is not in the vault any more.
tb31ba949 = Images show in Markdown notes; this note is plain text.
t6f2c9191 = Images go in while the note is edited.
t4f35c5e2 = shellwing downloads them from { $hosts }, which learn your address. They are then kept in the vault, encrypted, and the links in the note are replaced.
tfe0055bd = Some come over plain http: they could be altered on the way.
t81c8cf06 =
    { $n ->
        [one] Download the note's image from the web?
       *[other] Download the note's { $n } images from the web?
    }
te86349d3 = Export
t3fc8daf1 = Export the note?
t599b6331 = The note and its images are written as files, not encrypted: anyone who can read the folder can read them.
t9b7fcb65 =
    { $n ->
        [one] Exported without an image not synced yet.
       *[other] Exported without { $n } images not synced yet.
    }
t9d93dffa = Not exported: { $e }
t0f317948 = Insert
t4545c373 = this note
t3c6666da = It goes from the vault, and from your other devices once they sync.
tb66334ea = The vault's passphrase
t2ebec270 = Wrong passphrase.
tfa622581 = For a host ▾
t71734b03 = No hosts yet.
tbd79b37d = Saving…
t8a6979e4 = Saved
tb7fc0ade = Plain text
tfdda4cf7 = Preview
tf603feef = Sensitive
t2c763301 = Show to AI
t2594894c =
    { $n ->
        [one] Download Image
       *[other] Download { $n } Images
    }
tc8865b2d = Export…
tb81fab1b = Sensitive: its text shows once it is you.
t0ff690fe = Show the text
t3ab56316 = Confirm it is you in the system's prompt…
t41e36c52 = No passphrase guards the vault, so anyone at this device can show it.
t3d5eaffc = Insert into { $pane }
t825e7370 = No shell to insert into
t012e861b = Insert Image…
t944799cd = Copy as Markdown
t10726570 = Turn into
t3e142d5e = Text
ta590c41a = Heading 1
ta490c287 = Heading 2
ta390c0f4 = Heading 3
t1721be78 = Bulleted list
t910847bb = Numbered list
t082e6fd6 = To-do
t5abe5677 = Quote
t10591ec3 = Callout
t3026e515 = Code block
t2f1931cd = Insert row above
t870e8f41 = Insert row below
te898fcce = Duplicate row
tb49d3fc3 = Insert column left
t60f12dcc = Insert column right
tbdd22217 = Align left
t76127b0f = Align center
t1a76ce88 = Align right
t531d1674 = Grid style
t10b52f0d = Striped style
te7eb6c45 = Header style
t70f1e7d5 = Minimal style
t33de1b52 = Delete row
tea682d34 = Delete column
t29ccb392 = Delete table
t4ce277c4 = Untitled note
t50e888fe = Recent
t648fcbf7 = Snippets
t273b1ccb = Environments
t16261310 = Config files
t0ff01b6a = Notes
te65fb504 = Actions
t18f005c7 = Find a host, or type user@host
t8452d3bc = Find a saved password or passphrase
ta5e61028 = Find a theme
tdb89a899 = Connect
t51c5c888 = Connect to { $typed }
t69b58e6c = a new address; a Host block in ~/.ssh/config applies
t51d15edf =
    { $n ->
        [one] { $n } more in the snippet library…
       *[other] { $n } more in the snippet library…
    }
t850e9777 = Enter again to forget
tf8e003c3 = Nothing matches.
tb494b680 = ↑↓ move   Tab next group   Enter go to   { $new_tab } new tab   Esc close   type > for actions only
t60259b3c = ↑↓ preview   Enter keep   Esc go back
tbc202ae0 = ↑↓ move   Enter twice forget   Esc close   secrets are never shown
t39061ccf = Enter copies   Esc close
tbfdc091c = Enter answers   Esc cancels
te39c67c2 = ↑↓ move   Enter choose   Esc cancel
t1f19b271 = Find hosts
t6f1147fd = sudo password
t20ee87e4 = Run on hosts
t98a361a0 = Choose at least one host.
tc08b2b46 = Type a command or a script first.
t3c583c57 = The script is larger than { $kb } KB.
t23b63bc7 = none chosen
tb6c0f13d = { $picked } of { $all }
tb1cb1380 = No hosts yet: add one in the host list.
t88efc3c3 = chosen
te59619bf = from #!
t933b5bde = default
t9263b49e = Command or script
teb1476db = Open file…
t5b2e9f81 = From a snippet…
t4eea1d86 = From the first line
ta1f34f58 = No snippets yet.
tc4220f87 = At most
t73078e59 = at once
t72dfc173 = Give up after
t66b6cdea = seconds
t2dc320ca = One host first, the rest when you say
tc5c50a00 = Cmd+Enter runs
t1e0dc7f1 = Ctrl+Enter runs
t8d57e66a = Run
t9f3562b2 =
    { $n ->
        [one] Run on { $n } host
       *[other] Run on { $n } hosts
    }
tdeeed76d = Run it on { $first } first, then the other { $n }?
t15434ee6 =
    { $n ->
        [one] Run it on { $n } host?
       *[other] Run it on { $n } hosts?
    }
t8077e5da =
    { $n ->
        [one] { $interpreter }, { $n } line
       *[other] { $interpreter }, { $n } lines
    }
t6d7d8e5a = signing in to { $n } of { $all }…
t11ab0d58 = { $n } of { $all } signed in
td03e9105 = at most { $n } at once
t41418846 = Signing in: asked now, once
t39e81801 = { $target }'s password, again: that one was refused
t8989af6d = { $target }'s password
tb9a076ee = The passphrase of { $key }
t064ebede = A host key never seen before: { $algorithm } { $fingerprint }
taaff8ec9 = Leave it out
tf80adc72 = Trust it
t85e4b82f = OK
ta0fb8060 = { $host } is left out: { $why }
tf9f4ad8f = sudo password, for every host
t09beea56 = The same on every host
t893beb5f = The script uses sudo: the password goes to each host with it, for sudo there to read, never on a command line, in a file or in what is shown. It is forgotten once the run starts.
t53629f2b = Run on { $host }
t0addf546 = started { $when }
tc1949fbd = ran at { $when }
t40c7552d =
    { $n ->
        [one] Again on the { $n } that failed
       *[other] Again on the { $n } that failed
    }
t7e879b86 = Run again
t230daddb = { $n } ok
t747c50a8 = { $n } failed
t9b6bf176 = { $n } to go
td3275eca = { $n } stopped
t58a5f0b1 = By output
ta32dd06e = By host
tdc76953e = The first host is done. The other { $n } wait for you.
t4cc1f343 =
    { $n ->
        [one] Run on the other { $n }
       *[other] Run on the other { $n }
    }
t1099eee7 = Still going
t0c0b45b9 = Stopped before they ended
t3b5e54ea = It printed more than { $mb } MB: the rest is not kept.
t85019429 = Open a tab
tf245d128 = Given up on after { $s } seconds.
tb2c3fb01 = sudo did not take the password
t31a388e9 = sudo asked for a password
t7efff279 = did not connect
t4eec5298 = given up on
t727e0a33 = signing in
tf96d1b57 = asks something
t1a42c214 = signed in
t73aeedd4 = left out
teeda06a8 = waiting
tdd8b1f54 = sudo refused
teac38fc7 = sudo takes no askpass
tb15d7c10 = An old sudo-rs: the password cannot reach it. The host's classic sudo takes it.
taede9a2c = What each host says shows here, grouped by output.
t82319ee2 = It runs as ssh host 'command' would, with no terminal, read whole before it starts, so nothing in it reads the rest of it. sudo's password is asked once, before it runs; anything else that asks (a y/n) gets no answer.
t58e096de = About
ta956e96f = © { $year } HivePaaS. The shellwing name and logo are trademarks of HivePaaS.
t182e3bec = A native SSH client for Linux, macOS and Windows.
t6bead5ae = Version { $version } · { $os } { $arch }
t3d37483c = Copy version info
t183c7f9f = Copied: { $info }
t483075a5 = Updates
tdd0bcfd9 = The App Store keeps shellwing up to date.
t6ed327fe = Rate shellwing
t378182cb = This build has no release keys, so it cannot tell of updates.
t3f4cfe3f = shellwing { $version } is ready
t6fecac86 = It is installed when you quit, or now with Restart.
t54001a7c = Restart now
tfc977e10 = shellwing { $version }
tf1905fe9 = Looking for a newer version…
t5b33836c = shellwing { $version } is out
t98b9753c = Run these in a terminal. They check the download against the signed list of releases, and sudo asks for your password.
t53842cb1 = Copied.
t556d080c = Open in a local terminal
t2c33d756 = Skip this version
t3603428f = How to update
t1a99173f = Download and install
tdf2cab9c = { $by } updates it: { $command }
t84b27295 = { $by } updates it.
tb46c0678 = It is downloaded and checked, then installed when you quit.
tb4036d6e = Download the package for your system, and install it with { $tool }.
t39312eae = Download it, and install it in place of this one.
t5e96c075 = The download failed: { $why }
td122a092 = The last look failed: { $why }
t4665ef60 = Up to date (looked { $when }).
t5a3ba058 = Not looked yet.
t1d6a96bc = This is a beta: you are told of newer betas, and of the release that follows them.
t9d2d8250 = This is a release: you are told of newer releases, not of betas.
t4f0e0677 = Check now
tcc27ace1 = Look for updates once a day
t258cdfd9 = It reads the list of releases from GitHub, and believes it only when its signatures verify. Nothing is downloaded or installed without you.
t1d2ed540 = Visit shellwing.app
t7b1728e7 = Report a problem
tc52ab62f = Release notes
ta04619ce = Open source
tcde8081b = shellwing is free and open source, under the GPL-3.0-or-later license. Read the code, build it yourself, report a problem or send a fix.
t86e5ad3e = A native HTTP(S) debugging proxy that keeps up with big sessions.
tb382bdc2 = See, pause and change every request your apps make: mobile and desktop apps, servers and AI agents.
t4668641f = Visit tracewing.app
t5d2a9fa0 = A file archiver that puts every core to work and opens archives safely.
tc05c7ec9 = ZIP, 7z, RAR, tar and more, on macOS, Windows and Linux.
t11cbc28f = Visit packwing.app
te0bcddcb = From the same author
tf33a768c = Open source · Apache-2.0
t92f3d8ce = A self-hosted platform for your apps, built on Docker Swarm
te5da903f = On your servers
t1671a837 = Deploy from Git or a Docker image, with domains and automatic TLS, logs, metrics and scaling across a cluster.
t75086b1c = On your own computer
te7416212 = Install it on your own computer in place of Docker Desktop or Portainer, and still get full app management on top.
t6a770b0a = 300+ one-click apps
tb0bfc3e9 = Deploy on push
t4e4180fc = Pull request previews
t9e9776ed = Automatic TLS
tebe3a172 = Live logs and metrics
t69d796ee = Functions
t0632975a = Visit hivepaas.com
t1f5d9e97 = You might also like HivePaaS, from the same author: an open-source, self-hosted alternative to Heroku, Render and Coolify.
t78f1fce3 = Press a digit from 1 to 9 with the keys to hold, such as { $example }: the digit picks the tab.
t0ac8a560 = Reset
t0990da9d = Every shortcut back to its own keys?
t3c3d9373 = Reset all
t27d1a714 = Keyboard
t1bbd6fbd = Window shortcuts never reach the remote host. Click a key to change it and press the new one (Esc stops); + gives a shortcut one more key, × takes one away. They are kept in config.toml, under [shortcuts].
t8cb028d3 = In a pane, cannot be changed
t52386b1a = Use it anyway
te519d36e = Swap
t6f1711d7 = { $key } is { $what }'s. Swap: { $what } gets { $old }.
t8c848ead = Move it here
t010b909d = { $key } is { $what }'s. Move it here: { $what } loses it.
t13aa6dfa = Programs in the terminal use { $key } (as Ctrl+R searches the shell's history, Alt+B goes back a word): taken here, they never get it.
t2b545ab4 = Press keys…
t38e70ee4 = License
tbaef90af = Plus, monthly, from the App Store
t0c9b32d6 = Plus, yearly, from the App Store
t83e9c94f = Renews { $day }
t34a7f3d3 = Ends { $day }
tb3d0c37a = Current
t28aa1e33 = Your subscription
t11820d57 = Manage Subscription
t347df3d7 = Your other devices
tde84d8f9 = Link the subscription to an account on the portal, in your browser: its key then works in shellwing on your other devices, and renews with the subscription. Only the App Store's record of the subscription is sent.
tecf0e2cd = Use Plus on your other devices
taa104503 = Not linked: { $why }
t4341aaa0 = { $yearly } a year, or { $monthly } a month
t589a9b3c = Not sold in your country's App Store
tbd520104 = Subscribe for a year
tf3cf4d6d = Subscribe for a month
t1916aaf7 = Waiting for approval: Plus is yours once it is given.
ta4460358 = The App Store found no subscription of yours to restore.
t63db2287 = The App Store said: { $why }
t88c56053 = Plans
t91ee7fb9 = Coming soon
t8ade61c5 = Restore Purchases
t92e6e85d = Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your iPhone counts here too.
tba91ceb2 = shellwing { $plan }, a trial
t1473b1a3 = shellwing { $plan }
tef1ffe45 = Your key
t44ef5cad = Issued to
td2661011 = Valid
t8f706321 = Seats
ta4d53e37 = Manage subscription
t4f3129ec = Asking for a newer key…
t983c8222 = The last refresh failed: { $why }
te0f1a844 = Ask for a newer key once a day
tea0c1e7d = It sends the key alone to the portal it came from, so that a renewal, a change of plan or a cancel reaches this device within a day. Off, the key lasts to its end.
t2b071dec = $1.99 a month, or $19.99 a year
tc858f7b6 = Or try it free for 14 days, once, from the same page.
tcff591bd = Enter a key
td0b781e2 = The key was emailed to you, and is on your account's page. Paste it whole: line breaks do not matter. It stays on this device: each of yours takes it once.
t3b8f0190 = Activate
t72582353 = Open the vault to keep a key on this device.
t3a7a91f5 = Paste your license key first.
t5561fd0b = General
t31018b9f = Appearance
t699a801a = SSH and security
td432914f = Vault
t23d5135f = AI
t607f81d5 = Off Apple devices, iCloud asks more: you sign in to your Apple ID in the browser, with its password and code, and again whenever Apple ends the sign-in. It syncs slower than on a Mac or iPhone, and a first sync of a big vault takes minutes.
t22e462e2 = Its password (an app password, where it has them)
t863402f7 = none: the top of the bucket
t5709e2db = Its secret
t367f2cde = https://github.com/you/vault.git, or git@github.com:you/vault.git
t7a9ad2ec = its default
t4399d721 = one that may push there
ta76cffea = none: git signs in as it does for you
t97f35ca8 = any (Gitea: yours)
te5cbb3fd = The address the browser shows
tcaf5dc69 = choose a folder
tce72be65 = Fill in the server's address.
t2ed84724 = The address starts with https://.
t164fba4d = Fill in the address, the user and the password.
t03a28947 = Fill in the endpoint, the bucket, the access key and its secret.
t64b883b1 = The endpoint starts with https://.
t5a34e5a8 = Fill in the repository's address.
tc591a707 = The git built into shellwing reaches a repository over HTTPS: its https:// address.
tbeeaf8d8 = Fill in a token: the git built into shellwing signs in with one.
tb016dc00 = { $shell } (yours)
t455dc834 = e.g. code -n, or /path/to/editor --flag
t3c4da5cf = Paste your license key
t18df5c77 = Keep logs here
tf98212fb = Cannot sign in: { $e }
t313429f3 = That is another Apple ID than the one this vault syncs with: sign in with that one.
tbe35dd99 = No iCloud sign-in in that: paste the whole address the browser shows after signing in.
t7822a154 = If the browser did not come back to shellwing after you signed in, copy the address it shows and paste it here.
t92082827 = git { $version } is installed: Connect again.
t2a710b03 = When Apple's installer is done, Connect again.
t7a63a93e = git was not installed: { $e }
ta4f51a30 = Default ({ $font })
te8f5418b = Default (the system's)
ta77a5eb0 = Font
t3b9aa6d3 = App text
t494aba4f = Tabs, the host list, the palette, panels and this page.
ta6478e7c = Size
t6aa6fc16 = Given
t36c438c3 = Not given
t6e3fab8c = Forget
t1e7b87f0 = Forgotten: shellwing asks for it again at its next start.
t2944867e = Give access…
t542fed8a = Folders
t7b03139b = The App Store's shellwing reaches only the folders you give it, and keeps them from one start to the next.
t539307de = Downloads
t520575b7 = The system's
ta391dade = Custom…
tdd20b80e = The file's path is added at the end. Enter saves.
t4956cc50 = As the system ({ $language })
t9a73db9b = Language
t74b71048 = shellwing's own words: menus, Settings, questions and notices. What the terminal shows is the server's. This device's own: it does not sync.
tdc31a941 = Text editor for remote files
t3110b5e8 = Edit in text editor, in the Files panel, opens a copy with it and writes the file back each time you save. The system's is the desktop's app for plain text.
tf7087aa7 = Open the last tabs at start
t2b27326b = When shellwing starts without a host, it opens the tabs and splits it had.
tffafddac = Hosts from another app
tdd2c4842 = PuTTY, KiTTY, MobaXterm, SecureCRT, Xshell, Tabby, ~/.ssh/config or a CSV file: their hosts, groups, jump hosts and forwards, shown first to choose from. Passwords are not imported.
tecc08160 = Import…
ta0344de9 = These settings, for this device. Edits in the file apply at once.
t4f70346f = Hosts and groups. Synced. No secrets.
t69ba4c4a = Your own themes.
te7f92b47 = Passwords and passphrases, encrypted.
t6e83d178 = System keychain
tdda85be9 = The vault's unlock key.
tf63ebef5 = Where settings live
t713a842f = Open folder
t8f3184bc = System
t45570065 = Dark
t8ad2f8cf = Light
tbd074002 = Block
tdbbc7dba = Bar
t9a85011f = Underline
t3d08a81e = When scrolling
t77332e04 = Terminal text
t64697aa2 = Line height
t558a502f = Cursor
ta18bd919 = Scrollbar
tb8eb2bd4 = Padding at the sides
t56cbbc10 = Top and bottom
t534e7732 = Mode
t50316f27 = The system is light now.
t03050ee1 = The system is dark now.
tfb1bbe48 = App colors
t04d02208 = The app's own: the title bar, the host list, panels and menus. The terminal takes its theme's.
t7d52a2a4 = Terminal theme, light
tf112a1cc = Terminal theme, dark
t0b71dd99 = The terminal's, while the app is light; the dark mode keeps its own. A host can have its own in its editor.
te0303bcd = The terminal's, while the app is dark; the light mode keeps its own. A host can have its own in its editor.
t64678e0b = Open themes folder
t39d886ba = A .toml file there is a theme of your own.
t44bdb829 = The app's accent from the theme
tb5bd008b = The logo, what is chosen and the main buttons take the theme's accent color, in place of the app's blue. One too close to the app's background is not taken.
t450902df = { $k } k
tcf289b06 = Reconnect
tcd86acc3 = Close
tc94c2be7 = Scrollback
tc5513217 = Lines kept per pane, now { $lines }. More uses more memory; new tabs get it.
ted68d834 = When a connection drops
t0b750ede = Reconnect tries again by itself, waiting longer each time. After exit, Enter connects again.
tef7cec6a = Local shell
tba8e7b20 = The App Store's shellwing has no local terminal: macOS keeps it in a sandbox, where a shell would not see this Mac's files. The shellwing downloaded from shellwing.app has one.
tabc20fb7 = Not in the App Store's shellwing
t235223ca = What a local terminal runs (This computer, in the host list), with its arguments. Empty: your own shell. Enter saves; new local tabs get it.
ta689aa91 = Raw
t16f90b63 = Change…
tb4d20336 = Use the default
t6a227ff6 = Session logs
t31c190d6 = Log every session
t8375a4d9 = From its start, to a file of its own. A host can say otherwise in its editor, and Start Logging in a pane's menu logs it from then on.
tffb0ff72 = Format
taebfec38 = Text: the lines as they were left, colors gone; what full-screen programs (vim, htop) draw is left out. Raw: every byte as it came, which cat or less -R shows in color.
t2324a143 = The time on each line
taf5ab76c = Each line of a text log starts with the date and time it was written.
t06357afd = Folder
t6395d795 = Logs go to { $folder }. Only you can read them: they hold whatever the sessions showed.
tc4affc27 = No folder for logs: choose one.
tc1d15743 = Found. Its keys are tried first.
tb9e9f472 = Not found (SSH_AUTH_SOCK is not set).
t9bcada35 = Refuse
t2534790f = Unknown host keys
t2abc37ff = Ask shows the fingerprint and sends nothing until you accept it. Accept new records it and goes on; Refuse turns it away. A changed key is always refused. A host can have its own in its editor.
t1b853e51 = A check every so often, so idle connections are not dropped and dead ones are noticed after 3 misses. Now { $now }. A host's own (or its ServerAliveInterval) wins.
tab3a8a0a = off
t2e38efc6 = known_hosts file
t43d70395 = Shared with ssh. shellwing adds the keys you trust.
t70767f0d = ssh config file
tc5c7d789 = Read only. Its hosts show in the host list.
tf5a4f646 = Agent
t28b5b26a = Keys in ssh-agent (Pageant or the OpenSSH agent on Windows).
ta578f67d = Sync settings too
t27d3016a = The look (dark or light, themes, fonts), the terminal's and SSH's defaults, and logging. Each device keeps its own sync folder, log folder, local shell, editor and keyboard shortcuts.
t6906cf2c = Let a passphrase join new devices
t637858c5 = A new device that syncs the same place types it instead of the recovery key or being approved here. It is kept there, sealed by the passphrase: anyone who can read the place can try to guess it, so it has to be hard to guess.
t06079f7b = Hosts kept on this device only (in their editor) stay out of it.
taa6d7944 = Where to sync
t4849994e = When it syncs
t7b88a644 = Or a place of your own
t99dee6c8 = Hosts, saved passwords, keys and snippets travel through a folder another app syncs (iCloud Drive, Syncthing, Dropbox), a WebDAV server, S3-compatible storage or Git. Everything there is encrypted with your recovery key; the server never sees a secret.
tabf6bc68 = With { $shown }
t1bb0a9e4 = Sign in to iCloud again
t16f62979 = Show the recovery key
t59fdbd70 = Stop syncing
t63cb5f41 = Your place
te84ceb50 = A folder
tdfb04144 = S3-compatible
t5fee1d8d = shellwing server
tdce120f8 = Sign in to iCloud
tffdd46ac = Use iCloud
t5f146018 = Sign in with Google
t6f1ccc7d = Sign in with Microsoft
t3d35f56b = Sign in with Dropbox
tc7eed334 = iCloud Drive, Syncthing, a Dropbox or OneDrive folder, a network share.
t6268d49f = Choose a folder…
t5f763441 = Nextcloud, ownCloud, Synology, Koofr, Fastmail: the address of a folder there.
t179167f5 = AWS S3, Cloudflare R2, Backblaze B2, MinIO, Wasabi: a bucket, and a key that can read and write it.
t27e7d69c = Endpoint
t23e4c7d3 = Region (if it asks for one)
te34e3557 = Bucket
t4c3f6707 = Folder in the bucket
t837b43b8 = Access key
t47252d7a = Secret key
t1497df80 = A hidden folder of shellwing's own in your Google account's Drive: you sign in in the browser, on each device with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t1edf3b7f = On the phones too: Android and iPhone.
t0b6ce2b1 = A folder of shellwing's own in your OneDrive, Apps › shellwing: you sign in in the browser, on each device with the same Microsoft account. shellwing sees nothing else in your OneDrive, and what it keeps there is encrypted.
t494d4ea3 = A personal Microsoft account; work and school accounts are not supported yet.
tb2cb90fd = A folder of shellwing's own in your Dropbox, Apps › shellwing: you sign in in the browser, on each device with the same Dropbox account. shellwing sees nothing else in your Dropbox, and what it keeps there is encrypted.
t7bc8c95e = shellwing's own storage in your iCloud, reached through Apple's web service: your Macs, iPhones and iPads signed in to the same Apple ID sync there too. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted.
t2589344a = shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. Windows and Linux reach it too, signing in in the browser.
t16c496e4 = A shellwing server your company or you run: you sign in in the browser. It keeps your data encrypted and never has your keys.
t3d37179d = This computer's git ({ $version })
t9fe8b3ac = This computer's git
tf9b92fd6 = Built into shellwing
t71022442 = A private repository on GitHub, GitLab, Gitea or your own server. Each change is a commit.
t7d448954 = Git keeps every version: images in notes stay in the repository's history, encrypted, even after they are removed, so it only grows.
tb6b5540b = Git
t1f77937d = shellwing's own git: over HTTPS, signed in with a token. The system's git is not used, even where there is one, nor its sign-ins and SSH keys.
tc7858704 = It signs in as it does for you: its credential manager, your SSH keys and agent.
te763c8b5 = Repository
ta3e27665 = Branch
t3a355bd2 = Token
t7919b94b = Token (if git cannot sign in by itself)
tb1ad1226 = The token's user
t2527393b = The password, secret key or token stays on this device, in the vault; other devices sign in with their own.
t77685894 = Installing git…
t53007abd = Sign in in your browser, then come back here.
t0f6a434c = Session logs need Plus: on Free, no session is logged, whatever is set here. Logs written before stay.
td4a315e7 = See the plans
tc5d1e980 = Syncing through { $service } needs Plus. Free syncs through a folder, WebDAV, S3, Git or a shellwing server.
t4d2669ba = macOS installs it with Apple's Command Line Tools, in a dialog of its own.
te826846c = Install git…
t1f4d87c1 = Windows installs it with winget, and asks to allow it.
te5143d09 = Download git
t6e62c13a = Install it in a terminal, then Connect again:
t9a84a209 = Install a newer git (git-scm.com), then Connect again.
t0c60ecfc = None saved yet.
t2764bcb7 =
    { $n ->
        [one] { $n } saved.
       *[other] { $n } saved.
    }
t3636924b = The vault is not open.
t351c2ed0 = Locked: its passphrase or recovery key opens it.
tcd6d61d0 = Not open.
tc986f88d = In the system keychain, and kept by a passphrase too.
t31c62b2e = Kept by its passphrase: typed when shellwing starts.
te1cb09c0 = In the system keychain.
teba6e9a1 = Open, but nothing keeps its key: set a passphrase.
tc671ed6b = Unlock…
t9653b30a = Change the passphrase…
tc40202f8 = Set a passphrase…
t1aa78686 = Lock now
t1535bdfc = Ask for it at every start
tc153db4a = Remove the passphrase
tc01bbcf0 = Keep it in the system keychain
t7eebb6a4 = { $m } min
ta9231ed4 = When shellwing starts, and after this long without a key pressed or a click, its windows hide until Touch ID or your Mac's password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
t34186d03 = When shellwing starts, and after this long without a key pressed or a click, its windows hide until Windows Hello or your Windows password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
teb40e26b = When shellwing starts, and after this long without a key pressed or a click, its windows hide until your login password says it is you. A light guard for a screen left unlocked: the sessions go on underneath.
t7ad7e7d1 = Lock shellwing when away
t4b07c4a2 = Saved passwords and passphrases
ta9eeda13 = Offered for saving after you type one that works, and tried before asking next time. Kept in vault.db, encrypted.
t4f2e18b6 = Manage…
td09ac71d = The vault's key
t6a54a5a7 = What opens vault.db. A passphrase keeps it where there is no system keychain (or as well as one); the recovery key always opens it, if the passphrase is forgotten or the keychain loses it.
te789423d = From shellwing.app
t6052b22d = Copies the hosts, settings and vault of the shellwing downloaded from shellwing.app on this Mac: they take the place of what is here when shellwing starts again, and what is here is kept beside them. shellwing.app keeps its own.
t070f28a3 = Use the vault from shellwing.app…
t056f7fb9 = When the vault is locked, { $name } opens it, as its passphrase does (which still works). The fingers enrolled now: adding one stops it, until it is turned on again. Needs a signed build of shellwing.
t0baa8f35 = When the vault is locked, { $name } (a fingerprint, the face or this device's PIN) opens it, as its passphrase does (which still works). The key is kept by this device's security chip.
t7c964cc4 = Unlock with { $name }
ta18da274 = Lock when idle
tf6c5f76d = After this long without a key pressed or a click, the vault locks until its passphrase is typed. Only while the system keychain does not hold its key: each start asks for the passphrase then.
t07a52335 = Open config.toml
t84bd523e = Filter by name, tag or address
t54eed4d0 = connected
t5fb60aa7 = connecting
te76d62e9 = connection lost
t87553579 = could not connect
tebee50c5 = closed
t05dcb762 = One command, many hosts
t81fb801a = What AI clients run
t62d7de84 = ACTIONS
t36133970 = Cmd+click to add or take away
t47785603 = Ctrl+click to add or take away
ta74a1e27 = Give to AI…
t4ecd858a =
    { $n ->
        [one] Run on the { $n } host of { $group }
       *[other] Run on the { $n } hosts of { $group }
    }
ta58f36ff = No hosts yet
t2a8f8871 = No host matches.
tbbe50baa = No hosts yet. Add one, or Host blocks to ~/.ssh/config.
tb00d665f = Import hosts from another app…
te934cb9e = Give access to ~/.ssh…
t0e963f08 = + Host
t9585c651 = + Group
t0d325d34 = HOSTS
tff3f7838 = New snippet
td9b8e02f = What it does, to find it in the palette
t7f4c69bb = A name and a command are needed.
t155d1e08 = this snippet
t77846bfe = Every host
tcd864ec5 = A group ▾
t1864f915 = One host ▾
tbafebe63 = Offered for
t31c54e54 = No groups yet: make one in the host list.
t66336218 = The palette lists it in panes of those hosts only.
tb7bba50b = (deleted)
ta0ef59dd = + Add
tebd9fda9 = Environments it needs
te4598f62 =
    { $n ->
        [one] { $n } variable
       *[other] { $n } variables
    }
td5ccd9da = It runs in a subshell that has their variables; they go when it ends.
t8d4d225b = Values
t0607dcd8 = from the pane's host
t8ee70b94 = asked when it runs
t482910da = {"{{"}host{"}}"}, {"{{"}user{"}}"} and {"{{"}address{"}}"} are filled in; any other {"{{"}name{"}}"} is asked for when it runs.
t32122ee4 = Run it: press Enter after typing it
t2ccc04b4 = Off: it is typed, and waits for you to read it.
t5c4bb67a =
    { $n ->
        [one] { $n } line
       *[other] { $n } lines
    }
t27e0e0f9 = Run in { $pane }
tc580324f = Connect a tab in the main window to run it there.
te8f231ba =
    { $n ->
        [one] { $n } byte
       *[other] { $n } bytes
    }
t3258fa2a = { $n } MB
te253ff0c = { $n } KB
t7fb1322b = The file's text
t2c4b7067 = What it is, such as kube prod
t70f95162 = It is not text, or longer than { $max } KB: replace it from a file instead.
t2b706ff4 = Where it goes: a path from / or from ~/, such as ~/.kube/config.
t0038f509 = Where it goes: a file's path, not a folder's.
t5dde13fd = Permissions: three octal digits, such as 600.
t5956f56a = { $size }, not text
t8e7efcd7 = Edit…
t9903435f = It goes from the vault, and from your other devices once they sync. Where it was placed, it stays.
t28a576c9 = Choose a file…
t9e564235 = { $file }: { $size }, kept as it is
tc1679f62 = Content
t992520da = Text up to { $edited } is edited here; any file up to { $max } can be taken from this computer.
t5ad5ff54 = Until the tab closes
t89fb6375 = To stay
t82fcea82 = When placed
t9867bbe6 = What placing it offers first, for Enter: taken away when the tab closes, or left on the host.
tdc9acac2 = The palette offers to place it in panes of those hosts only.
taf38972d = Where it goes on the host
t8700fd83 = Permissions
td0fa9fed = New config file
t56c9aeed = Edit config file
tafb3e591 = Category
teecb1d4f = The vault's passphrase, to show the values
tc7928fa4 = No passphrase guards the vault, so anyone at this device can show them. Show the values?
t425ed3ca = value
tb620b1e5 = What they are for, such as AWS production
tdd2c4c4b = { $name } is not a variable's name.
te1458d84 = { $name } is there twice.
t387a8908 = { $name } has no value.
t6150163b = Add a variable: a name and its value.
tbf497c49 = The clipboard holds no NAME=value lines.
t65a67e1e = Not NAME=value: { $e }
t79d75da2 =
    { $n ->
        [one] needed by { $n } snippet
       *[other] needed by { $n } snippets
    }
td2d90383 = Its variables go from the vault, and from your other devices once they sync. Shells it is loaded in keep them until unloaded.
t67715aad = The palette offers to load it in panes of those hosts only.
t7996f062 = Variables
tf53dee25 = Add a variable
tf0c57252 = Paste a .env file
ta46f6540 = A value can take several lines: Enter starts another, { $save } saves.
tf3955dbc = New environment
t79646cbc = Edit environment
ta2bd2f4f = sensitive
t401f9cb9 = Start from the library
tffb7b170 = { $n } ready commands for { $tools } and more: check a server, back it up, clean it, test it. Pick the ones you want; they become your own snippets, to edit as you like.
t79d7b3ad = Open the library
td908f0d1 = from the library
t541be172 = from { $client }
td4e41905 = typed, not run
tba31f3bb = with { $envs }
t786bc275 = None yet.
t3d769c8c = Library…
tec3111a4 = New snippet…
t0c42d278 = New environment…
t58dfdc93 = New config file…
tdad71f9d = New note…
t7baa8160 = Variables for the shell, such as an API's keys, kept encrypted in the vault and synced with it. Load one into a pane from the palette ({ $chord }, under Environments) or the pane's menu, and unload it when done; or let a snippet that needs it have it for itself alone.
tb1ca142d = Commands you run often. Run one from the palette ({ $chord }, then type its name): Enter runs it in the pane, { $alt } in every pane of the tab. Kept in the vault, so they sync with your hosts.
t5a3830ee = Free text, kept encrypted in the vault and synced with it: what a server is for, how to restart it, codes to keep. Each opens in a window of its own, from here or the palette ({ $chord }, under Notes); plain text or Markdown, saved as you type.
ta84c0f04 = Files to place on hosts, such as ~/.kube/config or ~/.aws/credentials, kept encrypted in the vault and synced with it. Place one from the palette ({ $chord }, under Config files) or the pane's menu: until the tab closes, or to stay.
tf7e18b27 =
    { $n ->
        [one] More in the library: { $n } not added yet ›
       *[other] More in the library: { $n } not added yet ›
    }
te60c8275 = While loaded, the server can read them
t87b5db80 = Values are sent with the echo off and kept out of the shell's history, but a shell that has them holds them in its memory: whoever has root on that server, or runs as your user there, can read them until they are unloaded or the shell ends.
t16991c40 = Load them on servers you trust, unload them when done, and prefer keys that expire or can do little, such as short-lived tokens or a role with only what the work needs.
t1d5d16cc = A placed file is on the server's disk, with its permissions: whoever has root there can read it until it is removed. Place secrets on servers you trust, until the tab closes.
t95cfcc45 = {"{{"}host{"}}"}, {"{{"}user{"}}"} and {"{{"}address{"}}"} are filled in for the pane's host; any other {"{{"}name{"}}"} is asked for when the snippet runs.
t9dee58ba = The App Store has no subscription of yours to link.
tf07ec59c =
    { $n ->
        [one] { $n } password
       *[other] { $n } passwords
    }
t4a5f7c7a =
    { $n ->
        [one] { $n } snippet
       *[other] { $n } snippets
    }
t97db2cda =
    { $n ->
        [one] { $n } environment
       *[other] { $n } environments
    }
tc9aa46c2 =
    { $n ->
        [one] { $n } config file
       *[other] { $n } config files
    }
t9adc29da =
    { $n ->
        [one] { $n } note
       *[other] { $n } notes
    }
t7c7f0ba3 = NOT SYNCING
t88dd5f11 = Your hosts on every device. Just sign in.
td2cff7db = Hosts, passwords, keys and snippets stay on this computer for now.
t88cbb4e0 = See shellwing cloud
t42ad626a = A folder, WebDAV, S3 or Git of your own:
t6790eaeb = Settings › Sync
t476c685a = SYNC
tbef0fba1 = Open Settings › Sync
t9b0b52b1 = With { $place } · { $how }
t6c9fa51a = With { $place }
ta250b3ba = Synced · { $when }
t43c06abc = Set up
t8ad2ae06 = Syncing…
t4d1a6724 = Not synced
tfff0fb2a = Paused: the vault is locked
tf75bc464 = With { $place }, once it is open
t62388dc7 = Sync through { $service } needs Plus
t5f79de7f = Nothing syncs until a key is back. The vault and { $place } are left as they are.
t9a23808e = Renew
ta34dd8fe = Sync now
t025d99af = Hosts, saved passwords, keys and snippets follow you to every computer.
tde7b1d58 = Nothing to set up: no folder, no server, no key to type on a new device.
t35aecaf3 = Encrypted on your devices: shellwing never sees your secrets.
td7f6c093 = Create an account
t2f60c9bf = or continue with
t4c93dc54 = Your hosts on every device, through a place you choose.
t692b2012 = Hosts, saved passwords, keys and snippets follow you to every device.
t8c0f4059 = End-to-end encrypted: everything is encrypted on your device, with your vault's key, before it leaves.
tfb9f74c2 = The place keeps only encrypted files: neither it nor whoever runs it sees a host, a password or a key.
t616f184a = Rather not keep it yourself?
t81dee99e = shellwing cloud keeps it for you: sign in on each device, and that is all. Still end-to-end encrypted.
t8de35792 = shellwing cloud is coming: signing in opens with it.
t08904d1a =
    { $n ->
        [one] { $n } host · coming soon
       *[other] { $n } hosts · coming soon
    }
t7c4d88dd = unlimited · coming soon
ta715ef0f = just now
t85ac693d = a minute ago
t6c7302d6 =
    { $n ->
        [one] { $n } minute ago
       *[other] { $n } minutes ago
    }
t84377069 = an hour ago
t137b052e =
    { $n ->
        [one] { $n } hour ago
       *[other] { $n } hours ago
    }
tb9fa7744 =
    { $n ->
        [one] { $n } day ago
       *[other] { $n } days ago
    }
t187bd0b5 = Find a tab: host, user, title
t09a24eca =
    { $n ->
        [one] { $n } tab
       *[other] { $n } tabs
    }
tb53e7b62 =
    { $n ->
        [one] { $n } pane
       *[other] { $n } panes
    }
tfd01d10a = this tab
te154cf6f = Tab { $number }
t9b01e94e = No tab matches.
t983339a6 = ↑↓ choose
td90b12ab = Enter go to it
t6246d272 = Cmd+W close it
t82a6adaf = Ctrl+W close it
t3e1cd17a = Find
t5b9dcaca = Invalid pattern
tdd4785bc = No results
ta6206114 = { $current } of { $total }{ $more }
t59fb4764 = { $total } found{ $more }
t5a2b7304 = ↓ Back to bottom (Shift+End)
t20301272 = A full-screen program is running in this pane: leave it, then try again.
t0f179fa4 =
    { $n ->
        [one] Removed { $n } file.
       *[other] Removed { $n } files.
    }
tc12e4203 = Not kept: { $e }
t4d349d57 = { $path } stays when the tab closes.
t500558bd =
    { $n ->
        [one] { $n } file stays when the tab closes.
       *[other] { $n } files stay when the tab closes.
    }
td07a4718 = What was there before is { $path }.
t5bc879d1 = { $name } is loaded into this shell.
tcc43a8d9 = Log saved: { $path }
td2342a94 = Logging to { $path }
tb673f869 = Cannot log: { $e }
t21558f46 = Saved as HTML: { $path }
t17977298 = Saved as text: { $path }
t555cbe68 = Keep
t897ecb9e = logging
t77104bea = listening
t9e6d8462 = Installing { $key } on { $host }…
t36d02558 = the connection ended
t4ae79143 = { $key } is installed on { $host }.
t12a2b3c2 = { $host } has { $key } already.
t25610553 = { $key } was not installed on { $host }: { $why }
t108152c1 = Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this computer: allow it only if you trust them.
t2c3d6fce = Not now
t6f3784ee = Allow and reconnect
ta04e62fb = { $key } is installed on { $host }. Sign in to { $host } with it from now on?
t704df588 = Use it for { $host }
t692d685e = Match case (Alt+C)
tc1b10302 = Regular expression (Alt+R)
t65840017 = Drop to type their paths
ta7f589b0 = Drop to upload to { $dir }
t1514f805 = Drop to upload to the home folder
t0e83f1c9 = The Files panel browses a server over SFTP; this pane is a shell on this computer.
t0d69c4e6 = Saved in the vault.
tceb19137 = Save the password for { $target } in the vault?
tc75d3456 = Save the passphrase of { $key_path } in the vault?
t1e510d66 = The host key for { $host } has changed.
t26f8b8a1 = If the server was reinstalled or its key replaced, trust the new key. If you do not know why it changed, do not: someone may be between you and the server, reading what you send.
t3f42d62c = Known
t8797a1b8 = { $old }  (known_hosts line { $line })
t8b3dc597 = Now
t48aebd90 = Trust the new key and connect
tdfcff622 = Not trusted: { $e }
t63f1b6c3 = Connection lost. Trying again in { $seconds } s (attempt { $attempt } of { $attempts }).
t446dfb2c =
    { $n ->
        [one] Gave up after { $n } attempt. Enter tries again.
       *[other] Gave up after { $n } attempts. Enter tries again.
    }
t1ca41f48 = Connection lost. Enter tries again.
tcad1f44f = { $why }. Enter starts it again.
t9788f089 = { $why }. Enter reconnects.
tfbba91f8 = Could not connect. Enter tries again.
t47aaed65 = Stop (Esc)
tbfd489be = Start again (Enter)
t06029ac3 = Reconnect (Enter)
t3fc7bcbc = Font size { $size }
t6e9aeddb = The pasted text could run commands. Paste again within 5 s to send it anyway.
t435e7ac0 = Logging stopped: { $e }
t14aa6ff7 = Command Palette…
t2b3c5b61 = Snippets…
td34b2cc0 = Load Environment…
t49f82f0c = Place Config File…
t25c07703 = Keep a File in the Vault…
t80142336 = Keep { $names } on the host
t4efeb00b = Remove { $names }
t362b9a48 = Unload { $names }
t1ecb565a = Find…
t55bc30ae = Hide Files
tf41b1da0 = Browse Files (SFTP)
te7550adc = Forward a Port…
tffbf1682 = Save Output as Text…
t30c151b0 = Save Output as HTML…
te0d866bb = with colors
td281e470 = Stop Logging
t72c41b76 = Start Logging
t9880e65f = Stop AI Reading This Pane
ta9b9606a = Let AI Read This Pane…
t50db06c1 = Split Right
t1165de29 = Split Down
t21a947cf = Close Pane
ta9958111 = { $client } may read this pane · { $n } min left
tb7c4470c = { $client } wants to reach { $host }, whose host key is not in known_hosts: AI activity has it, waiting for you.
tc4369c9f = { $client } wants to run a command on { $host }: AI activity has it, waiting for you.
t56154080 = Paused: { $client } waits until you let it go on.
ta805a0f4 =
    { $n ->
        [one] { $client } is using this tab: { $n } command so far.
       *[other] { $client } is using this tab: { $n } commands so far.
    }
t6f36d148 = Let it go on
td619baa7 = Take access back
tdabeeb56 = No AI client is let in yet: Settings › AI adds one.
t5bc3e821 = Let an AI client read this pane for { $n } minutes?
tbabe0f81 = It reads the pane's text: what programs printed, and what you typed at the prompt. It types nothing. You can stop it at any time.
t59edc3e9 = Config files · { $category }
taf8f6d41 = placed: Enter places it again
ta22bb64e = { $name } · { $size } · permissions { $mode }
t0f76d445 = Where on { $host }
t1383f29b = Cannot place { $name }: { $e }
t5ca1c37e = Replace the one placed here until the tab closes
t55130ddc = What was there before still comes back when the tab closes.
t840a8b5a = Keep the one placed here
tb2bc8f3b = It stays when the tab closes.
t3ec4172b = { $path } holds it already.
t698a38cf = Place it to stay
t19537c52 = Place it until the tab closes
t1302797a = Then it is taken away.
tc95f7291 = Replace it, keeping the old one
tfb10a76a = As { $path }
t1e17fc0c = Replace it
t7fa127b9 = The one there now is gone.
t7e646019 = Replace the file there until the tab closes
t8c121382 = The one there now is set aside, and comes back when the tab closes.
td716b366 = { $path } is there already…
tdcc97a76 = Place at { $path }…
t59328aae = Placed { $name } at { $path } until the tab closes.
tfce33e2b = Placed { $name } at { $path }.
ta674430e =
    { $n ->
        [one] Took away { $n } config file left here from before.
       *[other] Took away { $n } config files left here from before.
    }
tccbb9d92 = Left { $path } as it is: it changed since it was placed.
tf7742770 = Kept encrypted as a config file, for this host, up to { $max } KB.
t63904f7b = A file on { $host } to keep in the vault
t8589664d = Kept { $path } in the vault: see Settings › Config files.
tbd123099 = Removing the config files placed…
t747af1aa = shellwing { $plan } is yours on this device.
t30d0a5c0 = The license key is removed from this device.
tf741233b = The vault is not open: open it to keep a license key.
t38dd3fb5 = Cannot keep the license key: { $e }
t6460fddf = Open a tab first
t0b55252f = Connect first
ta77bd589 = Notes for { $host }
tbb112cdf = Notes · { $category }
t26993482 = The window closed.
t3306232b = its collection's settings for { $names } wait until you allow them, on a tab to it
tb789bdac = Stop and close
tc626ae98 = Close the tab?
t853369a2 = It is still running: closing stops it on the hosts it has not ended on.
t11465c20 = the system's package manager
ta8cbd72e = the App Store
t1df799a1 = the Microsoft Store
t270e30ba = shellwing { $version } is out: { $by } updates it ({ $command }).
t34c8e3f2 = shellwing { $version } is out: { $by } updates it.
t2bfc1370 = No folder to download to.
t4cc4357e = shellwing { $version } is ready: it is installed when you quit, or now with Restart.
tbbbbda26 = Restart to update
t676409df = Update available
taee668c2 = Downloading… { $got } of { $total }
t4873b921 = Downloading… { $got }
t13806b73 = New host…
t4003f650 = Manage access…
t5f2231e7 = Give its key…
tdba41f83 = Secrets to change…
tca1caced = shellwing reads your SSH config and keys from this folder, and adds the hosts you trust to known_hosts.
t43080182 = shellwing syncs your vault through this folder.
t376f3374 = shellwing keeps session logs in this folder.
tf6a02287 = shellwing copies your hosts, settings and vault from this folder, shellwing.app's. shellwing.app keeps them too.
t3d64bce0 = Copied. Quit shellwing and open it again: it opens with the vault from shellwing.app.
tc0528c95 = Copied, without its key: quit shellwing and open it again, then open the vault with its passphrase or recovery key.
t14e43465 = Over SSH only
t85f58d76 = Snippets · { $category }
t3bbceccc =
    { $n ->
        [one] Enter · Alt+Enter: { $n } pane
       *[other] Enter · Alt+Enter: { $n } panes
    }
tff254ce3 = Snippet library…
t134e12f0 =
    { $n ->
        [one] { $n } ready command to add
       *[other] { $n } ready commands to add
    }
tcd0bb8f7 = Open a tab first · Alt+Enter: add…
t7556b445 = Enter types it · Alt+Enter: add…
t8f5c1ee7 = Library · { $tool }
t45260fd2 = Open a tab first: a snippet runs in the focused pane.
t57139bb8 = in this pane
tca97c422 =
    { $n ->
        [one] in { $n } pane
       *[other] in { $n } panes
    }
t6748f755 = { $snippet } · { $panes } · { $name } ({ $at } of { $total })
teaaf5750 = Will run
tb37e7456 = An environment this needs was deleted: edit the snippet.
t1a97d76a = loaded: Enter loads it again
t72699bd1 = Split the tab first: there is one pane to type in.
tf2b43783 = Close the pane?
t7958d376 = The connection to { $one } is open; closing ends it.
tbac763bb =
    { $n ->
        [one] { $n } connection is open; closing ends it.
       *[other] { $n } connections are open; closing ends them.
    }
t839d4e8b = Not allowed: { $e }
t3ffc1c98 = Cannot open a terminal: { $e }
t222eeef4 = shellwing cannot lock here: this system has no way to ask that it is you.
tf3732b18 = A connection is open; quitting closes it.
td41065cb =
    { $n ->
        [one] { $n } connection is open; quitting closes it.
       *[other] { $n } connections are open; quitting closes them.
    }
t2f44ed8c = Restart
tdab4b0cf = Restart to install the update?
tfa31f588 = Quit shellwing?
tb66945de = Syncing the notes before quitting…
tf7759ebb = Choose a host on the left to connect.
tdf659182 = Unlock the vault…
t1646a763 = Snippets, environments and config files are in it.
ta46c00f0 = Another tab to { $title }
tef0930dc = Split right, to { $title }
tfe6ae2e4 = Split down, to { $title }
t1c6c1637 = Close the tab
tfa86f71a = Stop typing in every pane
t047bdf97 = Type in every pane of this tab
t4780291e = All { $count } tabs, by host…
t9f86553f = Find in { $title }…
t8947128e = Save the output of { $title } as text…
t1c2d8b8c = Save the output of { $title } as HTML, with colors…
t87730020 = Stop logging { $title }
t2f1b2b25 = Log { $title } to a file
td567c539 = Hide the files
t13c5bc91 = Files on { $title }
t9f033387 = Forward a port through { $title }…
tbe80f7b5 = Unload environment: { $names }
t8ceaeff0 = Run on hosts…
t85a401b4 = Change theme…
td7560c88 = Hide the host list
t4754a8f9 = Show the host list
tdfc17c92 = Saved passwords and passphrases…
tc05449a1 = Lock the vault
ta4580143 = Lock shellwing
t8aad97ad = Sync now with { $place }
t6dbdbc5f = Secrets to change in { $name }…
t19bcc0de = Somebody who lost access could read them
t56bf0afe = Manage access to { $name }…
t63fb49f5 = Who may connect, edit or manage it
t57ffca8e = Give the key of { $name }…
tee158d1d = To the people granted it who wait for it
t74de6b57 = Sync passwords with a folder…
tc73a9bf6 = Sync passwords with a server…
taadea299 = Restart to install shellwing { $version }
tab699ac8 = shellwing { $version } is out…
t70ad7706 = Check for updates
t2c0113fa = New group…
t971f8deb = Undo import from { $app }
te6b404e6 = Edit host { $name }…
tbfa1762c = Edit hosts.toml
tf108a14d = Edit config.toml
tdd2847bb = No snippet for this host: add one in Settings › Snippets.
t4b38a37d = No config file for this host: add one in Settings › Config files.
t1b95315b = No environment for this host: add one in Settings › Environments.
td55512c8 = This host uses the theme `{ $t }` from hosts.toml; change it there.
tffe9e6a0 =
    { $n ->
        [one] Synced { $n } change from other devices.
       *[other] Synced { $n } changes from other devices.
    }
t9024ea9c = A note was changed on two devices: the other version is kept as { $title }.
tbe970732 =
    { $n ->
        [one] { $n } note was changed on two devices: the other version is kept beside it.
       *[other] { $n } notes were changed on two devices: the other versions are kept beside them.
    }
t6b22b8e8 = Somebody lost access to { $name }: its key is replaced. Change what they could read: Secrets to change in { $name }, in the palette.
t189f91dc = Somebody lost access to { $name }: its key is replaced.
tc6181798 = Another device started over at { $place }: this device stopped syncing there. Connect again in Settings › Sync to join the vault there.
t8cb8c8c3 = Sync: { $e }
t1d4ed983 = The other device refused to let this one in.
t410f845d = No device let this one in within 10 minutes. Ask again, or use the recovery key.
te7df26f8 = Pairing: { $e }
tfab743ab = Let { $device } into this vault?
tc6029096 = It gets everything the vault holds: passwords, keys, snippets and hosts. Approve only if { $device } shows the code { $code }.
te6edf55a = Approve
t78b7a6ee = The vault is locked
t5eb207c8 = Its passphrase opens it, or its recovery key (13 groups of four). Esc leaves it locked: Unlock the vault, in the palette, asks again.
t444b9525 = The system keychain lost the vault's key
ta628efeb = Its recovery key (13 groups of four) opens it, and puts the key back in the keychain.
ta753cd6b = { $name } is asking
tb78be92d = Or type the passphrase here.
t81044cdb = The vault's passphrase, or its recovery key
tbaa8dc18 = The recovery key
t3773d56a = The vault is open.
t7693053c = Not opened that way: { $e }
ta4c19926 = Type it again
te7d01782 = To be sure of it.
t04970b55 = There is no system keychain to keep the vault's key
t2fd0f1b3 = A passphrase keeps it instead: you type it when shellwing starts. At least { $min } characters. Esc: no saved passwords, keys or sync this time.
t25841dd8 = A passphrase for the vault
tf7ebf632 = It opens the vault where the system keychain cannot. At least { $min } characters.
tfef8d16e = Easy to guess: strength { $strength } of 4
t1c53c624 = Someone with this computer's files could find it and open the vault. Type it again to keep it, or type a stronger one instead: several unrelated words work well.
t74f54351 = For this computer only
t2b0ec831 = It keeps the vault's key here, and never leaves it. What syncs is sealed with other keys: the recovery key, and the sync passphrase if one is set.
tf2500b30 = A passphrase
tdcd34ef8 = That does not open it: { $e }.
t05ea3b39 = The vault stays locked: { $e }
tff7b3675 = Too short: at least { $min } characters.
t60aece29 = The two were not the same.
t02904a59 = Recovery key
t4cc7b1ae = Enter copies
t86925e9b = Write this key down and keep it safe.
t1de04861 = It opens the vault if the passphrase is forgotten; Settings › Vault shows it again.
t41eb3235 = The vault is ready; its passphrase keeps it.
tb612b2c2 = The passphrase opens the vault too now.
t41c038bf = No passphrase set: { $e }
tde75a705 = A passphrase that joins new devices
t703339bb = Typed on a new device that syncs the same folder, instead of the recovery key. Anyone who can read the folder can try to guess it: four or more unrelated words, at least { $min } characters.
ta0a73805 = A sync passphrase
t2ac4c55f = { $place } lets a passphrase join its vault
t14a40721 = The one set on a device that syncs (Settings › Sync). Secrets saved here are kept and merged.
t9fb2f5f5 = The sync passphrase
tb51562c6 = Too easy to guess (strength { $strength } of 4; 3 is needed). Several unrelated words work well.
t3aadb1e5 = Not set: this device does not sync.
tbf6d3ccf = Setting the sync passphrase…
t2bd178bc = New devices can join with the sync passphrase now.
t8229a0e7 = Not set: { $e }
taa884c51 = Joining…
t6d9d6813 = Cannot join: { $e }
t70c052c8 = Approve it on a device that syncs
tb533a5e4 = That device asks whether to let this one in; you check both show the same code.
te9ca27fa = Type the recovery key
t23f96b77 = The 13 groups of four from when syncing started.
t8cd53b17 = Type the sync passphrase
taf23bf2b = The one a device that syncs set to let new devices join.
taae11fcb = Start over here
t2f052f15 = Delete the vault there, for every device, and sync this one instead.
t3ef84906 = { $folder } holds a vault from another device: join it
t4724ef65 = It is deleted for every device. The devices that sync there stop syncing, and join the vault from here again. What each device holds stays on it.
t09c44b27 = Delete and start over
tf1213c1e = Delete the vault at { $place }?
t977f653f = Starting over…
td3aecb42 = Cannot sync: { $e }
t0e7c074b = Code { $code }
t24c15ff5 = { $device } asks whether to let this device in. Approve there if it shows this same code.
t6e41520f = Waiting for a device that syncs
ted2b04ee = Open shellwing on a device that syncs this folder: it asks whether to let this one in. Esc cancels.
t8eb0599a = Sync with this folder
tcf7fa2ce = Cannot keep the password: { $e }
tdc19bf2a = it is still opening
tad5847da = Cannot sync: the vault: { $why }.
t2a5f6a77 = This vault synced with another Microsoft account here
t09c91085 = Your devices sync through one Microsoft account's OneDrive. If you meant the one you used before, sign in with it instead; { $account } is another, where your other devices are not.
teaa1105d = Not connected: another Microsoft account.
t6eac4fcd = This vault synced with another Dropbox account here
t6eefe9fd = Your devices sync through one Dropbox account. If you meant the one you used before, sign in with it instead; { $account } is another, where your other devices are not.
t50118333 = Not connected: another Dropbox account.
t034ab2ca = This vault synced with another Google account here
t081948c0 = Your devices sync through one Google account's Drive. If you meant the one you used before, sign in with it instead; { $account } is another, where your other devices are not.
t49ca10e8 = Not connected: another Google account.
t6031bd93 = Use { $account }
tea99befd = Connecting to { $place }…
t5376e59a = What the vault keeps there is encrypted, but anyone can see how many hosts it holds and when your devices sync. A private repository is safer.
tbbd1ade5 = Use another repository
t8df04abb = Anyone can read this repository
t649a5b7d = Not connected: anyone can read this repository.
t4d2cf951 = Connecting…
t775cecf8 = The vault: { $why }.
t8992145b = Joined: this device syncs with { $place }.
t7eec807c = Cannot save where the vault syncs: { $e }
tccddb8cb = { $folder } holds a vault from another device.
t7915bff9 = Type its recovery key to share it. Secrets saved here are kept and merged.
t2418fa69 = That recovery key does not open it.
t6a984230 = Check each group of four; letters and case do not need to be exact.
t931d6f73 = Recovery key: XXXX-XXXX-…
t7bf69370 = Connected
t63758b2c = Other hosts · connected first
t80b2a794 = Install { $key } on…
t02f786c3 = { $key } goes on here once connected.
t33e2c7cb = no config directory
t054dfae0 = { $host } signs in with { $key } from now on.
t917924da = Cannot edit hosts.toml: { $e }
t966c9f6d = Saved { $name }.
t2c569ab8 = Collections need syncing with a shellwing server.
t27666c65 = Cannot list who waits: { $e }
te5720513 = Fingerprint { $fingerprint }: compare it with the one on their Profile page, then give.
t52d41370 = Suspended in the organization: they can have it once they are back.
t7c7319f3 = Has no encryption key yet: they sync the shellwing app with the server once.
td9e661ee = Everybody with access holds the key.
t2cdda213 = Give the key of { $name } to whom?
t5566362d = Cannot read who has access: { $e }
t7a59c6dc = { $permission }, a group
td007775d = Grant somebody…
tf1974207 = A person or a group of the organization
t7a73df49 = Who has access to { $name }
t430fba35 = Owner: has Manage already
td816223c = Suspended: has it once active again
t185fe798 = A group: everybody in it
t65fbe8e5 = Everybody of the organization has access already.
tc1a460bb = Grant { $name } to whom?
t9ca9aebd = { $detail } · now
t095b309e = Take access away
tf16d52b6 = The collection gets a new key, which they never have
tcfce5912 = What may { $who } do in { $name }?
tc39eb663 = { $who } no longer has access to { $name }.
tf84e42da = { $who } has { $permission } on { $name } now.
t73393a50 = { $who } has { $permission } on { $name }. Give them its key once they wait for it: Give the key of { $name }, in the palette.
tdf3aeb2c = Access was not changed: { $e }
tc0346301 = All changed: take this list away
t4e94b74c = Change each where it is used, then here in the collection.
t4bd96d3f = Somebody who lost access to { $name } could read these: change them
t4dd83f7b = { $name } has the key of { $collection } now.
t9260982f = The key was not given: { $e }
t58507cbd = Saved the group { $name }.
t2dbe70db = Deleted the group { $name }.
t57e0e370 =
    { $n ->
        [one] Imported { $n } host from { $app }.
       *[other] Imported { $n } hosts from { $app }.
    }
t96ae7881 =
    { $n ->
        [one] { $n } left out.
       *[other] { $n } left out.
    }
t21bfdf84 = The palette can undo it.
t5f37b9b7 = The import from { $app } is undone.
t02e04eec = Session logs need Plus.
t51796bc3 = Port 8080 here reaches localhost:80 as the server sees it.
t79226dc9 = Port 9000 on the server reaches localhost:3000 here.
t8be5905e = A SOCKS proxy on port 1080 here; connections go out from the server.
tfe049b9e = For this tab, until it is closed
te97c1f00 = To forward on every connection, add it to the host's forward list in hosts.toml.
t967ce868 = Syncing. Write this key down and keep it safe.
te0a56fe7 = The key of the synced vault.
ta32e11fd = Another device needs it to join; it also opens the vault if this device is lost.
t0cf7277a = the vault is still opening
tf97d3647 = No saved passwords: { $why }.
t2cd4c302 = Password for { $target }
t7512451f = Enter to forget
t328fcceb = Passphrase of { $key_path }
taee646ba = Cannot read the vault: { $e }
t586cd916 = Nothing saved yet: after a password works, the pane offers to save it.
t9bf01ace = Pairing cancelled.
t65900621 = Cannot take the list away: { $e }
te8ff7bb9 = Forgotten.
ted8446cd = Theme: { $name }
t744465b3 = Cannot read the key: { $e }
td554dbfe = the system keychain does not hold the vault's key: without a passphrase, only the recovery key would open it
t5426fdee = The vault opens with the system keychain alone now.
tcc4fe4d2 = Passphrase kept: { $e }.
t834965a4 = Presence
t30f109d1 = { $name } opens the vault now, as its passphrase does.
t92f8fdac = { $name } no longer opens the vault.
tc91b8040 = The vault is locked.
t2e6801fd = The vault cannot lock: the system keychain opens it, or it has no passphrase.
tc8dd0fb9 = The vault's key is out of the system keychain: each start asks for the passphrase.
tdbb24cfc = The key stays in the keychain: { $e }.
t4b5eba19 = New devices join with the recovery key, or by approving them.
t3ea0b584 = Not stopped: { $e }
tbdfd4327 = The system keychain keeps the vault's key now.
t4ba0ed42 = Stopped syncing. What is there and the secrets here are kept.
te92446ce = Cannot create the file: { $e }
t16df9b1f = No config directory.
t9abc648a =
    { $n ->
        [one] The vault locked: { $n } minute without use.
       *[other] The vault locked: { $n } minutes without use.
    }
t1ce3459e = Passwords cannot be saved: { $p }
t7d16e2ca = this computer
t50537e20 = Local terminal
t3023d2ae =
    { $n ->
        [one] Typing goes to { $listening } of { $n } pane. Click a pane's badge to leave it out or bring it back.
       *[other] Typing goes to { $listening } of { $n } panes. Click a pane's badge to leave it out or bring it back.
    }
t6ae11828 = Stop ({ $keys })
tfa0d176a = This computer
t7c2c53ba = Favorites
t0d7ec241 = read only
tb827ed42 = waiting for its key
t280d0e57 = Shared · { $org }
teb0bbef4 = Shared
t4b795631 = find a host, connect, run an action
t8ed35e75 = a new tab
teb891a97 = close the tab
ta7702de7 = next tab
tf70ede40 = go to a tab
t9489dcc2 = show or hide the host list
t8354c717 = Choose a host on the left to connect
t4f67c373 = or press { $keys } to find one, or to connect to user@host
t54bde893 = Added by { $client }, { $date }
t316bd4ec = Connects to its hosts; cannot change them
t8d9014d3 = Changes its hosts
td7aff116 = Manage
t7c52884e = Edits, grants access and gives the key
t2b0a441e = Shared in { $org }: everybody granted it sees its hosts, end-to-end encrypted.
tb7742f20 = Shared in an organization: everybody granted it sees its hosts, end-to-end encrypted.
tb315c6bd = Runs a command on this computer to connect: { $command }
t819b0018 = Goes through { $hosts } first, as this computer knows them
tde2adb5a = Forwards ports: { $forward }
t848bef88 = Lets the host use your ssh-agent while connected
ted3d4c0e = Lets its programs open windows here and read your keyboard (trusted X11)
t7d003faa = Lets its programs open windows here (X11)
tbda4f1d9 = Takes the host's key the first time without asking you
t0a40f947 = Types a command into its shell once connected: { $command }
tcf956656 = Name: another host has this name.
t6d4194b8 = Alias: another host uses this.
ta78b9fbd = The command is { $size } KB; { $max } KB at most.
t190cce46 = { $name }: a name takes { $max } characters at most.
t8a0064ca = { $name } is { $size } KB; a value takes { $max } KB at most.
t1c9f770c = { $count } variables; { $max } at most.
tdbf76954 = The variables come to { $size } KB; { $max } KB at most.
tf2bc7ef2 = The file is { $size } KB; { $max } KB at most.
td5e1ea7c = The note is { $size } KB; { $max } KB at most.
t7bb41ed9 = The image is { $size } KB; { $max } KB at most.
t085c57f3 = The note's images come to { $size } MB; { $max } MB at most.
tccae79a4 = Not an image that can be kept: a PNG or a JPEG.
ta1a9b215 = The shell did not take the variables: it is not at its prompt, or not a POSIX shell (sh, bash, zsh).
t0993a534 = It has no variables.
t3883bd87 = With the ones loaded, that comes to { $size } KB; a shell takes { $max } KB at most: unload one first.
t6d7302f2 = Server
tf09430d8 = Database
t72645431 = Web
tb23d4718 = Container
tce907b11 = Firewall
t922ed124 = Router
t34eddf06 = Storage
t674f73a8 = Home network
t5bc0161a = Compute
t53707c4e = Mail
t64215c53 = Desktop
tad4e4b8f = Bastion
t2ffcbe05 = Test
tdb330614 = Sync through a folder, WebDAV, S3, Git or a shellwing server; up to { $count } hosts given to AI.
t6ac3c7f4 = Sync through Google Drive, OneDrive, iCloud and Dropbox too, and AI and session logs without limits.
tec960429 = Plus, with shellwing cloud.
td589724e = Pro for an organization, by the person.
te47bf0ad = Trial, until { $day }
t78539927 = Until { $day }
taa03ef53 = Ended { $day }: it keeps working until { $until }.
t2339fb55 = Ended { $day }: Free since { $since }.
tb120175c = This is not a valid shellwing license key.
t10561845 = this device syncs with no shellwing server: connect one in Settings › Sync
t0ce953a7 = this device is not signed in to the server: connect again in Settings › Sync
t444612de = every host
tef9f1437 = changes arrive at once
t58ac831c = connecting; checked every minute meanwhile
t2933ae50 = checked every 30 seconds while open
tb198727a =
    { $n ->
        [one] busy; checked again in { $n } minute
       *[other] busy; checked again in { $n } minutes
    }
tb90fdfdb = checked every minute
td2fdfc60 = its password is not saved on this device: connect again in Settings › Sync
t63a0d436 = { $title } (from { $device })
t0e55da75 = { $title } (from another device)
te7d5212e = hosts not synced: { $e }
tf8592ea2 = settings not synced: { $e }
t60f438b7 = settings not written: { $e }
t00f3a4eb = hosts not written: { $e }
t37ca034c = Where it goes: a file's path from / or from ~/, such as ~/.kube/config.
ta5cf42ea = Nothing is at { $path }.
t0f1f752a = This host is not one of yours to change.
t0885207b = This host runs a command after connecting: add tmux to it in the host's settings.
tf982de37 = They do not wait for its key any more.
t3f9c8dd7 = Address: an address is needed.
t1a9d2c69 = Address: no spaces.
t240468fd = Alias: no spaces.
t48e7bff2 = Port: 1 to 65535.
t7b146164 = User: no spaces.
t96503d0f = Key: choose a key.
t868fa0cd = Keepalive: seconds, 0 to 3600 (0: none).
tf5b576a7 = Jump: a host cannot jump through itself.
t575e8c34 = Forward { $forward }: { $e }
t33a923dd = the password for { $target }
t847f4536 = the passphrase of { $path }
t1dca493f = A full-screen program is running: leave it, then try again.
t74f14cc8 = iCloud did not send a sign-in back: sign in again.
tcf615a6b = Another device started over at { $place }: this phone stopped syncing there. Connect again to join the vault there.
t7f6937e9 = iCloud is not available here.
t7c6654d9 = The vault is locked: open it in Settings, under Vault.
tbe5acf9e = A native SSH client for iPhone, iPad, Android, Linux, macOS and Windows.
t8dc21305 = Copied
t25d6e4bc = Unlock shellwing
t22b7de26 = { $biometry } or your passcode unlocks it.
t22c93782 = Your passcode unlocks it.
t8f2f0709 =
    { $n ->
        [one] { $n } session stays connected underneath.
       *[other] { $n } sessions stay connected underneath.
    }
tbb1215bb = iCloud is restricted on this device.
t5bc6f50e = iCloud is not available right now: check that you are signed in, in the Settings app.
t5e3a886e = This device is not signed in to iCloud: sign in in the Settings app, then try again.
t773e80be = No config files yet: files kept in the vault (a kubeconfig, an .npmrc), placed on a host from a session.
t6210bca9 = stays
t326d488a = Placed to stay
t596dc3ba = Placed, it stays when the session ends.
tcb169849 = Placed, it is taken away when the session ends.
td3506722 = Binary, { $size }: kept as it is.
t910b03ca = Replace from Files…
t94955dee = Only a text file can be imported here.
tad710134 = Permissions: three digits from 0 to 7, such as 600.
t31aa06de = No config files for this host. Keep them in Library › Files.
t2bd139bb = Place a config file
t72427900 = Replace the one placed until the session ends
tf442be28 = Place it until the session ends
t96406163 = Replace it until the session ends
t816e11b0 = Cannot place { $name }: { $error }
t10182ed5 = { $name } is at { $path } until the session ends.
t3b2e2230 = { $name } is at { $path }.
t3c800198 = If the vault syncs, it goes from your other devices too.
t200fdede = The folder and everything in it are deleted on { $host }.
td57ed776 = It is deleted on { $host }.
t3efaa7bd = Upload from Files…
t3f0de492 = Hidden files
t9dc3aa14 = Add
t486bedcf = Make
t1c6b8ca2 = Download the folder
t08dcb490 = Keep in the vault
t095d064e = Copy the path
t7055c52a = A name without /, please.
t431597d3 = Making { $name }…
t87125000 = Renaming…
ta17d02e6 = Deleting { $name }…
tf36570a5 = { $name } deleted.
t49917320 = Downloading { $name }…
t24b03450 = Opening { $name }…
t763593ef = Uploading { $name }…
t4d21b20c =
    { $n ->
        [one] Uploading { $n } item…
       *[other] Uploading { $n } items…
    }
t0b81da1e = { $name } uploaded.
tbf7cc840 =
    { $n ->
        [one] { $n } item uploaded.
       *[other] { $n } items uploaded.
    }
tbb0f5ffb = Keeping { $name }…
t71be4d4c = { $name } is in the vault: Library › Files.
ta4924204 = { $path } changed on { $host } since it was opened.
tf329d9b0 = Replace it with this
t2fe29775 = Not saved: { $error }
t3ff468c2 = A host's own theme wins over its group's. Choose the group in a host's editor to put the host in it.
t6801beba = Delete { $group }?
t8d5eff39 =
    { $n ->
        [one] Delete { $group }? Its { $n } host stays, in no group.
       *[other] Delete { $group }? Its { $n } hosts stay, in no group.
    }
te96206b1 = No color
ta204abe7 = as the server says
t22e1f2f7 = Alias
tfc47113a = Make a key for this host
tc4091336 = Make a key for { $host }
t14c6a565 = { $name } is new: the host does not have it yet. Connect once another way (a password), then install it from the session's menu.
t4c5dd8b2 = Tries the keys in the vault, then asks for a password, like ssh.
t85abc601 = A key file of another device: this phone signs in with the vault's keys.
t4b96b415 = Uses the keys in an ssh-agent: a desktop's; a phone has none.
t16c79e2d = Add a jump
t31e98c98 = Straight to the host. A jump goes through another host first (a bastion).
t7bd2a9c8 = Favorite: listed first
ta3e2fb16 = Keep the shell on the host (tmux)
t6b4d9cba = In tmux, a connection made again finds the same shell, its programs still running: the phone may lose it in the background. tmux has to be on the host; without it, the shell is as usual.
t2f5a3205 = Host keys
t46210079 = As in Settings
tc99d0b88 = Accept new ones
t2234971d = Known ones only
t13e524f5 = Keepalive (s)
tf8e77e19 = as in Settings
t4d6f66b8 = Another session
t4688b082 = Edit { $name }
t42b71640 = Waiting for somebody who manages it to give you its key.
t38d39c8f = Add a host
t0dc9c1a6 = A collection has a new key
t4672bd05 = Somebody lost access to { $name }: its key is replaced. Change what they could read: they are listed above your hosts.
tceb03600 = Add one with +, or sync the hosts of your other devices.
t1978793c = Give
t51bb693b = Give the key to { $name }?
t9bc44a22 = Permission
tffdfd275 = Access saved. Anybody newly granted waits for the key: give it from the key button.
t59c55f0a = Access saved.
tdd6ae665 = The connection was lost: the shell it opened again is a new one, and what ran in the old one has stopped.
tc65b7761 = Turn it on for this host
t835c083f = On { $host }, with its package manager:
t8201e0c7 = On the host, as its system installs it:
t6e43a7cd = Type it into the shell
ta492c163 = Type the first one into the shell
td263f566 = Typed into the shell: press Enter to run it.
tb7e0554e = Install tmux
tffd505cb = Or another program
t90547ea2 = Put its command in the host's Run after connecting.
t7fbbe969 = Don't suggest it for this host
t79539125 = From the next connection, { $host } opens in tmux.
tc1738579 = the Keychain said { $status }
tf645a165 = Envs
te3596034 = Part
ta8532270 = Library
tf81b77f9 = No snippets yet. Make one with +, or sync those of your other devices.
tbf3767c5 = No snippets for this host.
t63787b2e = Browse the snippet library
tbb9b10c7 = Filter snippets
t2bd643c4 = Offered
t327a596f = Everywhere
t0d904ce9 = Group: { $group }
t3fb3f6b3 = Host: { $host }
te4ce8331 = Press Enter after it
tc67c8f52 = Command
td02256f4 = {"{{"}name{"}}"} asks for a value when it runs; {"{{"}host{"}}"}, {"{{"}user{"}}"} and {"{{"}address{"}}"} come from the session.
te90c2175 = Runs with
t4ef64333 = Their variables are given to it alone, in a subshell, without showing their values.
tbcdba796 = No environments yet: variables kept in the vault, loaded into a session's shell without showing their values.
tab6d76ed = Hide values
t68f568ba = Show values
tae47acf2 = NAME=value, a line. A name with nothing after = keeps the value it has.
t9608e14a = Values shown hide again after a minute, or when you leave the app.
tf0ef55de = Not shown, of several lines: { $names }. The desktop shows them.
t02678451 = Show the values of { $name }
t4be168d5 = No notes yet.
t2e35a678 = Untitled
t4b4cbe3d = this host
t9d3e3253 = Delete this note?
tde67183a = Filter notes
tf651116c = Markdown
t905684dd = Show a sensitive note
t4d6ecc3d = For hosts…
t2d3653b2 = Insert an image…
t1440c15d = Note
tc5fceb9b = That image cannot be read.
t350fa483 = For hosts
t19519013 = Paid through your Apple Account, and renewed until you cancel it in the App Store. Plus bought on your Mac counts here too.
t45768d96 = Bold
t8db0c08d = Italic
t2504f1e4 = Strikethrough
t795db914 = Code
t8e08e589 = Link
tfc3003b5 = Heading
td70ceb7f = Table
ta6a77b16 = Outdent
t5f8d60db = Indent
t71fd4acf = Undo
t7412e5e9 = Redo
t5cadc433 = Hide the keyboard
t0f88a146 = Not done
t590ca79a = Image
t1d97162a = Tip
tc93c9dc5 = Important
t37c4fc8f = Warning
tec06ed06 = Caution
t483ac645 = No sessions open
t7a72807e = Open one from Hosts.
tb69a8aec = Sessions
t05dc6981 = Connect again
tf77c9aaa =
    { $n ->
        [one] { $n } minute
       *[other] { $n } minutes
    }
t71b42d62 = Lock
taaa2c58c = When shellwing starts, and after this long in the background, it hides until { $biometry } or your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
t5b7bea20 = When shellwing starts, and after this long in the background, it hides until your passcode says it is you. A light guard for a phone left unlocked: the sessions go on underneath.
td366e372 = This phone has no passcode, so nothing could ask that it is you.
t8ad2f046 = As the phone
t2c041143 = Text size
t7d96597f = History
tde3581cd = Sessions opened after a change take it. A pinch on the terminal sizes its text too; the size is this phone's own.
t48a98987 = New host keys
t2dd33559 = Accept them
t2483aa25 = Refuse them
t0877f108 =
    { $n ->
        [one] Every { $n } second
       *[other] Every { $n } seconds
    }
t25db363e = Connections
t25360db5 = A host's own, in its editor, wins. A key that changed is always refused: forget the host in Known hosts to accept its new one.
t8012e2b7 = iOS stops an app soon after it leaves the screen, and its connections with it. Reconnect makes a lost one again by itself, waiting longer each time, and at once when you come back; a host's shell kept in tmux (in its editor) is found as it was.
t7e7cad2b = SSH keys
tcdae5fca = Saved passwords
t12986dd4 = The vault is opening…
t8cae68cf = Passwords and keys, encrypted on this phone; its key is in the iOS Keychain, on this phone only.
t1a5ee459 = Configuration
tcdaeae19 = hosts.toml, in the app's own folder
t448c5c7c = Problem
ta5bda1d5 = No host keys known yet: a host's is kept the first time you connect.
t97c138ac = A hashed name
t25034152 = Forget the key of { $host }?
t51c13890 = It is shown to check again the next time you connect.
tbcb12ca7 = Filter by name
tcc9793a7 =
    { $n ->
        [one] { $n } snippet added: run it from a session's Snippets key.
       *[other] { $n } snippets added: run them from a session's Snippets key.
    }
t2b67b8d3 = Asked when it runs: { $names }. Once added, it is yours to edit.
te4d214e4 = None yet: add one in Library › Envs.
t71962a99 = Picked
t39f14b58 = shellwing may not use that folder.
t237ca793 = This phone syncs there now. The recovery key opens the vault on your other devices: write it down.
t9ad2489c = Place
t2d4f851d = Last synced
t6d9d33dc = not yet
tac696b8b = End-to-end encrypted: the place holds only what the vault's key opens. It syncs every minute while shellwing is open, and when something changes.
tf44b389c = { $device } asks to join
t329319cf = Approve only if it shows { $code }. It gets everything the vault holds: passwords, keys, snippets and hosts.
t49658daf = Devices asking
t7ca0b094 = Stop syncing on this phone?
t7b47ff6d = The vault stays here, and the copy at the place stays for your other devices.
tb119de8b = Waiting for a device that syncs there…
t5b4d0d2f = Open shellwing on it: it asks whether to let this phone in.
t89d183da = { $device } answered
tbc9bc44d = Approve on { $device } if it shows the same code.
tfb82a94e = Joined: this phone syncs there now.
t91dad0f8 = Where
t9cc53273 = Password or app password
t9deef30d = Endpoint: https://s3.eu-west-1.amazonaws.com
t6689bdf6 = Region (empty: auto)
t7c04f452 = Folder in the bucket (optional)
tcba15eff = Choose another folder…
tff5adbd9 = Sync the vault
tfd5abd9b = Another device's vault is there. Join it to get its hosts, keys, passwords and snippets on this phone.
tb3c83579 = Pair with a device that syncs there
t30025399 = Join
t1d59283c = XXXX-XXXX-…, 13 groups of 4
t20a260d4 = Join with the recovery key
t71d27652 = The passphrase set on the other device
t97bef16c = Join with the passphrase
tbeb79b84 = To start over instead
td364ab30 = shellwing did not start.
t0b506582 = shellwing's own storage in your iCloud: your Macs, iPhones and iPads signed in to the same Apple ID sync there. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted. On Windows, Linux and Android, use Google Drive.
t6ffb5a15 = A hidden folder of shellwing's own in your Google account's Drive: every device signs in with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted.
t679b365b = A folder another device syncs in too, such as shellwing's in iCloud Drive.
t9526bd07 = A private repository on GitHub, GitLab, Gitea or your own server, by its https:// address, with a token that may push there (on GitHub, a fine-grained token with Contents: read and write). Each change is a commit. The token is kept in this phone's vault.
t76c422df = The password is kept in this phone's vault, never in the place.
tb3578e13 = Column { $n }
tf0d5ffc7 = Row { $n }
tfd1fc961 = Load an environment
t3cd7dd37 = Keep it there
te025e6eb = Take it away now
t7fad2b94 = { $name }, placed until the session ends
t4f418d0b = Unload { $name }
t3ef97d99 = { $path } stays when the session ends.
tb65f4b23 = { $path } taken away.
t5e57676a = Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this device: allow it only if you trust them.
t3fd5ca20 = Save { $offer } in the vault? It is tried first next time.
tf423ea3c = Files (SFTP)…
t8b267127 = Load an environment…
te20662aa = Notes…
tdc9941e5 = Place a config file…
te5f3e2ad = Install a key on this host…
t92773890 = Left
t42f35940 = Up
ta4995035 = Down
t1e9e9f85 = Right
t6884a1b4 = Show the keyboard
t9c92000f = Keys in the vault
t1913ae2f = Make an Ed25519 key and install it
t93b96abd = A new key
teb44b03c = Kept in the vault, encrypted; only its public line goes to { $host }.
td8f1fd20 = Install a key
tcc1f38f4 = { $name } is on { $host }: it signs in from now on.
t1b42e91e = { $name } was on { $host } already.
td54cf94c = Its passphrase opens it, or its recovery key (13 groups of four).
td823bccd = No keys yet. Make one, then install it on a host from a session's menu: it signs in from then on, without a password.
t4f856dd8 = Share
te6d5f68b = Hosts that sign in with it need another way in.
ta2572fcb = Make a key
t97812638 = A new Ed25519 key
t698b5927 = Kept in the vault, encrypted, with your other secrets.
t8e21fd8c = Nothing saved yet. When a password typed in a session works, shellwing offers to keep it.
tdf0a144f = A key's passphrase
t5b101fa2 = Forget { $name }?
t736fd9ad = It is asked for again next time.
t91c53986 = Write it down and keep it apart from this phone. It opens the vault where nothing else can.
t45dffa07 = Show the vault's recovery key
t899a4de3 = Not confirmed: the key stays hidden.
t795937df = shellwing was not allowed its folder in Google Drive: sign in again and leave its box ticked
t3897e44e = Google did not give a token: { $e }
tdc03152b = Google wants you to sign in again: Settings › Sync
t113905d0 =
    { $n ->
        [one] { $n } session open
       *[other] { $n } sessions open
    }
td20a2320 = Close all
t218f9703 = Your fingerprint, face or screen lock unlocks it.
t0bc12e52 = Keep sessions connected
t1bfce276 = While a session is open, a notification shows it and Android keeps it connected.
taa2fc90d = Battery use
tbc0972ef = Unrestricted: Android leaves the sessions alone.
tfabc103e = Optimized: Android may close the sessions in the background. Tap to allow unrestricted use.
te5bb2bfe = Choose the place your other devices sync with. Another place starts a vault of its own there, which they do not see.
tc61cfef5 = A folder another app keeps in step with your other devices, such as Syncthing or Nextcloud: shellwing keeps its files in a shellwing folder in it, encrypted.

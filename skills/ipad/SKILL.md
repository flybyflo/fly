---
name: ipad
description: Start an iPad Pencil session for the current project, then handle the Pencil notes that arrive in this thread. The user draws on the running web app on an iPad, squeezes the Pencil, and the note lands here as a message with screenshots. Use this whenever the user says they want to work on the iPad, wants to use the Pencil app, says "ipad mode", asks to start the pencil relay, or when a message arrives that starts with "Pencil annotation from the iPad", even if the skill is not named.
---

# iPad Pencil session

The user marks up the running app with the Pencil iPad app. A relay from `pencil-devtools` runs on this Mac, saves each note to `<project>/.annotations/`, and posts it into a T3 Code thread. This skill starts that loop for the project in this thread and says how to answer the notes.

## Tools

- `pencil-devtools` lives at `~/Developer/pencil-devtools`. If it is missing, clone `https://github.com/flybyflo/pencil-devtools.git` there and run `pnpm install`. If it exists, `git -C ~/Developer/pencil-devtools pull --ff-only`.
- The relay is `~/Developer/pencil-devtools/relay/pencil-relay`. It needs Node 22.6 or newer and posts with `~/.t3/bin/t3`.
- The iPad reaches the Mac over Tailscale, so Tailscale must be on, on the Mac and the iPad. The relay trusts only devices of the Mac's own Tailscale user, so there is nothing to pair. The CLI is `tailscale`, or `/Applications/Tailscale.app/Contents/MacOS/Tailscale` when it isn't on PATH. `tailscale ip -4` prints this Mac's tailnet address.
- Its README describes every flag and the iPad gestures. Read it when something here is unclear.

## Start a session

1. **Keep screenshots out of git.** The project is this thread's workspace. If `.annotations/` is not ignored there, add it to the project's `.gitignore`. Screenshots of a work app must never be committed.
2. **Serve the app on the tailnet.** Reuse this project's dev server if it already listens on the tailnet address. A server from another project on that port would show the wrong app on the iPad, so stop it first. Otherwise start the project's dev script in the background, bound to that address: `next dev -H <ip>` for Next.js, `--host <ip>` for Vite, the framework's host flag otherwise. Binding to the IP avoids touching `next.config.*`, which fly gates. Note the port.
3. **Start the relay in the project root, in the background** (Claude Code: `Bash` with `run_in_background`; Codex: a background exec), and leave it running:
   `~/Developer/pencil-devtools/relay/pencil-relay --thread "$T3CODE_THREAD_ID" --app http://localhost:<port>`
   One relay per Mac uses port 4848. If another is listening (`lsof -iTCP:4848 -sTCP:LISTEN`), stop it and say which project it served.
4. **Check it.** The relay log says `listening`, and `curl -fsS -H "X-Pencil: 1" "http://<tailnet ip>:4848/config"` prints JSON whose `project` is this project and whose `appUrl` is the dev server.
5. **Tell the user** to open Pencil on the iPad. The app finds this Mac over Tailscale and connects without a prompt. The relay logs `<device> connected` once the iPad reaches it, and the dev server logs the page load. If the Mac does not show up, check these in order:
   - Tailscale is on, on the iPad.
   - The iPad and the Mac are signed in as the same Tailscale user. The relay log names refused devices.
   - On a fresh install the app knows no Mac yet. It learns this Mac from Bonjour, so the iPad needs the same Wi-Fi once, with Local Network access allowed. After that it finds the Macs on any network.

## Answer a note

Notes arrive as messages that start with "Pencil annotation from the iPad". For each one:

1. Read every screenshot it lists, and every REF image. The red ink is the instruction. The element hint is a guess from the ink's position, so trust the ink when they disagree.
2. Read a REF's computed-styles file only when the snip came from a live page. A snip of an image inside a post or a gallery describes the image viewer, not the design.
3. Make the change with the repo's usual workflow and checks. The dev server hot-reloads, so leave it running.
4. Keep chat messages short while working: the iPad shows the latest one as live progress next to the note.
5. Write one short sentence about what changed to the `.reply.txt` path the note gives. The iPad shows it when the note turns green.
6. If the ink has no readable instruction, change nothing and write that in the reply file, asking for a word or two. A guessed change on someone's work page costs more than a second note.

## Install or update the iPad app

Only on a Mac with Xcode and `xcodegen`, with the iPad connected by cable or paired in Xcode: `pnpm --dir ~/Developer/pencil-devtools ios:install`. The iPad needs Developer Mode on. The script signs with the Team ID from the Mac's Apple Development certificate.

## End the session

When the user is done, stop the relay and any dev server this skill started.

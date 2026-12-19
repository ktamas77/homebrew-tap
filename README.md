# ktamas77/homebrew-tap

Homebrew formulae for [@ktamas77](https://github.com/ktamas77)'s tools.

## abledump

A flight recorder for Ableton Live: a remote script that logs what happens in a set (clip
launches, notes, parameters) as JSON lines, and what you play on a Push or any other controller,
recorded or not. See [ktamas77/abledump](https://github.com/ktamas77/abledump).

```sh
brew install ktamas77/tap/abledump
abledump-link    # link the script into Live's User Library
```

Then restart Live and choose **abledump** as a Control Surface in Settings > Link, Tempo & MIDI.

## ablebuild

Rebuilds a Live performance in Arrangement View from an abledump log and the set you saved after
it: every clip where it played, every moved control as automation. See
[ktamas77/ablebuild](https://github.com/ktamas77/ablebuild).

```sh
brew install ktamas77/tap/ablebuild
ablebuild ~/abledump/LOG.jsonl SET.als    # writes "<set name> (rebuilt).als" next to the set
```

## agentop

`top`, but for your running coding agents — Claude Code, Codex, Grok, Gemini, and
Antigravity. See [ktamas77/agentop](https://github.com/ktamas77/agentop).

```sh
brew install ktamas77/tap/agentop
```

Then run:

```sh
agentop          # live dashboard
agentop --demo   # preview with sample data
```

## obstime

Pauses Siri / Apple Intelligence while OBS Studio runs on macOS, and resumes it when OBS quits.
See [ktamas77/obstime](https://github.com/ktamas77/obstime).

```sh
brew install ktamas77/tap/obstime
brew services start obstime   # run now and at login
```

## ablesim

A 3D Ableton Push in the browser that plays along with your Live Set, live from abledump or
replayed from its log. Transparent, for OBS. See [ktamas77/ablesim](https://github.com/ktamas77/ablesim).

```sh
brew install ktamas77/tap/ablesim
ablesim                        # then open http://127.0.0.1:9101/
brew services start ablesim    # or: run it now and at login
```

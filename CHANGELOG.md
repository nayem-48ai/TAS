# Changelog

All notable changes to this project are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/), and the project uses semantic
versioning.

## [2.0.0] — 2026-12-25

Recreated TAS skill synced with the live Speakee v2 API (`speakee.tnxbd.top`).

### Added

- **`library` command**: search the full 1,011-voice Speakee library (`-q`, `-l`, `-g`, `--limit`, `--json`).
- **`languages --stt`**: list the 36 STT language options (`auto` + 35 languages).
- **WAV output validation**: `-f wav` validated client-side and verified by `RIFF` header.
- **STT `--no-vad` flag**: toggle server-side VAD noise filtering (`vad_filter=0|1`).
- **Client-side validation** (exit 3) for `--format` (`mp3`/`wav`), `--speed` (`0.6–1.5`), `--volume` (`0.5–2.0`), and `--emotion`.
- **Substitute voice notice**: logs `WARNING: voice fallback: ...` when `X-Speakee-Substitute` is returned.

### Fixed

- Updated `presets.json`, `BUILTIN_PRESETS`, and `RECOMMENDED` to live Speakee voices (`Kian - Thoughtful Narrator` for `bn` story; `Anuj - Engaging Narrator`, `Kavya - Clear Briefing`, `Neha - Virtual Assistant` for `hi` presets), fixing Exit 3 preset failures.
- Replaced placeholder UUIDs in `VOICES_FALLBACK` with live Speakee voice UUIDs.
- Synced `VERSION`, `tas.py`, `manifest.json`, `SKILL.md`, and reference docs to `2.0.0`.

## [1.0.0] — 2026-11-11

First public release.

### Added

- **Offline voice fallback** for `bn`, `en`, `hi`: `voices()` and `models()`
  use bundled data when the API is unreachable, so voice-name resolution works
  without network.
- **Connection preflight**: `tts`, `conversation`, and `stt` fail fast with an
  actionable message when the API host is blocked (e.g. sandbox DNS
  allow-lists) instead of retrying blindly.
- **`manifest.json`** in the skill package.
- **Sandbox guidance** in SKILL.md and `references/troubleshooting.md`.

### Fixed

- Skill zip structure: one top-level `tas/` folder with `SKILL.md` inside, as
  required by claude.ai uploads.
- SKILL.md frontmatter uses only `name`, `description`, `license` (unknown
  keys such as `version` removed).
- Version numbers synced to `1.0.0` across VERSION, `tas.py`, `manifest.json`.
- Model list docs updated: `sonic-3.6`, `sonic-preview`, `sonic-3.5`,
  `sonic-3` (removed sunsetted `sonic-turbo` / `sonic-2`).
- `$S` is defined in SKILL.md examples; claude.ai install path documented.
- `references/troubleshooting.md`: removed non-existent `--word-timestamps`
  flag, clarified `--silence` is a conversation-mode flag.
- Aman Sens added to recommended Bengali voices.

## [2.3.2] — 2026-11-10

### Added

- **manifest.json** in `tas.skill` for Claude Code manual installation.

## [2.3.1] — 2026-11-10

### Fixed

- **Single voice by default.** `conversation` no longer treats incidental
  `Word:` lines (`Note:`, `Summary:`, `Q:`, `A:`, etc.) as speakers. Without
  `--map`, if the script has fewer than two distinct speakers or fewer than
  three labelled lines, it synthesizes everything with one narrator voice
  and prints a warning. Use `tts` for plain text.
- **Clearer mode choice.** SKILL.md now tells the agent to default to
  `tts` (one voice) for all non-dialogue text, and `conversation` only for
  real 2+ speaker scripts.

## [2.3.0] — 2026-11-10

### Added

- **Inline emotions** for `tts`, `uid`, and `conversation`: write `[happy]`,
  `[sad]`, `[angry]`, … anywhere in the text, or use an emoji (😊 😢 😡 😨 😮
  🥳 😌 😴 💔 🙏 …). The text is split where the feeling changes and each block
  is synthesized with its own `emotion` (same voice), then merged.
  - A `[Tag]` applies from its position until the next tag.
  - An emoji colours the whole sentence it appears in (last emoji wins) and is
    removed from the spoken text.
  - Unknown `[tags]` stay literal; `--no-emotion` disables detection.
  - Text with no markers produces byte-for-byte the same request as before.
  - `conversation` manifests now record each segment's emotion.

## [2.2.2] — 2026-11-10

### Added

- **Install by Prompt**: a copy-paste prompt in the README that installs the
  skill on *any* AI agent (clone → place → verify → report) without Node or
  `npx`. Works with opencode, Claude Code, Cursor, Codex, and others.

### Changed

- **Professional README**: the demo section now has live `<audio>` players and
  collapsible `<details>` blocks; a method picker table leads the install
  section; demo stats show real duration/size/QA values.
- Removed the "Cartesia" brand from the README; the project is now described
  as an unofficial client for the free TNxBD Studio (Speakee) API with Sonic
  models only.

## [2.2.1] — 2026-11-10

### Added

- `conversation` now prints a `WARNING` when two speakers resolve to the same
  voice, so AI vs. human (and narrator/commenter) always get **distinct**
  voices. Map each speaker to a different voice with `--map`.

### Fixed / documented

- `SKILL.md`: narrator/commenter (unprefixed lines) is mapped with the special
  key `narrator`; documented the 3rd-voice example and the distinct-voice rule.
- `SKILL.md`: install locations now include `~/.agents/skills/tas` (the
  `npx skills add` path); noted the skill name is `tas` (never `tts`).
- `README.md`: non-interactive install `npx -y skills add nayem-48ai/TAS -y -g`
  (avoids the scope prompt in headless agents), plus the Node/npm prerequisite
  and the `git clone` fallback when Node is unavailable.

## [2.2.0] — 2026-11-10

### Changed

- **Renamed the skill from `TTS` to `TAS`** (Text And Speech). Skill folder is
  now `skills/tas/`, the skill `name` is `tas`, the CLI is `scripts/tas.py`,
  and the install artifacts are `tas.skill` / `tas.zip`. The skill still does
  both text-to-speech (`TTS` command) and speech-to-text (`STT` command) — the
  new name just reflects both directions.
- **Online installation** from GitHub: `npx skills add nayem-48ai/TAS` and
  `git clone https://github.com/nayem-48ai/TAS.git`. README install section
  now leads with these one-liners.
- Cache directory renamed `~/.cache/speakee-tts` → `~/.cache/speakee-tas`;
  user agent `speakee-tts-skill` → `speakee-tas-skill`.

## [2.1.0] — 2026-11-10

### Added

- **STT command** (`stt`, `transcribe`, `subtitle`) — speech-to-text with
  word timestamps, automatic long-recording chunking, and SRT/VTT subtitle export.
- Automatic silent-aware chunking (`detect_silences` ffmpeg pass) splits long
  recordings near `--chunk-seconds`; each chunk is re-encoded to 16 kHz mono
  64 kbps MP3 to stay well under the ~4.5 MB upload cap.
- `--chunk-seconds`, `--no-chunk` (max ~3.5 MB), `--workers`, `--max-chars`
  (42), `--max-line-seconds` (6.0), `--no-word-timestamps` fallback, `--vtt`,
  `--srt-path`, and machine-readable STT `--json`.
- Auto-language first chunk, then reuse detected language across all chunks; warns
  on low confidence (< 0.5).
- Whisper English/Bengali transcription; SRT cue grouping and global timing
  clamp; exit code `3` = validation (e.g. upload too large).

## [2.0.0] — 2026-11-10

### Added

- Long-text chunking at sentence boundaries (`।`, `.`, `!`, `?`, `…`) with
  per-chunk caching and automatic merging.
- `verify` command and automatic post-synthesis audio QA: decode, duration,
  integrated loudness (ebur128), true peak/clipping, and silence analysis.
- `--json` machine-readable output for every command.
- Distinct exit codes: 1 error, 2 usage, 3 validation, 4 network/API, 5 QA.
- Voice presets (`news`, `story`, `assistant`, `audiobook`) and `presets`
  command, backed by `assets/presets.json`.
- `--srt` subtitle export for conversation mode.
- `--dry-run` plan output (chunks, requests, voices, output path).
- Text normalization: strips markdown, HTML, URLs, and emoji; `--raw` opt-out.
- ID3 metadata options: `--title`, `--artist`, `--album`.
- `Retry-After` support on HTTP 429; jittered exponential backoff.
- Progressive-disclosure docs: `references/api.md`, `references/voices.md`,
  `references/troubleshooting.md`.
- Repo packaging: README, LICENSE, CONTRIBUTING, CHANGELOG, VERSION,
  `scripts/selftest.sh`, `scripts/build-skill.sh`, `scripts/package.sh`,
  `tas.skill`.
- Public-release readiness: independent-project disclaimer, privacy /
  responsible-use / limitations sections, `SECURITY.md`, and GitHub Actions
  offline CI on Python 3.9/3.11/3.13.
- `.gitignore` keeps the installable `tas.skill` while ignoring build zips.
- Examples: Bengali dialogue, long English article, demo audio.

### Changed

- `SKILL.md` restructured around 10 non-negotiable rules and a 6-step workflow.
- Default speed remains 1.2; presets can override it.
- `--speed`, `--volume`, and `--emotion` now default to `None` internally so
  presets can supply values without overriding explicit user input.
- ffmpeg concat now encodes by output suffix (MP3/WAV/AAC) and always goes
  through a PCM intermediate.
- QA loudness warning range relaxed to −22…−12 LUFS to avoid false warnings on
  short clips.

### Fixed

- ffmpeg `libmp3lame inadequate AVFrame plane padding` failure when stitching
  MP3 segments (PCM intermediate).
- QA parser now uses ebur128's summary value instead of the first per-frame
  `I:` reading (−70 LUFS false failure).
- Conversation auto-mapping assigns distinct voices to non-narrator speakers.
- `--no-cache` temporary directories are always cleaned up.
- Deterministic output filenames (sha1 of content and parameters).

## [1.0.0] — 2026-11-10

### Added

- Initial skill: `tts`, `uid`, `conversation`, `voices`, `suggest`,
  `languages`, `models`, `cache-clear`.
- Parallel synthesis, retries, caching, preflight validation, ffmpeg stitching,
  `--manifest`, `--no-stitch`, `--loudnorm`, `--silence`, `--workers`.

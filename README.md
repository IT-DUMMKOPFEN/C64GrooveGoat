# C64 GrooveGoat

A multi-SID music editor for the Commodore 64 SID chip, by **IT-Dummkopfen**.
Version 1.4.3. Based on [GoatTracker 2](https://sourceforge.net/projects/goattracker2/)
by Lasse Öörni (Cadaver) and the
[GoatTracker 2 "Silver Fork"](https://github.com/joelricci/goattracker2) by Joel Ricci.

<img src="res/logo1024.png" width="160" alt="C64 GrooveGoat logo">

![C64 GrooveGoat playing "Solar Voyage" with 2 SIDs](docs/screenshot.png)

![A frame of the MP4 video export: one oscilloscope per voice](docs/video.png)

## Features

- Songs with **1, 2, 4 or 8 SID chips** (3, 6, 12 or 24 voices), all played in the editor
  with reSID / reSID-fp, spread over the stereo field
- SID addresses `$D400 $D420 $D440 $D460 $D480 $D4A0 $D4C0 $D4E0` by default, changeable
- All GoatTracker 2 editing functions: patterns, orderlists, instruments, wave / pulse /
  filter / speed tables, multispeed, 6581 / 8580, PAL / NTSC, microtonal tunings
- Undo (`CTRL+Z`) and redo (`CTRL+Y` / `CTRL+SHIFT+Z`), keyboard layout switch EN / DE so that
  the shortcuts follow the key labels on German QWERTZ keyboards
- Modern window: SDL 2, resizable, HiDPI, mouse support, toolbar, rounded buttons and panels,
  dialogs over the dimmed screen and 23 colour schemes with live preview - light (Paper,
  Lavender, Sand, Sky, Mint, Rose, Peach, Lemon, Latte, Solar Light), high contrast (Mono,
  HC Light, HC Dark, HC Yellow) and dark (Graphite, Frost, Ocean, Forest, Neon, Sunset, Amber,
  C64 Modern, Midnight)
- Instrument library with more than 5000 instruments for the 6581 and the 8580, with search,
  favourites, preview and ADSR graph
- Random instrument generator (bass, acid bass, bass drum, snare, hi-hat, tom, woodwinds,
  guitars, brass, strings, leads, pads, arpeggios, bells, effects) with SID filter options
  (type, resonance, cutoff, movement) that knows the differences of the 6581 and the 8580
- Graphical ADSR envelope in the instrument editor
- Piano keyboard over 8 octaves with the played notes of all voices in the voice colours
  (click a key to play a note, `CTRL+B` switches it on / off), also in the MP4 video and on
  the screen of runnable C64 programs (split into two rows of 4 octaves, works at every speed)
- MIDI keyboard input on Windows, macOS and Linux: edit mode enters the notes at the cursor,
  jam mode plays the instrument on all voices of all SIDs (chords), sustain pedal, device
  choice and test in the MIDI dialog (MIDI button in the status bar), hot plugging
- Project folder dialog at the start with the automatic backup (on / off, interval)
- Text fields with a cursor everywhere (click into the text, LEFT/RIGHT, HOME/END, word by word
  with CTRL / ALT, CMD+LEFT/RIGHT on a Mac, CTRL+V paste, CTRL+C copy, long texts scroll); dialog texts always stay inside their windows
- Drum + bass library instruments for 6581 and 8580: Kick+Bass, Snare+Bass, HiHat+Bass,
  Clap+Bass, Tom+Bass (36 new ones each per SID, `tools/mkcombos.py`)
- Improve (`CTRL+I`): automatic improvements of the current subtune - punchier drums, fuller
  and pushier bass, slides and vibrato in the melody, pulse width modulation, balance, gate
  timer fixes, echo on a free channel, bass filter sweeps, 6581/8580 filter adaptation and
  clean-up; instrument roles detected and changeable, A/B preview, backup before applying
- Join Songs (`SHIFT+F10`): load any number of `.sng` / `.ggt` songs into the current one as
  new subtunes or as a medley; identical instruments, table programs and patterns are shared,
  a backup of the current song is saved first, a check shows the result before joining
- Beat editor (`CTRL+D`): 959 drum beats plus a dice for new beats in the style of the subgenre, in 12 genres (Chiptune, Techno, EBM, Electro,
  Hip-Hop, Funk, Drum & Bass, Rock, Metal, House, Reggae, Latin) with variants, drum kits,
  swing, fills and random variations, written over the whole pattern of the cursor channel,
  or over the whole song: the beat follows the parts (quiet intro and outro, fuller choruses,
  fills before every new part, crashes);
  drum sounds from the instrument library or generated kits; looped preview without changing the song
- New song (`CTRL+G`): a composer for complete pieces -
  33 genres with their subgenres as templates (full songs with intro, verses, choruses, bridge
  and outro), 1-8 SIDs, 6581 / 8580, subtunes (title, in-game, game over jingle), new melody /
  new instruments, playing technique of the style; "Enhanced": composed for 8 SIDs, then
  calculated down to 1 or 2 SIDs. Composer 1.1: motifs and a theme, phrases with cadences,
  a tension arc over the song (energy per part), filter and pulse width moving with it, swing,
  ghost notes and fills; "Composer Classic" gives the pieces of version 1.0
- Song plan (`TAB` in New song): parts, bars, energy, chords, key, tempo and theme of the piece,
  editable; any AI chatbot can write the plan from an idea in plain English (copy the prompt,
  paste the answer); `.plan` files
- MIDI import (`CTRL+F`): grid and tempo map, roles of the parts,
  melody and bass lines, chords checked against the melody, arpeggios / stabs / pads / broken
  chords / counter melody, drums in the gaps, velocity and volume as sustain commands; 1, 2, 4,
  6 or 8 SIDs, "Convert again" for other arrangements
- Bass, Chords & Arps (`CTRL+P`): a bassline (32 bass figures) and / or chords and
  arpeggios for the voice of the cursor, from the chords recognised in the song or from the
  progression of a genre / subgenre; or a whole new SID (length, 1-8 SIDs) with bass, arpeggios
  and chords only - the melody and drum voices stay free; preview, dice, backup
- Speech generator (`CTRL+K`): English text or CMU phonemes become formant speech on one SID
  voice (the channel of the cursor) - instruments, wave / pulse / filter tables and pattern
  rows for the speed of your song (F03, F05, F06 ... or detected automatically), with voice,
  pitch, speed and melody options, preview and a text listing.
  Example: `examples/together_we_hunt.sng`
- Buttons for the pattern tools (transpose half step / octave, mark, mark all, select pattern,
  cut, copy, paste); every button - also in all dialogs - explains itself after 2 seconds
- Orderlist editor (`CTRL+O`): all voices of all SIDs side by side, each with its own length
  and loop; block selection, copy / cut / paste, duplicate, insert, delete, move, transpose,
  repeat, make shared patterns unique, play from here, undo
- Rows of new patterns per song (16, 72, 96 ... up to 128), saved with the song
- Backup copies: `NAME.bak` on save, automatic backup every 3 minutes into one file in the project folder (interval and on / off in the start dialog),
  crash recovery on the next start
- File formats: GoatTracker 2 `.sng` (1 SID), GoatTracker Stereo `.sng` (2 SIDs),
  C64 GrooveGoat `.ggt` (4 and 8 SIDs), GoatTracker instruments `.ins`
- Export with selectable player, zeropage and SID addresses:
  - SID files: PSID v2 (1 SID), v3 (2 SIDs), v5 multi-SID (4 and 8 SIDs)
  - runnable C64 programs with a player screen (logo sprites, song info, play time,
    subtune selection)
  - music-only PRG and BIN
- Audio export: WAV (16 bit, 44.1 / 48 kHz, stereo / mono, optionally every voice as its own
  file) and MP3 (LAME, 128-320 kbit/s, ID3 tags), with song length detection and fade-out
- Video export: MP4 (1280x720, H.264 + AAC) with an oscilloscope for every voice, arranged
  for 1, 2, 4 or 8 SIDs, song info, play time and a C64 rainbow progress bar
- Multi-SID 6502 playroutine (`src/mplayer.s`) that produces exactly the same SID register
  values per SID as the GoatTracker 2 playroutine
- Built-in manual with search and a chapter on the history of C64 SID music, keyboard reference, button help on mouse-over, welcome window,
  info dialog with all credits
- Output volume slider (0-100%, default 80%) with a soft limiter against clipping; the SID
  emulation runs in its own audio thread (no crackling when other programs are busy)
- Example songs in `examples/`: "Solar Voyage" (2 SIDs) and "The Monster Awakens" (1 SID, house / techno with a speech intro)

## Downloads

Ready-to-run packages for Windows 11 (x64), macOS (Apple Silicon and Intel) and Linux (x86-64, AppImage or tar.gz) are attached
to the [Releases](https://github.com/IT-DUMMKOPFEN/C64GrooveGoat/releases) of this repository
and can be built with `tools/package.sh` (see below).

## Building

The `Makefile` builds all three platforms from Linux:

    make TARGET=linux     # native, needs the SDL 2 headers and libSDL2
    make TARGET=appimage  # Linux for the AppImage, SDL 2 linked statically
    make TARGET=win       # Windows x64 with llvm-mingw and the SDL 2 mingw development files
    make TARGET=mac       # macOS arm64 with clang/lld, a macOS SDK and SDL2.framework
    make TARGET=macintel  # macOS x86_64 (Intel Macs, macOS 10.13 or newer), same tools
    tools/package.sh      # release packages in dist/

The toolchain locations can be set with `TOOLS=...` (see the top of the `Makefile`).
`src/gres.c` (fonts, logo, playroutines, manual) is generated by `tools/mkres.py`.
The MP3, AAC, H.264 and MP4 codecs (LAME, faac, minih264, minimp4) are included as source code
in `src/codecs` and built with the program.

## Tests

- `tests/multisid_test.sh` exports the GoatTracker example songs with the orderlists copied to
  2, 4 and 8 SIDs (direct and register buffer layouts, all playroutine options) and compares
  the SID register writes of every SID, emulated with `tools/sidtrace.c`, with the original
  single SID playroutine.
- `tools/sidtrace.c --c64` runs a runnable PRG with a minimal C64 environment;
  `tools/c64screen.py` renders its screen.
- `GG_PREVIEWTEST=1 groovegoat -E0` (or `-E1` for the 8580) previews every instrument of the
  library offline and lists the ones that stay silent; `GG_RANDOMTEST=folder` renders all
  random instrument recipes. `tools/fixlibrary.py` repairs the library instruments whose
  envelope is over within the first frame (used by `tools/package.sh`).
- `GG_REPLACETEST=1` / `GG_RANDOMREPLACETEST=1 groovegoat song.sng --export=/dev/null` replace
  every instrument of a song with library / random instruments and check that the rest of the
  song (all other instruments' table programs and all table commands in the patterns) stays the same.
- `GG_SCRIPT="..."` drives the user interface with scripted key presses and mouse clicks
  and takes screenshots (see `src/gautotest.c`).

## Command line

    groovegoat [options] [song]
    groovegoat song.ggt --export=song.sid
    groovegoat song.ggt --export=song.prg --format=prg
    groovegoat song.sng --render=song.mp3
    groovegoat song.ggt --render=song.mp4
    groovegoat song.sng --render=song.wav --stems
    groovegoat song.sng --speech="TOGETHER WE HUNT" --save=speech.sng
    groovegoat --compose=techno,42,90,2 --save=techno.sng
    groovegoat --midi=piece.mid,4 --save=piece.ggt
    groovegoat song.sng --bassline=2,pop,-1,0,7 --save=withbass.sng

See the manual (`docs/manual.txt`, also built into the program) for all options.

## License

GNU General Public License v2 or later (see `copying`). The C64 playroutines
(`player.s`, `altplayer.s`, `mplayer.s`) and the PRG player frontend (`frontend.s`) do not
fall under the GPL; the music created with C64 GrooveGoat can be used freely.
LAME and faac are licensed under the GNU LGPL, minih264 and minimp4 are public domain (CC0).
See `docs/credits.txt` for the credits and licenses of all used software.

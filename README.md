[![Astral Age Sprint: One Minute of Star Magic](https://make.fun/badge/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c.svg)](https://make.fun/bounty/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)
[![Rank](https://make.fun/badge/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c/vedreal/astral-age-01/rank.svg)](https://make.fun/bounty/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)
[![Reward](https://make.fun/badge/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c/vedreal/astral-age-01/reward.svg)](https://make.fun/bounty/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)

# Astral Age: One Minute of Star Magic

A 60-second vertical pilot for an 80s New Age space magic fantasy series,
made entirely by `make_video.py`: nebula skies, a chrome ringed planet,
glowing sigils, a swirling portal, a floating sky temple, and one hooded
traveller who opens the film on a cliff under the stars and closes it
holding a stolen star. The synth-pad soundtrack (Am9 - Fmaj7 - Cmaj7 - G6,
plus a pentatonic bell arpeggio) is synthesised in the same program.

Everything is original: procedural visuals and sound, no borrowed clips,
art, music, logos or characters, no real people.

## Files

- `video.mp4` — the pilot: 1080x1920, H.264 + AAC, 60 s.
- `keyframes.jpg` — the sheet of 8 stills the judge sees, made from
  `video.mp4` with the competition's exact ffmpeg commands (see `build.sh`).
- `make_video.py` — the program that made the video: renders 1440 frames
  at 540x960 (PIL + numpy) and the soundtrack (numpy -> WAV).
- `build.sh` — renders, assembles the MP4 with ffmpeg, makes the sheet.
- `main.py` — the make.fun entrypoint (standard library only): copies
  `keyframes.jpg` to `/output/entry.png` and prints that path.

## The eight shots

1. The Arrival — the hooded traveller on a cliff under a ringed planet.
2. Crystal Desert — walking between glowing neon crystals, twin moons.
3. The Sigil — the staff raises a rotating ring of runes in the sky.
4. The Portal — an iridescent vortex opens; the traveller walks in.
5. Through the Gate — a starfield tunnel of chrome tetrahedra.
6. The Sky Temple — a floating crystal temple above a cloud sea.
7. The Constellation — a star-being answers the traveller's call.
8. The Return — the same cliff as shot 1, now holding the star.

## Rebuild

```sh
./build.sh   # needs python3 with PIL + numpy, and ffmpeg/ffprobe
```

Deterministic: fixed seeds, so a rebuild produces the same video.

## Entry

make.fun bounty: [Astral Age Sprint: One Minute of Star Magic](https://make.fun/bounty/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)

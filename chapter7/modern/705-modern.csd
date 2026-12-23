<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 705-modern.csd: A Flute for Debussy
// Richard W. Dobson. From The Csound Book, chapter 7. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Flute@global:i   = ftgen(1, 0, 1024, 10, 1, 0.95, 0.1, 0.01, 0.01, 0.001)  // a flute-like wave
Vibrato@global:i = ftgen(2, 0, 1024, 10, 1)  // the vibrato, a sine

instr 705                                    // a flute with legato, vibrato and chiff
  dur:i = abs(p3)
  amp:i = p4
  freq:i = cpspch(p5)
  lastFreq:i = cpspch(p6)
  nextAmp:i = p7
  swell:i = max(p8, -amp)                      // never below silence
  peak:i = p9
  decay:i = p10
  glide:i = 0.02
  high:i = p5 > 9.01 ? 1 : 0
  cutoff:i = high == 1 ? 4000 : 2500

  tied:i = tival()                             // 1 if this note takes over another
  startAmp:i = tied == 1 ? amp : 0
  phase:i = tied == 1 ? -1 : 0                 // -1 keeps an oscillator running
  attack:i = tied == 1 ? 0.02 : 0.08           // a longer attack on a first note
  vibrato:i = 1

  if dur < attack + decay then               // squeeze the ramps into a short note
    attack = dur / 2 - 0.005
    decay = attack
    glide = 0.005
    vibrato = 0
  endif

  env:a = linseg(startAmp, attack, amp, dur - attack - decay, amp, decay, nextAmp)
  pitch:k = freq
  if tied == 1 && p6 != p5 then              // glide from the last pitch
    pitch = linseg:k(lastFreq, glide, freq, dur - glide, freq)
  endif

  chiff:a = 0
  if tied == 0 then                          // the breath at the start of a first note
    level:i = amp / 10
    puff:a = linseg(0, 0.005, level, 0.02, level * 0.5, 0.05, 0, 0, 0)
    noise:a = rand(puff)
    fixed:a = reson(noise, 3000, 500, 1, 1) + reson(noise, 6000, 1000, 1, 1)
    pitched:a = reson(noise, freq * 2, 20, 0, 1)
    chiff = high == 1 ? fixed * 3 + pitched * 0.1 : fixed + pitched * 0.2
  endif

  rise:i = peak > 0 ? dur * peak : attack      // 0 means as early as possible
  shape:a = linseg(0, rise, swell, dur - rise, 0)
  if vibrato == 1 then
    shape = shape * (0.5 + oscili:a(0.5, 4.5, Vibrato, 0.25))
  endif

  tone:a = oscili(env + shape, pitch, Flute, phase)
  outall(butterlp(tone, cutoff, 1) + chiff * 0.25)
endin
</CsInstruments>
<CsScore>
t 0 40 3 40 3 30

// measure 1
//ins  strt  dur     amp   pch    prevpch  nextamp  swell  peak  decay
i 705  0     -0.75   0.3   9.10   9.10     np4      0.6    0.5   0.05
i 705  +     -0.125  0.15  9.09   pp5      np4      0.03   0.5
i 705  +     0.125   0.15  9.11   pp5      0        0.03
i 705  +     -0.75   0.3   9.08   9.08     np4      0.6    0.8
i 705  +     -0.125  0.15  9.07   pp5      np4      0.03   0.5
i 705  +     0.125   0.15  9.09   pp5      0        0.03
i 705  +     -0.25   0.24  9.06   9.06     np4      0.3    0.35
i 705  +     -0.25   0.21  9.05   pp5      np4      0.015  0
i 705  +     -0.25   0.18  9.04   pp5      np4      0.03   0.4
i 705  +     0.25    0.12  9.01   pp5      0        0.06   0.7

// measure 2
//ins  strt  dur     amp   pch    prevpch  nextamp  swell  peak  decay
i 705  +     -0.75   0.45  9.10   9.10     np4      -0.45  0.65
i 705  +     -0.125  0.15  10.00  pp5      np4      0.03   0.5
i 705  +     0.125   0.15  9.11   pp5      0        0.03   0

// delayed vibrato on the last note, and a long final decay
//ins  strt  dur     amp   pch    prevpch  nextamp  swell  peak  decay
i 705  +     -0.5    0.24  9.10   9.10     np4      0
i 705  +     1.5     0.24  9.10   pp5      np4      0.3    0.2   0.5
</CsScore>
</CsoundSynthesizer>

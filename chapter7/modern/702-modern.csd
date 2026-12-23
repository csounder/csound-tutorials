<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 702-modern.csd: A More Elaborate Legato Instrument
// Richard W. Dobson. From The Csound Book, chapter 7. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Flute@global:i = ftgen(1, 0, 1024, 10, 1, 0.95, 0.1, 0.05, 0.01, 0.001)  // a flute-like wave

instr 702                                    // a more elaborate legato instrument
  dur:i = abs(p3)
  amp:i = p4
  freq:i = cpspch(p5)
  lastFreq:i = cpspch(p6)
  nextAmp:i = p7
  glide:i = 0.1                                // seconds of portamento
  attack:i = 0.05
  decay:i = 0.05

  tied:i = tival()                             // 1 if this note takes over another
  startAmp:i = tied == 1 ? amp : 0
  phase:i = tied == 1 ? -1 : 0                 // -1 keeps the oscillator running

  if dur < attack + decay then               // squeeze the ramps into a short note
    attack = dur / 2 - 0.005
    decay = attack
    glide = 0.005
  endif

  env:a = linseg(startAmp, attack, amp, dur - attack - decay, amp, decay, nextAmp)
  pitch:k = freq
  if tied == 1 && p6 != p5 then              // glide from the last pitch
    pitch = linseg:k(lastFreq, glide, freq, dur - glide, freq)
  endif
  outall(oscili(env, pitch, Flute, phase))
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp   pch   prevpch  nextamp
i 702  0     -1   0.3   7.03  7.03     np4
i 702  +     .    0.12  8.00  pp5      np4
i 702  .     .    0.66  7.06  pp5      np4
i 702  .     1    0.12  7.08  pp5      0
</CsScore>
</CsoundSynthesizer>

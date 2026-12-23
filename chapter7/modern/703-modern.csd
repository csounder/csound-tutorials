<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 703-modern.csd: Legato with Swells
// Richard W. Dobson. From The Csound Book, chapter 7. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Flute@global:i = ftgen(1, 0, 1024, 10, 1, 0.95, 0.1, 0.05, 0.01, 0.001)  // a flute-like wave

instr 703                                    // legato with swells
  dur:i = abs(p3)
  amp:i = p4
  freq:i = cpspch(p5)
  lastFreq:i = cpspch(p6)
  nextAmp:i = p7
  swell:i = p8
  rise:i = dur * p9                            // where the swell peaks: p9 is between 0 and 1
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

  shape:a = linseg(0, rise, swell, dur - rise, 0)
  outall(oscili(env + shape, pitch, Flute, phase))
endin
</CsInstruments>
<CsScore>
//ins  strt  dur    amp   pch   prevpch  nextamp  swell  peak
i 703  0     1      0.3   8.04  8.04     0        0.45   0.5
i 703  +     0.7    0.3   9.00  9.00     0        -0.21  0.4
i 703  +     -0.09  0.24  8.11  8.11     np4      0.15   0.05
i 703  +     -0.09  0.36  8.10  pp5      np4      0.21
i 703  +     0.09   0.45  8.09  pp5      0        0.27
i 703  +     -1     0.6   8.07  8.07     np4      0.3    0.6
i 703  +     1      0.3   8.06  pp5      0        0.15   0.2
</CsScore>
</CsoundSynthesizer>

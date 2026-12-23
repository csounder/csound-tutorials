<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 701-modern.csd: A Simple Legato Instrument
// Richard W. Dobson. From The Csound Book, chapter 7. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Flute@global:i = ftgen(1, 0, 1024, 10, 1, 0.95, 0.1, 0.05, 0.01, 0.001)  // a flute-like wave

instr 701                                    // a simple legato instrument
  dur:i = abs(p3)                              // a held note has a negative p3
  amp:i = p4
  freq:i = cpspch(p5)
  tied:i = tival()                             // 1 if this note takes over another
  phase:i = -1                                 // -1 keeps the oscillator running

  tigoto takeover                            // a tied note leaves the envelope alone
  phase = 0
  env:k = line(amp, dur, 0)
  takeover:

  level:k = env
  if tied == 1 then
    swell:k = linseg(0, dur / 2, amp, dur / 2, 0)
    level = env + swell
  endif
  outall(oscili(level, freq, Flute, phase))
endin
</CsInstruments>
<CsScore>
// p4: the held note sets the first level, the tied note sets the swell
//ins  strt  dur  amp   pch
i 701  0     -3   0.6   8.09
i 701  1.5   1.5  0.15  9.00
</CsScore>
</CsoundSynthesizer>

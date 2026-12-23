<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1906-modern.csd: LFO Waveforms from Tables
// Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 19. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i     = ftgen(1, 0, 65537, 10, 1)  // sine wave
Square@global:i   = ftgen(2, 0, 513, 7, 0, 0, 1, 256, 1, 0, -1, 256, -1, 0, 0)  // square wave
SawUp@global:i    = ftgen(3, 0, 513, 7, 0, 256, 1, 0, -1, 256, 0)  // sawtooth, up
SawDown@global:i  = ftgen(4, 0, 513, 7, 0, 256, -1, 0, 1, 256, 0)  // sawtooth, down
Triangle@global:i = ftgen(5, 0, 513, 7, 0, 128, 1, 256, -1, 128, 0)  // triangle

instr 1  // amplitude modulation with a waveform from a table
  iamp:i = 0.35
  ilfoamp:i = 0.15
  kamp:k = linen:k(iamp - ilfoamp, p3 / 3, p3, p3 / 3)
  lfofreq:k = linen:k(7, 0.5, p3, 0.5)
  klfoamp:k = linen:k(ilfoamp, p3 / 2, p3, p3 / 2)
  klfo:k = oscili:k(klfoamp, lfofreq, p4)
  sine:a = oscili:a(kamp + klfo, 110, 1)
  outall sine
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  lfo
i 1    0     3    1
i 1    3     3    2
i 1    6     3    3
i 1    9     3    4
i 1    12    3    5
</CsScore>
</CsoundSynthesizer>

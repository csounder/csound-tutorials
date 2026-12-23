<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 505-modern.csd: Names for Instrument Numbers
// John ffitch. From The Csound Book, chapter 5. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i   = ftgen(1, 0, 4096, 10, 1)  // sine
Hollow@global:i = ftgen(2, 0, 4096, 10, 16, 0, 14, 0, 12, 0, 10, 0, 8, 0, 6, 0, 4, 0, 2, 0)  // odd harmonics

instr 505
  amp:i = p4
  freq:i = p5

  env:k = linen(amp, 0.1, p3, 0.1)
  outall(oscil(env, freq, Sine))
endin

instr 506
  amp:i = p4
  freq:i = p5

  env:k = linen(amp, 0.4, p3, 0.1)
  outall(oscil(env, freq, Hollow))
endin
</CsInstruments>
<CsScore>
#define Flute    #i 505#
#define Clarinet #i 506#

//            strt  dur  amp   frq
$Flute.      0     5    0.3   440
$Clarinet.   2     3    0.33  220
</CsScore>
</CsoundSynthesizer>

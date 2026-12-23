<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1102-modern.csd: A Variable Waveform Oscillator
// Rajmil Fischman, 1997. From The Csound Book, chapter 11. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sound1@global:i = ftgen(1, 0, 8192, 10, 500, 750, 1000, 1250, 1000, 750, 500)  // sound 1
Sound2@global:i = ftgen(2, 0, 8192, 10, 1000, 1500, 2000, 2500, 2000, 1500, 1000)  // sound 2: the same ratios as sound 1
Sound3@global:i = ftgen(3, 0, 8192, 10, 3500, 0, 3000, 0, 2500, 0, 2000, 0, 1500, 0, 1000, 0, 500)  // sound 3: odd partials only

instr 1102
  amp:i = p4
  freq:i = p5
  attack:i = p6
  decay:i = p7
  table:i = p8

  env:k = linen(amp, attack, p3, decay)
  sig:a = poscil(env, freq, table)
  outall(sig)
endin
</CsInstruments>
<CsScore>
// sound 1
//ins   strt  dur  amp  frq  atk  dec  fun
i 1102  0     2    0.6  100  .05  0.5  1

// sound 2: same timbre, new pitch
//ins   strt  dur  amp  frq  atk  dec  fun
i 1102  3     2    0.6  110  .05  0.5  2

// sound 3: same pitch, new timbre
//ins   strt  dur  amp  frq  atk  dec  fun
i 1102  6     2    0.6  110  .05  0.5  3
</CsScore>
</CsoundSynthesizer>

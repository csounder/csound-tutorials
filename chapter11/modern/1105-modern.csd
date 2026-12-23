<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1105-modern.csd: White Noise and a Pulse Train
// Rajmil Fischman, 1997. From The Csound Book, chapter 11. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

instr 1105                           // white noise
  amp:i = p4
  attack:i = p6
  decay:i = p7

  env:k = linen(amp, attack, p3, decay)
  sig:a = rand(env)
  outall(sig)
endin

instr 1106                           // pulse train
  amp:i = p4
  freq:i = p5
  attack:i = p6
  decay:i = p7

  harms:i = int(sr / 2 / freq)       // as many harmonics as will fit
  env:k = linen(amp, attack, p3, decay)
  sig:a = buzz(env, freq, harms, Sine)
  outall(sig)
endin
</CsInstruments>
<CsScore>
// white noise
//ins   strt  dur  amp   none  atk  dec
i 1105  0     2    0.27  0     .1   .1
s
// pulse train
//ins   strt  dur  amp  frq  atk  dec
i 1106  1.5   2    0.9  75   .1   .1
</CsScore>
</CsoundSynthesizer>

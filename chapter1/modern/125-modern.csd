<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 125-modern.csd - Amplitude Modulated Sample
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)
Voice@global:i      = ftgen(5, 0, 0, 1, "hellorcb.aif", 0, 0, 0)
Attack2@global:i    = ftgen(10, 0, 513, 5, .01, 64, 1, 64, .5, 64, .99, 64, .6, 64, .98, 64, .7, 64, .97, 32, .8, 32, 1)

instr 125
  amp:i       = ampdbfs(p4)
  freq:i      = cpspch(p5)
  sample:i    = p6
  attack:i    = p7
  release:i   = p8
  attackTab:i = p9
  modDepth1:i = p10
  modDepth2:i = p11
  modFreq1:i  = cpspch(p12)
  modFreq2:i  = cpspch(p13)
  modTab:i    = p14

  env:k     = envlpx(amp, attack, p3, release, attackTab, 0.7, 0.01)
  modDepth:k = expon(modDepth1, p3, modDepth2)
  modFreq:k  = line(modFreq1, p3, modFreq2)
  lfo1:a     = poscil(modDepth, modFreq, modTab)
  sig:a      = loscil:a(1, freq, sample, 440)
  outall(sig * lfo1 * env)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur  dBFS  frq   sample  atk  rel  atkfn  modp1  modp2  modfr1  modfr2  modfn
i 125  0     9.7  -20   8.09  5       .01  .01  10     10     1      1.09    10.09   1
i 125  10    9.7  -20   8.09  5       .01  .01  10     1      10     10.09   1.09    1

</CsScore>
</CsoundSynthesizer>

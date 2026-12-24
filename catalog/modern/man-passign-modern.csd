<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-passign-modern.csd: All P-Fields in One Line
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 8

  dur:i, iamp:i, skiptime:i, attack:i, irelease:i, rvbtime:i, rvbgain:i passign 3

  kamp:k = linen:k(iamp, attack, dur, irelease)
  sig:a = soundin("fox.wav", skiptime)
  rampsig:a = kamp * sig
  effect:a = reverb(sig, rvbtime)
  rvbretrn:a = effect * rvbgain
  // mix dry & wet signals
  outs (rampsig + rvbretrn) * 0.57, (rampsig + rvbretrn) * 0.57

endin
</CsInstruments>
<CsScore>
//ins strt dur amp skip atk rel rvbt rvbgain
i 8   0    4   .3  0    .03 .1  1.5  .3
i 8   4    4   .3  1.6  .1  .1  3.1  .7
i 8   8    4   .3  0    .5  .1  2.1  .2
i 8   12   4   .4  0    .01 .1  1.1  .1
i 8   16   4   .5  0.1  .01 .1  0.1  .1

e
</CsScore>
</CsoundSynthesizer>

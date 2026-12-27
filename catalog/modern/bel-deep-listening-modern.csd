<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bel-deep-listening-modern.csd: Deep Listening Space
// Steven Yi. From The Csound Catalog: Dr.B's Bela Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

ga1@global:a init 0
ga2@global:a init 0
gdel@global:k init 0.7                      // Level of the long echoes, 0 to 1
gkFb@global:k init 0.9                      // How much comes back, 0 to 0.95
instr 1
  dry:k init 0.51                           // Dry level, 0 to 1
  wet:k init 0.4                            // Wet level, 0 to 1
  sig:a = diskin2:a("guitar.wav", 1, 0, 1)  // the live input
  outs sig * dry, sig * dry
  ga1 = ga1 + sig * wet
  ga2 = ga2 + sig * wet
endin

instr 2                                     // a long reverb that feeds a delay of two seconds
  fb0:a init 0
  fb1:a init 0
  al:a, ar:a reverbsc ga1, ga2, 0.95, 5000
  a1:a = tanh(al) + fb0
  a2:a = tanh(ar) + fb1
  fb0 = vdelay(a1 * gkFb, 2000, 10000)
  fb1 = vdelay(a2 * gkFb, 2000, 10000)
  outs a1 * gdel * 0.5, a2 * gdel * 0.5
  ga1 = 0
  ga2 = 0
endin
</CsInstruments>
<CsScore>
i 1 0 10
i 2 0 26
e
</CsScore>
</CsoundSynthesizer>

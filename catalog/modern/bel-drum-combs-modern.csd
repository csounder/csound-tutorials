<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bel-drum-combs-modern.csd: Drums in Two Combs
// Russell Pinkston. From The Csound Catalog: Dr.B's Bela Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  lpt:i = (p6 > 1 ? 1 / cpspch(p6) : p6) // p6 is either lpt or pch

  iscale:i = (p7 == 0 ? 1 : p7)     // optional final scaling factor

  sig1:a, sig2:a diskin2 "808loop.wav", 1, 0, 1

  sig1 = sig1 * p4                  // initial gain factor

  sig2 = sig2 * p4

  asum:a = sig1 + sig2              // mono mix for comb

  acomb:a = comb(asum, p5, lpt)     // p5 is reverb time

  acomb = acomb * iscale            // final scaling

  env:k = linen:k(1, 0.3, p3, 0.7)  // overall envelope

  sigl:a = sig1 + acomb             // add in the effect

  sigr:a = sig2 + acomb

  outs (sigl * env) * 0.34, (sigr * env) * 0.34

endin
</CsInstruments>
<CsScore>
// Test score for the drumcomb instrument

// nn st dur igain irvt ilpt-or-pch iscale

i 1 0    6 .6 .9 8.07 .2
i 1 0    6 .6 .9 7.07 .2
i 1 0    6 .6 .9 6.07 .2
i 1 0    6 .6 .9 5.07 .2
i 1 6    6 .7 .9 8.07 .2
i 1 6.1  6 .7 .9 7.07 .2
i 1 6.12 6 .7 .9 6.07 .2
i 1 6.13 6 .7 .9 5.07 .2
e
</CsScore>
</CsoundSynthesizer>

<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-vs-masses-modern.csd: Virtual Sound: Masses
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, .3, .3, .2, 0, .4)

// masses.orc

instr 1
  amp:i = ampdbfs(p4)
  frmin:i = p5
  frmax:i = p6
  frrng:i = frmax - frmin     // frequency range
  durmin:i = p7
  durmax:i = p8
  durrng:i = durmax - durmin  // duration range

from_there:
  // get a freq value
  kfrq:k = rand:k(frrng, -1)  // second argument (seed) is set to -1
  // not to get identical random patterns
  kfrq = abs(kfrq)
  ifrq:i = frmin + i(kfrq)
  // get a duration value
  kdur:k = rand:k(durrng, -1)
  kdur = abs(kdur)
  idur:i = durmin + i(kdur)
  // envelope
  env:k = linseg:k(0, 0.01, amp, idur - 0.01, 0)
  // re-initialization
  timout 0, idur, contin
  reinit from_there
contin:
  rireturn
  // synthesis
  a1:a = oscili:a(env, ifrq, 1)
  outall a1
endin
</CsInstruments>
<CsScore>
// masses.sco
// p1 p2 p3 p4 p5 p6
//ins act dur dB   min.freq max.freq min.dur max.dur
i 1   0   3   -1.4 400      600      .1      .2
</CsScore>
</CsoundSynthesizer>

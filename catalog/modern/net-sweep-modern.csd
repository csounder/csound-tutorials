<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-sweep-modern.csd: Two Filters Sweep Noise
// Barry Vercoe. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  duration:i = p3
  amp:i = p4
  noiseamp:i = 0.673
  startfilt:i = p5
  endfilt:i = p6
  attack:i = 0.01
  irelease:i = 0.1

  envelope:k = linen:k(amp, attack, duration, irelease)
  cutoffrq:k = line:k(startfilt, duration, endfilt)

  anoise:a = rand:a(noiseamp)
  filter1:a = butterbp(anoise, cutoffrq, cutoffrq / 10)
  afilter2:a = butterbp(filter1, cutoffrq, cutoffrq / 10)
  signal:a = afilter2 * envelope

  outall signal
endin
</CsInstruments>
<CsScore>
// sweep.sco
// from "Making Music with Csound"
// copyright 1997 MIT Press ed. Richard Boulanger & Barry Vercoe

//    strt  dur   amp  strtflt endflt

i 1 0.0  10.0 1.5 10000 20
i 1 10.0 5.0  1.5 20    10000
i 1 15.0 5.0  1.5 5000  500
i 1 20.0 2.5  1.5 50    5000
i 1 22.5 2.5  1.5 12000 100
s
i 1 0.0  20.0 1.3 10000 20
i 1 5.0  15.0 1.0 20    10000
i 1 10.0 10.0 0.9 5000  500
i 1 12.0 8.0  0.9 50    5000
i 1 15.0 5.0  1.2 12000 100
</CsScore>
</CsoundSynthesizer>

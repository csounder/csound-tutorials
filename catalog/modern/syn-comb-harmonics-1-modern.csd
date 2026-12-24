<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-comb-harmonics-1-modern.csd: Harmonics out of Grains
// RZcsound (Rob Z). From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1, .50, .74, .56, .80, .34, .18, .76, .61, .76)
Tab2@global:i = ftgen(2, 0, 8192, 10, 1)
Tab3@global:i = ftgen(3, 0, 8192, 20, 2)  // hanning
Tab4@global:i = ftgen(4, 0, 2048, -7, .005, 2048, .020)
Tab5@global:i = ftgen(5, 0, 2048, -7, .025, 2048, .100)
Tab6@global:i = ftgen(6, 0, 4096, 10, 1)

// 2000.03.22 13:04
// harmonics ver.1.0
// coded by RZcsound
// Rob Z
// orc
instr 1

  del1:a init 0
  del2:a init 0
  dur:i = p3
  amp:i = p4
  freq:i = p5
  ifn:i = p6
  cps:i = p7
  dens:i = p8
  ampoff:i = p9
  cpsoff:i = p10
  gfn:i = p11
  envfn:i = p12
  mgdur:i = p13
  lpt:i = p14
  lpt1:i = p15
  dlt1:i = p16
  dlt2:i = p17
  panr:i = sqrt(p18)
  panl:i = sqrt(1 - p18)
  fdbk:i = p19
  fungdur1:i = p20
  fungdur2:i = p21
  out1:a init 0
  out2:a init 0
  sig:a = oscili:a(amp, freq, ifn)
  // flanger
  delm:i = 8
  k1:k = oscil:k(delm, 0.5, 6)
  ar:a = vdelay3(sig, delm + k1, 1000)
  ar1:a = delay(sig, delm / 1000)
  aout:a = (ar + ar1) * 0.5

  gdur1:k = oscil:k(1, 1 / dur, fungdur1)
  gdur2:k = oscil:k(1, 1 / dur, fungdur2)
  sig1:a = grain(aout / p3, cps * (out1 + out2), dens, ampoff, cpsoff, gdur1, gfn, envfn, mgdur)
  sig2:a = grain(aout / p3, cps * (out1 + out2), dens, ampoff, cpsoff, gdur1, gfn, envfn, mgdur)
  sig3:a = grain(aout / p3, cps * (out1 + out2), dens, ampoff, cpsoff, gdur2, gfn, envfn, mgdur)
  sig4:a = grain(aout / p3, cps * (out1 + out2), dens, ampoff, cpsoff, gdur2, gfn, envfn, mgdur)
  filter:a = comb(sig1, 1, lpt)
  filter1:a = comb(sig2, 0.1, lpt1)
  afilter2:a = comb(sig3, 0.2, lpt)
  filter3:a = comb(sig4, 2, lpt1)
  filter4:a = comb(sig4, 3.5, lpt)
  filter5:a = comb(sig3, 3.5, lpt1)
  filter6:a = comb(sig2, 0.4, lpt)
  filter7:a = comb(sig1, 4, lpt1)
  filter8:a = comb(sig3, 0.5, lpt)
  filter9:a = comb(sig4, 5, lpt1)
  rev:a = sum:a(filter, afilter2, filter4, filter6, filter8)
  rev1:a = sum:a(filter1, filter3, filter5, filter7, filter9)
  del1 = delay(rev + del1 * fdbk, dlt1)
  del2 = delay(rev1 + del2 * fdbk, dlt2)
  out1 = rev + del1
  out2 = rev1 + del2
  dclick:k = linseg:k(0, 0.5, 1, dur - 1, 1, 0.5, 0)
  outs (out1 * dclick * panr) / 32768, (out2 * dclick * panl) / 32768
endin
</CsInstruments>
<CsScore>
// 2000.03.22 13:04

// harmonics v1.0

// coded by RZcsound

// sco

//     idur  iamp  ifreq  ifn   icps  idens  iampoff  icpsoff    igfn  ienvfn   imgdur     ilpt    ilpt1  idlt1   idlt2   pan  ifdbk  ifungdur1  ifungdur2

i 1 0 20 10000 2000 1 1 20 1000 1 2 3 .05 .005 .005 .55 .55 .5 .17 4 5
</CsScore>
</CsoundSynthesizer>

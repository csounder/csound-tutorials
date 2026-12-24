<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-spdist-modern.csd: A Moving Source
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 0, 28, "move2")  // from left front and left rear to the middle in front

ga1@global:a init 0
ga2@global:a init 0
ga3@global:a init 0
ga4@global:a init 0

instr 1                                         // uses GEN28 file "move2", as found in /manual/examples

  ifreq:i = 1
  kx:k init 0
  ky:k init 0
  time:k = line:k(0, 5.6, 5.6)                  // same time as in table 1 (="move2")
  dist:k = spdist(1, time, kx, ky)
  kfreq:k = (ifreq * 340) / (340 + dist)        // calculate doppler shift
  sig:a = diskin2:a("flute.aiff", kfreq, 0, 1)  // sound source is looped
  a1:a, a2:a, a3:a, a4:a space sig, 1, time, 0.1, kx, ky // use table 1 = GEN28
  ar1:a, ar2:a, ar3:a, ar4:a spsend             // send to reverb

  ga1 = ga1 + ar1
  ga2 = ga2 + ar2
  ga3 = ga3 + ar3
  ga4 = ga4 + ar4
  outq a1, a2, a3, a4

endin

instr 99                                        // reverb instrument

  a1:a = reverb2(ga1, 2.5, 0.5)
  a2:a = reverb2(ga2, 2.5, 0.5)
  a3:a = reverb2(ga3, 2.5, 0.5)
  a4:a = reverb2(ga4, 2.5, 0.5)
  outq a1, a2, a3, a4

  ga1 = 0
  ga2 = 0
  ga3 = 0
  ga4 = 0

endin
</CsInstruments>
<CsScore>
i 1  0 5.6  // same time as ktime
i 99 0 10  // keep reverb active
e
</CsScore>
</CsoundSynthesizer>

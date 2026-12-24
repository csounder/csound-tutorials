<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-syncloop-modern.csd: Syncgrain with a Loop
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 0, 1, "beats.wav", 0, 0, 0)
Tab2@global:i = ftgen(2, 0, 8192, 20, 2, 1)

instr 1

  olaps:i = 2
  grsize:i = 0.01
  freq:i = olaps / grsize
  ips:i = 1 / olaps

  istr:i = p4   // timescale
  ipitch:i = 1  // pitchscale

  sig:a = syncloop(1, freq, ipitch, grsize, ips * istr, 0.3, 0.75, 1, 2, olaps)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
i 1 0 6 .5
i 1 7 6 .15
e
</CsScore>
</CsoundSynthesizer>

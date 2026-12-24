<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-syncgrain-modern.csd: Syncgrain
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 0, 1, "fox.wav", 0, 0, 0)  // deferred table
Tab2@global:i = ftgen(2, 0, 8192, 20, 2, 1)

instr 1

  olaps:i = 2
  grsize:i = 0.04
  freq:i = olaps / grsize
  ips:i = 1 / olaps

  istr:i = 0.3   // timescale
  ipitch:i = p4  // pitchscale

  sig:a = syncgrain(1, freq, ipitch, grsize, ips * istr, 1, 2, olaps)
  outs sig * 0.85, sig * 0.85

endin
</CsInstruments>
<CsScore>
i 1 0 5 1
i 1 + 5 4
i 1 + 5 .8
e
</CsScore>
</CsoundSynthesizer>

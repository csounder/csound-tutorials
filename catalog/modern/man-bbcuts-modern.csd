<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-bbcuts-modern.csd: Beat Cutter in Stereo
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1  // Play an audio file

  left:a, right:a diskin2 "kickroll.wav", 1, 0
  outs left, right

endin

instr 2  // Cut-up stereo audio file.

  bps:i = 16
  subdiv:i = 2
  barlength:i = 2
  phrasebars:i = 1
  numrepeats:i = 8

  left:a, right:a diskin2 "kickroll.wav", 1, 0
  left, right bbcuts left, right, bps, subdiv, barlength, phrasebars, numrepeats
  outs left, right

endin
</CsInstruments>
<CsScore>
i 1 0 2
i 2 3 2
e
</CsScore>
</CsoundSynthesizer>

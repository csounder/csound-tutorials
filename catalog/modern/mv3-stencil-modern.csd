<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-stencil-modern.csd: Hide the Quiet Parts
// Unknown author. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 513, -7, 0, 256, 0.2, 256, 0)

instr 1

  kgain:k init 0.1  // *** non zero ***

  fsrc:f = pvsdiskin("fox.pvx", 1, 1)
  fsig:f = pvsgain(fsrc, kgain)
  fres:f = pvstencil(fsig, 1 / kgain, 1, 1)
  aout:a = pvsynth(fres)
  outall aout

endin
</CsInstruments>
<CsScore>
i 1 0 2.5
e
</CsScore>
</CsoundSynthesizer>

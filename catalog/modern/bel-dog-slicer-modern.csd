<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bel-dog-slicer-modern.csd: Sliced Voice
// Unknown author. From The Csound Catalog: Dr.B's Bela Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 0, 1, "hellorcb.aif", 0, 0, 0)

opcode sampleSlicer(amp:k, freq:k, minslice:k, maxslice:k, mininc:k, maxinc:k, ifn:i):a

  size:i = ftlen(ifn)

  phase:k init 0

  slice:k = random:k(minslice, maxslice)

  inc:k = random:k(mininc, maxinc)

redo:

  timout 0, i(slice), resume

  phase = (phase < (size - i(slice) * sr) ? phase + inc * sr : 0)

  reinit redo

resume:

  env:a = linseg:a(0, 0.01, 1, i(slice) - 0.02, 1, 0.01, 0)

  sig:a = lposcil3(amp, freq, 0, 0, ifn, i(phase))

  rireturn

  sig = sig * env

  xout sig

endop

// .orc

instr 1
  al:a = sampleSlicer(32000, 0.5, 0.101, 0.23, 0.1, 0.4, 1)
  ar:a = sampleSlicer(32000, 0.5, 0.105, 0.21, 0.1, 0.4, 1)
  outs al / 37664, ar / 37664
endin

instr 2
  sig:a = sampleSlicer(32000, 1, 0.1, 0.1, 0.005, 0.005, 1)
  outs sig / 37664, sig / 37664
endin
</CsInstruments>
<CsScore>
// .sco
i 1 0 5
i 2 6 5
</CsScore>
</CsoundSynthesizer>

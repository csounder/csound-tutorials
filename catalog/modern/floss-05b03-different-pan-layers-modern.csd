<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05b03-different-pan-layers-modern.csd: Layers That Come from Two Sides
// Bjørn Houdorf. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// Example by Bjorn Houdorf, March 2013

seed 0

instr 1
  trig:k = metro(0.8)               // Trigger frequency, instr. 2
  scoreline "i 2 0 4", trig
endin

instr 2
  tal:i = random:i(60, 72)          // random notes
  frq:i = cpsmidinn(tal)
  numpart1:k = oscili:k(4, 0.1, 1)
  numpart2:k = oscili:k(5, 0.11, 1)
  // Generate primary signal.....
  sig:a = buzz(0.1, frq, numpart1 * numpart2 + 1, 1)
  ipan:i = random:i(0, 1)           // ....make random function...
  sigL:a, sigR:a pan2 sig, ipan, 1  // ...pan it...
  outs sigL, sigR                   // .... and output it..
  ran1:k = randomi:k(0, 4, 3)
  ran2:k = randomi:k(0, 4, 3)
  sigdel1:a = delay(sig, 0.1 + i(ran1))
  sigdel2:a = delay(sig, 0.1 + i(ran2))
  // Make secondary signal...
  aL:a, aR:a reverbsc sig + sigdel1, sig + sigdel2, 0.9, 15000
  outs aL, aR                       // ...and output it
endin
</CsInstruments>
<CsScore>
i 1 0 60
</CsScore>
</CsoundSynthesizer>

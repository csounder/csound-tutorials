<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-dodgep187-modern.csd: Noise through a Pumping Filter
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 9, 0.5, 1, 0)  // half-sine

// dodge  p. 186-187.

instr 1
  idb:i = ampdbfs(p4)
  kbw:k = oscil:k(p5, p6, 1)     // set peak freq and rate of filter open/close, use F1
  a1:a = rand:a(idb)             // random signal
  filt:a = reson(a1, 0, kbw, 1)  // lopass filter random signal
  outall filt
endin
</CsInstruments>
<CsScore>
// DODGE  P. 186-187.

//      2=at    3=dur 4=db 5=peak freq  6=bw rate
i 1 0 1 -8.4 10000 1
i 1 1 . .    500   1
i 1 2 . .    10000 5
i 1 3 . .    500   5
i 1 4 . .    10000 20
i 1 5 . .    500   20
</CsScore>
</CsoundSynthesizer>

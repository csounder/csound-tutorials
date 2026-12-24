<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pvswarp-modern.csd: Warp the Formants
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  scal:k = p4
  shift:k = p5
  sig:a = soundin("fox.wav")                 // get the signal in
  fsig:f = pvsanal(sig, 1024, 256, 1024, 1)  // analyse it
  ftps:f = pvswarp(fsig, scal, shift)        // warp it
  tps:a = pvsynth(ftps)                      // synthesise it
  outs tps / 2, tps / 2

endin
</CsInstruments>
<CsScore>
// change scale
i 1 0 3 1
i 1 + . 1.5
i 1 + . 3
i 1 + . .25
// change shift
i 1 + . 1 0
i 1 + . . 300
i 1 + . . 0
i 1 + . . -300
e
</CsScore>
</CsoundSynthesizer>

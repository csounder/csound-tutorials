<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-warp-modern.csd: A Larger Head, a Smaller Head
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  scal:k = p4
  sig:a = soundin("fox.wav")                 // get the signal in
  fsig:f = pvsanal(sig, 1024, 256, 1024, 1)  // analyse it
  ftps:f = pvswarp(fsig, scal, 0)            // warp it
  tps:a = pvsynth(ftps)                      // synthesise it
  outs tps * 0.56, tps * 0.56

endin
</CsInstruments>
<CsScore>
i 1 0 3 1
i 1 + 3 1.5
i 1 + 3 3
i 1 + 3 .25
e
</CsScore>
</CsoundSynthesizer>

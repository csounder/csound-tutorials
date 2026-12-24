<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pvsifd-modern.csd: Track the Partials of a Drum Loop
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

instr 1

  fftsize:i = p4
  hopsize:i = p5
  ain:a = diskin2:a("beats.wav", 1, 0, 1)
  fs1:f, fsi2:f pvsifd ain, fftsize, hopsize, 1  // pvsifd analysis
  fst:f = partials(fs1, fsi2, 0.1, 1, 3, 500)    // partial tracking
  aout:a = resyn(fst, 1, 1.5, 500, 1)            // resynthesis (up a 5th)
  outs aout, aout

endin
</CsInstruments>
<CsScore>
// sine
//            size    hop
i 1 0 2 2048 512
i 1 3 2 1024 256
e
</CsScore>
</CsoundSynthesizer>

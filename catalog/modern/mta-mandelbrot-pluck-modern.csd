<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-mandelbrot-pluck-modern.csd: mta-mandelbrot-pluck
// From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by Scott Daughtrey [ST Music]

seed 0                                 // different random result at each run

gRvbL@global:a init                    // initialize global reverb
gRvbR@global:a init 
// table is 5th mode of Hungarian Minor Scale
gNotes@global:i = ftgen(0, 0, 0, 2, 6.07, 6.08, 6.11, 7.00, 7.02, 7.03, 7.06, 7.07, 7.08, 7.11, 8.00, 8.02, 8.03, 9.06, 8.07, 8.08, 8.11, 9.00, 9.02, 9.03, 9.06, 9.07)

instr Trigger
  Trig:k = gausstrig(1, 1.85, 1.5)     // randomly trigger mandel opcode and timing of note production
  kX:k = trandom(Trig, -1.6, 0)        // randomly select X coordinates
  kY:k = randomh(0, 1.2, 10)           // randomly select Y coordinates
  Iter:k, Outrig:k mandel Trig, kX, kY, 21 // set range of iterations between 0-21
  schedkwhen Outrig, 0, 0, "Mandel", 0, 0.7, p4, Iter // trigger Mandel instr and send relevant parameters
endin

instr Mandel
  Note:i = table(p5, gNotes, 0, 0, 0)  // table uses mandel iterations to select indexed notes from giNotes ftable
  Freq:i = cpspch(Note + p4)           // convert notes to cps
  if Freq == 10.07 then
  Freq = 7.07
  endif
  iRand:i = random(0.5, 0.99)          // randomize amplitude and pluck position (iPlk)
  Sig:a = wgpluck2(iRand, 0.3 * iRand, Freq, 0.2, 0.3)
  iPan:i = random(0.2, 0.8)            // randomize pan position
  aL:a, aR:a pan2 Sig, iPan            // pan each note
  outs aL, aR                          // output stereo signal
  gRvbL += aL * 0.3                    // send a little to global reverb channels
  gRvbR += aR * 0.3
endin

instr Reverb                           // reverb instrument
  aL:a, aR:a reverbsc gRvbL, gRvbR, 0.93, 2^14
  outs aL, aR
  clear gRvbL, gRvbR
endin
</CsInstruments>
<CsScore>
i "Trigger" 0  20 0
i .         .1 20 1
i "Reverb"  0  20
e
</CsScore>
</CsoundSynthesizer>

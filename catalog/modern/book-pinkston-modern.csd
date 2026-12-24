<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-pinkston-modern.csd: String by Pinkston
// Russell Pinkston. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// pinkston.orc
instr 1
  cps:i = cpspch(p5)
  sig:a init 0                // initialize delay line
  kcount:k init 1 / cps * kr  // initialize loop counter
  del:a delayr 1 / cps        // DELAY OF 1/cps SECONDS
  sig = tone(del, sr / 2)     // low-pass filter the output
  if (kcount < 0) kgoto resume // skip after delay line is filled
kloop:                        // fill delay with white noise
  sig = rand:a(p4, -1)
  kcount = kcount - 1
resume:
  delayw sig                  // delay write in
  if (kcount >= 0) kgoto kloop
  outs sig, sig
endin
</CsInstruments>
<CsScore>
// pinkston.sco
i 1 0 2 .61 6.00
i 1 2 2 .61 7.00
i 1 4 2 .61 8.00
i 1 6 2 .61 9.00
e
</CsScore>
</CsoundSynthesizer>

<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-draw-a-filter-modern.csd: Draw a Filter, Hear It
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode IR(ifn:i):i
  flen2:i = ftlen(ifn)
  flen:i = 2 * flen2
  iSpec:i[] init flen2
  cnt:i = 0
  copyf2array iSpec, ifn
  iIR:i[] = rifft:i(r2c(iSpec))
  irn:i = ftgen(0, 0, flen, 7, 0, flen, 0)
  while cnt < flen2 do
  tmp:i = iIR[cnt]
  iIR[cnt] = iIR[cnt + flen2]
  iIR[cnt + flen2] = tmp
  cnt += 1
  od
  copya2ftab iIR, irn
  xout irn
endop

opcode FIR(sig:a, ifn:i):a
  irn:i = IR(ifn)
  flt:a = dconv:a(sig, ftlen(irn), irn)
  xout flt
endop

// the curve of the filter: loudness from 0 Hz to half the sampling rate
gLow@global:i = ftgen(1, 0, 256, 7, 1, 8, 1, 8, 0, 240, 0)
gHoles@global:i = ftgen(2, 0, 256, 7, 0, 10, 0, 1, 1, 8, 1, 1, 0, 20, 0, 1, 1, 16, 1, 1, 0, 198, 0)
gHigh@global:i = ftgen(3, 0, 256, 7, 0, 50, 0, 40, 1, 166, 1)
instr 1
  sig:a = diskin2:a("fox.wav", 1, 0, 1)
  flt:a = FIR(sig, p4)
  outall linenr:a(flt, 0.02, 0.1, 0.01) * p5
endin
</CsInstruments>
<CsScore>
i 1 0   5.5 1 .8
i 1 5.5 5.5 2 1.2
i 1 11  5.5 3 1.5
e
</CsScore>
</CsoundSynthesizer>

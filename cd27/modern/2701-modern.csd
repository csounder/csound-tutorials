<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2701-modern.csd: Frequency Response Curve
// Erez Webman. From The Csound Book, CD-ROM chapter 27. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1  // frequency response curve
  // a sweep from 0 to 22 khz
  sweep:k = line:k(0, p3, 22000)
  ain:a = poscil:a(p4, sweep)
  // pass the sweep through the filter, or filter network
  flt:a = butterlp(ain, p5)
  // the level of the last 20 ms, in db
  kpeak:k = maxk(flt, metro(50), 1)
  kdb:k = dbamp(kpeak / p4 + 0.00001)
  printks "%6.0f HZ  %7.1f DB\n", p3 / 22, sweep, kdb
  outall flt
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp  cutoff
i 1    0     11   .2   6000
</CsScore>
</CsoundSynthesizer>

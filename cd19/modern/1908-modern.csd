<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1908-modern.csd: Comb Filters
// Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 19. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Table1@global:i = ftgen(1, 0, 8193, 10, 1)

// comb filters

instr 1                          // noisy wave to test the filters
  amp:k = linen:k(1, 0.001, p3, 0.01)
  gfreq@global:k = linseg:k(100, p3 / 2, 2000, p3 / 2, 100)
  anoise:a = rand:a(1)
  gsig@global:a = amp * anoise
endin

instr 2                          // inverse fir comb filter
  // notches at kfreq, 2*kfreq
  minfreq:i = 20
  feed:k = line:k(0, p3, 1)
  del:a delayr 1 / minfreq
  comb0:a = deltapi(1 / gfreq)
  delayw gsig
  aout:a = gsig - feed * comb0
  outall aout * 0.15
endin

instr 3                          // fir comb filter
  // peaks at kfreq, 2*kfreq
  minfreq:i = 20
  feed:k = line:k(0, p3, 1)
  del:a delayr 1 / minfreq
  comb0:a = deltapi(1 / gfreq)
  delayw gsig
  aout:a = gsig + feed * comb0
  outall aout * 0.15
endin

instr 4                          // iir comb filter
  // peaks at kfreq, 2*kfreq
  minfreq:i = 20
  kfeed:k = line:k(0, p3, 0.85)  // careful!
  del:a delayr 1 / minfreq
  comb0:a = deltapi(1 / gfreq)
  afeed:a = gsig + kfeed * comb0
  aout:a = atone(afeed, 10)
  delayw afeed
  outall aout * 0.1
endin

instr 5                          // inverse iir comb filter
  // peaks at kfreq, 3*kfreq
  minfreq:i = 20
  kfeed:k = line:k(0, p3, 0.85)  // careful!
  del:a delayr 1 / minfreq
  comb0:a = deltapi(1 / (2 * gfreq))
  afeed:a = gsig - kfeed * comb0
  delayw afeed
  outall afeed * 0.1
endin

instr 6                          // dry signal to compare
  outall gsig * 0.2
endin
</CsInstruments>
<CsScore>
//ins  strt  dur
i 1    0     6

// DRY NOISE
//ins  strt  dur
i 6    0     6
//ins  strt  dur
i 1    6.5   6

// INVERSE FIR
//ins  strt  dur
i 2    6.5   6
//ins  strt  dur
i 1    13    6

// FIR
//ins  strt  dur
i 3    13    6
//ins  strt  dur
i 1    19.5  6

// IIR
//ins  strt  dur
i 4    19.5  6
//ins  strt  dur
i 1    26    6

// INVERSE IIR
//ins  strt  dur
i 5    26    6
</CsScore>
</CsoundSynthesizer>

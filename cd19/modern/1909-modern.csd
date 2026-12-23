<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1909-modern.csd: Special Filters
// Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 19. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Table1@global:i = ftgen(1, 0, 8193, 10, 1)

// assortment of analog-like filters

instr 1           // noisy wave to test the filters
  amp:k = linen:k(1, 0.02, p3, 0.01)
  gfreq@global:k = linseg:k(100, p3 / 2, 2000, p3 / 2, 100)
  anoise:a = rand:a(1)
  gsig@global:a = anoise * amp
endin

instr 2           // resonant low-pass filter
  // 24 db lpb -> reson at fco
  // works great with white noise
  kres:k = line:k(0, p3, 1)
  kres = gfreq * (1 - kres)
  lpf:a = tone(gsig, gfreq)
  lpf = tone(lpf, gfreq)
  lpf = tone(lpf, gfreq)
  lpf = tone(lpf, gfreq)
  ares:a = reson(lpf, gfreq, kres, 2)
  outall ares * 0.12
endin

instr 3           // comb filter with a reson in the feedback loop
  minfreq:i = 20  // lowest expected comb frequency
  res:k = line:k(0, p3, 0.85) // careful!
  del:a delayr 1 / minfreq
  comb0:a = deltapi(1 / (2 * gfreq))
  rez:a = reson(comb0, gfreq, (1 - res) * gfreq, 1)
  feed:a = (gsig - rez)
  delayw feed
  aout:a = balance(rez, gsig)
  outall aout * 0.2
endin

instr 4           // low-pass comb filter
  minfreq:i = 20  // lowest expected comb frequency
  res:k = line:k(0, p3, 0.85)
  del:a delayr 1 / minfreq
  comb0:a = deltapi(1 / (2 * gfreq))
  lpf:a = tone(comb0, gfreq)
  feed:a = gsig - lpf * res
  delayw feed
  outall feed * 0.2
endin
</CsInstruments>
<CsScore>
//ins  strt  dur
i 1    0     8

// FOUR LOW-PASS FILTERS AND A RESON
//ins  strt  dur
i 2    0     8
//ins  strt  dur
i 1    8.5   8

// COMB WITH RESON
//ins  strt  dur
i 3    8.5   8
//ins  strt  dur
i 1    17    8

// LOW-PASS COMB
//ins  strt  dur
i 4    17    8
</CsScore>
</CsoundSynthesizer>

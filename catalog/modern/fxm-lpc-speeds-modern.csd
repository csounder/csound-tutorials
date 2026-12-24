<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-lpc-speeds-modern.csd: Brahms Speaks at Three Speeds
// Victor Lazzarini. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gifn@global:i = ftgen(0, 0, 0, 1, "fox.wav", 0, 0, 1)
gifw@global:i = ftgen(0, 0, 1024, 20, 2, 1)
instr 1
  off:k init 0
  kts:k = p4  // timescale
  a1:a = diskin:a("mu_brahms.aif", 1, 0, 1)
  a3:a = lpcfilter(a1, off, 1, gifn, 1024, ksmps, gifw)
  off += ksmps * kts
  if off > ftlen(gifn) then
  off = 0
  endif
  a3 = dcblock(a3)
  outall a3 * 2.2
endin
</CsInstruments>
<CsScore>
i 1 0  10 1
i 1 10 10 .55
i 1 20 10 1.5
</CsScore>
</CsoundSynthesizer>

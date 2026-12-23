<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3005-modern.csd: Snapshots of Reson
// Kim Cascone. From The Csound Book, CD-ROM chapter 30. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  anoise:a = rand:a(2000 / 32768)    // white noise
  kline:k = line:k(2000, p3, 0)      // sweep for the filter
  filt:a = reson(anoise, kline, p4)  // bandwidth
  bal:a = balance2(filt, anoise)     // this controls peaking
  dispfft bal, 0.5, 4096             // pictures, in csound on your computer
  outall bal * 3
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  bandw
i 1    0     5    75
i 1    5.5   5    10
i 1    11    5    400
</CsScore>
</CsoundSynthesizer>

<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2102-modern.csd: A Pitch Tracker and Harmonizer
// Barry Vercoe. From The Csound Book, chapter 21. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 2102                                   // pitch tracking harmonizer
  voice:a = reson(diskin2:a("sing.aif", 1), 0, 3000, 1)        // for a microphone: inch(1)
  spec:w spectrum voice * 32768, 0.02, 6, 24, 12, 1, 3         // form a spectral data type
  oct:k, amp:k specptrk spec, 1, 6.5, 8.9, 7.5, 10, 7, 0.7, 0, 3, 1       // find the pitch
  aligned:a = delay(voice, 1024 / sr)                          // time align pitch and audio
  choir:a = harmon4(aligned, oct, 1.25, 0.75, 1.5, 1.875, 0, 6.5)         // add four new parts
  outch(1, aligned * 0.5, 2, choir * 0.25)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 2102  0     3
</CsScore>
</CsoundSynthesizer>

<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pvsbandr-modern.csd: Spectral Band-Reject
// Joachim Heintz. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ; example written by joachim heintz 2009

instr 1
  Sfile:S = "fox.wav"
  lowcut:k = 100
  lowfull:k = p4
  highfull:k = p5
  highcut:k = 2000
  ain:a = soundin(Sfile)
  fftin:f = pvsanal(ain, 1024, 256, 1024, 1)              // fft-analysis of the audio-signal
  fftbp:f = pvsbandr(fftin, lowcut, lowfull, highfull, highcut) // band reject
  abp:a = pvsynth(fftbp)                                  // resynthesis
  outs abp * 2.6, abp * 2.6
endin
</CsInstruments>
<CsScore>
// lowfull highfull
i 1 0 3 200 1900
i 1 + 3 100 1500
e
</CsScore>
</CsoundSynthesizer>

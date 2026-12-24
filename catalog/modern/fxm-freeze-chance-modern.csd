<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-freeze-chance-modern.csd: Freezing by Chance
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

// ; example written by joachim heintz 2009

seed 0

instr 1
  fftsize:i = 1024
  overlap:i = fftsize / 4
  winsize:i = fftsize
  winshape:i = 1                                          // von-Hann window
  Sfile1:S = "fox.wav"
  ain:a = soundin(Sfile1)
  freq:k = randomh:k(0.7, 1.1, 3)                         // probability of freezing freqs: 1/4
  amp:k = randomh:k(0.7, 1.1, 3)                          // idem for amplitudes
  fftin:f = pvsanal(ain, fftsize, overlap, winsize, winshape) // fft-analysis of file
  freeze:f = pvsfreeze(fftin, amp, freq)                  // freeze amps or freqs independently
  aout:a = pvsynth(freeze)                                // resynthesize
  outall aout * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 2.757
e
</CsScore>
</CsoundSynthesizer>

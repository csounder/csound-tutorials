<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pvspitch-modern.csd: Pitch from a Spectrum
// Richard Boulanger, Menno Knevel. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// by Richard Boulanger & Menno Knevel 2021

gwave@global:i = ftgen(0, 0, 4096, 10, 1, 0.5, 0.333, 0.25, 0.2, 0.1666)

instr 1

  fftsize:i = 1024
  wtype:i = 1                        // hanning window
  a1:a = soundin("flute.aiff")
  fsig:f = pvsanal(a1, fftsize, fftsize / 4, fftsize, wtype)
  kfr:k, amp:k pvspitch fsig, p4     // estimate pitch, use treshold settings
  adm:a = poscil:a(amp, kfr, gwave)  // sawtooth gets pitch from the flute
  outs adm, adm

endin
</CsInstruments>
<CsScore>
// treshold
i 1 0 3 .1
i 1 3 3 .01
i 1 6 3 .001
e
</CsScore>
</CsoundSynthesizer>

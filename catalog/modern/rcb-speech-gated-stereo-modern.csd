<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-speech-gated-stereo-modern.csd: Two Gates, Left and Right
// Unknown author. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1)

instr 1
  setksmps 1
  dclick:k = linen:k(1, 0.1, p3, 0.1)
  freq1:k = expon:k(p6, p3, p7)
  freq2:k = expon:k(p7, p3, p6)
  lpl:k = loopseg(freq1, 0, 0, 0, 0.01, p4, 1, 0)
  lpr:k = loopseg(freq2, 0, 0, 0, 0.01, p4, 1, 0)
  sigl:a, sigr:a diskin "hamlet-stereo.aif", 1
  sigl = sigl * lpl
  sigr = sigr * lpr
  outs sigl * dclick, sigr * dclick
endin
</CsInstruments>
<CsScore>
// ENTER BPM HERE!

// ENTER BEATS PER MEASURE HERE!

i 1 0 4 1 440 6 0.75  // 1 bar ofsixteenth to quarter notes

i 1 4 4 1 440 3 192  // 1 bar ofsixteenth to quarter notes

i 1 8 4 1 440 6 768  // 1 bar of eighth note triplets morphing to sixteenth trips

i 1 12 4 1 440 3 768  // 1 bar ofsixteenth to quarter notes

i 1 16 4 1 440 3 1536  // 1 bar ofsixteenth to quarter notes

i 1 20 4 1 440 3 3072  // 1 bar ofsixteenth to quarter notes

i 1 24 4 1 440 3 6144  // 1 bar ofsixteenth to quarter notes
</CsScore>
</CsoundSynthesizer>

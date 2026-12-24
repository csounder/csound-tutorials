<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-speech-plate-modern.csd: Speech in a Tube
// Unknown author. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 0, 1, "hellorcb22.aif", 0, 0, 0)
Tab2@global:i = ftgen(2, 0, 0, 1, "beats22.wav", 0, 0, 0)
Tab3@global:i = ftgen(3, 0, 0, 1, "fox22.wav", 0, 0, 0)
Tab4@global:i = ftgen(4, 0, 0, 1, "Seashore22.wav", 0, 0, 0)

instr 1

  kst:k = line:k(0.2, p3, 2)      // vary loopstartpoint
  aout:a = flooper2(0.8, 1, 0, kst, 0.05, p5, 0, 2)

  freq1:a = line:a(100, p3, 2000)
  freq2:a = line:a(1200, p3, p4)  // vary second frequency in the score
  cutoff1:k = 3000
  cutoff2:k = 1500
  feedback1:k = 0.25              // the sum of the two feedback
  feedback2:k = 0.25              // values should not exceed 0.5
  sig:a = wguide2(aout, freq1, freq2, cutoff1, cutoff2, feedback1, feedback2)
  sig = dcblock2(sig)             // get rid of DC
  outs sig * 0.46, sig * 0.46

endin
</CsInstruments>
<CsScore>
i 1 0 8 1200 1  // freqency of afreq2 remains the same
i 1 9 8 100  4  // freqency of afreq2 gets lower

//  i 1   0   $INF

e
</CsScore>
</CsoundSynthesizer>

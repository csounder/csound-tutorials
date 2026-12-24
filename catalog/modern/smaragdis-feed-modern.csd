<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-feed-modern.csd: All-Pass Filter from Its Parts
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 1, "hamlet.aif", 0.01, 1, 1)

// I think that's page 231.
// Note how neat the orcestra is.
// Maybe you won't learn to do feedback.
// But learn to make tidy orc files!
// ftable 1 is the original sound
// Use a speech segment it sounds best!
// (Don't use a sine wave, you won't the allpass!)

instr 1
  idelay:i = 0.05
  igain:i = 0.7
  a2:a init 0

  a1:a = oscil:a(1.65, 1000, 1)  // this is the input
  a1 = a1 + a2 * igain           // this is the (+) after the input and the (*<-g) before that
  a2 = delay(a1, idelay)         // this is the delay
  outall a1 * (-igain) + a2      // this is the (*<-(-g)) and (+) before output
endin
</CsInstruments>
<CsScore>
i 1 0 2
</CsScore>
</CsoundSynthesizer>

<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-reinit-comb-modern.csd: Change What Cannot Change
// Unknown author. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

instr 100

  RevTime:k init 0.1                     // Reverb time, 0 to 10
  LoopTime:k init 0.5                    // Loop time, 0 to 0.5
  LoopUpdated:k = changed(LoopTime)

  // grab our input signal
  aIn:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input

  // specify were re-init will start from
beginReInit:
  Loop:i = i(LoopTime)
  aComb:a = comb(aIn, RevTime, Loop + 0.001)
  outs aComb * 0.85, aComb * 0.85

  if (LoopUpdated == 1) then
  reinit beginReInit
  endif
endin
</CsInstruments>
<CsScore>
i 100 0 36
</CsScore>
</CsoundSynthesizer>

<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lst-random-walk-modern.csd: Tones on a Random Walk
// Richard Boulanger. From The Csound Catalog: Last Finds. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Frequencies Table
gSolfeggio@global:i = ftgen(1, 0, 8, -2, 396, 417, 528, 639, 741, 852)

instr 1
  // ; generative logic: random walk
  kTrigger:k = metro(random:k(0.125, 0.25))
  Index:k init 2

  if kTrigger == 1 then
  Step:k = floor(random:k(-1, 2))
  Index = limit(Index + Step, 0, 5)
  endif

  TargetFreq:k = table:k(Index, gSolfeggio)
  Freq:k = portk(TargetFreq, 2.0)

  // ; audio generation & sea LFO
  SeaLFO:k = oscil:k(0.3, 0.08)
  Amp:k = 0.4 + SeaLFO

  Mod:k = oscil:k(0.2, 0.2)
  Sig:a = vco2(Amp, Freq, 2, 0.5 + Mod)
  Filtered:a = moogladder(Sig, Freq * 2, 0.3)

  // ; REAL STANDARD CHORUS (Fixed Syntax)
  // Left Channel Variable Delay
  ModL:a = oscil:a(0.003, 0.5)   // LFO for delay time modulation
  Del1:a delayr 0.05             // Establish 50ms delay line
  ChoL:a = deltapi(0.02 + ModL)  // Read from line with interpolated tap
  delayw Filtered                // Write source audio into the line

  // Right Channel Variable Delay
  ModR:a = oscil:a(0.003, 0.33)  // Slightly different LFO rate for stereo spread
  Del2:a delayr 0.05             // Establish 50ms delay line
  ChoR:a = deltapi(0.02 + ModR)  // Read from line
  delayw Filtered                // Write source audio into the line

  // ; reverb & output
  aL:a, aR:a reverbsc ChoL, ChoR, 0.85, 10000

  outs ((Filtered * 0.4) + (aL * 0.6)) * 0.67, ((Filtered * 0.4) + (aR * 0.6)) * 0.67

endin
</CsInstruments>
<CsScore>
i 1 0 40  // as long as you like
e
</CsScore>
</CsoundSynthesizer>

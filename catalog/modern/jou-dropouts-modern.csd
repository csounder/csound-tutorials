<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-dropouts-modern.csd: Sound, Effect, Silence
// Enrico Francioni. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // function for the re-modulation (RM)

// header

instr 1                                                   // signal processing

  tinstr:k = timeinsts()

  kin:k init 0                                            // in

  if kin == 0 then
  SIG:a = soundin("demo.wav")
  else
  SIG = diskin2:a("fox.wav", 1, 0, 1)                     // the live input
  endif

  // silence
  if (tinstr >= 0) && (tinstr < 3) then
  gaincb:k = 0

  // sound + fx
  elseif (tinstr >= 3) && (tinstr < 6) then
  osc:a = oscili:a(2, 300, 1)
  aRM:a = SIG * (osc * 4)                                 // re-modulation signal (RM)
  gaincb = 1

  // silence
  elseif (tinstr >= 6) && (tinstr <= 10) then
  gaincb = 0

  endif

  outs (aRM * gaincb * 0.3) * 0.75, (SIG * gaincb * 0.3) * 0.75 // output signal: the left channel signal+FX, the original signal in the right channel

endin
</CsInstruments>
<CsScore>
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>

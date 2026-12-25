<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lfx-pitch-modern.csd: LiveFX 2: Pitch Shifter
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab3@global:i = ftgen(3, 0, 2048, 20, 3)

gPitchShiftL@global:a init 0
gPitchShiftR@global:a init 0

// PitchShifter by Victor Lazzarini
opcode PitchShifter(sig:a, kpitch:k, fdb:k, del:k, win:i):a
  setksmps 1                          // kr=sr
  delrate:k = (kpitch - 1) / del
  vdel:a = phasor:a(-delrate)         // 1 to 0
  vdel2:a = phasor:a(-delrate, 0.5)   // 1/2 buffer offset
  fade:a = tablei:a(vdel, win, 1, 0, 1) // crossfade windows
  fade2:a = tablei:a(vdel2, win, 1, 0, 1)
  dump:a delayr 1
  tap1:a = deltapi(vdel * del)        // variable delay taps
  tap2:a = deltapi(vdel2 * del)
  mix:a = tap1 * fade + tap2 * fade2  // fade in/out the delay taps
  delayw sig + mix * fdb              // in+feedback signals
  xout mix
endop

instr LiveFX1
  PitchShiftLvl:k init 0.76           // Pitch shift, 0 to 1
  InputGainKnob:k init 1              // Input gain, 0 to 1

  // audio input
  aL:a = diskin2:a("fox.wav", 1, 0, 1) // in place of the live input
  aR:a = aL

  InputGain:k = InputGainKnob

  aL = aL * InputGain
  aR = aR * InputGain

  vincr gPitchShiftL, aL * PitchShiftLvl
  vincr gPitchShiftR, aR * PitchShiftLvl
endin

instr PitchShift                      // from Lazzarini
  PitchShiftModL:k init 1             // Pitch shift change left, 0.25 to 4
  PitchShiftModR:k init 1             // Pitch shift change right, 0.25 to 4
  DryWetKnob:k init 0.9               // Dry/wet, 0 to 1

  k1:k, ka:k ptrack gPitchShiftL, 1024
  k2:k, kb:k ptrack gPitchShiftR, 1024

  if k1 < 100 then
  k1 = 100
  endif
  k1 = 1 / (k1 * 0.5)
  k1 = port(k1, 0.01, 1 / 6)
  ModL:k = PitchShiftModL
  if k2 < 100 then
  k2 = 100
  endif
  k2 = 1 / (k2 * 0.5)
  k2 = port(k2, 0.01, 1 / 6)
  ModR:k = PitchShiftModR

  aL:a = PitchShifter(gPitchShiftL, ModL, 0, k1, 3)
  aR:a = PitchShifter(gPitchShiftR, ModR, 0, k1, 3)

  DryWet:k = DryWetKnob
  mixL:a = ntrpol:a(gPitchShiftL, aL, DryWet)
  mixR:a = ntrpol:a(gPitchShiftR, aR, DryWet)
  outs mixL, mixR

  clear gPitchShiftL, gPitchShiftR

endin
</CsInstruments>
<CsScore>
i "LiveFX1"    0 24
i "PitchShift" 0 24
e
</CsScore>
</CsoundSynthesizer>

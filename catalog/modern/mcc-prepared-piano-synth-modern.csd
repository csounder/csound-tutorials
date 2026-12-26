<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-prepared-piano-synth-modern.csd: A Prepared Piano to Play
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

ginit@global:k init -0.01
gMuteThresh@global:k init 0.9

gVelCurve@global:i = ftgen(0, 0, 128, -16, 0, 128, 4, 1) // velocity curve. adjust curve value according to the hardware keyboard used!

instr 1                // read in widgets
  rattle1:k init 1     // Rattle 1
  posRat1:k init 0.6   // Position ratio 1, 0 to 1
  MDRRat1:k init 1000  // MDR ratio 1, 0 to 10000
  FrqRat1:k init 30    // Frequency ratio 1, 0.1 to 10000
  LenRat1:k init 0.001 // Length ratio 1, 0.001 to 1

  rubber1:k init 1     // Rubber 1
  posRub1:k init 0.7   // Position rub 1, 0 to 1
  MDRRub1:k init 1000  // MDR rub 1, 0 to 10000
  FrqRub1:k init 40    // Frequency rub 1, 0.1 to 10000
  LosRub1:k init 1000  // Los rub 1, 0 to 10000

  if changed(rattle1, posRat1, MDRRat1, FrqRat1, LenRat1, rubber1, posRub1, MDRRub1, FrqRub1, LosRub1) == 1 then
  reinit RebuildTables
  endif
RebuildTables:
  grattles@global:i = ftgen(1, 0, -5, -2, i(rattle1), i(posRat1), i(MDRRat1), i(FrqRat1), i(LenRat1))
  grubbers@global:i = ftgen(2, 0, -5, -2, i(rubber1), i(posRub1), i(MDRRub1), i(FrqRub1), i(LosRub1))
  rireturn

  // presets
  preset:k init 1      // Preset

  if changed(preset) == 1 then
  // preset N.Str|Detn|Stiff|Decay|Rel|Hi.F.Loss|Uppr Lim.|Hamm.Mass|Hamm.Freq.|Str.Pos.|Str.Vel.|Scan.Frq.|Scan.Sprd.|OctShift|BC.L.1|BC.L.2|BC.L.3|BC.R.1|BC.R.2|BC.R.3|rattle|posRat|MDRRat|FrqRat|LenRat|rubber|posRub|MDRRub|FrqRub|LosRub
  if preset == 1 then
  chnset k(3), "NS"
  chnset k(0), "D"
  chnset k(1), "K"
  chnset k(12), "T30"
  chnset k(0.1), "rel"
  chnset k(0.002), "B"
  chnset k(127), "UpperLim"
  chnset k(1), "mass"
  chnset k(800000), "freqH"
  chnset k(0.09), "pos"
  chnset k(50), "vel"
  chnset k(0), "sfreq"
  chnset k(0.1), "sspread"
  chnset k(0), "OctShift"
  chnset k(0), "BCL1"
  chnset k(1), "BCL2"
  chnset k(0), "BCL3"
  chnset k(0), "BCR1"
  chnset k(1), "BCR2"
  chnset k(0), "BCR3"
  chnset k(1), "rattle1"
  chnset k(0.6), "posRat1"
  chnset k(1000), "MDRRat1"
  chnset k(30), "FrqRat1"
  chnset k(0.001), "LenRat1"
  chnset k(1), "rubber1"
  chnset k(0.7), "posRub1"
  chnset k(1000), "MDRRub1"
  chnset k(40), "FrqRub1"
  chnset k(1000), "LosRub1"
  endif
  if preset == 2 then
  chnset k(3), "NS"
  chnset k(10), "D"
  chnset k(23), "K"
  chnset k(12), "T30"
  chnset k(0.1), "rel"
  chnset k(0.002), "B"
  chnset k(127), "UpperLim"
  chnset k(1), "mass"
  chnset k(80000), "freqH"
  chnset k(0.06), "pos"
  chnset k(50), "vel"
  chnset k(0.5), "sfreq"
  chnset k(1), "sspread"
  chnset k(0), "OctShift"
  chnset k(0), "BCL1"
  chnset k(1), "BCL2"
  chnset k(0), "BCL3"
  chnset k(0), "BCR1"
  chnset k(1), "BCR2"
  chnset k(0), "BCR3"
  chnset k(0), "rattle1"
  chnset k(0.6), "posRat1"
  chnset k(1000), "MDRRat1"
  chnset k(30), "FrqRat1"
  chnset k(0.001), "LenRat1"
  chnset k(0), "rubber1"
  chnset k(0.7), "posRub1"
  chnset k(1000), "MDRRub1"
  chnset k(40), "FrqRub1"
  chnset k(1000), "LosRub1"
  endif
  if preset == 3 then
  chnset k(2), "NS"
  chnset k(20), "D"
  chnset k(3), "K"
  chnset k(3), "T30"
  chnset k(0.1), "rel"
  chnset k(0.6), "B"
  chnset k(127), "UpperLim"
  chnset k(5), "mass"
  chnset k(5000), "freqH"
  chnset k(0.06), "pos"
  chnset k(50), "vel"
  chnset k(0.05), "sfreq"
  chnset k(1), "sspread"
  chnset k(0), "OctShift"
  chnset k(0), "BCL1"
  chnset k(1), "BCL2"
  chnset k(0), "BCL3"
  chnset k(0), "BCR1"
  chnset k(0), "BCR2"
  chnset k(1), "BCR3"
  chnset k(1), "rattle1"
  chnset k(0.1), "posRat1"
  chnset k(20), "MDRRat1"
  chnset k(3000), "FrqRat1"
  chnset k(0.6), "LenRat1"
  chnset k(0), "rubber1"
  chnset k(0.7), "posRub1"
  chnset k(1000), "MDRRub1"
  chnset k(40), "FrqRub1"
  chnset k(1000), "LosRub1"
  endif
  if preset == 4 then
  chnset k(2), "NS"
  chnset k(48), "D"
  chnset k(5), "K"
  chnset k(1.6), "T30"
  chnset k(0.3), "rel"
  chnset k(0.2), "B"
  chnset k(127), "UpperLim"
  chnset k(10), "mass"
  chnset k(500), "freqH"
  chnset k(0.06), "pos"
  chnset k(25), "vel"
  chnset k(0), "sfreq"
  chnset k(1), "sspread"
  chnset k(0), "OctShift"
  chnset k(0), "BCL1"
  chnset k(1), "BCL2"
  chnset k(0), "BCL3"
  chnset k(0), "BCR1"
  chnset k(0), "BCR2"
  chnset k(1), "BCR3"
  chnset k(1), "rattle1"
  chnset k(0.6), "posRat1"
  chnset k(10000), "MDRRat1"
  chnset k(30), "FrqRat1"
  chnset k(0.01), "LenRat1"
  chnset k(0), "rubber1"
  chnset k(0.7), "posRub1"
  chnset k(1000), "MDRRub1"
  chnset k(40), "FrqRub1"
  chnset k(1000), "LosRub1"
  endif
  if preset == 5 then
  chnset k(3), "NS"
  chnset k(0), "D"
  chnset k(8), "K"
  chnset k(12), "T30"
  chnset k(0.1), "rel"
  chnset k(0.011), "B"
  chnset k(127), "UpperLim"
  chnset k(5), "mass"
  chnset k(40000), "freqH"
  chnset k(0.09), "pos"
  chnset k(10), "vel"
  chnset k(0), "sfreq"
  chnset k(0.1), "sspread"
  chnset k(0), "OctShift"
  chnset k(0), "BCL1"
  chnset k(0), "BCL2"
  chnset k(1), "BCL3"
  chnset k(0), "BCR1"
  chnset k(0), "BCR2"
  chnset k(1), "BCR3"
  chnset k(0), "rattle1"
  chnset k(0.6), "posRat1"
  chnset k(1000), "MDRRat1"
  chnset k(30), "FrqRat1"
  chnset k(0.001), "LenRat1"
  chnset k(1), "rubber1"
  chnset k(0.057), "posRub1"
  chnset k(1000), "MDRRub1"
  chnset k(40), "FrqRub1"
  chnset k(10000), "LosRub1"
  endif
  if preset == 6 then
  chnset k(3), "NS"
  chnset k(0), "D"
  chnset k(40), "K"
  chnset k(12), "T30"
  chnset k(0.1), "rel"
  chnset k(0.0097), "B"
  chnset k(127), "UpperLim"
  chnset k(10), "mass"
  chnset k(100000), "freqH"
  chnset k(0.09), "pos"
  chnset k(7), "vel"
  chnset k(0), "sfreq"
  chnset k(0.1), "sspread"
  chnset k(0), "OctShift"
  chnset k(0), "BCL1"
  chnset k(1), "BCL2"
  chnset k(0), "BCL3"
  chnset k(0), "BCR1"
  chnset k(1), "BCR2"
  chnset k(0), "BCR3"
  chnset k(0), "rattle1"
  chnset k(0.6), "posRat1"
  chnset k(1000), "MDRRat1"
  chnset k(30), "FrqRat1"
  chnset k(0.001), "LenRat1"
  chnset k(1), "rubber1"
  chnset k(0.866), "posRub1"
  chnset k(223), "MDRRub1"
  chnset k(107), "FrqRub1"
  chnset k(10000), "LosRub1"
  endif
  if preset == 7 then
  chnset k(3), "NS"
  chnset k(0), "D"
  chnset k(8), "K"
  chnset k(12), "T30"
  chnset k(0.1), "rel"
  chnset k(0.005), "B"
  chnset k(127), "UpperLim"
  chnset k(15), "mass"
  chnset k(1000000), "freqH"
  chnset k(0.00), "pos"
  chnset k(10), "vel"
  chnset k(0), "sfreq"
  chnset k(0.1), "sspread"
  chnset k(0), "OctShift"
  chnset k(0), "BCL1"
  chnset k(0), "BCL2"
  chnset k(1), "BCL3"
  chnset k(0), "BCR1"
  chnset k(0), "BCR2"
  chnset k(1), "BCR3"
  chnset k(0), "rattle1"
  chnset k(0.6), "posRat1"
  chnset k(1000), "MDRRat1"
  chnset k(30), "FrqRat1"
  chnset k(0.001), "LenRat1"
  chnset k(1), "rubber1"
  chnset k(0.057), "posRub1"
  chnset k(50), "MDRRub1"
  chnset k(300), "FrqRub1"
  chnset k(1000), "LosRub1"
  endif
  if preset == 8 then
  chnset k(3), "NS"
  chnset k(0), "D"
  chnset k(1), "K"
  chnset k(12), "T30"
  chnset k(0.1), "rel"
  chnset k(0.002), "B"
  chnset k(127), "UpperLim"
  chnset k(50), "mass"
  chnset k(80000), "freqH"
  chnset k(0.05), "pos"
  chnset k(20), "vel"
  chnset k(0), "sfreq"
  chnset k(0.1), "sspread"
  chnset k(0), "OctShift"
  chnset k(0), "BCL1"
  chnset k(0), "BCL2"
  chnset k(1), "BCL3"
  chnset k(0), "BCR1"
  chnset k(0), "BCR2"
  chnset k(1), "BCR3"
  chnset k(1), "rattle1"
  chnset k(0.6), "posRat1"
  chnset k(5), "MDRRat1"
  chnset k(10), "FrqRat1"
  chnset k(0.244), "LenRat1"
  chnset k(1), "rubber1"
  chnset k(0.822), "posRub1"
  chnset k(10), "MDRRub1"
  chnset k(300), "FrqRub1"
  chnset k(1440), "LosRub1"
  endif
  if preset == 9 then
  chnset k(3), "NS"
  chnset k(14), "D"
  chnset k(5), "K"
  chnset k(8), "T30"
  chnset k(0.1), "rel"
  chnset k(0.016), "B"
  chnset k(127), "UpperLim"
  chnset k(4), "mass"
  chnset k(80000), "freqH"
  chnset k(0.05), "pos"
  chnset k(20), "vel"
  chnset k(0), "sfreq"
  chnset k(0.1), "sspread"
  chnset k(0), "OctShift"
  chnset k(1), "BCL1"
  chnset k(0), "BCL2"
  chnset k(0), "BCL3"
  chnset k(1), "BCR1"
  chnset k(0), "BCR2"
  chnset k(0), "BCR3"
  chnset k(0), "rattle1"
  chnset k(0.6), "posRat1"
  chnset k(1000), "MDRRat1"
  chnset k(30), "FrqRat1"
  chnset k(0.001), "LenRat1"
  chnset k(1), "rubber1"
  chnset k(0.89), "posRub1"
  chnset k(5), "MDRRub1"
  chnset k(1296), "FrqRub1"
  chnset k(1440), "LosRub1"
  endif
  if preset == 10 then
  chnset k(3), "NS"
  chnset k(0), "D"
  chnset k(35), "K"
  chnset k(12), "T30"
  chnset k(0.1), "rel"
  chnset k(0.1), "B"
  chnset k(127), "UpperLim"
  chnset k(1), "mass"
  chnset k(40000), "freqH"
  chnset k(0.09), "pos"
  chnset k(50), "vel"
  chnset k(0), "sfreq"
  chnset k(0.1), "sspread"
  chnset k(0), "OctShift"
  chnset k(0), "BCL1"
  chnset k(1), "BCL2"
  chnset k(0), "BCL3"
  chnset k(0), "BCR1"
  chnset k(1), "BCR2"
  chnset k(0), "BCR3"
  chnset k(1), "rattle1"
  chnset k(0.6), "posRat1"
  chnset k(0.5), "MDRRat1"
  chnset k(506), "FrqRat1"
  chnset k(0.001), "LenRat1"
  chnset k(1), "rubber1"
  chnset k(0.7), "posRub1"
  chnset k(1000), "MDRRub1"
  chnset k(40), "FrqRub1"
  chnset k(1000), "LosRub1"
  endif
  endif

endin

instr 2
  num:i = p4
  OctShift:i = 0       // Octave shift, -4 to 0
  num -= num - (OctShift * 12)
  UpperLim:i = 127     // Upper limit, 0 to 127
  if num > UpperLim then
  turnoff
  igoto END
  endif
  iNS:i = 3            // NS, 2 to 50
  iD:i = 0             // D, 0 to 20000
  iK:i = 1             // K, 1 to 40
  T30:i = 12           // T30, 0.1 to 30
  iB:i = 0.002         // B, 0.0001 to 1
  sfreq:i = 0          // Strike frequency, 0 to 100
  sspread:i = 0.1      // Strike spread, 0 to 1
  irel:i = 0.1         // Release, 0.001 to 8
  freqH:i = 20000.1    // freqH, 1 to 4e+06
  mass:i = 1           // Mass, 0.0001 to 1000
  pos:i = 0.09         // Position, 0.004 to 0.996
  vel:i = 50           // Velocity, 0 to 1000
  BCL1:i = 0           // BCL1
  BCL2:i = 1           // BCL2
  BCL3:i = 0           // BCL3
  BCR1:i = 0           // BCR1
  BCR2:i = 1           // BCR2
  BCR3:i = 0           // BCR3
  BCL:i = BCL1 + (BCL2 * 2) + (BCL3 * 3)
  BCR:i = BCR1 + (BCR2 * 2) + (BCR3 * 3)

  freq:i = cpsmidinn(p4)
  freq *= octave(OctShift)
  MIDIvel:i = 1 * p5 / 127

  // outputs  opcode  base-freq | num_of_strings | detuning | stiffness | 30 db decay time | high_frequency_loss | left_boundary_condition | right_boundary_condition |  hammer_mass   | hammer_frequency | hammer_initial_position | position_along_string | hammer_velocity  | scanning_freq | scanning_freq_spread | rattles_function_table | rubbers_function_table
  al:a, ar:a prepiano freq, iNS, iD, iK, T30, iB, BCL, BCR, mass * MIDIvel, freqH * MIDIvel, i(ginit), pos, vel * MIDIvel, sfreq, sspread, grattles, grubbers

  al = dcblock2(al)
  ar = dcblock2(ar)

  env:a = linsegr:a(1, irel, 0)

  // EMERGENCY GATE - CUTS AUDIO OUT COMPLETELY IF prepiano STARTS TO EXPLODE ON ACCOUNT OF A PARTICULAR COMBINATION OF INPUT PARAMETERS
  krms:k = rms(al)     // scan RMS of left channel
  kgate:k = krms > i(gMuteThresh) ? 0 : 1 // gate 'on' or 'off' (1 or zero) depending on rms value
  // if trigger(kgate,0.5,0)==1 then
  // turnoff
  // endif
  agate:a = interp(kgate) // interpolate to a-rate. agate will ramp from 1 to zero (or vice versa) across the duration of ksmps. This will be a bit smoother and less 'clicky' than a simple zero to 1 switch (i.e. if using 'upsamp')
  trig:k = changed(kgate) // trigger for updating FLTK indicator
  krel:k = release()   // sense release
  if krel == 1 then    // always deactivate indicator when note is released
  endif

  al = al * env * agate
  ar = ar * env * agate
  outs al * 2.7, ar * 2.7
END:
endin
</CsInstruments>
<CsScore>
i 1 0 40
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.66 48 100
i 2 0.6 0.66 55 80
i 2 1.2 0.66 60 90
i 2 1.8 0.66 63 85
i 2 2.4 0.66 67 95
i 2 3   0.66 72 110
i 2 3.6 0.66 70 90
i 2 4.2 1.32 67 80
i 2 5.4 3    48 85
i 2 5.4 3    60 85
i 2 5.4 3    63 85
i 2 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>

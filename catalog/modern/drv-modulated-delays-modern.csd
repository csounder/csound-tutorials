<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-modulated-delays-modern.csd: Settings in One Line
// Kseniia Vasileva. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gEqTmp9@global:i = ftgen(1, 0, 64, -2, 9, 2, 450, 69, 1.00, 1.08, 1.166, 1.259, 1.360, 1.469, 1.587, 1.714, 1.851, 2.000) // dummy table, didn't want to work from the first table

gEqTmp5@global:i = ftgen(2, 0, 64, -2, 5, 2, 440, 69, 1.00, 1.148, 1.319, 1.515, 1.741, 2.000)
gEqTmp6@global:i = ftgen(3, 0, 64, -2, 6, 2, 440, 69, 1.00, 1.121, 1.259, 1.414, 1.586, 1.781, 2.000)
gEqTmp7@global:i = ftgen(4, 0, 64, -2, 7, 2, 440, 69, 1.00, 1.103, 1.218, 1.345, 1.485, 1.640, 1.811, 2.000)
gEqTmp8@global:i = ftgen(5, 0, 64, -2, 8, 2, 440, 69, 1.00, 1.090, 1.189, 1.296, 1.414, 1.542, 1.681, 1.834, 2.000)
gEqTmp9 = ftgen(6, 0, 64, -2, 9, 2, 450, 69, 1.00, 1.080, 1.166, 1.259, 1.360, 1.469, 1.587, 1.714, 1.851, 2.000)
gEqTmp10@global:i = ftgen(7, 0, 64, -2, 10, 2, 440, 69, 1.00, 1.071, 1.148, 1.231, 1.319, 1.414, 1.515, 1.624, 1.741, 1.866, 2.000)
gEqTmp11@global:i = ftgen(8, 0, 64, -2, 11, 2, 440, 69, 1.00, 1.064, 1.133, 1.207, 1.286, 1.369, 1.459, 1.554, 1.655, 1.762, 1.877, 2.000)
gthird@global:i = ftgen(9, 0, 64, -2, 18, 2, 440, 69, 1.00, 1.039, 1.080, 1.122, 1.166, 1.212, 1.259, 1.309, 1.360, 1.414, 1.469, 1.527, 1.587, 1.649, 1.714, 1.781, 1.851, 1.924, 2.000)
gquart@global:i = ftgen(10, 0, 64, -2, 24, 2, 440, 69, 1, 1.029, 1.059, 1.090, 1.122, 1.155, 1.189, 1.224, 1.259, 1.296, 1.334, 1.373, 1.414, 1.455, 1.498, 1.542, 1.587, 1.633, 1.681, 1.731, 1.781, 1.834, 1.887, 1.943, 2)
gjust@global:i = ftgen(11, 0, 64, -2, 12, 2, 440, 69, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2)
gpyth@global:i = ftgen(12, 0, 64, -2, 12, 2, 440, 69, 1, 256 / 243, 9 / 8, 32 / 27, 81 / 64, 4 / 3, 729 / 512, 3 / 2, 128 / 81, 27 / 16, 16 / 9, 243 / 128, 2)
gcust@global:i = ftgen(13, 0, 64, -2, 12, 2, 440, 69, 1.00, 1.059, 1.122, 1.189, 1.260, 1.335, 1.414, 1.498, 1.588, 1.682, 1.782, 1.888, 2.000)

gsine@global:i = ftgen(111, 0, 16384, 10, 1) // sine wave
gsaw@global:i = ftgen(112, 0, 16384, 10, 1, 0.5, 0.3, 0.25, 0.2, 0.167, 0.14, 0.125, 0.111) // Sawtooth
gsquare@global:i = ftgen(113, 0, 16384, 10, 1, 0, 0.3, 0, 0.2, 0, 0.14, 0, 0.111) // Square
gpulse@global:i = ftgen(114, 0, 16384, 10, 1, 1, 1, 1, 0.7, 0.5, 0.3, 0.1) // Pulse

gstereo@global:i = ftgen(666, 0, 256, 21, 1, 1)
gactive@global:k init 0
grvb@global:a init 0

gwave@global:i = ftgen(20, 0, 512, 8, 0, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, rnd(2) - 1, 512 / 16, 0)

instr 1

  Astr:k init 1                             // Presets, 1 to 10: Boulanger | Davidson | Darling | Hruska | Cass | Baust | Daedalus | Houge | Leonard | Bierylo
  if (changed(Astr) == 1) then

  endif

  Tun:k init 1                              // Tuning, 1 to 12: 5-tone ET | 6-tone ET | 7-tone ET | 8-tone ET | 9-tone ET | 10-tone ET | 11-tone ET | Third-tone | Quarter-tone | Just Intonation | Pythagorean | Custom
  if (changed(Tun) == 1) then

  endif

  att:i = 1.174                             // Envelope: Attack, 0.001 to 3
  dec:i = 3.219                             // Envelope: Decay, 0.001 to 2
  sust:i = chnget:i("sust")
  rel:i = 5                                 // Envelope: Release, 0.001 to 3

  filtatt:i = 2.549                         // Filter: Attack, 0.001 to 3
  filtdecay:i = 1.846                       // Filter: Decay, 0.001 to 2
  filtsust:i = 6.97                         // Filtsust, 0.001 to 1
  filtrel:i = 2.67                          // Filtrel, 0.001 to 3

  vol1:k init 0.05                          // Volume 1, 0 to 0.1
  vol2:k init 0.05                          // Volume 2, 0 to 0.1
  oct:k init 1                              // Octave, 1 to 8

  filt:k init 5000                          // Filter: Lowpass, 50 to 7000

  klfo:k init 0                             // Pulse width speed, 0 to 7
  res:k init 0.072                          // Filter: Resonance, 0 to 0.5
  lfo2:k init 0                             // LFO, 0.001 to 1

  gTuning@global:k init 1                   // Tuning 2, 1 to 12: 5-tone ET | 6-tone ET | 7-tone ET | 8-tone ET | 9-tone ET | 10-tone ET | 11-tone ET | Third-tone | Quarter-tone | Just Intonation | Pythagorean | Custom
  gwave = 0                                 // oscWave
  viba:k init 0.481                         // Amount, 0 to 5
  vibf:k init 1.297                         // Frequency, 0 to 10

  gpreset@global:k init 1                   // Presets 2, 1 to 10: Boulanger | Davidson | Darling | Hruska | Cass | Baust | Daedalus | Houge | Leonard | Bierylo

  gStWidth@global:k init 0.107              // Width, 0 to 0.2
  gStWidth init 0.01
  gStMix@global:k init 0.476                // Mix, 0 to 1

  grvrb@global:k init 1                     // Dry/wet, 0 to 1
  grvrbsize@global:k init 0                 // Size, 0 to 1
  gkhp@global:k init 0.745                  // Filter: Highpass, 20 to 8000

  mod:k init 2                              // Modulation, 0.001 to 2
  index:k init 30                           // Index, 0.001 to 20

  high:k init 1000                          // Filter: Highpass 2, 20 to 10000

  centsC:k init 0                           // Tune C, -100 to 100
  centsCs:k init 0                          // Tune C 2, -100 to 100
  centsD:k init 0                           // Tune D, -100 to 100
  centsDs:k init 0                          // Tune D 2, -100 to 100
  centsE:k init 0                           // Tune E, -100 to 100
  centsF:k init 0                           // Tune F, -100 to 100
  centsFs:k init 0                          // Tune F 2, -100 to 100
  centsG:k init 0                           // Tune G, -100 to 100
  centsGs:k init 0                          // Tune G 2, -100 to 100
  centsA:k init 0                           // Tune A, -100 to 100
  centsAs:k init 0                          // Tune A 2, -100 to 100
  centsB:k init 0                           // B, -100 to 100

  midi:i = cpsmidinn(p4)
  note:i = midi % 12

  kf:k = cent(centsC)
  kf = cent(centsCs)
  kf = cent(centsD)
  kf = cent(centsDs)
  kf = cent(centsE)
  kf = cent(centsF)
  kf = cent(centsFs)
  kf = cent(centsG)
  kf = cent(centsGs)
  kf = cent(centsA)
  kf = cent(centsAs)
  kf = cent(centsB)

  if (note == 0) then
  kf = cent(centsC)
  elseif (note == 1) then
  kf = cent(centsCs)
  elseif (note == 2) then
  kf = cent(centsD)
  elseif (note == 3) then
  kf = cent(centsDs)
  elseif (note == 4.000) then
  kf = cent(centsE)
  elseif (note == 5.000) then
  kf = cent(centsF)
  elseif (note == 6.000) then
  kf = cent(centsFs)
  elseif (note == 7.000) then
  kf = cent(centsG)
  elseif (note == 8.000) then
  kf = cent(centsGs)
  elseif (note == 9.000) then
  kf = cent(centsA)
  elseif (note == 10.000) then
  kf = cent(centsAs)
  elseif (note == 11.000) then
  kf = cent(centsB)
  endif

  seed 0
  cps:i = cpstuni(cpsmidinn(p4), i(gTuning) + 1)
  amp:i = 1 * (p5 / 127 * 0dbfs) / 127
  gate:k = madsr:k(att, dec, sust, rel)
  gate2:k = madsr:k(att * 1.5, dec, 0, rel / 2)
  filtgate:k = madsr:k(filtatt, filtdecay, filtsust, filtrel)
  vib:k = vibr(viba, vibf, 111)
  krand:k = randh:k(0.3, klfo)

  filtlfo:k = lfo:k(300, lfo2)

  type:k init 0                             // Filter: Type

  in1:a = vco2(gate, (cps * oct * kf) + vib, 2, krand)
  in2:a = vco2(gate, ((cps + (cps * 0.01)) * oct * kf) + vib, 2, krand) // PW osc
  a1:a = (in1 + in2) * vol1
  a11:a = moogladder2(a1, filtgate * filt + filtlfo + 350, 0)

  in3:a = foscil(gate2, (cps * oct * kf), 2, mod, index, 111)

  in3 = in3 * vol2

  gateHP:k = madsr:k(0.001, 0.01, 0.5, 1)

  a22:a = mvchpf(in3, high)

  ain:a = (a11 + a22)

  DlyTimL:i = table:i(midi, gstereo)        // Read a delay time value from a random table based on note played
  DlyTimR:i = table:i(midi + 128, gstereo)  // Read a different delay time value from a random table based on note played
  if gStWidth > 0 && gStMix > 0 then        // If 'width' is above zero and 'mix' is above zero...
  aL:a = vdelay(ain, DlyTimL * gStWidth * 1000, 0.2 * 1000) // ...left channel delay
  aR:a = vdelay(ain, DlyTimR * gStWidth * 1000, 0.2 * 1000) // right channel delay
  aL = ntrpol:a(ain, aL, gStMix)            // Mix delayed and dry signal
  aR = ntrpol:a(ain, aR, gStMix)
  outs (aL * amp) * 2.8, (aR * amp) * 2.8   // Send to outputs

  grvb += (aL + aR) * grvrb
  else
  outs (ain * amp) * 2.8, (ain * amp) * 2.8 // Send to outputs
  grvb += (ain) * grvrb
  endif

endin

instr 2                                     // Reverb
  // ; nreverb
  denorm grvb
  revR:a, revL:a freeverb grvb, grvb, grvrbsize, 0
  outs revR * 2.8, revL * 2.8
  clear grvb

endin

instr 10                                    // Presets

  trigpres:k = changed(gpreset)
  if trigpres == 1 then
  reinit PRESET
PRESET:

  // ;                 a       d      s       r    f: a     d      s    r       f1     f2     r      oct    pw  wv   va     vf    sw      sm
  if i(gpreset) == 1 then

  endif                                     // dr b
  if i(gpreset) == 2 then

  endif                                     // michelle

  if i(gpreset) == 3 then

  endif                                     // brian

  if i(gpreset) == 4 then

  endif                                     // baust

  rireturn
  endif

endin
</CsInstruments>
<CsScore>
i 2  0 36
i 10 0 36
// i3 0 z
// i4 0 z
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>

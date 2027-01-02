<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-polyrhythm-modern.csd: Polyrhythm in FM, One to Eight
// Juno Chen. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab51@global:i = ftgen(51, 0, 512, -5, 1, 512, 2, 0, 1)  // ASCENDING SAWTOOTH (UN-NORMAL)
Tab52@global:i = ftgen(52, 0, 512, 5, 1, 512, 2, 0, 1)  // ASCENDING SAWTOOTH (NORMAL)
Tab53@global:i = ftgen(53, 0, 512, -5, 2, 512, 1, 0, 2)  // DESCENDING SAWTOOTH (UN-NORMAL)
Tab54@global:i = ftgen(54, 0, 512, 5, 2, 512, 1, 0, 2)  // DESCENDING SAWTOOTH (NORMAL)
Tab55@global:i = ftgen(55, 0, 512, -5, 1, 256, 1, 0, 2, 256, 2, 0, 1)  // SQUARE (UN-NORMAL)
Tab56@global:i = ftgen(56, 0, 512, 5, 1, 256, 1, 0, 2, 256, 2, 0, 1)  // SQUARE (NORMAL)
Tab57@global:i = ftgen(57, 0, 512, -5, 0.0001, 64, 1, 448, 0.0001)
Tab70@global:i = ftgen(70, 0, 512, -7, 1, 256, 1, 0, 1.498307077, 256, 1.498307077, 0, 1)
Tab71@global:i = ftgen(71, 0, 512, -7, 1, 512, 2, 0, 1)  // ASCENDING SAWTOOTH TRANSFER FUNCTION (INTERVAL ABOVE PREFERENCE)
Tab72@global:i = ftgen(72, 0, 512, 7, 1, 512, 2, 0, 1)  // DESCENDING SAWTOOTH TRANSFER FUNCTION (INTERVAL BELOW PREFERENCE)
Tab73@global:i = ftgen(73, 0, 512, -7, 1, 512, 0, 0, 1)  // SAWTOOTH TRANSFER FUNCTION (INTERVAL ABOVE PREFERENCE)
Tab74@global:i = ftgen(74, 0, 512, 7, 1, 512, 0, 0, 1)  // SAWTOOTH TRANSFER FUNCTION (INTERVAL BELOW PREFERENCE)
Tab75@global:i = ftgen(75, 0, 512, -7, 1, 256, 1, 0, 2, 256, 2, 0, 1)  // SWITCH TRANSFER FUNCTION (INTERVAL ABOVE PREFERENCE, 50% DUTY CYCLE)
Tab76@global:i = ftgen(76, 0, 512, 7, 1, 256, 1, 0, 2, 256, 2, 0, 1)  // SWITCH TRANSFER FUNCTION (INTERVAL BELOW PREFERENCE, 50% DUTY CYCLE)
Tab77@global:i = ftgen(77, 0, 512, -7, 1, 256, 1, 0, 0, 256, 0, 0, 1)  // SWITCH TRANSFER FUNCTION (50% DUTY CYCLE)
Tab78@global:i = ftgen(78, 0, 512, 7, 0, 256, 0, 0, 1, 256, 1, 0, 0)  // SWITCH TRANSFER FUNCTION (50% DUTY CYCLE)
Tab79@global:i = ftgen(79, 0, 512, -7, 0, 256, 1, 256, 0)
Tab80@global:i = ftgen(80, 0, 512, -7, 1, 256, 2, 256, 1)
Tab81@global:i = ftgen(81, 0, 512, -7, 1, 512, 1.498307077, 0, 1)
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // SINE WAVE

grvbsig@global:a init 0                                   // a global "a" variable ;(important notice)

instr 1                                                   // poly rhythm

  // pitch:                  pch => cps
  Pitch1:i = cpspch(p4)
  Pitch2:i = cpspch(p4) * 2
  Pitch3:i = cpspch(p4) * 3
  Pitch4:i = cpspch(p4) * 4
  Pitch5:i = cpspch(p4) * 5
  Pitch6:i = cpspch(p4) * 6
  Pitch7:i = cpspch(p4) * 7
  Pitch8:i = cpspch(p4) * 8
  Pitch9:i = cpspch(p4) * 9
  Pitch11:i = cpspch(p4) * 11
  Pitch13:i = cpspch(p4) * 13
  Pitch15:i = cpspch(p4) * 15

  // octave:       CPS => oct
  oct1:i = octcps(Pitch1)
  oct2:i = octcps(Pitch2)
  oct3:i = octcps(Pitch3)
  oct4:i = octcps(Pitch4)
  oct5:i = octcps(Pitch5)
  oct6:i = octcps(Pitch6)
  oct7:i = octcps(Pitch7)
  oct8:i = octcps(Pitch8)
  oct9:i = octcps(Pitch9)
  oct11:i = octcps(Pitch11)
  oct13:i = octcps(Pitch13)
  oct15:i = octcps(Pitch15)

  // decibel
  idB:i = ampdb(p5)
  rvbgain:i = p6                                          // reverb gain ;(important notice)

  // 1-note per second (f.m. 1:1 ratio)
  // namme         kind      bias                     rate                               function table
  Trigger1:k = oscil:k(1, 1, 57)                          // exponential transfer function
  Vibrato1:k = oscil:k(0.0417 * Trigger1, 8, 1)           // vibrato depth & rate
  note1:k = oscil:k(idB, 1, 73)                           // linear transfer function
  Balance1:k = oscil:k(1, 1 / 2, 77)                      // panning transfer function
  Modul1:a = oscil:a(idB * Trigger1, cpsoct(oct1 + Vibrato1), 1) // ratio-1 modulator
  Carrier1:a = oscil:a(note1, cpsoct(oct1 + Vibrato1) + Modul1, 1) // ratio-1 carrier
  udio1L:a = Carrier1 * Balance1
  udio1R:a = Carrier1 * (1 - Balance1)

  // 2-note per second (f.m. 1:3 ratio)
  // namme         kind      bias                     rate                               function table
  Trigger2:k = oscil:k(1, 2, 57)                          // exponential transfer function
  Vibrato2:k = oscil:k(0.0417 * Trigger2, 7, 1)           // vibrato depth & rate
  note2:k = oscil:k(idB, 2, 73)                           // linear transfer function
  Order2:k = linseg:k(0, p3 * 0.125, 0, 0, 1, p3 * 0.875, 1) // rhythm-start control
  kBalance2:k = oscil:k(1, 1, 77)                         // panning transfer function
  Modul2:a = oscil:a(idB * Trigger2, cpsoct(oct3 + Vibrato2), 1) // ratio-3 modulator
  Carrier2:a = oscil:a(note2 * Order2, (cpsoct(oct1 + Vibrato2) + Modul2) * 3, 1) // ratio-1 carrier
  udio2L:a = Carrier2 * kBalance2
  udio2R:a = Carrier2 * (1 - kBalance2)

  // 3-note per second (f.m. 1:5 ratio)
  // namme         kind      bias                     rate                               function table
  Trigger3:k = oscil:k(1, 3, 57)                          // exponential transfer function
  Vibrato3:k = oscil:k(0.0417 * Trigger3, 6, 1)           // vibrato depth & rate
  note3:k = oscil:k(idB, 3, 73)                           // linear transfer function
  Order3:k = linseg:k(0, p3 * 0.25, 0, 0, 1, p3 * 0.75, 1) // rhythm-start control
  Balance3:k = oscil:k(1, 1.5, 77)                        // panning transfer function
  Modul3:a = oscil:a(idB * Trigger3, cpsoct(oct5 + Vibrato3), 1) // ratio-5 modulator
  Carrier3:a = oscil:a(note3 * Order3, (cpsoct(oct1 + Vibrato3) + Modul3) * 5, 1) // ratio-1 carrier
  udio3L:a = Carrier3 * Balance3
  udio3R:a = Carrier3 * (1 - Balance3)

  // 4-note per second (1:7 ratio)
  // namme         kind      bias                     rate                               function table
  Trigger4:k = oscil:k(1, 4, 57)                          // exponential transfer function
  Vibrato4:k = oscil:k(0.0417 * Trigger4, 5, 1)           // vibrato depth & rate
  note4:k = oscil:k(idB, 4, 73)                           // linear transfer function
  Order4:k = linseg:k(0, p3 * 0.375, 0, 0, 1, p3 * 0.625, 1) // rhythm-start control
  Balance4:k = oscil:k(1, 2, 77)                          // panning transfer function
  Modul4:a = oscil:a(idB * Trigger4, cpsoct(oct7 + Vibrato4), 1) // ratio-7 modulator
  Carrier4:a = oscil:a(note4 * Order4, (cpsoct(oct1 + Vibrato4) + Modul4) * 7, 1) // ratio-1 carrier
  udio4L:a = Carrier4 * Balance4
  udio4R:a = Carrier4 * (1 - Balance4)

  // 5-note per second (1:9 ratio)
  // namme         kind      bias                     rate                               function table
  Trigger5:k = oscil:k(1, 5, 57)                          // exponential transfer function
  Vibrato5:k = oscil:k(0.0417 * Trigger5, 4, 1)           // vibrato depth & rate
  note5:k = oscil:k(idB, 5, 73)                           // linear transfer function
  Order5:k = linseg:k(0, p3 * 0.5, 0, 0, 1, p3 * 0.5, 1)  // rhythm-start control
  Balance5:k = oscil:k(1, 2.5, 77)                        // panning transfer function
  Modul5:a = oscil:a(idB * Trigger5, cpsoct(oct9 + Vibrato5), 1) // ratio-9 modulator
  Carrier5:a = oscil:a(note5 * Order5, (cpsoct(oct1 + Vibrato5) + Modul5) * 9, 1) // ratio-1 carrier
  udio5L:a = Carrier5 * Balance5
  udio5R:a = Carrier5 * (1 - Balance5)

  // 6-note per second (1:11 ratio)
  // namme         kind      bias                     rate                               function table
  Trigger6:k = oscil:k(1, 6, 57)                          // exponential transfer function
  Vibrato6:k = oscil:k(0.0417 * Trigger6, 3, 1)           // vibrato depth & rate
  note6:k = oscil:k(idB, 6, 73)                           // linear transfer function
  Order6:k = linseg:k(0, p3 * 0.625, 0, 0, 1, p3 * 0.375, 1) // rhythm-start control
  Balance6:k = oscil:k(1, 3, 77)                          // panning transfer function
  Modul6:a = oscil:a(idB * Trigger6, cpsoct(oct11 + Vibrato6), 1) // ratio-11 modulator
  Carrier6:a = oscil:a(note6 * Order6, (cpsoct(oct1 + Vibrato6) + Modul6) * 11, 1) // ratio-1 carrier
  udio6L:a = Carrier6 * Balance6
  udio6R:a = Carrier6 * (1 - Balance6)

  // 7-note per second (1:13 ratio)
  // namme         kind      bias                     rate                               function table
  Trigger7:k = oscil:k(1, 7, 57)                          // exponential transfer function
  Vibrato7:k = oscil:k(0.0417 * Trigger7, 2, 1)           // vibrato depth & rate
  note7:k = oscil:k(idB, 7, 73)                           // linear transfer function
  Order7:k = linseg:k(0, p3 * 0.75, 0, 0, 1, p3 * 0.25, 1) // rhythm-start control
  Balance7:k = oscil:k(1, 3.5, 77)                        // panning transfer function
  Modul7:a = oscil:a(idB * Trigger7, cpsoct(oct13 + Vibrato7), 1) // ratio-13 modulator
  Carrier7:a = oscil:a(note7 * Order7, (cpsoct(oct1 + Vibrato7) + Modul7) * 13, 1) // ratio-1 carrier
  udio7L:a = Carrier7 * Balance7
  udio7R:a = Carrier7 * (1 - Balance7)

  // 8-note per second (1:15 ratio)
  // namme         kind      bias                     rate                               function table
  Trigger8:k = oscil:k(1, 8, 57)                          // exponential transfer function
  Vibrato8:k = oscil:k(0.0417 * Trigger8, 1, 1)           // vibrato depth & rate
  note8:k = oscil:k(idB, 8, 73)                           // linear transfer function
  Order8:k = linseg:k(0, p3 * 0.875, 0, 0, 1, p3 * 0.125, 1) // rhythm-start control
  Balance8:k = oscil:k(1, 4, 77)                          // panning transfer function
  Modul8:a = oscil:a(idB * Trigger8, cpsoct(oct15 + Vibrato8), 1) // ratio-15 modulator
  Carrier8:a = oscil:a(note8 * Order8, (cpsoct(oct1 + Vibrato8) + Modul8) * 15, 1) // ratio-1 carrier
  udio8L:a = Carrier8 * Balance8
  udio8R:a = Carrier8 * (1 - Balance8)

  // final mix
  MixL:a = udio1L + udio2L + udio3L + udio4L + udio5L + udio6L + udio7L + udio8L
  MixR:a = udio1R + udio2R + udio3R + udio4R + udio5R + udio6R + udio7R + udio8R

  outs MixL / 54613, MixR / 54613
  grvbsig = grvbsig + (MixL + MixR) * rvbgain             // (important notice)
endin

// end of instrument 1 - poly rhythm

instr 2                                                   // classic a. m. bell (1:1.414213562 ratio)

  iModulate:i = cpspch(p4) * 1.414213562
  iSubcarrier:i = cpspch(p4) * 2.014233086
  iCarrier:i = cpspch(p4)
  idB:i = ampdb(p5)
  iPanning:i = p6
  // reverberation gain
  rvbgain:i = p7                                          // reverb gain

  ModualEG:k = line:k(idB, P3, idB * 0)
  CarrierEG:k = expon:k(idB, p3, idB * 0.0001)
  kPanning:k = line:k(iPanning, p3, 1 - iPanning)

  aSubcarrier:a = oscil:a(ModualEG, iSubcarrier, 1)
  aModulate:a = oscil:a(ModualEG + aSubcarrier, iModulate, 1)
  aCarrier:a = oscil:a(CarrierEG + aModulate, iCarrier, 1)

  outs (aCarrier * kPanning) / 54613, (aCarrier * (1 - kPanning)) / 54613
  grvbsig = grvbsig + aCarrier * rvbgain                  // (important notice)
endin

// end of instrument 2 - classic a. m. bell

instr 3                                                   // random ring modulation

  BasicHz:i = cpspch(p4)
  idB:i = ampdb(p5)
  // reverberation gain
  rvbgain:i = p6                                          // reverb gain

  Accelerator:k = expseg:k(1, p3 / 2, 2, p3 / 2, 1)
  EG2:k = linseg:k(idB * 0, p3 / 4, idB * 0.75, p3 / 4, idB * 0.25, p3 / 4, idB * 1, p3 / 4, idB * 0)
  EG1:k = expseg:k(idB * 0.0001, p3 * 0.2, idB, p3 * 0.5, idB, p3 * 0.3, idB * 0.0001)
  Panning:k = linseg:k(0.5, p3 / 3, 0.8, p3 / 3, 0.2, p3 / 3, 0.5)
  Random1:k = randi:k(abs(BasicHz), p3 * Accelerator, BasicHz / 1.414213562)
  Random2:k = randi:k(abs(BasicHz), p3 * Accelerator * 1.25, BasicHz / 2)

  Modulator2:a = oscil:a(EG2, Random1 + BasicHz * 1.414213562 / 5, 1)
  Modulator1:a = oscil:a(EG2 + Modulator2, Random2 + BasicHz / 5, 1)
  Carrier:a = oscil:a(EG1 + Modulator1, BasicHz, 2)

  outs (Carrier * Panning) / 54613, (Modulator1 * (1 - Panning)) / 54613
  grvbsig = grvbsig + Carrier * rvbgain                   // (important notice)
endin

// end of instrument 3 - random ring modulation

instr 4                                                   // sine siren

  BottomHz:i = cpspch(p4)
  idB:i = ampdb(p5)
  // reverberation gain
  rvbgain:i = p6                                          // reverb gain

  Pumping:k = linen:k(idB, 0.25, p3, 0.5)
  Rate:k = expseg:k(0.01, p3 / 3, 4, p3 / 3, 4, p3 / 3, 0.0001)
  kLFO:k = oscil:k(2, Rate, 1)
  Panning:k = oscil:k(1, 1 / 2, 79)

  Sine:a = oscil:a(Pumping, BottomHz * kLFO, 1)

  outs (Sine * Panning) / 54613, (Sine * (1 - Panning)) / 54613
  grvbsig = grvbsig + Sine * rvbgain                      // (important notice)
endin

// end of instrument 4 - sine siren

instr 5                                                   // saw siren

  BottomHz:i = cpspch(p4) * 1.498307077
  idB:i = ampdb(p5)
  // reverberation gain
  rvbgain:i = p6                                          // reverb gain

  Pumping:k = linen:k(idB, 0.25, p3, 0.5)
  Rate:k = expseg:k(0.01, p3 / 3, 8, p3 / 3, 4, p3 / 3, 0.0001)
  kLFO:k = oscil:k(1, Rate, 81)
  Panning:k = oscil:k(1, 1, 73)

  Saw:a = oscil:a(Pumping, BottomHz * kLFO, 3)

  outs (Saw * Panning) / 54613, (Saw * (1 - Panning)) / 54613
  grvbsig = grvbsig + Saw * rvbgain                       // (important notice)
endin

// end of instrument 5 - saw siren

instr 6                                                   // square siren

  BottomHz:i = cpspch(p4) * 1.68179283
  idB:i = ampdb(p5)
  // reverberation gain
  rvbgain:i = p6                                          // reverb gain

  Pumping:k = linen:k(idB, 0.25, p3, 0.5)
  Rate:k = expseg:k(0.01, p3 / 3, 16, p3 / 3, 4, p3 / 3, 0.0001)
  kLFO:k = oscil:k(1, Rate, 70)
  Panning:k = oscil:k(1, 1, 77)

  Square:a = oscil:a(Pumping, BottomHz * kLFO, 4)

  outs (Square * Panning) / 54613, (Square * (1 - Panning)) / 54613
  grvbsig = grvbsig + Square * rvbgain                    // (important notice)
endin

// end of instrument 6 - square siren

instr 7                                                   // f.m. non-integral ratio

  iModulator:i = cpspch(p4) * 29.9894
  iCarrier:i = cpspch(p4) * 1.71
  MdB:i = ampdb(100)
  CdB:i = ampdb(p5)
  iPanning:i = p6
  Command:i = p7
  // reverberation gain
  rvbgain:i = p8                                          // reverb gain

  if (Command == 1) kgoto tone
  if (Command == 2) kgoto random
  if (Command == 3) kgoto ascending
  if (Command == 4) kgoto descending
  if (Command == 5) kgoto envelope

tone:
  kPanning:k = iPanning
  Mamp:k = MdB
  Camp:k = CdB
  MHz:k = iModulator
  CHz:k = iCarrier

  kgoto output

random:
  kPanning = linseg:k(1, p3 / 3, 0.25, p3 / 3, 0.75, p3 / 3, 0)
  MHz = iModulator
  CHz = iCarrier
  Mamp = linseg:k(MdB * 1, p3 / 4, MdB * 0.75, p3 / 4, MdB * 0.9, p3 / 4, MdB * 0.75, p3 / 4, MdB * 1)
  Camp = CdB

  kgoto output

ascending:
  kPanning = line:k(0, p3, 1)
  MHz = expon:k(iModulator / 2, p3, iModulator)
  CHz = line:k(iCarrier / 2, p3, iCarrier)
  Mamp = MdB
  Camp = CdB

  kgoto output

descending:
  kPanning = line:k(1, p3, 0)
  MHz = expon:k(iModulator, p3, iModulator / 2)
  CHz = line:k(iCarrier, p3, iCarrier / 2)
  Mamp = MdB
  Camp = CdB

  kgoto output

envelope:
  kPanning = linseg:k(0.5, p3 / 3, 0, p3 / 3, 1, p3 / 3, 0.5)
  MHz = expseg:k(iModulator / 2, p3 * 0.4, iModulator, p3 * 0.6, iModulator / 2)
  CHz = linseg:k(iCarrier / 2, p3 * 0.25, iCarrier, p3 * 0.75, iCarrier / 2)
  Mamp = linseg:k(MdB * 1, p3 / 2, MdB * 0.95, p3 / 2, MdB * 1)
  Camp = CdB

  kgoto output

output:
  aModulator:a = oscil:a(Mamp, MHz, 1)
  aCarrier:a = oscil:a(Camp, CHz + aModulator, 1)

  outs (aCarrier * kPanning) / 54613, (aCarrier * (1 - kPanning)) / 54613

  grvbsig = grvbsig + aCarrier * rvbgain                  // (important notice)
endin

instr 8

  hz1:i = 1 / p6
  hz2:i = 1 / p7
  hz3:i = 1 / p8
  hz4:i = 1 / p9
  hz5:i = 1 / p10
  hz6:i = 1 / p11

  a1:a = soundin("dl_break1.aif")
  a1 = a1 * 32768
  sig:a = a1 * p4
  lp1:a = alpass(sig, p5, hz1)
  lp2:a = alpass(lp1, (p5 * 0.909), hz2)
  lp3:a = alpass(lp2, (p5 * 0.877), hz3)
  lp4:a = alpass(lp3, (p5 * 0.768), hz4)
  lp5:a = alpass(lp4, (p5 * 0.643), hz5)
  lp6:a = alpass(lp5, (p5 * 0.531), hz6)
  env:a = linen:a(lp6, 0.003, p3, 0.1)

  outs (a1 * 0.25) / 54613, (env * 0.75) / 54613
endin

instr 13

  rvbtime:i = p4

  Effect:a = reverb(grvbsig, rvbtime)

  // out command
  outs Effect / 54613, Effect / 54613

  grvbsig = 0                                             // (important notice)
endin
</CsInstruments>
<CsScore>
// GENERATION SUBROUTINE-5: EXPONENTIAL

// Level & point: lv. pi. lv. pi. lv. pi. lv. pi. lv. pi. lv. pi. lv. pi. lv. pi. lv. pi.
// funct.   start     reso.     gen.      Group-1             Group-2             Group-3             Group-4             Group-5             Group-6             Group-7             Group-8             Group-9
// Gen5555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555
// GENERATING SUBROUTINE-7: LINEAR

// Level & point: lv. pi. lv. pi. lv. pi. lv. pi. lv. pi. lv. pi. lv. pi. lv. pi. lv. pi.
// funct.   start     reso.     gen.      Group-1             Group-2             Group-3             Group-4             Group-5             Group-6             Group-7             Group-8             Group-9
// Gen7777777777777777777777777777777777777777777777777777777777777777777777777777777777777777777777777
// GENERATING SUBROUTINE-10:

// Funct.   start     reso.     gen. 1th       2nd       3rd       4th       5th       6th       7th       8         9         10        11        12        13        14        15        16        17        18        19        20        21        22        23        24        25        26        27        28        29        30        31        32        33        34        35        36        37        38        39        40        41        42        43        44        45        46        47        48        49        50        51        52        53        54        55        56        57        58        59        60        61        62        63        64   ; harmonics/wave form
// SINE WAVE & CLASSIC F.M. SYSTEM:
// Triangle wave System:
f 2 0 8192 10 1 0 0.1111 0 0.04 0 0.0204 0 0.0123 0 0.0083 0 0.0059 0 0.0044 0 0.0035 0 0.0028 0
    0.0023 0 0.0019 0 0.0016 0 0.0014 0 0.00119 0 0.00104 0 0.00092 0 0.00082 0 0.00073 0 0.00066 0
    0.00059 0 0.00054 0 0.00049 0 0.00045 0 00042 0 0.00038 0 0.00036 0 0.00033 0 0.00031 0 0.00029
    0 0.00027 0 0.00025 0  // TRIANGLE WAVE (-12DB/OCT)
// Sawtooth wave System:
f 3 0 512 10 1 0.5 0.3333 0.25 0.2 0.1666 0.1429 0.125 0.1111 0.1 0.0909 0.0833 0.0769 0.0714 0.0667
    0.0625 0.0588 0.0556 0.0526 0.05 0.0476 0.0455 0.0435 0.0417 0.04 0.0385 0.0370 0.0357 0.0345
    0.0333 0.0323 0.03125 0.0303 0.0294 0.0286 0.0278 0.02703 0.0263 0.02564 0.025 0.0244 0.0238
    0.0233 0.02272 0.02222 0.02174 0.0218 0.02083 0.02041 0.02 0.01961 0.01923 0.01887 0.01852
    0.01818 0.01786 0.01754 0.01724 0.01695 0.01667 0.01639 0.01613 0.0159 0.01563  // SAWTOOTH WAVE (6DB/OCT)
// Square wave System:
f 4 0 512 10 1 0 0.3333 0 0.2 0 0.1429 0 0.1111 0 0.0909 0 0.0769 0 0.0667 0 0.0588 0 0.0526 0
    0.0476 0 0.0435 0 0.04 0 0.0370 0 0.0345 0 0.0323 0 0.0303 0 0.0286 0 0.02703 0 0.02564 0 0.0244
    0 0.0233 0 0.02222 0 0.0218 0 0.02041 0 0.01961 0 0.01887 0 0.01818 0 0.01754 0 0.01695 0
    0.01639 0 0.0159 0  // SQUARE WAVE (50:50 - 50% DUTY CYCLE)
// Pulse System:
f 101 0 512 10 1 0.5 0.3333 0.25 0.2 0.1666 0.1429 0.125 0.1111 0 0.0909 0.0833 0.0769 0.0714 0.0667
    0.0625 0.0588 0.0556 0.0526 0 0.0476 0.0455 0.0435 0.0417 0.04 0.0385 0.0370 0.0357 0.0345 0
    0.0323 0.03125 0.0303 0.0294 0.0286 0.0278 0.02703 0.0263 0.02564 0 0.0244 0.0238 0.0233 0.02272
    0.02222 0.02174 0.0218 0.02083 0.02041 0 0.01961 0.01923 0.01887 0.01852 0.01818 0.01786 0.01754
    0.01724 0.01695 0 0.01639 0.01613 0.0159 0.01563  // PULSE WAVE (9:10 - 90% DUTY CYCLE)
f 102 0 512 10 1 0.5 0.3333 0.25 0.2 0.1666 0.1429 0.125 0 0.1 0.0909 0.0833 0.0769 0.0714 0.0667
    0.0625 0.0588 0 0.0526 0.05 0.0476 0.0455 0.0435 0.0417 0.04 0.0385 0 0.0357 0.0345 0.0333
    0.0323 0.03125 0.0303 0.0294 0.0286 0 0.02703 0.0263 0.02564 0.025 0.0244 0.0238 0.0233 0.02272
    0 0.02174 0.0218 0.02083 0.02041 0.02 0.01961 0.01923 0.01887 0 0.01818 0.01786 0.01754 0.01724
    0.01695 0.01667 0.01639 0.01613 0 0.01563  // PULSE WAVE (8:9 - 88.89% DUTY CYCLE)
f 103 0 512 10 1 0.5 0.3333 0.25 0.2 0.1666 0.1429 0 0.1111 0.1 0.0909 0.0833 0.0769 0.0714 0.0667 0
    0.0588 0.0556 0.0526 0.05 0.0476 0.0455 0.0435 0 0.04 0.0385 0.0370 0.0357 0.0345 0.0333 0.0323
    0 0.0303 0.0294 0.0286 0.0278 0.02703 0.0263 0.02564 0 0.0244 0.0238 0.0233 0.02272 0.02222
    0.02174 0.0218 0 0.02041 0.02 0.01961 0.01923 0.01887 0.01852 0.01818 0 0.01754 0.01724 0.01695
    0.01667 0.01639 0.01613 0.0159 0  // PULSE WAVE (7:8 - 87.50% DUTY CYCLE)
f 104 0 512 10 1 0.5 0.3333 0.25 0.2 0.1666 0 0.125 0.1111 0.1 0.0909 0.0833 0.0769 0 0.0667 0.0625
    0.0588 0.0556 0.0526 0.05 0 0.0455 0.0435 0.0417 0.04 0.0385 0.0370 0 0.0345 0.0333 0.0323
    0.03125 0.0303 0.0294 0 0.0278 0.02703 0.0263 0.02564 0.025 0.0244 0 0.0233 0.02272 0.02222
    0.02174 0.0218 0.02083 0 0.02 0.01961 0.01923 0.01887 0.01852 0.01818 0 0.01754 0.01724 0.01695
    0.01667 0.01639 0.01613 0 0.01563  // PULSE WAVE (6:7 - 85.71% DUTY CYCLE)
f 105 0 512 10 1 0.5 0.3333 0.25 0.2 0 0.1429 0.125 0.1111 0.1 0.0909 0 0.0769 0.0714 0.0667 0.0625
    0.0588 0 0.0526 0.05 0.0476 0.0455 0.0435 0 0.04 0.0385 0.0370 0.0357 0.0345 0 0.0323 0.03125
    0.0303 0.0294 0.0286 0 0.02703 0.0263 0.02564 0.025 0.0244 0 0.0233 0.02272 0.02222 0.02174
    0.0218 0 0.02041 0.02 0.01961 0.01923 0.01887 0 0.01818 0.01786 0.01754 0.01724 0.01695 0
    0.01639 0.01613 0.0159 0.01563  // PULSE WAVE (5:6 - 83.33% DUTY CYCLE)
f 106 0 512 10 1 0.5 0.3333 0.25 0 0.1666 0.1429 0.125 0.1111 0 0.0909 0.0833 0.0769 0.0714 0 0.0625
    0.0588 0.0556 0.0526 0 0.0476 0.0455 0.0435 0.0417 0 0.0385 0.0370 0.0357 0.0345 0 0.0323
    0.03125 0.0303 0.0294 0 0.0278 0.02703 0.0263 0.02564 0 0.0244 0.0238 0.0233 0.02272 0 0.02174
    0.0218 0.02083 0.02041 0 0.01961 0.01923 0.01887 0.01852 0 0.01786 0.01754 0.01724 0.01695 0
    0.01639 0.01613 0.0159 0.01563  // PULSE WAVE (4:5 - 80% DUTY CYCLE)
f 107 0 512 10 1 0.5 0.3333 0 0.2 0.1666 0.1429 0 0.1111 0.1 0.0909 0 0.0769 0.0714 0.0667 0 0.0588
    0.0556 0.0526 0 0.0476 0.0455 0.0435 0 0.04 0.0385 0.0370 0 0.0345 0.0333 0.0323 0 0.0303 0.0294
    0.0286 0 0.02703 0.0263 0.02564 0 0.0244 0.0238 0.0233 0 0.02222 0.02174 0.0218 0 0.02041 0.02
    0.01961 0 0.01887 0.01852 0.01818 0 0.01754 0.01724 0.01695 0 0.01639 0.01613 0.0159 0  // PULSE WAVE (3:4 - 75% DUTY CYCLE)
f 108 0 512 10 1 0.5 0 0.25 0.2 0 0.1429 0.125 0 0.1 0.0909 0 0.0769 0.0714 0 0.0625 0.0588 0 0.0526
    0.05 0 0.0455 0.0435 0 0.04 0.0385 0 0.0357 0.0345 0 0.0323 0.03125 0 0.0294 0.0286 0 0.02703
    0.0263 0 0.025 0.0244 0 0.0233 0.02272 0 0.02174 0.0218 0 0.02041 0.02 0 0.01923 0.01887 0
    0.01818 0.01786 0 0.01724 0.01695 0 0.01639 0.01613 0 0.01563  // PULSE WAVE (2:3 - 66.67% DUTY CYCLE)
f 109 0 512 10 1 0.5 0 0.25 0 0.1666 0.1429 0 0.1111 0 0.0909 0.0833 0 0.0714 0 0.0625 0.0588 0
    0.0526 0 0.0476 0.0455 0 0.0417 0 0.0385 0.0370 0 0.0345 0 0.0323 0.03125 0 0.0294 0 0.0278
    0.02703 0 0.02564 0 0.0244 0.0238 0 0.02272 0 0.02174 0.0218 0 0.02041 0 0.01961 0.01923 0
    0.01852 0 0.01786 0.01754 0 0.01695 0 0.01639 0.01613 0 0.01563  // PULSE WAVE (THE 3RD & 5TH OF EACH 5 HARMONICS MISSING)
f 110 0 512 10 1 0 0.3333 0.25 0 0.1666 0 0.125 0.1111 0 0.0909 0 0.0769 0.0714 0 0.0625 0 0.0556
    0.0526 0 0.0476 0 0.0435 0.0417 0 0.0385 0 0.0357 0.0345 0 0.0323 0 0.0303 0.0294 0 0.0278 0
    0.0263 0.02564 0 0.0244 0 0.0233 0.02272 0 0.02174 0 0.02083 0.02041 0 0.01961 0 0.01887 0.01852
    0 0.01786 0 0.01724 0.01695 0 0.01639 0 0.0159 0.01563  // PULSE WAVE (THE 2ND & 5TH OF EACH 5 HARMONICS MISSING)
f 111 0 512 10 0 0.5 0.3333 0.25 0.2 0.1666 0.1429 0.125 0.1111 0.1 0 0.0833 0.0769 0.0714 0.0667
    0.0625 0.0588 0.0556 0.0526 0.05 0.0476 0 0.0435 0.0417 0.04 0.0385 0.0370 0.0357 0.0345 0.0333
    0 0.03125 0 0.0294 0.0286 0.0278 0.02703 0.0263 0.02564 0.025 0.0244 0.0238 0.0233 0 0.02222
    0.02174 0.0218 0.02083 0.02041 0.02 0.01961 0.01923 0.01887 0.01852 0 0.01786 0.01754 0.01724
    0.01695 0.01667 0.01639 0.01613 0.0159 0.01563  // PULSE WAVE (10:11 - 90.91% DUTY CYCLE)
f 112 0 512 10 1 0.5 0.3333 0.25 0.2 0.1666 0.1429 0.125 0.1111 0.1 0.0909 0.0833 0 0.0714 0.0667
    0.0625 0.0588 0.0556 0.0526 0.05 0.0476 0.0455 0.0435 0.0417 0.04 0 0.0370 0.0357 0.0345 0.0333
    0.0323 0.03125 0.0303 0.0294 0.0286 0.0278 0.02703 0.0263 0 0.025 0.0244 0.0238 0.0233 0.02272
    0.02222 0.02174 0.0218 0.02083 0.02041 0.02 0.01961 0 0.01887 0.01852 0.01818 0.01786 0.01754
    0.01724 0.01695 0.01667 0.01639 0.01613 0.0159 0.01563  // PULSE WAVE (12:13 - 92.31% DUTY CYCLE)
// Gen1010101010110101010101010101010101010101010101010101010101010101010101010101010101010101010101010

// GENERAL CONTROL - REVERBERATION
// p1       p2        p3        p4
//INS STRT DUR  REVERBTIME
i 13  0    32.5 0.5

// INSTRUMENT-1
// P1       p2        p3        p4        p5        p6        ;gain
i 1 0 32 6.00 70 0.08
// end at 32

// GENERAL CONTROL - REVERBERATION
// p1       p2        p3        p4
//INS STRT DUR REVERBTIME
i 13  32   34  1.5

// INSTRUMENT-2
// P1       p2        p3        p4        p5        p6
// 1/3 NOTE: 1
i 2 32      0.3333 10.00 56 0 0.15
i 2 32.3333 0.3333 <     <  < .
i 2 32.6667 0.3333 11.01 <  1 .

i 2 33      0.3333 10.04 < 0 .
i 2 33.3333 0.3333 <     < < .
i 2 33.6667 0.3333 11.05 < 1 .

i 2 34      0.3333 10.01 < 0 .
i 2 34.3333 0.3333 <     < < .
i 2 34.6667 0.3333 11.02 < 1 .

i 2 35      0.3333 10.05 <  0 .
i 2 35.3333 0.3333 <     <  < .
i 2 35.6667 0.3333 11.06 <  1 .
i 2 36      0.3333 10.07 64 0 .
i 2 36.3333 0.3333 <     <  < .
i 2 36.6667 0.3333 11.08 <  1 .

i 2 37      0.3333 10.09 < 0 .
i 2 37.3333 0.3333 <     < < .
i 2 37.6667 0.3333 11.10 < 1 .

i 2 38      0.3333 10.06 < 0 .
i 2 38.3333 0.3333 <     < < .
i 2 38.6667 0.3333 11.07 < 1 .

i 2 39      0.3333 10.10 <  0 .
i 2 39.3333 0.3333 <     <  < .
i 2 39.6667 0.3333 9.11  <  1 .
i 2 40      0.3333 10.00 72 0 .
i 2 40.3333 0.3333 <     <  < .
i 2 40.6667 0.3333 11.01 <  1 .

i 2 41      0.3333 10.04 < 0 .
i 2 41.3333 0.3333 <     < < .
i 2 41.6667 0.3333 11.05 < 1 .

i 2 42      0.3333 10.01 < 0 .
i 2 42.3333 0.3333 <     < < .
i 2 42.6667 0.3333 11.02 < 1 .

i 2 43      0.3333 10.05 <  0 .
i 2 43.3333 0.3333 <     <  < .
i 2 43.6667 0.3333 11.06 <  1 .
i 2 44      0.3333 10.07 64 0 .
i 2 44.3333 0.3333 <     <  < .
i 2 44.6667 0.3333 11.08 <  1 .

i 2 45      0.3333 10.09 < 0 .
i 2 45.3333 0.3333 <     < < .
i 2 45.6667 0.3333 11.10 < 1 .

i 2 46      0.3333 10.06 < 0 .
i 2 46.3333 0.3333 <     < < .
i 2 46.6667 0.3333 11.07 < 1 .

i 2 47      0.3333 10.10 <  0 .
i 2 47.3333 0.3333 <     <  < .
i 2 47.6667 0.3333 9.11  <  1 .
i 2 48      0.3333 10.00 72 0 .
i 2 48.3333 0.3333 <     <  < .
i 2 48.6667 0.3333 11.01 <  1 .

i 2 49      0.3333 10.04 < 0 .
i 2 49.3333 0.3333 <     < < .
i 2 49.6667 0.3333 11.05 < 1 .

i 2 50      0.3333 10.01 < 0 .
i 2 50.3333 0.3333 <     < < .
i 2 50.6667 0.3333 11.02 < 1 .

i 2 51      0.3333 10.05 <  0 .
i 2 51.3333 0.3333 <     <  < .
i 2 51.6667 0.3333 11.06 <  1 .
i 2 52      0.3333 10.07 64 0 .
i 2 52.3333 0.3333 <     <  < .
i 2 52.6667 0.3333 11.08 <  1 .

i 2 53      0.3333 10.09 < 0 .
i 2 53.3333 0.3333 <     < < .
i 2 53.6667 0.3333 11.10 < 1 .

i 2 54      0.3333 10.06 < 0 .
i 2 54.3333 0.3333 <     < < .
i 2 54.6667 0.3333 11.07 < 1 .

i 2 55      0.3333 10.10 <  0 .
i 2 55.3333 0.3333 <     <  < .
i 2 55.6667 0.3333 9.11  <  1 .
i 2 56      0.3333 10.00 72 0 .
i 2 56.3333 0.3333 <     <  < .
i 2 56.6667 0.3333 11.01 <  1 .

i 2 57      0.3333 10.04 < 0 .
i 2 57.3333 0.3333 <     < < .
i 2 57.6667 0.3333 11.05 < 1 .

i 2 58      0.3333 10.01 < 0 .
i 2 58.3333 0.3333 <     < < .
i 2 58.6667 0.3333 11.02 < 1 .

i 2 59      0.3333 10.05 <  0 .
i 2 59.3333 0.3333 <     <  < .
i 2 59.6667 0.3333 11.06 <  1 .
i 2 60      0.3333 10.07 64 0 .
i 2 60.3333 0.3333 <     <  < .
i 2 60.6667 0.3333 11.08 <  1 .

i 2 61      0.3333 10.09 < 0 .
i 2 61.3333 0.3333 <     < < .
i 2 61.6667 0.3333 11.10 < 1 .

i 2 62      0.3333 10.06 < 0 0.15
i 2 62.3333 0.3333 <     < < <
i 2 62.6667 0.3333 11.07 < 1 <

i 2 63      0.3333 10.10 <  0 <
i 2 63.3333 0.3333 <     <  < <
i 2 63.6667 0.3333 9.11  56 1 0.3

// 1/4 NOTE: 2
i 2 36    0.25 10.00 56 1 .
i 2 36.25 0.25 <     <  < .
i 2 36.5  0.25 <     <  < .
i 2 36.75 0.25 11.01 <  0 .

i 2 37    0.25 10.04 < 1 .
i 2 37.25 0.25 <     < < .
i 2 37.5  0.25 <     < < .
i 2 37.75 0.25 11.05 < 0 .

i 2 38    0.25 10.01 < 1 .
i 2 38.25 0.25 <     < < .
i 2 38.5  0.25 <     < < .
i 2 38.75 0.25 11.02 < 0 .

i 2 39    0.25 10.05 <  1 .
i 2 39.25 0.25 <     <  < .
i 2 39.5  0.25 <     <  < .
i 2 39.75 0.25 11.06 <  0 .
i 2 40    0.25 10.07 64 1 .
i 2 40.25 0.25 <     <  < .
i 2 40.5  0.25 <     <  < .
i 2 40.75 0.25 11.08 <  0 .

i 2 41    0.25 10.09 < 1 .
i 2 41.25 0.25 <     < < .
i 2 41.5  0.25 <     < < .
i 2 41.75 0.25 11.10 < 0 .

i 2 42    0.25 10.06 < 1 .
i 2 42.25 0.25 <     < < .
i 2 42.5  0.25 <     < < .
i 2 42.75 0.25 11.07 < 0 .

i 2 43    0.25 10.10 <  1 .
i 2 43.25 0.25 <     <  < .
i 2 43.5  0.25 <     <  < .
i 2 43.75 0.25 9.11  <  0 .
i 2 44    0.25 10.00 72 1 .
i 2 44.25 0.25 <     <  < .
i 2 44.5  0.25 <     <  < .
i 2 44.75 0.25 11.01 <  0 .

i 2 45    0.25 10.04 < 1 .
i 2 45.25 0.25 <     < < .
i 2 45.5  0.25 <     < < .
i 2 45.75 0.25 11.05 < 0 .

i 2 46    0.25 10.01 < 1 .
i 2 46.25 0.25 <     < < .
i 2 46.5  0.25 <     < < .
i 2 46.75 0.25 11.02 < 0 .

i 2 47    0.25 10.05 <  1 .
i 2 47.25 0.25 <     <  < .
i 2 47.5  0.25 <     <  < .
i 2 47.75 0.25 11.06 <  0 .
i 2 48    0.25 10.07 64 1 .
i 2 48.25 0.25 <     <  < .
i 2 48.5  0.25 <     <  < .
i 2 48.75 0.25 11.08 <  0 .

i 2 49    0.25 10.09 < 1 .
i 2 49.25 0.25 <     < < .
i 2 49.5  0.25 <     < < .
i 2 49.75 0.25 11.10 < 0 .

i 2 50    0.25 10.06 < 1 .
i 2 50.25 0.25 <     < < .
i 2 50.5  0.25 <     < < .
i 2 50.75 0.25 11.07 < 0 .

i 2 51    0.25 10.10 <  1 .
i 2 51.25 0.25 <     <  < .
i 2 51.5  0.25 <     <  < .
i 2 51.75 0.25 9.11  <  0 .
i 2 52    0.25 10.00 72 1 .
i 2 52.25 0.25 <     <  < .
i 2 52.5  0.25 <     <  < .
i 2 52.75 0.25 11.01 <  0 .

i 2 53    0.25 10.04 < 1 .
i 2 53.25 0.25 <     < < .
i 2 53.5  0.25 <     < < .
i 2 53.75 0.25 11.05 < 0 .

i 2 54    0.25 10.01 < 1 .
i 2 54.25 0.25 <     < < .
i 2 54.5  0.25 <     < < .
i 2 54.75 0.25 11.02 < 0 .

i 2 55    0.25 10.05 <  1 .
i 2 55.25 0.25 <     <  < .
i 2 55.5  0.25 <     <  < .
i 2 55.75 0.25 11.06 <  0 .
i 2 56    0.25 10.07 64 1 .
i 2 56.25 0.25 <     <  < .
i 2 56.5  0.25 <     <  < .
i 2 56.75 0.25 11.08 <  0 .

i 2 57    0.25 10.09 < 1 .
i 2 57.25 0.25 <     < < .
i 2 57.5  0.25 <     < < .
i 2 57.75 0.25 11.10 < 0 .

i 2 58    0.25 10.06 < 1 .
i 2 58.25 0.25 <     < < .
i 2 58.5  0.25 <     < < .
i 2 58.75 0.25 11.07 < 0 .

i 2 59    0.25 10.10 <  1 .
i 2 59.25 0.25 <     <  < .
i 2 59.5  0.25 <     <  < .
i 2 59.75 0.25 9.11  <  0 .
i 2 60    0.25 10.00 72 1 .
i 2 60.25 0.25 <     <  < .
i 2 60.5  0.25 <     <  < .
i 2 60.75 0.25 11.01 <  0 .

i 2 61    0.25 10.04 < 1 .
i 2 61.25 0.25 <     < < .
i 2 61.5  0.25 <     < < .
i 2 61.75 0.25 11.05 < 0 .

i 2 62    0.25 10.01 < 1 0.15
i 2 62.25 0.25 <     < < <
i 2 62.5  0.25 <     < < <
i 2 62.75 0.25 11.02 < 0 <

i 2 63    0.25 10.05 <  1 <
i 2 63.25 0.25 <     <  < <
i 2 63.5  0.25 <     <  < <
i 2 63.75 0.25 11.06 56 0 0.3

// 1/5 NOTE: 3
i 2 40 0.2 12.01 56 0 0.15
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   11.00 <  1 .

i 2 41 0.2 12.05 < 0 .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   11.04 < 1 .

i 2 42 0.2 12.02 < 0 .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   11.01 < 1 .

i 2 43 0.2 12.06 <  0 .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   11.05 <  1 .
i 2 44 0.2 12.08 64 0 .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   11.07 <  1 .

i 2 45 0.2 12.10 < 0 .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   11.19 < 1 .

i 2 46 0.2 12.07 < 0 .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   11.06 < 1 .

i 2 47 0.2 10.11 <  0 .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   11.10 <  1 .
i 2 48 0.2 12.01 72 0 .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   11.00 <  1 .

i 2 49 0.2 12.05 < 0 .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   11.04 < 1 .

i 2 50 0.2 12.02 < 0 .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   11.01 < 1 .

i 2 51 0.2 12.06 <  0 .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   11.05 <  1 .
i 2 52 0.2 12.08 64 0 .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   11.07 <  1 .

i 2 53 0.2 12.10 < 0 .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   11.19 < 1 .

i 2 54 0.2 12.07 < 0 .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   11.06 < 1 .

i 2 55 0.2 10.11 <  0 .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   11.10 <  1 .
i 2 56 0.2 12.01 72 0 .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   11.00 <  1 .

i 2 57 0.2 12.05 < 0 .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   11.04 < 1 .

i 2 58 0.2 12.02 < 0 .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   11.01 < 1 .

i 2 59 0.2 12.06 <  0 .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   11.05 <  1 .
i 2 60 0.2 12.08 64 0 .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   <     <  < .
i 2 +  .   11.07 <  1 .

i 2 61 0.2 12.10 < 0 .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   <     < < .
i 2 +  .   11.19 < 1 .

i 2 62 0.2 12.07 < 0 0.15
i 2 +  .   <     < < <
i 2 +  .   <     < < <
i 2 +  .   <     < < <
i 2 +  .   11.06 < 1 <

i 2 63 0.2 10.11 <  0 <
i 2 +  .   <     <  < <
i 2 +  .   <     <  < <
i 2 +  .   <     <  < <
i 2 +  .   11.10 56 1 0.3

// 1/6 NOTE: 4
i 2 44      0.1667 12.01 56 1 0.15
i 2 44.1667 .      <     <  < .
i 2 44.3333 .      <     <  < .
i 2 44.5    .      <     <  < .
i 2 44.6667 .      <     <  < .
i 2 44.8333 .      11.00 <  0 .

i 2 45      0.1667 12.05 < 1 .
i 2 45.1667 .      <     < < .
i 2 45.3333 .      <     < < .
i 2 45.5    .      <     < < .
i 2 45.6667 .      <     < < .
i 2 45.8333 .      11.04 < 0 .

i 2 46      0.1667 12.02 < 1 .
i 2 46.1667 .      <     < < .
i 2 46.3333 .      <     < < .
i 2 46.5    .      <     < < .
i 2 46.6667 .      <     < < .
i 2 46.8333 .      11.01 < 0 .

i 2 47      0.1667 12.06 <  1 .
i 2 47.1667 .      <     <  < .
i 2 47.3333 .      <     <  < .
i 2 47.5    .      <     <  < .
i 2 47.6667 .      <     <  < .
i 2 47.8333 .      11.05 <  0 .
i 2 48      0.1667 12.08 64 1 .
i 2 48.1667 .      <     <  < .
i 2 48.3333 .      <     <  < .
i 2 48.5    .      <     <  < .
i 2 48.6667 .      <     <  < .
i 2 48.8333 .      11.07 <  0 .

i 2 49      0.1667 12.10 < 1 .
i 2 49.1667 .      <     < < .
i 2 49.3333 .      <     < < .
i 2 49.5    .      <     < < .
i 2 49.6667 .      <     < < .
i 2 49.8333 .      11.19 < 0 .

i 2 50      0.1667 12.07 < 1 .
i 2 50.1667 .      <     < < .
i 2 50.3333 .      <     < < .
i 2 50.5    .      <     < < .
i 2 50.6667 .      <     < < .
i 2 50.8333 .      11.06 < 0 .

i 2 51      0.2    10.11 <  1 .
i 2 51.1667 .      <     <  < .
i 2 51.3333 .      <     <  < .
i 2 51.5    .      <     <  < .
i 2 51.6667 .      <     <  < .
i 2 51.8333 .      11.10 <  0 .
i 2 52      0.1667 12.01 72 1 .
i 2 52.1667 .      <     <  < .
i 2 52.3333 .      <     <  < .
i 2 52.5    .      <     <  < .
i 2 52.6667 .      <     <  < .
i 2 52.8333 .      11.00 <  0 .

i 2 53      0.1667 12.05 < 1 .
i 2 53.1667 .      <     < < .
i 2 53.3333 .      <     < < .
i 2 53.5    .      <     < < .
i 2 53.6667 .      <     < < .
i 2 53.8333 .      11.04 < 0 .

i 2 54      0.1667 12.02 < 1 .
i 2 54.1667 .      <     < < .
i 2 54.3333 .      <     < < .
i 2 54.5    .      <     < < .
i 2 54.6667 .      <     < < .
i 2 54.8333 .      11.01 < 0 .

i 2 55      0.1667 12.06 <  1 .
i 2 55.1667 .      <     <  < .
i 2 55.3333 .      <     <  < .
i 2 55.5    .      <     <  < .
i 2 55.6667 .      <     <  < .
i 2 55.8333 .      11.05 <  0 .
i 2 56      0.1667 12.08 64 1 .
i 2 56.1667 .      <     <  < .
i 2 56.3333 .      <     <  < .
i 2 56.5    .      <     <  < .
i 2 56.6667 .      <     <  < .
i 2 56.8333 .      11.07 <  0 .

i 2 57      0.1667 12.10 < 1 .
i 2 57.1667 .      <     < < .
i 2 57.3333 .      <     < < .
i 2 57.5    .      <     < < .
i 2 57.6667 .      <     < < .
i 2 57.8333 .      11.19 < 0 .

i 2 58      0.1667 12.07 < 1 .
i 2 58.1667 .      <     < < .
i 2 58.3333 .      <     < < .
i 2 58.5    .      <     < < .
i 2 58.6667 .      <     < < .
i 2 58.8333 .      11.06 < 0 .

i 2 59      0.2    10.11 <  1 .
i 2 59.1667 .      <     <  < .
i 2 59.3333 .      <     <  < .
i 2 59.5    .      <     <  < .
i 2 59.6667 .      <     <  < .
i 2 59.8333 .      11.10 <  0 .
i 2 60      0.1667 12.01 72 1 .
i 2 60.1667 .      <     <  < .
i 2 60.3333 .      <     <  < .
i 2 60.5    .      <     <  < .
i 2 60.6667 .      <     <  < .
i 2 60.8333 .      11.00 <  0 .

i 2 61      0.1667 12.05 < 1 .
i 2 61.1667 .      <     < < .
i 2 61.3333 .      <     < < .
i 2 61.5    .      <     < < .
i 2 61.6667 .      <     < < .
i 2 61.8333 .      11.04 < 0 .

i 2 62      0.1667 12.02 < 1 0.15
i 2 62.1667 .      <     < < <
i 2 62.3333 .      <     < < <
i 2 62.5    .      <     < < <
i 2 62.6667 .      <     < < <
i 2 62.8333 .      11.01 < 0 <

i 2 63      0.1667 12.06 <  1 <
i 2 63.1667 .      <     <  < <
i 2 63.3333 .      <     <  < <
i 2 63.5    .      <     <  < <
i 2 63.6667 .      <     <  < <
i 2 63.8333 .      11.05 56 0 0.3

// 1/7 NOTE: 5
i 2 48      0.1429 9.00  56 0 0.15
i 2 48.1429 .      <     <  < .
i 2 48.2857 .      <     <  < .
i 2 48.4286 .      10.01 <  < .
i 2 48.5714 .      <     <  < .
i 2 48.7143 .      <     <  < .
i 2 48.8571 .      7.11  <  1 .

i 2 49      0.1429 8.08 < 0 .
i 2 49.1429 .      <    < < .
i 2 49.2857 .      <    < < .
i 2 49.4286 .      9.09 < < .
i 2 49.5714 .      <    < < .
i 2 49.7143 .      <    < < .
i 2 49.8571 .      7.07 < 1 .

i 2 50      0.1429 9.02  < 0 .
i 2 50.1429 .      <     < < .
i 2 50.2857 .      <     < < .
i 2 50.4286 .      10.03 < < .
i 2 50.5714 .      <     < < .
i 2 50.7143 .      <     < < .
i 2 50.8571 .      8.01  < 1 .

i 2 51      0.1429 8.11  <  0 .
i 2 51.1429 .      <     <  < .
i 2 51.2857 .      <     <  < .
i 2 51.4286 .      10.00 <  < .
i 2 51.5714 .      <     <  < .
i 2 51.7143 .      <     <  < .
i 2 51.8571 .      7.10  <  1 .
i 2 52      0.1429 9.04  <  0 .
i 2 52.1429 .      <     <  < .
i 2 52.2857 .      <     <  < .
i 2 52.4286 .      10.05 64 < .
i 2 52.5714 .      <     <  < .
i 2 52.7143 .      <     <  < .
i 2 52.8571 .      8.03  <  1 .

i 2 53      0.1429 9.01  <  0 .
i 2 53.1429 .      <     <  < .
i 2 53.2857 .      <     <  < .
i 2 53.4286 .      10.02 72 < .
i 2 53.5714 .      <     <  < .
i 2 53.7143 .      <     <  < .
i 2 53.8571 .      8.00  <  1 .

i 2 54      0.1429 9.05  <  0 .
i 2 54.1429 .      <     <  < .
i 2 54.2857 .      <     <  < .
i 2 54.4286 .      10.06 64 < .
i 2 54.5714 .      <     <  < .
i 2 54.7143 .      <     <  < .
i 2 54.8571 .      8.04  <  1 .

i 2 55      0.1429 8.10  <  0 .
i 2 55.1429 .      <     <  < .
i 2 55.2857 .      <     <  < .
i 2 55.4286 .      9.11  <  < .
i 2 55.5714 .      <     <  < .
i 2 55.7143 .      <     <  < .
i 2 55.8571 .      7.09  <  1 .
i 2 56      0.1429 9.00  <  0 .
i 2 56.1429 .      <     <  < .
i 2 56.2857 .      <     <  < .
i 2 56.4286 .      10.01 72 < .
i 2 56.5714 .      <     <  < .
i 2 56.7143 .      <     <  < .
i 2 56.8571 .      7.11  <  1 .

i 2 57      0.1429 8.08 < 0 .
i 2 57.1429 .      <    < < .
i 2 57.2857 .      <    < < .
i 2 57.4286 .      9.09 < < .
i 2 57.5714 .      <    < < .
i 2 57.7143 .      <    < < .
i 2 57.8571 .      7.07 < 1 .

i 2 58      0.1429 9.02  <  0 .
i 2 58.1429 .      <     <  < .
i 2 58.2857 .      <     <  < .
i 2 58.4286 .      10.03 64 < .
i 2 58.5714 .      <     <  < .
i 2 58.7143 .      <     <  < .
i 2 58.8571 .      8.01  <  1 .

i 2 59      0.1429 8.11  <  0 .
i 2 59.1429 .      <     <  < .
i 2 59.2857 .      <     <  < .
i 2 59.4286 .      10.00 <  < .
i 2 59.5714 .      <     <  < .
i 2 59.7143 .      <     <  < .
i 2 59.8571 .      7.10  <  1 .
i 2 60      0.1429 9.04  <  0 .
i 2 60.1429 .      <     <  < .
i 2 60.2857 .      <     <  < .
i 2 60.4286 .      10.05 72 < .
i 2 60.5714 .      <     <  < .
i 2 60.7143 .      <     <  < .
i 2 60.8571 .      8.03  <  1 .

i 2 61      0.1429 9.01  <  0 .
i 2 61.1429 .      <     <  < .
i 2 61.2857 .      <     <  < .
i 2 61.4286 .      10.02 64 < .
i 2 61.5714 .      <     <  < .
i 2 61.7143 .      <     <  < .
i 2 61.8571 .      8.00  <  1 .

i 2 62      0.1429 9.05  <  0 0.15
i 2 62.1429 .      <     <  < <
i 2 62.2857 .      <     <  < <
i 2 62.4286 .      10.06 72 < <
i 2 62.5714 .      <     <  < <
i 2 62.7143 .      <     <  < <
i 2 62.8571 .      8.04  <  1 <

i 2 63      0.1429 8.10 <  0 <
i 2 63.1429 .      <    <  < <
i 2 63.2857 .      <    <  < <
i 2 63.4286 .      9.11 <  < <
i 2 63.5714 .      <    <  < <
i 2 63.7143 .      <    <  < <
i 2 63.8571 .      7.09 56 1 0.3

// 1/8 NOTE: 6
i 2 52 0.125 9.00  56 1 .
i 2 +  .     <     <  < .
i 2 +  .     <     <  < .
i 2 +  .     10.01 <  < .
i 2 +  .     <     <  < .
i 2 +  .     <     <  < .
i 2 +  .     <     <  < .
i 2 +  .     7.11  <  0 .

i 2 53 . 8.08 < 1 .
i 2 +  . <    < < .
i 2 +  . <    < < .
i 2 +  . <    < < .
i 2 +  . 9.09 < < .
i 2 +  . <    < < .
i 2 +  . <    < < .
i 2 +  . 7.07 < 0 .

i 2 54 . 9.02  < 1 .
i 2 +  . <     < < .
i 2 +  . <     < < .
i 2 +  . 10.03 < < .
i 2 +  . <     < < .
i 2 +  . <     < < .
i 2 +  . <     < < .
i 2 +  . 8.01  < 0 .

i 2 55 . 8.11  <  1 .
i 2 +  . <     <  < .
i 2 +  . <     <  < .
i 2 +  . <     <  < .
i 2 +  . 10.00 <  < .
i 2 +  . <     <  < .
i 2 +  . <     <  < .
i 2 +  . 7.10  <  0 .
i 2 56 . 9.04  64 1 .
i 2 +  . <     <  < .
i 2 +  . <     <  < .
i 2 +  . 10.05 <  < .
i 2 +  . <     <  < .
i 2 +  . <     <  < .
i 2 +  . <     <  < .
i 2 +  . 8.03  <  0 .

i 2 57 . 9.01  <  1 .
i 2 +  . <     <  < .
i 2 +  . <     <  < .
i 2 +  . <     <  < .
i 2 +  . 10.02 72 < .
i 2 +  . <     <  < .
i 2 +  . <     <  < .
i 2 +  . 8.00  <  0 .

i 2 58 . 9.05  < 1 .
i 2 +  . <     < < .
i 2 +  . <     < < .
i 2 +  . 10.06 < < .
i 2 +  . <     < < .
i 2 +  . <     < < .
i 2 +  . <     < < .
i 2 +  . 8.04  < 0 .

i 2 59 .     8.10  <  1 .
i 2 +  .     <     <  < .
i 2 +  .     <     <  < .
i 2 +  .     <     <  < .
i 2 +  .     9.11  64 < .
i 2 +  .     <     <  < .
i 2 +  .     <     <  < .
i 2 +  .     7.09  <  0 .
i 2 60 0.125 9.00  <  1 .
i 2 +  .     <     <  < .
i 2 +  .     <     <  < .
i 2 +  .     10.01 <  < .
i 2 +  .     <     <  < .
i 2 +  .     <     <  < .
i 2 +  .     <     <  < .
i 2 +  .     7.11  <  0 .

i 2 61 . 8.08 <  1 .
i 2 +  . <    <  < .
i 2 +  . <    <  < .
i 2 +  . <    <  < .
i 2 +  . 9.09 72 < .
i 2 +  . <    <  < .
i 2 +  . <    <  < .
i 2 +  . 7.07 <  0 .

i 2 62 . 9.02  < 1 0.15
i 2 +  . <     < < <
i 2 +  . <     < < <
i 2 +  . 10.03 < < <
i 2 +  . <     < < <
i 2 +  . <     < < <
i 2 +  . <     < < <
i 2 +  . 8.01  < 0 <

i 2 63 . 8.11  64 1 <
i 2 +  . <     <  < <
i 2 +  . <     <  < <
i 2 +  . <     <  < <
i 2 +  . 10.00 <  < <
i 2 +  . <     <  < <
i 2 +  . <     <  < <
i 2 +  . 7.10  56 0 0.3

// 1/9 NOTE: 7
i 2 56      0.1111 12.03 56 0   0.15
i 2 56.1111 .      13.01 <  0.5 .
i 2 56.2222 .      11.05 <  0.9 .
i 2 56.3333 .      10.06 <  0.2 .
i 2 56.4444 .      9.02  <  0.7 .
i 2 56.5555 .      10.08 <  0.4 .
i 2 56.6666 .      12.11 <  0.3 .
i 2 56.7777 .      10.04 <  0.8 .
i 2 56.8888 .      8.07  <  1   .
i 2 57      0.1111 8.04  64 0   .
i 2 57.1111 .      8.01  <  0.5 .
i 2 57.2222 .      10.06 <  0.9 .
i 2 57.3333 .      13.07 <  0.2 .
i 2 57.4444 .      9.04  <  0.7 .
i 2 57.5555 .      11.09 <  0.4 .
i 2 57.6666 .      10.03 <  0.8 .
i 2 57.7777 .      12.11 <  0.3 .
i 2 57.8888 .      11.07 <  1   .
i 2 58      0.1111 10.02 72 0   .
i 2 58.1111 .      8.01  <  0.5 .
i 2 58.2222 .      13.00 <  0.9 .
i 2 58.3333 .      10.05 <  0.2 .
i 2 58.4444 .      12.09 <  0.7 .
i 2 58.5555 .      11.06 <  0.4 .
i 2 58.6666 .      9.08  <  0.3 .
i 2 58.7777 .      10.03 <  0.8 .
i 2 58.8888 .      8.06  <  1   .
i 2 59      0.1111 12.03 64 0   .
i 2 59.1111 .      13.01 <  0.5 .
i 2 59.2222 .      11.05 <  0.9 .
i 2 59.3333 .      10.06 <  0.2 .
i 2 59.4444 .      9.02  <  0.7 .
i 2 59.5555 .      10.08 <  0.4 .
i 2 59.6666 .      12.11 <  0.3 .
i 2 59.7777 .      10.04 <  0.8 .
i 2 59.8888 .      8.07  <  1   .
i 2 60      0.1111 10.02 72 0   .
i 2 60.1111 .      8.01  <  0.5 .
i 2 60.2222 .      13.00 <  0.9 .
i 2 60.3333 .      10.05 <  0.2 .
i 2 60.4444 .      12.09 <  0.7 .
i 2 60.5555 .      11.06 <  0.4 .
i 2 60.6666 .      9.08  <  0.3 .
i 2 60.7777 .      10.03 <  0.8 .
i 2 60.8888 .      8.06  <  1   .
i 2 61      0.1111 12.03 64 0   .
i 2 61.1111 .      13.01 <  0.5 .
i 2 61.2222 .      11.05 <  0.9 .
i 2 61.3333 .      10.06 <  0.2 .
i 2 61.4444 .      9.02  <  0.7 .
i 2 61.5555 .      10.08 <  0.4 .
i 2 61.6666 .      12.11 <  0.3 .
i 2 61.7777 .      10.04 <  0.8 .
i 2 61.8888 .      8.07  <  1   .
i 2 62      0.1111 12.03 72 0   0.15
i 2 62.1111 .      13.01 <  0.5 <
i 2 62.2222 .      11.05 <  0.9 <
i 2 62.3333 .      10.06 <  0.2 <
i 2 62.4444 .      9.02  <  0.7 <
i 2 62.5555 .      10.08 <  0.4 <
i 2 62.6666 .      12.11 <  0.3 <
i 2 62.7777 .      10.04 <  0.8 <
i 2 62.8888 .      8.07  <  1   <

i 2 63      0.1111 8.04  64 0   <
i 2 63.1111 .      8.01  <  0.5 <
i 2 63.2222 .      10.06 <  0.9 <
i 2 63.3333 .      13.07 <  0.2 <
i 2 63.4444 .      9.04  <  0.7 <
i 2 63.5555 .      11.09 <  0.4 <
i 2 63.6666 .      10.03 <  0.8 <
i 2 63.7777 .      12.11 <  0.3 <
i 2 63.8888 .      11.07 56 1   0.3

// 1/10 NOTE: 8
i 2 60 0.1 12.03 56 1   0.15
i 2 +  .   <     <  0.8 .
i 2 +  .   <     <  0.3 .
i 2 +  .   10.06 <  0.4 .
i 2 +  .   <     <  0.5 .
i 2 +  .   <     <  0.7 .
i 2 +  .   11.08 <  0.2 .
i 2 +  .   <     <  0.9 .
i 2 +  .   <     <  0.3 .
i 2 +  .   8.07  <  0   .
i 2 61 0.1 9.04  64 1   .
i 2 +  .   <     <  0.8 .
i 2 +  .   <     <  0.3 .
i 2 +  .   13.07 <  0.4 .
i 2 +  .   <     <  0.5 .
i 2 +  .   <     <  0.7 .
i 2 +  .   11.09 <  0.2 .
i 2 +  .   <     <  0.9 .
i 2 +  .   <     <  0.3 .
i 2 +  .   12.07 <  0   .
i 2 62 0.1 10.02 72 1   0.15
i 2 +  .   <     <  0.8 <
i 2 +  .   <     <  0.3 <
i 2 +  .   12.05 <  0.4 <
i 2 +  .   <     <  0.5 <
i 2 +  .   <     <  0.7 <
i 2 +  .   11.06 <  0.2 <
i 2 +  .   <     <  0.9 <
i 2 +  .   <     <  0.3 <
i 2 +  .   8.06  <  0   <
i 2 63 0.1 12.03 64 1   <
i 2 +  .   <     <  0.8 <
i 2 +  .   <     <  0.3 <
i 2 +  .   10.06 <  0.4 <
i 2 +  .   <     <  0.5 <
i 2 +  .   <     <  0.7 <
i 2 +  .   11.08 <  0.2 <
i 2 +  .   <     <  0.9 <
i 2 +  .   <     <  0.3 <
i 2 +  .   8.07  56 0   0.3

// GENERAL CONTROL - REVERBERATION
// p1       p2        p3        p4
//INS STRT DUR REVERBTIME
i 13  62   106 2

// INSTRUMENT-3
p1 p2 p3 p4 p5 p6
//  START AT THE  62ND SECOND
i 3 62    2  6.00 68   0.3
i 3 64    5  5.06 72   .
i 3 69    1  6.00 64   0.25
i 3 70    2  5.05 68   .
i 3 72    1  5.04 64   .
i 3 73    2  5.08 68   <
i 3 75    2  5.07 64   <
i 3 77    1  5.11 <    <
i 3 78    1  5.10 <    <
i 3 79    1  6.02 <    <
i 3 80    4  6.01 72   0.2
i 3 84    4  6.07 76   <
i 3 88    4  6.06 74   <
i 3 92    4  7.00 78   <
i 3 96    8  5.11 72   0.5

// GENERAL CONTROL - REVERBERATION
// p1       p2        p3        p4
//INS STRT DUR REVERBTIME
i 13  104  68  2

// INSTRUMENT-4, 5, 6
// P1       p2             p3        p4        p5        p6
//  START AT THE  104TH SECOND
i 4 104   3  7.00 72    0.1
i 4 107   .  6.08 .     .
i 4 110   .  6.10 .     .
i 4 113   .  6.06 .     .

i 4 116 . 6.08 .  .
i 4 119 . 6.04 .  .
i 4 122 . 6.06 .  .
i 4 125 . 6.02 .  .
i 4 128 3 7.00 72 .
i 4 131 . 6.08 .  .
i 4 134 . 6.10 .  .
i 4 137 . 6.06 .  .

i 4 140 . 6.08 .  .
i 4 143 . 6.04 .  .
i 4 146 . 6.06 .  .
i 4 149 . 6.02 .  .
i 4 152 1 7.00 72 .
i 4 153 . 6.08 .  .
i 4 154 . 6.10 .  .
i 4 155 . 6.06 .  .

i 4 156 . 6.08 .  .
i 4 157 . 6.04 .  .
i 4 158 . 6.06 .  .
i 4 159 . 6.02 .  .
i 4 160 1 7.00 72 .
i 4 161 . 6.08 .  .
i 4 162 . 6.10 .  .
i 4 163 . 6.06 .  .

i 4 164 . 6.08 . .
i 4 165 . 6.04 . .
i 4 166 . 6.06 . .
i 4 167 . 6.02 . .
// END ON 168

// START AT 104
i 5 105 2 8.00 68 0.15
i 5 108 . 7.08 .  .
i 5 111 . 7.10 .  .
i 5 114 . 7.06 .  .

i 5 117   .   7.08 .  .
i 5 120   .   7.04 .  .
i 5 123   .   7.06 .  .
i 5 126   .   7.02 .  .
i 5 128.5 2.5 8.00 68 .
i 5 131.5 .   7.08 .  .
i 5 134.5 .   7.10 .  .
i 5 137.5 .   7.06 .  .

i 5 140.5    .      7.08 .  .
i 5 143.5    .      7.04 .  .
i 5 146.5    .      7.06 .  .
i 5 149.5    .      7.02 .  .
i 5 152.3333 0.6667 8.00 68 .
i 5 153.3333 .      7.08 .  .
i 5 154.3333 .      7.10 .  .
i 5 155.3333 .      7.06 .  .

i 5 156.3333 .      7.08 .  .
i 5 157.3333 .      7.04 .  .
i 5 158.3333 .      7.06 .  .
i 5 159.3333 .      7.02 .  .
i 5 160.3333 0.6667 8.00 68 .
i 5 161.3333 .      7.08 .  .
i 5 162.3333 .      7.10 .  .
i 5 163.3333 .      7.06 .  .

i 5 164.3333 . 7.08 . .
i 5 165.3333 . 7.04 . .
i 5 166.3333 . 7.06 . .
i 5 167.3333 . 7.02 . .
// END ON 168

// START AT 104
i 6 106 1 9.00 68 0.2
i 6 109 . 8.08 .  .
i 6 112 . 8.10 .  .
i 6 115 . 8.06 .  .

i 6 118 . 8.08 .  .
i 6 121 . 8.04 .  .
i 6 124 . 8.06 .  .
i 6 127 . 8.02 .  .
i 6 129 2 9.00 68 .
i 6 132 . 8.08 .  .
i 6 135 . 8.10 .  .
i 6 138 . 8.06 .  .

i 6 141      .      8.08 .  .
i 6 144      .      8.04 .  .
i 6 147      .      8.06 .  .
i 6 150      .      8.02 .  .
i 6 152.6667 0.3333 9.00 68 .
i 6 153.6667 .      8.08 .  .
i 6 154.6667 .      8.10 .  .
i 6 155.6667 .      8.06 .  .

i 6 156.6667 .      8.08 .  .
i 6 157.6667 .      8.04 .  .
i 6 158.6667 .      8.06 .  .
i 6 159.6667 .      8.02 .  .
i 6 160.6667 0.3333 9.00 68 .
i 6 161.6667 .      8.08 .  .
i 6 162.6667 .      8.10 .  .
i 6 163.6667 .      8.06 .  .

i 6 164.6667 . 8.08 . .
i 6 165.6667 . 8.04 . .
i 6 166.6667 . 8.06 . .
i 6 167.6667 . 8.02 . .
// END ON 168

// GENERAL CONTROL - REVERBERATION
// p1       p2        p3        p4
//INS STRT DUR REVERBTIME
i 13  170  35  2

// INSTRUMENT-7
// START AT 170
//p1 p2  p3   p4   p5 p6   p7 p8
i 7  170 0.10 8.08 80 0.15 1  0.2
i 7  +   .    8.10 76 0.25 .  .

i 7 172.51 0.08 8.08 80 0.8  . 0
i 7 +      .    9.11 <  0.85 . <
i 7 +      .    9.06 <  0.9  . <
i 7 +      .    9.01 76 1    . 0.2

i 7 175.39 0.06 8.11 78 0.59  . 0
i 7 +      .    8.06 <  0.13  . .
i 7 +      .    8.11 74 0.432 . .
i 7 +      0.5  8.08 80 0     3 0.2

i 7 178.659 0.05 8.09 72 0.76  1 .
i 7 +       .    8.03 <  0.654 . .
i 7 +       .    8.02 <  0.476 . .
i 7 +       .    8.08 <  0.5   . .
i 7 +       .    8.07 <  0.43  . .
i 7 +       .    8.01 <  0.323 . .
i 7 +       .    8.00 <  0.133 . .
i 7 +       .    8.06 80 0.236 . .
i 7 +       0.5  8.08 80 0     4 0
i 7 +       .    8.09 .  .     . <
i 7 +       .    8.10 .  .     . <
i 7 +       .    8.11 .  .     . <
i 7 +       .    9.00 72 .     . <

i 7 183 1.5 8.08 80 . 2 0.2

i 7 185.23 0.05 9.09 80 0.83 1 .
i 7 +      .    10.2 <  <    . .
i 7 +      0.1  9.04 <  <    . .
i 7 +      0.05 9.01 72 0.01 . .
i 7 +      .    9.05 <  <    . .
i 7 +      .    8.07 <  <    . .
i 7 +      .    8.06 64 0.52 . .

i 7 + 0.1   6.03 60 0   . 0.25
i 7 + 0.097 <    <  <   . <
i 7 + 0.095 <    <  <   . <
i 7 + 0.092 <    <  <   . <
i 7 + 0.09  <    <  <   . <
i 7 + 0.087 <    <  <   . <
i 7 + 0.085 <    <  <   . <
i 7 + 0.082 <    <  <   . <
i 7 + 0.08  <    <  <   . <
i 7 + 0.076 <    <  <   . <
i 7 + 0.073 <    <  <   . <
i 7 + 0.07  <    <  <   . <
i 7 + 0.067 <    <  <   . <
i 7 + 0.065 <    <  <   . <
i 7 + 0.062 <    <  <   . <
i 7 + 0.06  <    <  <   . <
i 7 + 0.056 <    <  <   . <
i 7 + 0.053 <    <  <   . <
i 7 + 0.05  <    <  <   . <
i 7 + 0.046 <    <  <   . <
i 7 + 0.043 <    <  <   . <
i 7 + 0.04  <    <  <   . <
i 7 + 0.036 <    <  <   . <
i 7 + 0.033 <    <  <   . <
i 7 + 0.03  <    <  <   . <
i 7 + 0.028 <    <  <   . <
i 7 + 0.026 <    <  <   . <
i 7 + 0.024 <    <  <   . <
i 7 + 0.022 <    <  <   . <
i 7 + 0.02  <    <  <   . <
i 7 + 0.018 <    <  <   . <
i 7 + 0.016 <    <  <   . <
i 7 + 0.014 <    <  <   . <
i 7 + 0.012 <    <  <   . <
i 7 + 0.01  8.11 80 0.5 . 0
i 7 + 0.011 <    <  <   . <
i 7 + 0.012 <    <  <   . <
i 7 + 0.014 <    <  <   . <
i 7 + 0.016 <    <  <   . <
i 7 + 0.018 <    <  <   . <
i 7 + 0.02  <    <  <   . <
i 7 + 0.021 <    <  <   . <
i 7 + 0.023 <    <  <   . <
i 7 + 0.024 <    <  <   . <
i 7 + 0.025 <    <  <   . <
i 7 + 0.027 <    <  <   . <
i 7 + 0.03  <    <  <   . <
i 7 + 0.032 <    <  <   . <
i 7 + 0.035 <    <  <   . <
i 7 + 0.037 <    <  <   . <
i 7 + 0.04  <    <  <   . <
i 7 + 0.042 <    <  <   . <
i 7 + 0.045 <    <  <   . <
i 7 + 0.048 <    <  <   . <
i 7 + 0.05  <    <  <   . <
i 7 + 0.052 <    <  <   . <
i 7 + 0.055 <    <  <   . <
i 7 + 0.058 <    <  <   . <
i 7 + 0.06  <    <  <   . <
i 7 + 0.062 <    <  <   . <
i 7 + 0.065 <    <  <   . <
i 7 + 0.068 <    <  <   . <
i 7 + 0.07  <    <  <   . <
i 7 + 0.072 <    <  <   . <
i 7 + 0.075 <    <  <   . <
i 7 + 0.076 <    <  <   . <
i 7 + 0.078 <    <  <   . <
i 7 + 0.08  <    <  <   . <
i 7 + 0.082 <    <  <   . <
i 7 + 0.085 <    <  <   . <
i 7 + 0.088 <    <  <   . <
i 7 + 0.09  <    <  <   . <
i 7 + 0.092 <    <  <   . <
i 7 + 0.095 <    <  <   . <
i 7 + 0.097 <    <  <   . <
i 7 + 0.1   6.01 64 0   . 0.25

i 7 187 3 8.00 80 0 5 0.2

i 7 190 0.5 10.01 72 . 3 0
i 7 +   .   <     <  . . <
i 7 +   .   10.02 80 . 4 0.2
i 7 +   .   <     <  . . <
i 7 +   .   10.01 72 . 3 0
i 7 +   .   <     <  . 4 0.2
i 7 +   .   10.00 80 . 3 0
i 7 +   .   <     72 . 4 0.2

i 7 194 5 11.06 76 . 2 0.2

i 7 195.359 0.05 8.10 80 0.76  1 0.1
i 7 +       .    8.04 <  0.654 . .
i 7 +       .    8.05 <  0.476 . .
i 7 +       .    8.09 <  0.5   . .
i 7 +       .    8.08 <  0.43  . .
i 7 +       .    8.02 <  0.323 . .
i 7 +       .    8.01 <  0.133 . .
i 7 +       .    8.07 <  0.236 . .

i 7 197.6 0.05 8.11 72 0.76  1 .
i 7 +     .    8.05 <  0.654 . .
i 7 +     .    8.04 <  0.476 . .
i 7 +     .    8.10 <  0.5   . .
i 7 +     .    8.09 <  0.43  . .
i 7 +     .    8.03 <  0.323 . .
i 7 +     .    8.02 <  0.133 . .
i 7 +     .    8.08 80 0.236 . .

i 7 199 4 10.07 76 . 2 0.2

i 7 200.359 0.05 9.10 80 0.76  1 0.1
i 7 +       .    9.04 <  0.654 . .
i 7 +       .    9.05 <  0.476 . .
i 7 +       .    9.09 <  0.5   . .
i 7 +       .    9.08 <  0.43  . .
i 7 +       .    9.02 <  0.323 . .
i 7 +       .    9.01 <  0.133 . .
i 7 +       .    9.07 <  0.236 . .

i 7 202.6 0.05 9.11 72 0.76  1 <
i 7 +     .    9.05 <  0.654 . <
i 7 +     .    9.04 <  0.476 . <
i 7 +     .    9.10 <  0.5   . <
i 7 +     .    9.09 <  0.43  . <
i 7 +     .    9.03 <  0.323 . <
i 7 +     .    9.02 <  0.133 . <
i 7 +     .    9.08 80 0.236 . 0.3
// END AT 203

// ALL PASS ARROW
//p1 p2  p3 p4   p5 p6 p7  p8   p9    p10 p11 p12
i 8  203 8  0    8  6  9.7 13.1 14.73 249 418 1
i .  207 .  0.05 8  6  9.7 13.1 14.73 249 418 1

i . 211 . 0.10 8 6 9.7 13.1 14.73 249 418 1
i . 213 . 0.15 8 6 9.7 13.1 14.73 249 418 1

i . 215 . 0.2  8 6 9.7 13.1 14.73 249 418 1
i . 216 . 0.25 8 6 9.7 13.1 14.73 249 418 1

i . 217   . 0.3  8 6 9.7 13.1 14.73 249 418 1
i . 217.5 . 0.35 8 6 9.7 13.1 14.73 249 418 1

i . 218    . 0.4  8 6 9.7 13.1 14.73 249 418 1
i . 218.25 . 0.45 8 6 9.7 13.1 14.73 249 418 1

i . 218.5   . 0.5  8 6 9.7 13.1 14.73 249 418 1
i . 218.625 . 0.55 8 6 9.7 13.1 14.73 249 418 1

i . 218.85  . 0.6  8 6 9.7 13.1 14.73 249 418 1
i . 219.475 . 0.65 8 6 9.7 13.1 14.73 249 418 1

i . 219.506 . 0.7  8 6 9.7 13.1 14.73 249 418 1
i . 219.537 . 0.75 8 6 9.7 13.1 14.73 249 418 1
i . 219.568 . 0.8  8 6 9.7 13.1 14.73 249 418 1
i . 219.6   . 0.85 8 6 9.7 13.1 14.73 249 418 1
i . 219.631 . 0.9  8 6 9.7 13.1 14.73 249 418 1
i . 219.662 . 0.95 8 6 9.7 13.1 14.73 249 418 1
i . 219.693 . 1    8 6 9.7 13.1 14.73 249 418 1
i . 219.724 . 1    8 6 9.7 13.1 14.73 249 418 1
e
</CsScore>
</CsoundSynthesizer>

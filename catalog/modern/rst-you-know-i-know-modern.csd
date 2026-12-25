<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-you-know-i-know-modern.csd: You Know I Know
// John D. Ramsdell. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ;; Csound Orchestra for Knowing, a.k.a. You Know I Know.
// ;; John D. Ramsdell -- February 2001

// ;; Some nice features of these instruments are: (1) here is a global
// ;; volume control, (2) each instrument has an on/off switch, and (3)
// ;; legato instruments ignore the next amplitude field when the note
// ;; is the last one of a slur, and ignore the previous pitch field
// ;; when the note is not tied to a previous one.

// ;; Orchestra References

// ;; [1] Vercoe, Barry, and contributors, "The Public Csound Reference
// ;; Manual", Canonical Version 4.07.

// ;; [2] Boulanger, Richard, Ed., "The Csound Book", MIT Press, 2000.

// ;; This orchestra produces and then mixes three channels.  Instrument
// ;; 40 is the mixer.

// ;; global volume
gvol@global:i = 0.9

// ;; instrument flags.  Set to zero to turn off one.
gvol10@global:i = 1
gvol20@global:i = 1
gvol25@global:i = 1
gvol30@global:i = 1
gvol35@global:i = 1
gvol40@global:i = 1

// ;; constant used for stereo
gsr2b2@global:i = sqrt(2.0) / 2.0
// ;; the constant pi/2
gpib2@global:i = 2.0 * taninv(1.0)

// ;; sine wave
gsine@global:i = ftgen(0, 0, 8192, 10, 1)
// ;; quasi square wave
gqsqr@global:i = ftgen(0, 0, 8192, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)

// ;; The three channels
gout1@global:a init 0
gout2@global:a init 0
gout3@global:a init 0

// ;; Channel 1

instr 10

  // ;; Rhythm instrument--a combination of a pluck and an FM bell.
  // ;; p3--duration
  // ;; p4--pitch
  // ;; p5--amplitude
  // ;; p6--mix between plucks and bells--range 0 to 1
  // ;; p7--bell vibrato depth

  dur:i = abs(p3)
  cps:i = cpspch(p4)
  amp:i = ampdb(p5)
  mix:i = p6 * gpib2
  vibdepth:i = p7

  if gvol10 <= 0 goto done
  att:i = 0.02
  dec:i = 0.5 * dur
  env:k = linen:k(amp, att, dur, dec)  // amplitude envelope
  bell:a = fmbell(env, cps, 0, 0, vibdepth, 6, gsine, gsine, gsine, gsine, gsine)
  apluck:a = pluck(amp, cps, cps, 0, 1)
  aout:a = apluck * cos(mix) + bell * sin(mix)
  gout1 = gout1 + aout
done:
endin

// ;; Channel 2 -- Legato instruments

// ;; The design of these instruments was strongly influenced by Richard
// ;; W. Dobson, "Designing Legato Instruments in Csound", Chapter 7,
// ;; in [2].

instr 20

  // ;; A legato instrument based on the vco opcode, following Rasmun
  // ;; Ekman in [1], section 69.8 on the i-statement, page 69-13.

  // ;; p3--duration
  // ;; p4--pitch
  // ;; p5--amplitude
  // ;; p6--previous pitch
  // ;; p7--next amplitude

  dur:i = abs(p3)
  icps:i = cpspch(p4)
  amp:i = ampdb(p5)
  prevcps:i = cpspch(p6)
  ampdec:i = ampdb(p7)

  if gvol20 <= 0 goto done
  // ;; constants
  att:i = 0.02
  iport:i = 0.03
  dec:i = 0.8
  // ;; conditional initial values
  // ;; assume tied and not last note
  ampatt:i = dec * amp
  ampdec = dec * ampdec
  tigoto notfirst
  // ;; assume first note
  ampatt = 0
  prevcps = icps
  kcps:k init icps
notfirst:
  if p3 < 0 igoto notlast
  // ;; assume last note
  ampdec = 0
notlast:
  if att <= 0.5 * dur igoto attok
  att = 0.5 * dur
attok:
  if iport <= 0.5 * dur igoto portok
  iport = 0.5 * dur
portok:
  // ;; Now do amp from the set values:
  env:k = linseg:k(ampatt, att, amp, dur - att, ampdec)
  kcps = linseg:k(prevcps, iport, icps, dur - iport, icps)
  // ;; Skip rest of initialization on tied note:
  tigoto tieskip
  kpw:k = oscil:k(0.4, 0.4, gsine)     // A simple triangle-saw oscil
  aout:a = vco(env, kcps, 3, kpw + 0.5, gsine, 1 / icps)
  gout2 = gout2 + aout
tieskip:                               // Skip some initialization on tied note
done:
endin

instr 25

  // ;; p3--duration
  // ;; p4--pitch
  // ;; p5--amplitude
  // ;; p6--previous pitch
  // ;; p7--next amplitude

  dur:i = abs(p3)
  icps:i = cpspch(p4)
  amp:i = ampdb(p5)
  prevcps:i = cpspch(p6)
  ampdec:i = ampdb(p7)

  if gvol25 <= 0 goto done
  // ;; constants
  att:i = 0.02
  iport:i = 0.03
  dec:i = 0.9
  fc1:i = 400                          // fc of reson 1
  iq1:i = 5                            // q of reson 1
  fc2:i = 1100                         // fc of reson 2
  iq2:i = 3                            // q of reson 2
  // ;; conditional initial values
  // ;; assume tied and not last note
  ampatt:i = dec * amp
  ampdec = dec * ampdec
  tigoto notfirst
  // ;; assume first note
  ampatt = 0
  prevcps = icps
  kcps:k init icps
notfirst:
  if p3 < 0 igoto notlast
  // ;; assume last note
  ampdec = 0
notlast:
  if att <= 0.5 * dur igoto attok
  att = 0.5 * dur
attok:
  if iport <= 0.5 * dur igoto portok
  iport = 0.5 * dur
portok:
  // ;; Now do amp from the set values:
  env:k = linseg:k(ampatt, att, amp, dur - att, ampdec)
  kcps = linseg:k(prevcps, iport, icps, dur - iport, icps)
  // ;; Skip rest of initialization on tied note:
  tigoto tieskip
  // ;    asig      oscil       kenv, kcps, giqsqr      ; OSCILLATOR
  sig:a = foscil(env, 0.5 * kcps, 2, 3, env / amp, gsine) // oscillator
  res1:a = reson(sig, fc1, fc1 / iq1)  // RESON1 - bandwidth = fc/q
  res2:a = reson(sig, fc2, fc2 / iq2)  // RESON2 - bandwidth = fc/q
  aout:a = res1 + res2                 // add filtered signals
  del:a = oscil:a(0.0004, 6, gsine)
  del = flanger(aout, del + 0.0005, 0.2, 0.001)
  aout = aout + del
  aout = balance(aout, sig)            // balance against original
  gout2 = gout2 + aout
tieskip:                               // Skip some initialization on tied note
done:
endin

// ;; Channel 3

instr 30

  // ;; This is instrument 601 from Stephen David Beck, "Designing
  // ;; Acoustically Viable Instruments in Csound", Chapter 6, in [2].

  // ;; p3--duration
  // ;; p4--pitch
  // ;; p5--amplitude

  dur:i = abs(p3)
  cps:i = cpspch(p4)
  amp:i = ampdb(p5)

  if gvol30 <= 0 goto done
  att:i = p3 * 0.1                     // attack is 10% of duration
  dec:i = p3 * 0.1                     // decay is 10% of duration
  fc1:i = 200                          // fc of reson 1
  iq1:i = 5                            // q of reson 1
  fc2:i = 550                          // fc of reson 2
  iq2:i = 3                            // q of reson 2
  env:k = linen:k(amp, att, dur, dec)  // amplitude envelope
  sig:a = oscil:a(env, cps, gqsqr)     // oscillator
  res1:a = reson(sig, fc1, fc1 / iq1)  // RESON1 - bandwidth = fc/q
  res2:a = reson(sig, fc2, fc2 / iq2)  // RESON2 - bandwidth = fc/q
  reso:a = res1 + res2                 // add filtered signals
  aout:a = balance(reso, sig)          // balance against original
  gout3 = gout3 + aout
done:
endin

instr 35

  // ;; A snare drum

  // ;; p4--pitch
  // ;; p5--amplitude

  cps:i = cpspch(p4)
  amp:i = ampdb(p5)

  if gvol35 <= 0 goto done
  aout:a = pluck(amp, cps, cps, gsine, 3, 0.5)
  gout3 = gout3 + aout
done:
endin

// ;; Channel mixer

instr 40

  // ;; Mixer with reverb

  // ;; p4--reverb time
  // ;; p5--reverb amplitude fraction--range 0 to 1
  // ;; p6--high frequency decay

  revtime:i = p4
  amp:i = p5
  hdif:i = p6

  out1:a = gout1 * gvol
  out2:a = gout2 * gvol
  out3:a = gout3 * gvol
  gout1 = 0
  gout2 = 0
  gout3 = 0
  cntr:a = out3 * gsr2b2
  outs (out1 + cntr) / 68267, (out2 + cntr) / 68267

  if gvol40 <= 0 goto done
  out1 = out1 + out2 + out3
  out2 = out1 * amp * gsr2b2

  // aout3     reverb2     aout2, irevtime, ihdif
  // outs        aout3, aout3
  // goto        done

  // ;; Add a stereo diffusion of echoes.  This is essentially instrument
  // ;; 2305 from Eric Lyon, "An Introduction to Reverberation Design with
  // ;; Csound", Chapter 23 in [2].

  out3 = out2 / 6
  delline:a delayr 0.2
  mtap1:a = deltap(0.0430)
  mtap2:a = deltap(0.0320)
  mtap3:a = deltap(0.1458)
  mtap4:a = deltap(0.1423)
  mtap5:a = deltap(0.0103)
  mtap6:a = deltap(0.0239)
  mtap7:a = deltap(0.0446)
  mtap8:a = deltap(0.1035)
  mtap9:a = deltap(0.1067)
  mtap10:a = deltap(0.0087)
  mtap11:a = deltap(0.0837)
  mtap12:a = deltap(0.1676)
  delayw out3
  rev1:a = mtap1 + mtap2 + mtap3 + mtap4 + mtap5 + mtap6
  rev2:a = mtap7 + mtap8 + mtap9 + mtap10 + mtap11 + mtap12
  out1 = reverb2(rev1, revtime, hdif)
  out2 = reverb2(rev2, revtime, hdif)
  outs out1 / 68267, out2 / 68267
done:
endin
</CsInstruments>
<CsScore>
// Csound Score for Knowing, a.k.a. You Know I Know.
// John D. Ramsdell -- February 2001

// This score renders a piece written for piano in 1973 for a music
// course at Cornell University. I think the title was chosen as a
// message to the instructor that I knew how to score music. The
// piano score is available on the Internet.

// The score was created from a MIDI file and then edited. The
// conversion process showed errors in the MIDI file near beat 83.0!
// The score was also changed at beat 26.0. Other changes were
// made to take advantage of the fact that the instruments are not
// limited to piano-like behaviors.

// KNOWING.MID - Csound score
// created by Midi2Cs 0.95
// Tue Jan 16 17:27:14 2001

// time: 05/04 beats 0-40, 84-127
// time: 02/04 beats 40-84
// beat 83 has been elongated.
t 0 70.0 83.0 70.0 83.0 65.0 84.0 65.0 84.0 70.0
// a 0 0 35.0 ; Start of bridge
// a 0 0 82.0 ; End of bridge
// a 0 0 104.0 ; Last few bars of song

// Channel 1 -- Rhythm

// p1--instrument
// p2--start
// p3--duration
// p4--pitch
// p5--amplitude
// p6--mix between plucks and bells--range 0 to 1
// p7--bell vibrato depth

// time: 05/04 beat
i 10 0.00 1.00 8.03 79.0 0.25 0.2  // D#3 ch01
i 10 0.00 1.00 9.00  // C4 ch01
i 10 1.00 1.00 8.03  // D#3 ch01
i 10 1.00 1.00 9.03  // D#4 ch01
i 10 2.00 1.00 8.07  // G3 ch01
i 10 2.00 1.00 9.03  // D#4 ch01
i 10 3.00 2.00 9.02  // D4 ch01
i 10 3.00 2.00 8.05  // F3 ch01
// bar 1
i 10 5.00 1.00 8.07  // G3 ch01
i 10 5.00 1.00 9.03  // D#4 ch01
i 10 6.00 1.00 8.10  // A#3 ch01
i 10 6.00 1.00 9.07  // G4 ch01
i 10 7.00 1.00 9.07  // G4 ch01
i 10 7.00 1.00 9.02  // D4 ch01
i 10 8.00 2.00 9.05  // F4 ch01
i 10 8.00 2.00 9.02  // D4 ch01
// bar 2
i 10 10.00 1.00 9.08  // G#4 ch01
i 10 10.00 1.00 9.00  // C4 ch01
i 10 10.00 1.00 8.08  // G#3 ch01
i 10 11.00 1.00 9.07  // G4 ch01
i 10 11.00 1.00 8.10  // A#3 ch01
i 10 11.00 1.00 8.07  // G3 ch01
i 10 12.00 1.00 9.05  // F4 ch01
i 10 12.00 1.00 8.08  // G#3 ch01
i 10 12.00 1.00 8.05  // F3 ch01
i 10 13.00 2.00 9.03  // D#4 ch01
i 10 13.00 2.00 8.07  // G3 ch01
i 10 13.00 2.00 8.03  // D#3 ch01
// bar 3
i 10 15.00 1.00 8.03  // D#3 ch01
i 10 15.00 1.00 9.00  // C4 ch01
i 10 16.00 1.00 8.07  // G3 ch01
i 10 16.00 1.00 9.03  // D#4 ch01
i 10 17.00 1.00 9.03  // D#4 ch01
i 10 17.00 1.00 8.08  // G#3 ch01
i 10 17.00 1.00 8.03  // D#3 ch01
i 10 18.00 2.00 9.03  // D#4 ch01
i 10 18.00 2.00 8.07  // G3 ch01
i 10 18.00 2.00 8.03  // D#3 ch01
// bar 4
i 10 20.00 1.00 9.02  // D4 ch01
i 10 21.00 1.00 9.05  // F4 ch01
i 10 22.00 1.00 9.05  // F4 ch01
i 10 23.00 2.00 9.03  // D#4 ch01
// bar 5
i 10 25.00 1.00 9.05  // F4 ch01
i 10 26.00 1.00 9.09  // A4 ch01
i 10 27.00 1.00 9.09  // A4 ch01
i 10 28.00 2.00 9.07  // G4 ch01
// bar 6
i 10 30.00 1.00 9.02  // D4 ch01
i 10 30.00 1.00 9.10  // A#4 ch01
i 10 31.00 1.00 9.08  // G#4 ch01
i 10 31.00 1.00 9.00  // C4 ch01
i 10 32.00 1.00 9.05  // F4 ch01
i 10 32.00 1.00 8.10  // A#3 ch01
i 10 33.00 2.00 9.07  // G4 ch01
i 10 33.00 2.00 9.02  // D4 ch01
// bar 7
i 10 35.00 1.00 9.00  // C4 ch01
i 10 35.00 1.00 8.08  // G#3 ch01
i 10 36.00 1.00 9.03  // D#4 ch01
i 10 36.00 1.00 8.07  // G3 ch01
i 10 37.00 1.00 9.02  // D4 ch01
i 10 37.00 1.00 8.05  // F3 ch01
i 10 38.00 2.00 9.10 . 0.90 0.5  // A#4 ch01
i 10 38.00 2.00 9.03  // D#4 ch01
i 10 38.00 2.00 8.10  // A#3 ch01
// time: 02/04 beat
// bar 8
i 10 40.00 0.50 8.08  // G#3 ch01
i 10 40.00 0.50 9.08  // G#4 ch01
i 10 40.00 0.50 9.04  // E4 ch01
// bar 9
i 10 42.00 2.00 8.03  // D#3 ch01
i 10 42.00 2.00 8.10  // A#3 ch01
i 10 42.00 2.00 9.03  // D#4 ch01
// bar 10
i 10 44.00 0.50 8.04  // E3 ch01
i 10 44.00 0.50 8.08  // G#3 ch01
i 10 44.00 0.50 9.04  // E4 ch01
// bar 11
i 10 46.00 2.00 8.03  // D#3 ch01
i 10 46.00 2.00 8.10  // A#3 ch01
i 10 46.00 2.00 9.03  // D#4 ch01
// bar 12
// bar 13
// bar 14
// bar 15
// bar 8
// bar 9
// bar 10
// bar 11
// bar 12
// bar 13
// bar 14
// bar 15
// bar 16
// bar 17
// bar 18
// bar 19
// bar 20
// bar 21
// bar 22
// time: 05/04 beat
// bar 23
// bar 24
// bar 25
// bar 26
// bar 27
// bar 28
// bar 29
// bar 30
// bar 31

// Channel 2 -- Lead

// p1--instrument
// p2--start
// p3--duration
// p4--pitch
// p5--amplitude
// p6--previous pitch
// p7--next amplitude

// time: 05/04 beat
i 20 0.50 -0.50 7.03 84.0 0.0 np5  // D#2 ch02
i 20 1.00 -0.50 7.07 .    pp4 np5  // G2 ch02
i 20 1.50 -0.50 7.08  // G#2 ch02
i 20 2.00 -0.50 7.07  // G2 ch02
i 20 2.50 1.00  7.05  // F2 ch02
i 20 3.50 -0.50 7.10  // A#2 ch02
i 20 4.00 -0.50 7.08  // G#2 ch02
i 20 4.50 0.50  7.05  // F2 ch02
// bar 1
i 20 5.00 -0.50 7.07  // G2 ch02
i 20 5.50 -0.50 8.00  // C3 ch02
i 20 6.00 -0.50 8.03  // D#3 ch02
i 20 6.50 -0.50 8.00  // C3 ch02
i 20 7.00 -0.50 7.11  // B2 ch02
i 20 7.50 1.00  7.10  // A#2 ch02
i 20 8.50 -0.50 7.08  // G#2 ch02
i 20 9.00 -0.50 7.05  // F2 ch02
i 20 9.50 0.50  7.07  // G2 ch02
// bar 2
i 20 10.00 -0.50 7.03  // D#2 ch02
i 20 10.50 -0.50 7.05  // F2 ch02
i 20 11.00 -0.50 7.03  // D#2 ch02
i 20 11.50 -0.50 7.00  // C2 ch02
i 20 12.00 -0.50 6.10  // A#1 ch02
i 20 12.50 1.00  7.02  // D2 ch02
i 20 13.50 -0.50 7.00  // C2 ch02
i 20 14.00 -0.50 6.10  // A#1 ch02
i 20 14.50 0.50  6.07  // G1 ch02
// bar 3
i 20 15.00 -0.50 7.00  // C2 ch02
i 20 15.50 -0.50 7.02  // D2 ch02
i 20 16.00 -0.50 7.03  // D#2 ch02
i 20 16.50 -0.50 7.08  // G#2 ch02
i 20 17.00 -0.50 7.00  // C2 ch02
i 20 17.50 1.00  7.02  // D2 ch02
i 20 18.50 -0.50 7.03  // D#2 ch02
i 20 19.00 -0.50 7.05  // F2 ch02
i 20 19.50 0.50  8.00  // C3 ch02
// bar 4
i 20 20.00 -0.50 8.02  // D3 ch02
i 20 20.50 -0.50 8.05  // F3 ch02
i 20 21.00 -0.50 8.09  // A3 ch02
i 20 21.50 -0.50 8.10  // A#3 ch02
i 20 22.00 -0.50 8.09  // A3 ch02
i 20 22.50 -0.50 8.07  // G3 ch02
i 20 23.00 0.50  8.07  // G3 ch02
i 20 23.50 -0.50 9.00  // C4 ch02
i 20 24.00 -0.50 8.10  // A#3 ch02
i 20 24.50 0.50  8.07  // G3 ch02
// bar 5
i 20 25.00 -0.50 8.09  // A3 ch02
i 20 25.50 -0.50 9.02  // D4 ch02
// Change from Score! Original
// ;; i20   26.00  -0.50  8.05 ;  F3 ch02
// Became (Note lifted an octave)
i 20 26.00 -0.50 9.05  // F4 ch02
i 20 26.50 -0.50 9.02  // D4 ch02
i 20 27.00 -0.50 9.00  // C4 ch02
i 20 27.50 -0.50 8.10  // A#3 ch02
i 20 28.00 0.50  8.10  // A#3 ch02
i 20 28.50 -0.50 9.00  // C4 ch02
i 20 29.00 -0.50 8.07  // G3 ch02
i 20 29.50 0.50  8.09  // A3 ch02
// bar 6
i 20 30.00 -0.50 8.05  // F3 ch02
i 20 30.50 -0.50 8.07  // G3 ch02
i 20 31.00 -0.50 8.05  // F3 ch02
i 20 31.50 -0.50 8.02  // D3 ch02
i 20 32.00 -0.50 8.02  // D3 ch02
i 20 32.50 -0.50 7.10  // A#2 ch02
i 20 33.00 0.50  7.10  // A#2 ch02
i 20 33.50 -0.50 7.07  // G2 ch02
i 20 34.00 -0.50 7.05  // F2 ch02
i 20 34.50 0.50  7.02  // D2 ch02
// bar 7
i 20 35.00 -0.50 7.03  // D#2 ch02
i 20 35.50 -0.50 7.05  // F2 ch02
i 20 36.00 -0.50 7.03  // D#2 ch02
i 20 36.50 -0.50 7.00  // C2 ch02
i 20 37.00 -0.50 6.10  // A#1 ch02
i 20 37.50 0.50  7.02  // D2 ch02
// rest 2 beats
// time: 02/04 beat
// bar 8
i 25 40.50 -0.25 8.07 84.0 0.0 np5  // G3 ch02
i 25 40.75 -0.25 8.08 .    pp4 np5  // G#3 ch02
i 25 41.00 -0.25 8.10  // A#3 ch02
i 25 41.25 -0.25 8.08  // G#3 ch02
i 25 41.50 -0.25 8.07  // G3 ch02
i 25 41.75 -0.25 8.08  // G#3 ch02
// bar 9
i 25 42.00 2.00 8.03  // D#3 ch02
// bar 10
i 25 44.50 -0.25 8.04  // E3 ch02
i 25 44.75 -0.25 8.05  // F3 ch02
i 25 45.00 -0.25 8.08  // G#3 ch02
i 25 45.25 -0.25 8.05  // F3 ch02
i 25 45.50 -0.25 8.04  // E3 ch02
i 25 45.75 -0.25 8.05  // F3 ch02
// bar 11
i 25 46.00 2.00 8.03  // D#3 ch02
// bar 12
// bar 13
// bar 14
// bar 15
// bar 8
// bar 9
// bar 10
// bar 11
// bar 12
// bar 13
// bar 14
// bar 15
// bar 16
// bar 17
// bar 18
// bar 19
// bar 20
// bar 21
// bar 22
// time: 05/04 beat
// bar 23
// bar 24
// bar 25
// bar 26
// bar 27
// bar 28
// bar 29
// bar 30
// bar 31

// Channel 3 -- Bass and Drums

// p1--instrument
// p2--start
// p3--duration
// p4--pitch
// p5--amplitude

// time: 05/04 beat
i 30 0.00 2.00 6.08 85.0  // G#1 ch03
i 30 2.00 3.00 6.10  // A#1 ch03
// bar 1
i 30 5.00 2.00 7.00  // C2 ch03
i 30 7.00 3.00 7.02  // D2 ch03
// bar 2
i 30 10.00 2.00 6.08  // G#1 ch03
i 30 12.00 3.00 6.03  // D#1 ch03
// bar 3
i 30 15.00 2.00 6.08  // G#1 ch03
i 30 17.00 3.00 6.03  // D#1 ch03
// bar 4
i 30 20.00 2.00 7.10  // A#2 ch03
i 30 22.00 3.00 8.00 80.0  // C3 ch03
// bar 5
i 30 25.00 2.00 8.02  // D3 ch03
i 30 27.00 3.00 8.03  // D#3 ch03
// bar 6
i 30 30.00 2.00 7.10 85.0  // A#2 ch03
i 30 32.00 3.00 7.07  // G2 ch03
// bar 7
i 30 35.00 2.00 6.08  // G#1 ch03
i 30 37.00 1.00 6.03  // D#1 ch03
i 30 38.00 0.75 6.03 84.0  // D#1 ch03
i 30 38.75 0.25 6.10  // A#1 ch03
i 30 39.00 0.50 7.03  // D#2 ch03
i 30 39.50 0.50 6.10  // A#1 ch03
// time: 02/04 beat
// bar 8
i 30 40.00 0.75 6.04  // E1 ch03
i 30 40.75 0.25 6.11  // B1 ch03
i 30 41.00 0.50 7.04  // E2 ch03
i 30 41.50 0.50 6.11  // B1 ch03
// bar 9
i 30 42.00 0.75 6.03  // D#1 ch03
i 30 42.75 0.25 6.10  // A#1 ch03
i 30 43.00 0.50 7.03  // D#2 ch03
i 30 43.50 0.50 6.10  // A#1 ch03
// bar 10
i 30 44.00 0.75 6.04  // E1 ch03
i 30 44.75 0.25 6.11  // B1 ch03
i 30 45.00 0.50 7.04  // E2 ch03
i 30 45.50 0.50 6.11  // B1 ch03
// bar 11
i 30 46.00 0.75 6.03  // D#1 ch03
// bar 12
// bar 13
// bar 14
// bar 15
// bar 8
// bar 9
// bar 10
// bar 11
// bar 12
// bar 13
// bar 14
// bar 15
// bar 16
// bar 17
// bar 18
// bar 19
// bar 20
// bar 21
// bar 23
// bar 24
// bar 25
// bar 26
// bar 27
// bar 28
// bar 29
// bar 30
// bar 31

// Drums

// time: 05/04 beat
// bar 7
// rest 3 beats
i 35 38.25 0.75 7.00 72.0
i 35 +     0.50
i 35 +     0.75
// time: 02/04 beat
// bar 8
i 35 + 0.75
i 35 + 0.50
i 35 + 0.75
// bar 9
i 35 + 0.75
i 35 + 0.50
i 35 + 0.75
// bar 10
i 35 + 0.75
i 35 + 0.50
i 35 + 0.75
// bar 11
// bar 12
// bar 13
// bar 14
// bar 15
// bar 8
// bar 9
// bar 10
// bar 11
// bar 12
// bar 13
// bar 14
// bar 15
// bar 16
// bar 17
// bar 18
// bar 19
// bar 20
// bar 21
// bar 22
// time: 05/04 beat

// After writing the drum section, I decided there must be a better
// way to avoid all the repetition. My solution is Scheme Score.

// Scheme Score is a Csound score preprocessor. Scheme Score
// translates a score file augmented with Scheme code into a Scheme
// program. When the generated program is executed by a Scheme
// interpreter, it produces a processed score file for input to
// Csound. Scheme Score is available on the Internet.

// Channel Mixer -- Reverberation

// p1--instrument
// p2--start
// p3--duration
// p4--reverb time
// p5--reverb amplitude fraction--range 0 to 1
// p6--high frequency decay

//   ;    time vol hf  decay
i 40 0.00 36   2.5 0.1 0.3
// end of score
e
</CsScore>
</CsoundSynthesizer>

<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ezn-morphing-modern.csd: Morphing: Loop, Filter, Feedback
// Hans Mikelson. From The Csound Catalog: The Csound Ezine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab2@global:i = ftgen(2, 0, 65536, 10, .3, 0, 0, .4, .6, 0, 0, .5)
Tab43@global:i = ftgen(43, 0, 1024, -7, .3, 128, .6, 128, 0.6, 128, 10, 128, 10, 128, 60, 128, 60, 128, 220, 50, 220, 28, 110, 50, 9)  // Breath Rate
Tab46@global:i = ftgen(46, 0, 1024, -7, .9, 128, 1.8, 128, 1.8, 128, 20, 128, 20, 128, 80, 128, 80, 128, 220, 50, 220, 28, 110, 50, 10)  // Beat Rate
Tab47@global:i = ftgen(47, 0, 1024, -7, 1, 512, 1, 256, .5, 128, .2, 120, .2, 8, 0)  // Amplitude
Tab40@global:i = ftgen(40, 0, 1024, -7, 0, 512, 0, 256, 1, 256, 0)  // Wave 1
Tab41@global:i = ftgen(41, 0, 1024, -7, 0, 128, 1, 384, 0, 512, 0)  // Wave 2
Tab42@global:i = ftgen(42, 0, 1024, -7, 1, 512, 2, 256, 4, 128, 8, 120, 8, 8, 0)  // Amplitude
Tab44@global:i = ftgen(44, 0, 1024, -7, 0, 356, 0, 64, 1, 64, 0, 604, 0)  // Wave 1
Tab45@global:i = ftgen(45, 0, 1024, -7, 0, 64, 1, 80, .7, 64, 0, 816, 0)  // Wave 2
Tab48@global:i = ftgen(48, 0, 16384, 10, 1, .3, .1, 0, .05, 0, .1)  // Shape

// Morphing Instruments
// by Hans Mikelson, June 1, 2001
// My idea here is to create a set of morphing instruments
// based on three different concepts.  First will be a
// vocal sample that is passed through a delay loop and
// each time through the loop is high pass filtered
// altering the nature of the voice.  The second morph
// is similar except a set of resonant filters is used
// to transform the spoken voice to a sawtooth melody.
// The third transformation is from my song "Valentine's Day"
// where the heartbeat and breathing is transformed into an engine
// sound.

// High pass filter morph
instr 10

  dur:i = p3                                    // Duration
  amp:i = p4                                    // Amplitude
  tim:i = p5                                    // Sample & delay time
  fil:i = p6                                    // Sound file

  del:a init 0                                  // Needs init since it is used for fdback

  awin:k = linseg:k(1, tim, 1, 0.002, 0, 0.1, 0) // Window for the sound input
  fco:k = expseg:k(100, dur, 8000)              // Sweep the filter cut off
  aenv:k = expseg:k(1, dur, 1.3)                // Increase amplitude to match fco

  sig:a = diskin:a(fil, 1)                      // Read the sound file
  aout:a = sig * awin + del                     // Window signal & combine with fdback
  flt:a = buthp(aout, fco)                      // High pass filter
  del = delay(flt * aenv, tim)                  // Delay loop

  outs aout * amp, aout * amp

endin

// Band filter morph
instr 20

  dur:i = p3                                    // Duration
  amp:i = p4                                    // Amplitude
  tim:i = p5                                    // Sample & delay time
  fil:i = p6                                    // Sound file
  iq:i = 10                                     // Filter resonance

  del:a init 0                                  // Needs init ince it is used for fdback
  del2:a init 0
  amax:a init 10000                             // Balance requires a-rate

  awin:k = linseg:k(1, tim, 1, 0.002, 0, 0.1, 0) // Window for the sound input
  klfo:k = oscil:k(1, 1 / tim, 2)               // Modulate the filter frequencies
  fco:k = klfo * 200 + 600

  sig:a = diskin:a(fil, 1)                      // Read the sound file

  aout:a = sig * awin + del                     // Window signal & combine with fdback

  flt1:a = rezzy(aout, fco, iq)                 // Q filter
  flt2:a = butbp(aout, fco * 8, fco * 10 / iq)  // BP filter 1
  flt3:a = butbp(aout, fco * 17, fco * 5 / iq)  // BP filter 2
  flt4:a = butbp(aout, fco * 26, fco * 2 / iq)  // BP filter 2

  dst:a = (flt1 * 0.8 + (flt2 * 0.7 + flt3 * 0.5 + flt4 * 0.2) * iq / 7) // Add harmonics

  del = delay(dst, tim)                         // Delay loop

  del2 = delay(sig * awin + del2, tim)          // Delay loop too

  del = balance(del, del2)

  outs aout * amp, aout * amp

endin

// Breath
instr 41

  dur:i = p3
  amp:i = p4
  irate:i = p5
  wave1:i = p6
  wave2:i = p7
  amptab:i = p8

  adel1:a init 0
  adel2:a init 0

  krate:k = oscili:k(1, 1 / dur, irate)
  amp1:k = oscili:k(1, krate, wave1)
  amp2:k = oscili:k(1, krate, wave2)
  amp3:k = oscili:k(1, 1 / dur, amptab)

  osc1:k = oscil:k(20, 0.5, 1)
  osc2:k = oscil:k(20, 0.5, 1, 0.25)

  kdel1:k = osc1 + 21
  kdel2:k = osc2 + 21

  anoise:a = rand:a(amp / 10)

  a1:a = reson(anoise, 747, 200)
  a2:a = reson(anoise, 1403, 500)
  a3:a = reson(anoise, 3221, 500)
  a4:a = reson(anoise, 5526, 600)

  a5:a = reson(anoise, 300, 50)
  a6:a = reson(anoise, 730, 100)
  a7:a = reson(anoise, 1360, 150)
  a8:a = reson(anoise, 3135, 300)

  out1:a = amp1 * (5 * a1 + 4 * a2 + 2 * a3 + a4) * amp3
  out2:a = amp2 * (a5 + 2 * a6 + 4 * a7 + 4 * a8) * amp3

  adel1 = delay(out1, 0.15)
  adel2 = delay(out2, 0.15)

  outs adel1 - 0.5 * adel2, adel2 - 0.5 * adel1

endin

// Heartbeat
instr 42

  dur:i = p3
  amp:i = p4
  irate:i = p5
  shape:i = p6
  wave1:i = p7
  wave2:i = p8
  amptab:i = p9

  del1:a init 0
  del2:a init 0

  krate:k = oscili:k(1, 1 / dur, irate)
  amp1:k = oscili:k(1, krate, wave1)
  amp2:k = oscili:k(1, krate, wave2)
  amp3:k = oscili:k(1, 1 / dur, amptab)

  sig:a = oscil:a(1, 78, shape)

  filt1:a = butterlp(sig * amp1 * amp3, 200)
  filt2:a = butterlp(sig * amp2 * amp3, 150)
  out1:a = butterhp(filt1, 100)
  out2:a = butterhp(filt2, 75)

  outs out1 * 0.214, out2 * 0.275

endin
</CsInstruments>
<CsScore>
// Morphing
// by Hans Mikelson 7/9/01

//   Sta Dur Amp Time File
i 10 0   8   .7  .5   "limit.wav"  // Repeated high pass filtering
i 20 9   10  .7  .5   "limit.wav"  // Repeated resonant and BP filtering and waveshaping

// Heartbeat/Breathing/Motor/Whir Morph

// Breathing

// Heartbeat

//   Sta Dur Amp   RateTable Wave1 Wave2 AmpTable
i 41 20  20  .0122 43        40    41    47  // Breath
//   Sta Dur Amp RateTable Shape Wave1 Wave2 AmpTable
i 42 20  20  400 46        48    44    45    42  // Beat
</CsScore>
</CsoundSynthesizer>

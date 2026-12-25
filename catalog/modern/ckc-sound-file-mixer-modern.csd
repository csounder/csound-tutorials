<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ckc-sound-file-mixer-modern.csd: Mix Sound Files in a Score
// Andrew Horner and Lydia Ayers. From The Csound Catalog: Cooking with Csound, by Horner and Ayers. Modern (Csound 7) style.
// From the book Cooking with Csound by Horner and Ayers (A-R Editions): https://www.areditions.com/horner-cooking-with-csound-das018.html

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// mix.orc (in the season subdirectory on the CD-ROM)

instr 201                           // mixes stereo soundfiles
  // parameters
  // p4 soundfile
  // p5 skip time into file
  // p6 amp factor (between 0 and 1)
  // p7 rise time in seconds
  // p8 decay time in seconds
  // ___________________________________________________________; initial variables

  dur:i = p3                        // duration
  sndfile:i = p4                    // soundfile name
  skip:i = p5                       // skip time into file
  amp:i = p6                        // amp factor (between 0 and 1)
  rise:i = p7                       // rise time
  decay:i = p8                      // decay time
  sustain:i = dur - (rise + decay)  // sustain is the remaining time

  a1:a, a2:a soundin sndfile, skip  // reads a stereo soundfile

  // add optional note-specific effects processing to a1 and a2 here

  env:a = linseg:a(0, rise, amp, sustain, amp, decay, 0) // amplitude envelope
  sigl:a = a1 * env                 // envelope the left signal
  sigr:a = a2 * env                 // envelope the right signal

  // To use global instruments, add the signal to global variables here (see Chapter 6 for details).

  outs sigl * 0.57, sigr * 0.57     // output the signal
endin
</CsInstruments>
<CsScore>
// mix.sco - run with mix.orc (in the season subdirectory on the CD-ROM)

t0 60
// P1   p2    p3   p4                                    p5   p6     p7   p8
// %total rise decay
//    start dur  soundin             skip volume time time
i 201 0     4.5  "drums_loop.aif"    0    1      .1   .1  // Mahler - stopped horn
i 201 1     4.5  "drums_loop.aif"    0    1      .1   .1  // Mahler - stopped horn
i 201 2     4.5  "drums_loop.aif"    0    1      .1   .1  // Mahler - stopped horn
i 201 3     4.5  "drums_loop.aif"    0    1      .1   .1  // Mahler - stopped horn
i 201 4     4.5  "drums_loop.aif"    0    1      .1   .1  // Mahler - stopped horn
i 201 5     4.5  "drums_loop.aif"    0    1      .1   .1  // Mahler - stopped horn
i 201 6     4.5  "drums_loop.aif"    0    1      .1   .1  // Mahler - stopped horn
i 201 7     4.5  "drums_loop.aif"    0    1      .1   .1  // Mahler - stopped horn
i 201 8     4.5  "drums_loop.aif"    0    1      .1   .1  // Mahler - stopped horn
i 201 9     4.5  "drums_loop.aif"    0    1      .1   .1  // Mahler - stopped horn
i 201 1.5   10.1 "hamlet-stereo.aif" 0    .95    .1   .1  // Berlioz - tuba
i 201 3.5   10.1 "hamlet-stereo.aif" 0    .95    .1   .1  // Berlioz - tuba
end
</CsScore>
</CsoundSynthesizer>

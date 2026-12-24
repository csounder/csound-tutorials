<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-cook-stretch-modern.csd: Time Stretch with sndwarp
// Kevin Conder. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 1, "sa_BT_Fast_Satellite.wav", 0, 4, 0)  // GEN1
Tab2@global:i = ftgen(2, 0, 16384, 9, 0.5, 1, 0)  // GEN9

instr 1                            // Instrument #1 - play an audio file.

  a1:a = diskin2:a("sa_BT_Fast_Satellite.wav", 1, 0, 1) // Use the audio file defined in Table #1.
  outall a1

endin

instr 2                            // Instrument #2 - time-stretch an audio file.

  amp:k init 0.198                 // Start at 1 second and end at 3.5 seconds.
  timewarp:k = line:k(1, p3, 3.5)  // Playback at the normal speed.
  resample:k init 1                // Use the audio file defined in Table #1.
  fn1:i = 1
  beg:i = 0
  wsize:i = 4410
  randw:i = 882
  overlap:i = 15                   // Use Table #2 for the windowing function.
  fn2:i = 2                        // Use the ktimewarp parameter as a "time" pointer.
  timemode:i = 1

  a1:a sndwarp amp, timewarp, resample, fn1, beg, wsize, randw, overlap, fn2, timemode
  outall a1

endin
</CsInstruments>
<CsScore>
i 1 0   3.5  // Play Instrument #1 for 3.5 seconds.
i 2 3.5 10.5  // Play Instrument #2 for 7 seconds (time-stretched).
e
</CsScore>
</CsoundSynthesizer>

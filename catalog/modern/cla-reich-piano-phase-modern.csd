<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cla-reich-piano-phase-modern.csd: Steve Reich: Piano Phase (1967)
// Iain McCurdy. From The Csound Catalog: Classic Works in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1048576, 7, 0, 1048576, 1)  // one cycle of a rising sawtooth

// Steve Reich, Piano Phase (1967): two pianists play the same twelve notes. One keeps the tempo,
// the other gets a little faster until he or she is one sixteenth note ahead, and so on, twelve times.
// Csound realization by Iain McCurdy. The two pianos are phase vocoder analyses of one bar.
// Instrument 3, which plays the first section by itself, was added for this library.

gmixL@global:a init 0
gmixR@global:a init 0
gshift@global:k init 0
gkgo@global:k init 1                                  // Piano 2 moves ahead by itself (1 = on), 0 to 1
ghold@global:k init 8                                 // Seconds together before each move, 1 to 30
gmove@global:k init 6                                 // Seconds for each move, 1 to 30
gphs1@global:k init 0                                 // Piano 1: ahead by (sixteenths), 0 to 12
gphs2@global:k init 0                                 // Piano 2: ahead by (sixteenths), 0 to 12
gAutoPhase1@global:k init 0                           // Piano 1: endless drift (1 = on), 0 to 1
grate1@global:k init 0                                // Piano 1: speed of the drift, -1 to 1
gAutoPhase2@global:k init 0                           // Piano 2: endless drift (1 = on), 0 to 1
grate2@global:k init 0                                // Piano 2: speed of the drift, -1 to 1
gtempo1@global:k init 110                             // Piano 1: tempo, 20 to 300
gtempo2@global:k init 110                             // Piano 2: tempo, 20 to 300
gamp1@global:k init 0.8                               // Piano 1: volume, 0 to 1
gamp2@global:k init 0.8                               // Piano 2: volume, 0 to 1
gbal1@global:k init 0.3                               // Piano 1: left to right, 0 to 1
gbal2@global:k init 0.7                               // Piano 2: left to right, 0 to 1
gtrans1@global:k init 0                               // Piano 1: transpose (semitones), -24 to 24
gtrans2@global:k init 0                               // Piano 2: transpose (semitones), -24 to 24
gfine1@global:k init 0                                // Piano 1: fine tune (cents), -100 to 100
gfine2@global:k init 0                                // Piano 2: fine tune (cents), -100 to 100
gmix@global:k init 0.3                                // Reverb: dry to wet, 0 to 1

instr 3                                               // the second pianist: stay together, move ahead by one sixteenth, stay again, until both are in unison
  pos:k init 0                                        // in moves, 0 to 12
  part:k init 0                                       // where we are inside one move, 0 to 1
  wait:k init 0
  if gkgo > 0.5 && pos < 12 then
  if wait < ghold then
  wait = wait + 1 / kr
  else
  part = part + 1 / (kr * gmove)
  if part >= 1 then
  part = 0
  wait = 0
  pos = pos + 1
  endif
  endif
  endif
  gshift = pos + part
endin

instr 1

  porttime:k = linseg:k(0, 0.01, 0.01, 1, 0.01)       // rapming up value that will be used for portamento time

  len:i = 1.636                                       // length of loop: 12 semiquavers at 110

  // loop 1
  PBratio1:k = gtempo1 / 110                          // playback speed ratio
  if gAutoPhase1 == 0 then                            // if 'auto phase' is not active...
  phs1:k = portk(gphs1 / 12, porttime)                // phase will be slider phase value (with portamento smoothing)
  elseif gAutoPhase1 == 1 then                        // if 'auto phase' is active...
  phs1 = phasor:k(grate1)                             // phase will be derive from a moving phase value generator

  endif                                               // end of conditional branching
  aptr1:a = osciliktp(PBratio1 / len, 1, phs1)        // create pointer for reading FFT analysis file
  kptr1:k = downsamp(aptr1)                           // down-sample to k-rate
  fsig1L:f = pvsfread(kptr1 * len, "PPhase1.pvx", 0)  // read FFT analysis file
  fsig1L2:f = pvscale(fsig1L, cpsoct(8 + (gtrans1 / 12) + (gfine1 / 1100)) / cpsoct(8)) // rescale pitch
  sig1L:a = pvsynth(fsig1L2)                          // resynthesize to an audio signal
  fsig1R:f = pvsfread(kptr1 * len, "PPhase1.pvx", 1)  // read FFT analysis file
  fsig1R2:f = pvscale(fsig1R, cpsoct(8 + (gtrans1 / 12) + (gfine1 / 1100)) / cpsoct(8)) // rescale pitch
  sig1R:a = pvsynth(fsig1R2)                          // resynthesize to an audio signal

  // loop 2
  PBratio2:k = gtempo2 / 110                          // playback speed ratio
  if gAutoPhase2 == 0 then                            // if 'auto phase' is not active...
  phs2:k = portk((gphs2 + gshift) / 12, porttime)     // phase will be slider phase value (with portamento smoothing)
  elseif gAutoPhase2 == 1 then                        // if 'auto phase' is active...
  phs2 = phasor:k(grate2)                             // phase will be derive from a moving phase value generator

  endif                                               // end of conditional branching
  aptr2:a = osciliktp(PBratio2 / len, 1, phs2)        // create pointer for reading FFT analysis file
  kptr2:k = downsamp(aptr2)                           // down-sample to k-rate
  fsig2L:f = pvsfread(kptr2 * len, "PPhase2.pvx", 0)  // read FFT analysis file
  fsig2L2:f = pvscale(fsig2L, cpsoct(8 + (gtrans2 / 12) + (gfine2 / 1100)) / cpsoct(8)) // rescale pitch
  sig2L:a = pvsynth(fsig2L2)                          // resynthesize to an audio signal
  fsig2R:f = pvsfread(kptr2 * len, "PPhase2.pvx", 1)  // read FFT analysis file
  fsig2R2:f = pvscale(fsig2R, cpsoct(8 + (gtrans2 / 12) + (gfine2 / 1100)) / cpsoct(8)) // rescale pitch
  sig2R:a = pvsynth(fsig2R2)                          // resynthesize to an audio signal

  amp1:k = lineto(gamp1, 0.05)                        // smooth variable from fltk slider
  amp2:k = lineto(gamp2, 0.05)                        // smooth variable from fltk slider
  bal1:k = lineto(gbal1, 0.05)                        // smooth variable from fltk slider
  bal2:k = lineto(gbal2, 0.05)                        // smooth variable from fltk slider

  gmixL = sum:a(sig1L * amp1 * (1 - bal1), sig2L * amp2 * (1 - bal2)) // create left channel mix
  gmixR = sum:a(sig1R * amp1 * bal1, sig2R * amp2 * bal2) // create right channel mix
endin

instr 2                                               // reverb
  gRoomSize@global:k = 0.85
  gHFDamp@global:k = 0.5
  denorm gmixL, gmixR                                 // denormalize both channels of audio signal
  rvbL:a, rvbR:a freeverb gmixL, gmixR, gRoomSize, gHFDamp, sr
  mixL:a = ntrpol:a(gmixL, rvbL, gmix)                // create a dry/wet mix between the dry and the reverberated signal
  mixR:a = ntrpol:a(gmixR, rvbR, gmix)                // create a dry/wet mix between the dry and the reverberated signal
  outs mixL, mixR
  clear gmixL, gmixR
endin
</CsInstruments>
<CsScore>
i 1 0 185
i 3 0 185
i 2 0 190  // reverb
</CsScore>
</CsoundSynthesizer>

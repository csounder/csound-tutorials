<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-temposcal-table-modern.csd: Temposcal: Freeze or Stretch
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gFFTsizes@global:i = ftgen(0, 0, 8, -2, 128, 256, 512, 1024, 2048, 4096, 8192) // FFT sizes
gExp4@global:i = ftgen(0, 0, 129, -25, 0, 0.125, 128, 4.0) // table for exp slider

instr 10                                     // gui
  trig:k = metro(10)
  if (trig == 1) then
  gtimescal@global:k init 1                  // Time scaling, -2 to 2
  kpitch:k init 0.6                          // Pitch, 0 to 1
  gpitch@global:k = tablei:k(kpitch, gExp4, 1)

  gamp@global:k init 0.5                     // Amplitude, 0 to 5

  glock@global:k init 0                      // Lock
  gFFTsize@global:k init 3                   // FFT size, 0 to 5: 128 | 512 | 1024 | 2048 | 4096 | 8192
  endif
endin

instr 1
  if p4 != 0 then                            // MIDI
  oct:i = p4                                 // read oct value from MIDI input

  // pitch bend
  SemitoneBendRange:i = 4                    // pitch bend range in semitones
  imin:i = 0                                 // equilibrium position
  imax:i = SemitoneBendRange * 0.0833333     // MAX PITCH DISPLACEMENT (IN oct FORMAT)
  bend:k = pchbend:k(imin, imax)             // PITCH BEND VARIABLE (IN oct FORMAT)
  freq:k = cpsoct(oct + bend) / cpsoct(8)    // (convert to ratio: middle c is point of unison)
  else                                       // gui
  freq = gpitch                              // SET FUNDEMENTAL TO SLIDER "pitch"
  endif

  porttime:k = linseg:k(0, 0.001, 0.02)      // create a variable function that rapidly ramps up to a set value
  kpitch:k = portk(freq, porttime)           // cutoff freq. is a smoothed version of slider for cutoff frequency

  Sfile_new:S = strcpy("")                   // init to empty string

  Sfile:S = "SynthPad.wav"                   // _Browse
  Sfile_old:S = strcpyk(Sfile_new)
  Sfile_new = strcpyk(Sfile)
  kfile:k = strcmpk(Sfile_new, Sfile_old)

  if kfile != 0 then                         // if a bang had been generated in the line above
  reinit NEW_FILE                            // reinitialize from label 'update'
  endif
NEW_FILE:

  ifile:i = ftgentmp(0, 0, 0, 1, Sfile, 0, 0, 1) // read mono or stereo audio file channel 1
  rireturn                                   // return from reinitialization pass

  amp:k = portk(gamp, porttime)              // apply portamento smoothing to amplitude slider value

  ktrigger:k = changed(gFFTsize)             // IF gkFFTsize CHANGES GENERATE A '1' (BANG)
  if ktrigger=1 then                         // if the above line has generated a '1'...
  reinit UPDATE2                             // begin a reinitialization pass from label 'UPDATE2'
  endif                                      // end of this conditional branch
UPDATE2:                                     // label called 'UPDATE2'
  fftsize:i = table:i(i(gFFTsize), gFFTsizes) // DERIVE CHOSEN FFT SIZE FROM ON SCREEN BUTTON BANK AND FFTsizes FUNCTION TABLE
  sig:a = temposcal:a(gtimescal, amp, kpitch, ifile, glock, fftsize) // , idecim, ithresh]
  rireturn
  env:a = linsegr:a(0, 0.05, 1, 0.05, 0)     // de-clicking envelope
  outs (sig * env) * 2.3, (sig * env) * 2.3  // send audio to outputs
endin

instr 2                                      // set time scaling slider to p4 determined values

endin

instr 3                                      // set pitch scaling slider to p4 determined values

endin

instr 4                                      // init

endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 10 0   36  // GUI
i 4  0.1 0  // INIT
i 1  0   12
</CsScore>
</CsoundSynthesizer>

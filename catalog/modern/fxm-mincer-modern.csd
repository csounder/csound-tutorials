<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-mincer-modern.csd: Mincer: Time and Pitch Come Apart
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gFFTsizes@global:i = ftgen(0, 0, 8, -2, 128, 256, 512, 1024, 2048, 4096, 8192) // FFT sizes

instr 10                                  // gui
  trig:k = metro(10)
  if (trig == 1) then
  gptr@global:k init 0.1                  // Manual pointer, 0 to 1
  gspeed@global:k init 1                  // Pointer speed, -2 to 2
  gpitch@global:k init 1                  // Pitch, 0.125 to 4
  gamp@global:k init 1                    // Amplitude, 0 to 5

  glock@global:k init 0                   // Lock
  gPtrMode@global:k init 1                // Pointer mode, 0 to 1: Manual | Speed
  gFFTsize@global:k init 3                // FFT size, 0 to 5: 128 | 512 | 1024 | 2048 | 4096 | 8192
  endif
endin

instr 1
  if p4 != 0 then                         // MIDI
  oct:i = p4                              // read oct value from MIDI input

  // pitch bend
  SemitoneBendRange:i = 24                // pitch bend range in semitones
  imin:i = 0                              // equilibrium position
  imax:i = SemitoneBendRange * 0.0833333  // MAX PITCH DISPLACEMENT (IN oct FORMAT)
  bend:k = pchbend:k(imin, imax)          // PITCH BEND VARIABLE (IN oct FORMAT)
  freq:k = cpsoct(oct + bend) / cpsoct(8) // (convert to ratio: middle c is point of unison)
  else                                    // gui
  freq = gpitch                           // SET FUNDEMENTAL TO SLIDER "pitch"
  endif

  porttime:k = linseg:k(0, 0.001, 0.02)   // create a variable function that rapidly ramps up to a set value
  kpitch:k = portk(freq, porttime)        // cutoff freq. is a smoothed version of slider for cutoff frequency

  Sfile_new:S = strcpy("")                // init to empty string

  Sfile:S = "808loop.wav"                 // _Browse
  Sfile_old:S = strcpyk(Sfile_new)
  Sfile_new = strcpyk(Sfile)
  kfile:k = strcmpk(Sfile_new, Sfile_old)

  if kfile != 0 then                      // if a bang had been generated in the line above
  reinit NEW_FILE                         // reinitialize from label 'update'
  endif
NEW_FILE:

  ifile:i = ftgentmp(0, 0, 0, 1, Sfile, 0, 0, 1) // read mono or stereo audio file channel 1
  len:i = nsamp(ifile) / sr               // derive file length in seconds
  rireturn                                // return from reinitialization pass

  ptr:k = gptr * len                      // pointer in seconds (as opposed to 0-1)

  ptr = portk(ptr, porttime)              // apply portamento to pointer variable
  if gPtrMode=0 then                      // if 'manual pointer' pointer mode has been chosen...
  timpt:a = interp(ptr)                   // pointer taken directly from fltk slider
  elseif gPtrMode=1 then                  // or if speed pointer mode has been chosen...
  speed:k = portk(gspeed, porttime)       // apply portamento smoothing to speed slider
  timpt = phasor:a(speed / len)           // create a moving phase value proportional to speed and inversely propoertional to file length
  timpt = timpt * len                     // rescale moving phase value to encompass entire sound file
  endif                                   // end of this conditional branch

  amp:k = portk(gamp, porttime)           // apply portamento smoothing to amplitude slider value

  ktrigger:k = changed(gFFTsize)          // IF gkFFTsize CHANGES GENERATE A '1' (BANG)
  if ktrigger=1 then                      // if the above line has generated a '1'...
  reinit UPDATE2                          // begin a reinitialization pass from label 'UPDATE2'
  endif                                   // end of this conditional branch
UPDATE2:                                  // label called 'UPDATE2'
  fftsize:i = table:i(i(gFFTsize), gFFTsizes) // DERIVE CHOSEN FFT SIZE FROM ON SCREEN BUTTON BANK AND FFTsizes FUNCTION TABLE
  sig:a = mincer:a(timpt, amp, kpitch, ifile, glock, fftsize) // ,idecim] ;ktab AND klock SEEM TO BE REVERSED WITH RESPECT TO THEIR DOCUMENTATION IN THE MANUAL
  rireturn
  env:a = linsegr:a(0, 0.05, 1, 0.05, 0)  // de-clicking envelope
  outs (sig * env) * 0.85, (sig * env) * 0.85 // send audio to outputs
endin

instr 2                                   // set time scaling slider to p4 determined values

endin

instr 3                                   // set pitch scaling slider to p4 determined values

endin

instr 4                                   // init

endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 10 0   30  // GUI
i 4  0.1 0  // INIT
i 1  0   12
</CsScore>
</CsoundSynthesizer>

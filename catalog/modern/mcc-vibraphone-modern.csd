<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-vibraphone-modern.csd: The vibes Model
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gvibfn@global:i = ftgen(0, 0, 4096, 10, 1) // a sine wave

instr 2                                  // gui
  trig:k = metro(10)
  if (trig == 1) then
  gamp@global:k init 0.3                 // Amp
  gfreq@global:k init 130.813            // Freq
  ghrd@global:k init 0.5                 // Hardness
  gpos@global:k init 0.4                 // Position
  gvibf@global:k init 0.5                // VibFreq
  gvamp@global:k init 0.8                // VibAmp
  gdec@global:k init 1                   // Decay
  gdoubles@global:k init 0               // Doubles
  gtriples@global:k init 0               // Triples

  // audio file change / load in tables
  Sfile_new:S = strcpy("")               // init to empty string
  Sfile:S = "marmstk1.wav"               // _Browse
  Sfile_old:S = strcpyk(Sfile_new)
  Sfile_new = strcpyk(Sfile)
  file:k = strcmpk(Sfile_new, Sfile_old)

  if file != 0 then                      // if a bang had been generated in the line above
  reinit NEW_FILE                        // reinitialize from label 'new_file'
  endif
NEW_FILE:
  len:i = filelen(Sfile)                 // Find length
  isr:i = filesr(Sfile)                  // Find sample rate
  samps:i = len * isr                    // Total number of samples

  size:i = 1
LOOP:
  size = size * 2
  if (size < samps) igoto LOOP           // Loop until isize is greater than number of samples

  gimp@global:i = ftgen(0, 0, size, 1, Sfile, 0, 0, 1) // read audio file channel 1
  endif
endin

instr 1                                  // MIDI activated instrument
  freq:i = cpsmidinn(p4)                 // frequency is read from incoming MIDI note
  amp:i = 0.5 * p5 / 127                 // amplitude is read from incoming MIDI note

  event_i "i", 5, 0, 0.1, freq           // send frequency value to frequency slider

  kSwitch:k = changed(ghrd, gpos, gdec)  // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then
  reinit START
  endif
START:
  res:a = vibes(i(gamp), freq, i(ghrd), i(gpos), gimp, gvibf, gvamp, gvibfn, i(gdec))
  rireturn
  env:a = linsegr:a(1, 3600, 1, 0.1, 0)  // create an amplitude envelope. this will be used to prevent clicks.
  outs (res * env) * 0.55, (res * env) * 0.55 // send audio to outputs
endin

instr 3                                  // gui button activated instrument
  kSwitch:k = changed(gamp, ghrd, gpos, gdec) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then
  reinit START
  endif
START:
  res:a = vibes(i(gamp), i(gfreq), i(ghrd), i(gpos), gimp, gvibf, gvamp, gvibfn, i(gdec))
  rireturn
  outs res * 0.55, res * 0.55
endin

instr 4                                  // init

endin

instr 5                                  // update

endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 2 0 14  // GUI
i 4 0 0.1  // INIT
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

i 3 0 12
</CsScore>
</CsoundSynthesizer>

<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-statevar-four-modern.csd: Four Filters at Once
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gExp19000@global:i = ftgen(0, 0, 129, -25, 0, 20.0, 128, 19000.0) // table for exp slider

opcode FilePlay2, aa, Skoo                  // Credit to Joachim Heintz
  // gives stereo output regardless your soundfile is mono or stereo
  Sfil:S, kspeed:k, iskip:i, iloop:i xin
  chn:i = filenchnls(Sfil)
  if chn == 1 then
  aL:a = diskin2:a(Sfil, kspeed, iskip, iloop)
  aR:a = aL
  else
  aL, aR diskin2 Sfil, kspeed, iskip, iloop
  endif
  xout aL, aR
endop

instr 1                                     // gui
  trig:k = metro(10)
  if (trig == 1) then

  Sfile_new:S = strcpy("")                  // init to empty string

  kcf:k init 0.464                          // Filter cutoff, 0 to 1
  gkcf@global:k = tablei:k(kcf, gExp19000, 1)

  gkq@global:k init 7080.65                 // Resonance
  ghpamp@global:k init 0                    // High pass amplitude
  glpamp@global:k init 1                    // Low pass amplitude, 0 to 1
  gbpamp@global:k init 0                    // Band pass amplitude
  gbramp@global:k init 0                    // Band reject amplitude, 0 to 1

  gosamps@global:k init 3                   // Oversampling, 1 to 50
  gstor@global:k init 0                     // Initialisation

  gSfile@global:S = "Seashore.wav"          // _Browse
  Sfile_old:S = strcpyk(Sfile_new)
  Sfile_new = strcpyk(gSfile)
  gfile@global:k = strcmpk(Sfile_new, Sfile_old)
  endif
endin

instr 2
  porttime:k = linseg:k(0, 0.001, 0.005, 1, 0.005) // create a variable function that rapidly ramps up to a set value
  kcf:k = portk(gkcf, porttime)             // smooth movement of slider variable

  New_file:k = changed(gfile)               // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if New_file=1 then                        // if i-rate variable change trigger is '1'...
  reinit NEW_FILE                           // begin a reinitialisation pass from label 'start'
  endif
NEW_FILE:
  // outputs  opcode file  | speed | inskip | looping (0=off 1=on)
  sigL:a, sigR:a FilePlay2 gSfile, 1, 0, 1  // generate 2 audio signals from a stereo sound file
  rireturn                                  // return from reinitialisation pass to performance time passes

  kSwitch:k = changed(gstor, gosamps)       // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                         // if i-rate variable change trigger is '1'...
  reinit START                              // begin a reinitialisation pass from label 'start'
  endif
START:
  hpL:a, lpL:a, bpL:a, brL:a statevar sigL, kcf, gkq, i(gosamps), i(gstor) // apply statevar filter to audio signal created in instrument 1, deal with each channel of the stereo signal separately
  hpR:a, lpR:a, bpR:a, brR:a statevar sigR, kcf, gkq, i(gosamps), i(gstor) // apply statevar filter to audio signal created in instrument 1, deal with each channel of the stereo signal separately
  rireturn                                  // return from reinitialisation pass to performance time passes

  // sum the four outputs of statevar but apply slider amplitude controls at the same time
  mixL:a = sum:a(hpL * ghpamp, lpL * glpamp, bpL * gbpamp, brL * gbramp)
  mixR:a = sum:a(hpR * ghpamp, lpR * glpamp, bpR * gbpamp, brR * gbramp)
  outs mixL * 0.11, mixR * 0.11             // send filter output to the audio outputs
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 1 0 36  // GUI
i 2 0 12
</CsScore>
</CsoundSynthesizer>

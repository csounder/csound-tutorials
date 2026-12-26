<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pareq-modern.csd: Parametric Equalizer
// Iain McCurdy. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gExp20000@global:i = ftgen(0, 0, 129, -25, 0, 20.0, 128, 20000.0) // tables for exp slider

opcode FilePlay2, aa, Skoo                          // Credit to Joachim Heintz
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

instr 1                                             // gui
  trig:k = metro(10)
  if (trig == 1) then

  Sfile_new:S = strcpy("")                          // init to empty string

  kc:k init 0.854                                   // Cutoff frequency, 0 to 1
  gkc@global:k = tablei:k(kc, gExp20000, 1)

  gkv@global:k init 3.04                            // Parametric_Gain
  gkq@global:k init 14.8295                         // Q, 0.707 to 20
  gamp@global:k init 0.224                          // Output amplitude, 0 to 4

  gskip@global:k init 0                             // Initialisation
  gmode@global:k init 2                             // Mode

  gSfile@global:S = "Seashore.wav"                  // _Browse
  Sfile_old:S = strcpyk(Sfile_new)
  Sfile_new = strcpyk(gSfile)
  gfile@global:k = strcmpk(Sfile_new, Sfile_old)
  endif
endin

instr 2
  porttime:k = linseg:k(0, 0.001, 0.005, 1, 0.005)  // create a variable function that rapidly ramps up to a set value
  kc:k = portk(gkc, porttime)                       // smooth movement of slider variable

  New_file:k = changed(gfile)                       // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if New_file=1 then                                // if i-rate variable change trigger is '1'...
  reinit NEW_FILE                                   // begin a reinitialisation pass from label 'start'
  endif
NEW_FILE:
  // outputs  opcode file  | speed | inskip | looping (0=off 1=on)
  sigL:a, sigR:a FilePlay2 gSfile, 1, 0, 1          // generate 2 audio signals from a stereo sound file
  rireturn                                          // return from reinitialisation pass to performance time passes

  kSwitch:k = changed(gmode, gskip)                 // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                                 // if i-rate variable change trigger is '1'...
  reinit START                                      // begin a reinitialisation pass from label 'start'
  endif
START:
  resL:a = pareq(sigL, kc, gkv, gkq, i(gmode), i(gskip)) // filter each channel separately
  resR:a = pareq(sigR, kc, gkv, gkq, i(gmode), i(gskip)) // filter each channel separately
  rireturn                                          // return from reinitialisation pass to performance time passes
  outs resL * gamp, resR * gamp                     // send filter output to the audio outputs
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 1 0 30  // GUI
i 2 0 12
</CsScore>
</CsoundSynthesizer>

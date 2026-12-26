<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-through-zero-modern.csd: Through-Zero Flanger
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 2
nchnls = 2
0dbfs = 1

gtri@global:i = ftgen(0, 0, 131072, 7, 0, 65536, 1, 65536, 0) // positive domain triangle wave
gExp1@global:i = ftgen(0, 0, 129, -25, 0, 0.0001, 128, 1.0) // table for exp slider

opcode FilePlay2, aa, Skoo                // Credit to Joachim Heintz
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

instr 10                                  // gui
  trig:k = metro(10)
  if (trig == 1) then
  gingain@global:k init 0.544             // Live_Input_Gain, 0 to 1
  dlt:k init 0.106                        // Delay time, 0 to 1
  gdlt@global:k = tablei:k(dlt, gExp1, 1)

  gmix@global:k init 0.816                // Dry wet mix, 0 to 1
  gfeedamt@global:k init 0.733            // Feedback amount, -0.99 to 0.99
  gamp@global:k init 0.73                 // Output amplitude rescaling, 0 to 1
  gFlaDepth@global:k init 0.00484         // Flanger modulation depth, 0 to 0.01
  gFlaRate@global:k init -0.496           // Flanger modulation rate hz, -1 to 1
  ginput@global:k init 0                  // Input, 0 to 1: Audio File | Live Input
  gmode@global:k init 0                   // Mode

  endif
endin

instr 1                                   // plays file
  if ginput == 0 then                     // if file input is selected...
  Sfile:S = "loop.wav"                    // _Browse1
  gsigL@global:a, gsigR@global:a FilePlay2 Sfile, 1, 0, 1 // generate 2 audio signals from a sound file (note the use of global variables)
  else                                    // otherwise
  sigL:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  sigR:a = sigL
  gsigL = sigL * gingain                  // SCALE USING 'Input Gain' SLIDER
  gsigR = sigR * gingain                  // SCALE USING 'Input Gain' SLIDER
  endif                                   // end of conditional branching
endin

instr 2                                   // flanger-delay instrument
  iporttime:i = 0.1                       // portamento time
  kporttime:k = linseg:k(0, 0.001, iporttime, 1, iporttime) // use of an envelope value that quickly ramps up from zeron to the required value prevents variables gliding to their required values each time the instrument is started
  kdlt:k = portk(gdlt, kporttime)         // PORTAMENTO IS APPLIED TO THE VARIABLE 'gkdlt'. A NEW VARIABLE 'kdlt' IS CREATED.
  adlt:a = interp(kdlt)                   // A NEW A-RATE VARIABLE 'adlt' IS CREATED BY INTERPOLATING THE K-RATE VARIABLE 'kdlt'

  mod:a = oscil:a(gFlaDepth, gFlaRate, gtri) // oscillator that makes use of the positive domain only triangle wave in function table 1

  adlt = sum:a(adlt, mod)                 // static delay time and modulating delay time are summed
  // remember that the length of the delay buffer defined will have to take account of the summed maximum of the static delay time and modulating delay time

  // ;;left channel delay
  bufferL:a delayr 1.2                    // create a delay buffer of 1.2 seconds duration (equivalent to the maximum delay time possible using this example)
  delsigL:a = deltap3(adlt)               // TAP THE DELAY LINE AT gkdlt SECONDS
  delayw gsigL + (delsigL * gfeedamt)     // write audio source and feedback signal into the beginning of the buffer

  // ;;right channel delay
  bufferR:a delayr 1.2                    // create a delay buffer of 1.2 seconds duration (equivalent to the maximum delay time possible using this example)
  delsigR:a = deltap3(adlt)               // TAP THE DELAY LINE AT gkdlt SECONDS
  delayw gsigR + (delsigR * gfeedamt)     // write audio source and feedback signal into the beginning of the buffer

  aL:a = ntrpol:a(gsigL, -delsigL, gmix)  // create dry/wet mix
  aR:a = ntrpol:a(gsigR, -delsigR, gmix)  // create dry/wet mix

  outs aL * gamp, aR * gamp               // create a mix between the wet and the dry signals at the output
  clear gsigL, gsigR                      // clear the global audio send variables
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 10 0 -1  // GUI
i 2  0 -1  // INSTRUMENT 2 PLAYS A HELD NOTE

i 1 0 12
</CsScore>
</CsoundSynthesizer>

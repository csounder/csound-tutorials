<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-plucked-guide-modern.csd: wgpluck: Excite the String with Anything
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label       | width | height | x | y

// buttons       on | off | type | width | height |  x | y | opcode | ins | starttim | dur
gInput@global:k init 1                               // Noise Burst
gInput init 0                                        // Sound File
gInput init 3                                        // Sine Burst
gInput init 0                                        // Sine Tone

// value display boxes label  | width | height | x |  y

// sliders                    min |   max   | exp | type |   disp      | width | height | x  | y
gNseDur@global:k init 0.3                            // Duration, 0.1 to 2
gSineDur@global:k init 0.3                           // Duration, 0.1 to 2
gSineFrq@global:k init 300                           // Frequency, 20 to 8000
gSineTFrq@global:k init 300                          // Frequency, 20 to 8000
gplk@global:k init 0.98                              // Pluck Position (i-rate), 0 to 1
gpick@global:k init 0.1                              // Pick-up Position (k-rate), 0 to .99999
gdamp@global:k init 20                               // Damping, 0 to 1000
gcps@global:k init 300                               // Pitch in CPS, 5 to 7000
gamp@global:k init 0.5                               // Amplitude, 0 to 1
gfilt@global:k init 1000                             // Filter, 0 to 2000
gImplsGain@global:k init 0.15                        // Impulse Gain, 0 to 1
gOutGain@global:k init 0.15                          // Output Gain, 0 to 1
// set initial values of fltk valuators
// value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gsine@global:i = ftgen(0, 0, 1024, 10, 1)            // a sine wave
instr 1                                              // MIDI input instrument
  cps:i = cpsmidinn(p4)                              // read cycles per second value from MIDI input
  amp:i = 1 * p5 / 127                               // amplitude is read from incoming MIDI note
  iporttime:i = 0.1                                  // portamento time
  kporttime:k = linseg:k(0, 0.01, iporttime, 1, iporttime) // portamento time variable that ramps up from zero
  pick:k = portk(gpick, kporttime)                   // apply portamento to 'pick-up position' variable (prevents 'zip' noise)
  SineTFrq:k = portk(gSineTFrq, kporttime)           // apply portamento to 'sine tone frequency' variable (makes modulation smoother)
  if gInput == 1 then                                // IF gkinput=1, I.E. IF 'NOISE BURST' IS SELECTED...
  env:k = expseg:k(1, i(gNseDur), 0.00001, 1, 0.00001) // create an amplitude envelope for the noise burst
  xcite:a = pinkish(env)                             // create a pink noise signal
  elseif gInput == 2 then                            // IF gkinput=2, I.E. IF 'SOUND FILE' IS SELECTED...
  xcite, aR:a diskin2 "Songpan.wav", 1, 0, 1         // create an audio signal from a file stored on disk. right channel will be ignored. sound will play from the beginning and will loop continuously
  elseif gInput == 3 then                            // IF gkinput=3, I.E. IF 'SINE TONE' IS SELECTED...
  env = expseg:k(1, i(gSineDur), 0.00001, 1, 0.00001) // create an amplitude envelope for the sine burst
  xcite = oscili:a(env, gSineFrq, gsine)             // create a sine tone, frequency taken from fltk slider
  elseif gInput == 4 then                            // IF gkinput=4, I.E. IF 'SINE BURST' IS SELECTED...
  xcite = oscili:a(1, SineTFrq, gsine)               // create a sine tone
  endif
  kSwitch:k = changed(gamp, gplk, gdamp, gfilt)      // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                                  // if i-rate variable change trigger is '1'...
  reinit UPDATE
  endif
UPDATE:
  res:a = wgpluck(cps, i(gamp), pick, i(gplk), i(gdamp), i(gfilt), xcite * gImplsGain)
  rireturn                                           // return from reinitialisation pass to performance time passes
  outs (res * gOutGain) * 12, (res * gOutGain) * 12  // SEND AUDIO TO OUTPUTS, SCALE OUTPUT BY gkOutGain WHICH IS CREATED BY AN FLTK SLIDER
endin

instr 2                                              // fltk instrument
  if gInput == 0 then                                // IF gkInput=0, I.E. ALL ON/OFF BUTTONS ARE OFF...
  turnoff                                            // ...turn off this instrument immediately
  endif                                              // end of conditional branch
  iporttime:i = 0.1                                  // portamento time
  kporttime:k = linseg:k(0, 0.01, iporttime, 1, iporttime) // portamento time variable that ramps up from zero
  pick:k = portk(gpick, kporttime)                   // apply portamento to 'pick-up position' variable (prevents 'zip' noise)
  SineTFrq:k = portk(gSineTFrq, kporttime)           // apply portamento to 'sine tone frequency' variable (makes modulation smoother)
  if gInput == 1 then                                // IF gkinput=1, I.E. IF 'NOISE BURST' IS SELECTED...
  env:k = expseg:k(1, i(gNseDur), 0.00001, 1, 0.00001) // create an amplitude envelope for the noise burst
  xcite:a = pinkish(env)                             // create a pink noise signal
  elseif gInput == 2 then                            // IF gkinput=2, I.E. IF 'SOUND FILE' IS SELECTED...
  xcite, aR:a diskin2 "Songpan.wav", 1, 0, 1         // create an audio signal from a file stored on disk. right channel will be ignored. sound will play from the beginning and will loop continuously
  elseif gInput == 3 then                            // IF gkinput=3, I.E. IF 'SINE TONE' IS SELECTED...
  env = expseg:k(1, i(gSineDur), 0.00001, 1, 0.00001) // create an amplitude envelope for the sine burst
  xcite = oscili:a(env, gSineFrq, gsine)             // create a sine tone, frequency taken from fltk slider
  elseif gInput == 4 then                            // IF gkinput=4, I.E. IF 'SINE BURST' IS SELECTED...
  xcite = oscili:a(1, SineTFrq, gsine)               // create a sine tone
  endif
  kSwitch:k = changed(gcps, gamp, gplk, gdamp, gfilt) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                                  // if i-rate variable change trigger is '1'...
  reinit UPDATE
  endif
UPDATE:
  res:a = wgpluck(i(gcps), i(gamp), pick, i(gplk), i(gdamp), i(gfilt), xcite * gImplsGain)
  rireturn                                           // return from reinitialisation pass to performance time passes
  outs (res * gOutGain) * 12, (res * gOutGain) * 12  // SEND AUDIO TO OUTPUTS, SCALE OUTPUT BY gkOutGain WHICH IS CREATED BY AN FLTK SLIDER
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>

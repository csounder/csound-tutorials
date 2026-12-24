<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-repluck-sympathy-modern.csd: repluck: A String That Hears Others
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// label       | width | height | x | y

// buttons      on | off | type | width | height |  x | y | opcode | ins | starttim | dur
gInput@global:k init 1                     // Noise Burst
gInput init 0                              // Sound File
gInput init 3                              // Sine Burst
gInput init 0                              // Sine Tone

// value display boxes label  | width | height | x |  y

// sliders                    min |   max   | exp | type |   disp         | width | height | x  | y
gNseDur@global:k init 0.3                  // Duration, 0.1 to 8
gSineDur@global:k init 0.3                 // Duration, 0.1 to 2
gSineFrq@global:k init 300                 // Frequency, 20 to 8000
gSineTFrq@global:k init 300                // Frequency, 20 to 8000
gplk@global:k init 0.98                    // Pluck Position (i-rate), 0 to 1
gpick@global:k init 0.1                    // Pick-up Position (k-rate), 0 to .99999
grefl@global:k init 0.5                    // Reflection, 0.0001 to .9999
gcps@global:k init 300                     // Pitch in CPS, 5 to 7000
gamp@global:k init 0.1                     // Amplitude, 0 to 1
gImplsGain@global:k init 0.15              // Impulse Gain, 0 to 1
gOutGain@global:k init 0.7                 // Output Gain, 0 to 1

// set initial values of fltk valuators
// value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

gsine@global:i = ftgen(0, 0, 1024, 10, 1)  // a sine wave

instr 1
  porttime:k = linseg:k(0, 0.01, 0.05)     // portamento time ramps up quickly from zero

  MIDIActiveValue:i = 1                    // if MIDI activated
  MIDIflag:i = 0                           // if fltk activated
  MIDIflag = MIDIActiveValue               // IF NOTE IS MIDI ACTIVATED REPLACE iMIDIflag WITH iMIDIActiveValue

  if gInput == 0 && MIDIflag == 0 then     // sense fltk on/off switch & whether this is a MIDI note its status will be ignored
  turnoff                                  // turn off this instrument immediately
  endif                                    // end of this conditional branch

  if MIDIflag == 1 then                    // if this is a MIDI activated note...
  icps:i = cpsmidinn(p4)                   // read MIDI pitch values - this value can be mapped to grain density and/or pitch depending on the setting of the MIDI mapping switches
  kcps:k = icps
  vel:i = 0 + p5 * (1 - (0)) / 127         // read note velocity. will be within the range 0 and 1
  amp:k = gamp * vel
  else                                     // otherwise...
  kcps = portk(gcps, porttime)             // smooth variable changes with portk
  amp = portk(gamp, porttime)              // apply portamento smoothing
  endif                                    // end of this conditional branch

  pick:k = portk(gpick, porttime)          // apply portamento to 'pick-up position' variable (prevents 'zip' noise)
  SineTFrq:k = portk(gSineTFrq, porttime)  // apply portamento to 'sine tone frequency' variable (makes modulation smoother)

  if i(gInput) == 2 then                   // IF gkinput=2, I.E. IF 'SOUND FILE' IS SELECTED...
  xcite:a, aR:a diskin2 "Songpan.wav", 1, 0, 1 // create an audio signal from a file stored on disk. right channel will be ignored. sound will play from the beginning and will loop continuously
  elseif i(gInput) == 3 then               // IF gkinput=3, I.E. IF 'SINE TONE' IS SELECTED...
  kenv:k = expseg:k(1, i(gSineDur), 0.00001, 1, 0.00001) // create an amplitude envelope for the sine burst
  xcite = oscili:a(kenv, gSineFrq, gsine)  // create a sine tone, frequency taken from fltk slider
  elseif i(gInput) == 4 then               // IF gkinput=4, I.E. IF 'SINE BURST' IS SELECTED...
  xcite = oscili:a(1, SineTFrq, gsine)     // create a sine tone
  elseif i(gInput) == 5 then               // IF gkinput=4, I.E. IF 'SINE BURST' IS SELECTED...
  kenv = expseg:k(1, i(gNseDur), 0.00001, 1, 0.00001) // create an amplitude envelope for the noise burst
  xcite = pinkish(kenv)                    // create a pink noise signal
  else
  kenv = expseg:k(1, i(gNseDur), 0.00001, 1, 0.00001) // create an amplitude envelope for the noise burst
  xcite = pinkish(kenv)                    // create a pink noise signal
  endif

  kSwitch:k = changed(gcps, gplk)          // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then
  reinit START
  endif
START:

  res:a = repluck(i(gplk), amp, icps, pick, grefl, xcite * gImplsGain) // REPLUCK. NOTE EXCITATION SIGNAL SCALED BY gkImplsGain WHICH IS CREATED BY AN FLTK SLIDER
  rireturn
  aenv:a = linsegr:a(1, 0.1, 0)            // create an amplitude envelope. this will be used to prevent clicks.
  outall (res * aenv * gOutGain) * 15      // SEND AUDIO TO OUTPUTS, SCALE OUTPUT BY gkOutGain WHICH IS CREATED BY AN FLTK SLIDER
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

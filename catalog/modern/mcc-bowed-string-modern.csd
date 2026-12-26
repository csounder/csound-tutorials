<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-bowed-string-modern.csd: A Bowed String
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

maxalloc 3, 1                             // restrict polyphony of instr 2 to '1'/monophonic.
// fltk interface code

// label | width | height | x | y

// buttons                                 on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                    // Bow / Off (MIDI)

glegato@global:k init 0                   // Legato (MIDI)
// sliders                 min |   max   | exp | type | disp | width | height | x  | y
gporttime@global:k init 0.1               // Portamento time, 0.01 to 3
// value display boxes label  | width | height | x |  y

// sliders                      min |   max   | exp | type |   disp    | width | height | x  | y
gamp@global:k init 0.3                    // Amplitude, 0 to 1
gfreq@global:k init 170                   // Frequency, 20 to 4000
gpres@global:k init 3                     // Bow pressure, 0.01 to 90
gminfreq@global:k init 20                 // Minimum Frequency (i-rate and optional), 20 to 20000
gRvbSend@global:k init 0.2                // Reverb send, 0 to 1
gRvbSize@global:k init 0.8                // Reverb size, 0.5 to 0.99

// borders    type | font | size | width | height | x | y

// buttons                                 on | off | type | width | height | x | y | opcode | ins | starttim | dur
gPresEnv@global:k init 0                  // On / Off

// text boxes       type | font | size | width | height | x |  y

// value display boxes label  | width | height | x |  y

// knobs       min    |   max | exp|  type |  disp    | width | x |  y
gPlev1@global:k init 90                   // Bow pressure envelope: Level 1, 0.01 to 90
gPtim1@global:k init 0.1                  // Bow pressure envelope: Time 1, 0.001 to 5
gPlev2@global:k init 1                    // Bow pressure envelope: Level 2, 0.01 to 90
gPtim2@global:k init 0.1                  // Bow pressure envelope: Time 2, 0.001 to 5
gPSusLev@global:k init 90                 // Bow pressure envelope: Sustain level, 0.01 to 90
gPRelTim@global:k init 0.1                // Bow pressure envelope: Release time, 0.001 to 5
gPRelLev@global:k init 90                 // Bow pressure envelope: Release level, 0.01 to 90

// borders    type | font | size | width | height | x | y

// text boxes     type | font | size | width | height | x |  y

// value display boxes label  | width | height | x |  y

// knobs        min   | max | exp|  type |  disp    | width | x |  y
grat@global:k init 0.127236               // Bow position: Position, 0.006 to 0.988
gPosA@global:k init 0                     // Bow position: Modulation amplitude, 0 to 1
gPosF@global:k init 0.5                   // Bow position: Modulation frequency, 0.1 to 50
gPosIRnd@global:k init 0                  // Bow position: Initial random, 0 to 1

// borders    type | font | size | width | height | x | y

// text boxes     type | font | size | width | height | x |  y

// value display boxes label  | width | height | x |  y

// knobs       min | max | exp|  type |   disp  | width | x | y
gvibf@global:k init 4.5                   // Vibrato: Frequency, 0 to 30
gvibamp@global:k init 0.008               // Vibrato: Amplitude, 0 to 0.1
gVibDel@global:k init 1.5                 // Vibrato: Delay, 0 to 7
gDeReg@global:k init 0                    // Vibrato: Deregulate, 0 to 1
gTriSq@global:k init 0.2                  // Vibrato: Tri/sq, 0 to 1

// set initial values for valuators

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gsine@global:i = ftgen(0, 0, 4096, 10, 1) // sine wave (used for vibrato)
gsqu@global:i = ftgen(0, 0, 4096, 7, 1, 2048, 1, 0, -1, 2048, -1)
gtri@global:i = ftgen(0, 0, 4096, 7, 0, 1024, 1, 2048, -1, 1024, 0)
gmix@global:i = ftgen(0, 0, 4096, 2, 0)
gMixTabs@global:i = ftgen(0, 0, 2, -2, gtri, gsqu)
gsendL@global:a, gsendR@global:a init 0

opcode lineto2(input:k, time:k):k
  trig:k = changed(input, time)           // reset trigger
  if trig == 1 then                       // if new note has been received or if portamento time has been changed...
  reinit RESTART
  endif
RESTART:                                  // restart 'linseg' envelope
  if i(time) == 0 then                    // 'linseg' fails if duration is zero...
  output:k = i(input)                     // ...in which case output simply equals input
  else
  output = linseg:k(i(output), i(time), i(input)) // linseg envelope from old value to new value
  endif
  rireturn
  xout output
endop

instr 99                                  // mix tables for vibrato function
  gftndx@global:k = 1
  ftmorf gTriSq, gMixTabs, gmix
endin

instr 1                                   // MIDI activated instrument
  if p4 == 0 then                         // sense fltk on/off switch
  turnoff                                 // turnoff this instrument immediately
  endif
  oct:i = octmidinn(p4)                   // read note values from MIDI input in the 'oct' format
  amp:i = p5 / 127                        // amplitude is read from incoming MIDI note
  if glegato == 1 then
  goct@global:k = oct                     // create a k-rate global variable version of octave
  gVAmp@global:k = amp
  event_i "i", 3, 0, -1                   // THE VERY FIRST MIDI NOTE PLAYED WILL TRIGGER AN INFINITELY HELD NOTE IN INSTR 2. THE maxalloc SETTING IN THE ORCHESTRA HEADER WILL PREVENT ANY FURTHER TRIGGERINGS.
  else
  porttime:k = linseg:k(0, 0.001, 0.05)
  if gPosA > 0 then                       // randomise bowing position
  RatMod:k = rspline:k(-gPosA, gPosA, gPosF * 0.5, gPosF * 2)
  // iRatRnd random -i(gkPosIRnd), i(gkPosIRnd)
  rat:k = mirror:k(grat + RatMod, 0, 1)
  else
  rat = portk(grat, porttime)
  endif
  RatRnd:i = random:i(-i(gPosIRnd), i(gPosIRnd))
  rat = mirror:k(rat + RatRnd, 0, 1)
  RndVibF:k = rspline:k(-gDeReg, gDeReg, 1, 5) // deregulation of vibrato amplitude and frequency for more humanistic results
  vibf:k = gvibf * (2^RndVibF)
  RndVibA:k = rspline:k(-gDeReg, gDeReg, 1, 5)
  vibamp:k = gvibamp * (2^RndVibA)
  if i(gVibDel) > 0 then                  // vibrato amplitude envelope
  VibEnv:k = transeg:k(0, i(gVibDel), 4, 1)
  vibamp = vibamp * VibEnv
  endif
  if gPresEnv == 1 then
  // envelope
  pres:k = expsegr:k(i(gPlev1), i(gPtim1), i(gPlev2), i(gPtim2), i(gPSusLev), i(gPRelTim), i(gPRelLev))
  else
  // kpres aftouch 1, 5  ;AFTERTOUCH CONTROL OF BOW PRESSURE
  // kpres ctrl7 1, 1, 1, 5 ;MOD. WHEEL CONTROL OF BOW PRESSURE
  pres = gpres
  endif
  // pitch bend information is read
  SemitoneBendRange:i = 2                 // pitch bend range in semitones (will be defined further later) - suggestion - this could be controlled by an fltk counter
  imin:i = 0                              // equilibrium position
  imax:i = SemitoneBendRange * 0.0833333  // MAX PITCH DISPLACEMENT (IN oct FORMAT)
  bend:k init 0                           // PITCH BEND VARIABLE (IN oct FORMAT)
  freq:k = cpsoct(oct + bend)
  env:a = linsegr:a(1, 3600, 1, 0.01 + i(gPRelTim), 0) // anti-click envelope
  bow:a = wgbow(gamp * amp, freq, pres, rat, vibf, vibamp, gmix, i(gminfreq))
  bow = bow * env
  outs bow * 2.5, bow * 2.5               // send audio to outputs
  gsendL = gsendL + (bow * gRvbSend)
  gsendR = gsendR + (bow * gRvbSend)
  endif
endin

instr 2                                   // fltk triggered instrument
  if gOnOff=0 then                        // sense fltk on/off switch
  turnoff                                 // turnoff this instrument immediately
  endif
  kSwitch:k = changed(gminfreq)           // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then
  reinit START
  endif
  iporttime:i = 0.01
  kporttime:k = linseg:k(0, 0.01, iporttime, 1, iporttime)
  rat:k = portk(grat, kporttime)
  freq:k = portk(gfreq, kporttime)

  if gPosA > 0 then                       // randomise bowing position
  RatMod:k = rspline:k(-gPosA, gPosA, gPosF * 0.5, gPosF * 2)
  RatRnd:i = random:i(-i(gPosIRnd), i(gPosIRnd))
  rat = mirror:k(rat + RatMod + RatRnd, 0, 1)
  endif
  RndVibF:k = rspline:k(-gDeReg, gDeReg, 1, 5) // deregulation of vibrato amplitude and frequency for more humanistic results
  vibf:k = gvibf * (2^RndVibF)
  RndVibA:k = rspline:k(-gDeReg, gDeReg, 1, 5)
  vibamp:k = gvibamp * (2^RndVibA)
  if i(gVibDel) > 0 then                  // vibrato amplitude envelope
  VibEnv:k = transeg:k(0, i(gVibDel), 4, 1)
  vibamp = vibamp * VibEnv
  endif
  if gPresEnv == 1 then
  // envelope
  pres:k = expsegr:k(i(gPlev1), i(gPtim1), i(gPlev2), i(gPtim2), i(gPSusLev), i(gPRelTim), i(gPRelLev))
  else
  pres = portk(gpres, kporttime)
  endif
START:
  bow:a = wgbow(gamp, freq, pres, rat, vibf, vibamp, gmix, i(gminfreq))
  rireturn
  outs bow * 2.5, bow * 2.5
  gsendL = gsendL + (bow * gRvbSend)
  gsendR = gsendR + (bow * gRvbSend)
endin

instr 3                                   // legato MIDI instrument
  kactive:k = active:k(1)                 // sense number of active instances of instr 1
  if kactive == 0 then                    // all no instances of instr 1 are playing, i.e. if all midi notes have been released...
  turnoff                                 // turn this instrument off
  endif
  // create portamento on pitch parameter
  porttime:k = linseg:k(0, 0.01, 1)       // portamento time rises quickly to a held value (0.1)
  oct:k = lineto2(goct, porttime * gporttime) // apply portamento to note changes
  amp:k = lineto2(gVAmp, porttime * gporttime) // apply portamento to amplitude
  RndVibF:k = rspline:k(-gDeReg, gDeReg, 1, 5) // deregulation of vibrato amplitude and frequency for more humanistic results
  vibf:k = gvibf * (2^RndVibF)
  RndVibA:k = rspline:k(-gDeReg, gDeReg, 1, 5)
  vibamp:k = gvibamp * (2^RndVibA)
  if i(gVibDel) > 0 then                  // vibrato amplitude envelope
  VibEnv:k = transeg:k(0, i(gVibDel), 4, 1)
  vibamp = vibamp * VibEnv
  endif
  if gPresEnv == 1 then
  pres:k = expsegr:k(i(gPlev1), i(gPtim1), i(gPlev2), i(gPtim2), i(gPSusLev), i(gPRelTim), i(gPRelLev))
  else
  pres = gpres
  endif
  // pitch bend information is read
  SemitoneBendRange:i = 2                 // pitch bend range in semitones (will be defined further later) - suggestion - this could be controlled by an fltk counter
  imin:i = 0                              // equilibrium position
  imax:i = SemitoneBendRange * 0.0833333  // MAX PITCH DISPLACEMENT (IN oct FORMAT)
  bend:k init 0                           // PITCH BEND VARIABLE (IN oct FORMAT)
  freq:k = cpsoct(oct + bend)
  env:a = linsegr:a(1, 3600, 1, 0.01 + i(gPRelTim), 0) // anti-click envelope
  bow:a = wgbow(amp * gamp, freq, pres, grat, vibf, vibamp, gmix, i(gminfreq))
  bow = bow * env
  outs bow * 2.5, bow * 2.5               // send audio to outputs
  gsendL = gsendL + (bow * gRvbSend)
  gsendR = gsendR + (bow * gRvbSend)
endin

instr 999
  aL:a, aR:a reverbsc gsendL, gsendR, gRvbSize, 3000
  outs aL * 2.5, aR * 2.5
  clear gsendL, gsendR
endin
</CsInstruments>
<CsScore>
i 99  0 36
i 999 0 36

// a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 2 0 14 0 0
</CsScore>
</CsoundSynthesizer>

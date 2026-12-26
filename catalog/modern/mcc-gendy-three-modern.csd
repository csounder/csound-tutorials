<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-gendy-three-modern.csd: Three Kinds of GENDYN
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label                 | width | height | x | y

// buttons     on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1       // On/Off(MIDI)

// value display boxes   label  | width | height | x | y

// sliders                min |  max | exp | type |  disp    | width | height | x   | y
gamp@global:k init 0.3       // Amplitude, 0 to 1
gadpar@global:k init 0.0001  // Amplitude distortion parameter, 0.0001 to 1
gddpar@global:k init 0.0001  // Duration distortion parameter, 0.0001 to 1
gminfreq@global:k init 230   // Minimum frequency, 20 to 20000
gmaxfreq@global:k init 330   // Maximum frequency, 20 to 20000
gampscl@global:k init 0.3    // Amplitude scaling, 0 to 1
gdurscl@global:k init 0.4    // Duration scaling, 0 to 1
// counters             min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
ginitcps@global:k init 12    // Initial CPS, 1 to 2000
gnum@global:k init 12        // Number of Points, 1 to 2000
gcurveup@global:k init 0     // Curve Up (gendyx), 0 to 2
gcurvedown@global:k init 0   // Curve Down (gendyx), 0 to 2
// GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue

// flbutbank  type | numx | numy | width | height | x | y | iopcode | p1 | p2 | p3
gopcode@global:k init 0
gampdist@global:k init 0
gdurdist@global:k init 0
gMnoSt@global:k init 1
// GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue

// text boxes       type | font | size | width | height | x | y

// set initial values of fltk valuators  value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1
  MIDIActiveValue:i = 1      // if MIDI activated
  MIDIflag:i = 0             // if fltk activated
  MIDIflag = MIDIActiveValue // IF NOTE IS MIDI ACTIVATED REPLACE iMIDIflag WITH iMIDIActiveValue
  if MIDIflag == 1 then
  cps:i = cpsmidinn(p4)
  minfreq:k = cps
  maxfreq:k = cps * gmaxfreq / gminfreq
  else
  minfreq = gminfreq
  maxfreq = gmaxfreq
  endif
  Env:k = linsegr:k(0, 0.05, 1, 0.1, 0)
  amp:k = gamp * Env
  if gOnOff == 0 && MIDIflag == 0 goto SKIP // if on/off is off go to skip label
  kchanged:k = changed(ginitcps) // if initial CPS is changed generate a trigger...
  if kchanged == 1 then      // if a trigger is detected...
  reinit UPDATE              // begin a reinitialisation pass from label 'update'
  endif
UPDATE:                      // label - reinitialisation begins from here
  if gopcode == 0 then       // IF gendy IS CHOSEN...
  res:a = gendy:a(amp, gampdist, gdurdist, gadpar, gddpar, minfreq, maxfreq, gampscl, gdurscl, i(ginitcps), gnum)
  if gMnoSt == 1 then
  aR:a = gendy:a(amp, gampdist, gdurdist, gadpar, gddpar, minfreq, maxfreq, gampscl, gdurscl, i(ginitcps), gnum)
  endif
  elseif gopcode == 1 then   // IF gendyc IS CHOSEN...
  res = gendyc:a(amp, gampdist, gdurdist, gadpar, gddpar, minfreq, maxfreq, gampscl, gdurscl, i(ginitcps), gnum)
  if gMnoSt == 1 then
  aR = gendyc:a(amp, gampdist, gdurdist, gadpar, gddpar, minfreq, maxfreq, gampscl, gdurscl, i(ginitcps), gnum)
  endif
  else                       // OTHERWISE gendyx IS CHOSEN
  res = gendyx:a(amp, gampdist, gdurdist, gadpar, gddpar, minfreq, maxfreq, gampscl, gdurscl, gcurveup, gcurvedown, i(ginitcps), gnum)
  if gMnoSt == 1 then
  aR = gendyx:a(amp, gampdist, gdurdist, gadpar, gddpar, minfreq, maxfreq, gampscl, gdurscl, gcurveup, gcurvedown, i(ginitcps), gnum)
  endif
  endif
  if gMnoSt == 1 then
  outs res * 2.5, aR * 2.5   // send audio to output
  else
  outs res * 2.5, res * 2.5  // send audio to output
  endif
SKIP:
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

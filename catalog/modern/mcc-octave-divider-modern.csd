<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-octave-divider-modern.csd: Octave Divider
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label             | width | height | x | y

// switches                           on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1         // On/Off
// counters      min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gdivider@global:k init 2       // Divider, 1 to 400
// value display boxes   label  | width | height | x | y

// sliders            min   |  max | exp | type |  disp     | width | height | x | y
gToneFilt@global:k init 1000   // Tone Filter, 20 to 20000
gInputFilt@global:k init 300   // Input High-cut, 20 to 20000
gdry@global:k init 0.1         // Dry, 0 to 1
gwet@global:k init 0.7         // Wet, 0 to 1
// GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue

// flbutbank  type | numx | numy | width | height | x | y | iopcode | p1 | p2 | p3
ginput@global:k init 0
// GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue
// text boxes     type | font | size | width | height | x | y

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

opcode OctaveDivider(ain:a, divider:k, InputFilt:k, ToneFilt:k):a
  setksmps 1
  krms:k = rms(ain)
  kcount:k init 0              // counter used to count zero crossings
  kout:k init -1               // initial disposition of output signal
  ain = butlp(ain, InputFilt)  // lowpass filter the input signal (to remove some hf overtone material)
  ain = butlp(ain, InputFilt)  // lowpass filter the input signal (to remove some hf overtone material)
  ain = butlp(ain, InputFilt)  // lowpass filter the input signal (to remove some hf overtone material)
  sig:k = downsamp(ain)        // create a k-rate version of the input audio signal
  trig:k = trigger(sig, 0, 2)  // if the input audio signal (k-rate version) crosses zero in either direction, generate a trigger
  if trig == 1 then            // if a trigger has been generated...
  kcount = wrap:k(kcount + 1, 0, divider) // increment counter but wraparound according to the number of frequency divisions required
  if kcount=0 then             // if we have completed a division block (i.e. counter has just wrapped around)...
  kout = (kout=-1 ? 1 : -1)    // flip the output signal between -1 and 1 (this will create a square wave)
  endif
  endif
  aout:a = upsamp(kout)        // create a-rate signal from k-rate signal
  aout = butlp(aout, ToneFilt) // filter the output tone
  xout aout * krms             // send audio back to caller instrument, scale according to the envelope follow of the input signal
endop
instr 1
  if gOnOff == 0 then
  turnoff
  endif
  if ginput == 0 then
  ain:a = diskin2:a("AndItsAll.wav", 1, 0, 1)
  // koct rspline  6,9,0.1,0.2   ; simple sine tone
  // ain poscil  0.2,cpsoct(koct)  ; simple sine tone
  else
  ain = diskin2:a("fox.wav", 1, 0, 1) // the live input
  endif
  aout:a = OctaveDivider(ain, gdivider, gInputFilt, gToneFilt)
  outall (aout * gwet) + (ain * gdry)
endin
</CsInstruments>
<CsScore>
i 1 0 36
e
</CsScore>
</CsoundSynthesizer>

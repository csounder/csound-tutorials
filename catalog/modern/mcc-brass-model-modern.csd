<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-brass-model-modern.csd: A Brass Instrument
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label     | width | height | x | y

// on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1    // On/Off

// value display boxes     width | height | x |  y

// sliders                    min  |   max | exp | type |  disp  | width | height | x | y
gamp@global:k init 0.18   // (Opcode) Amplitude, 0.001 to 20
gfreq@global:k init 400   // Frequency, 1 to 20000
gtens@global:k init 0.4   // Lip Tension, 0.001 to 5
gatt@global:k init 0.01   // Attack Time, 0.0001 to 2
gMinFrq@global:k init 20  // Minimum Frequency (i-rate), 1 to 5000
gvibf@global:k init 5     // Vibrato Frequency (hertz), 0 to 16
gvamp@global:k init 0.01  // Vibrato Amplitude, 0 to 0.1
goutamp@global:k init 1   // Output Amplitude, 0.1 to 100

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

instr 1                   // wgbrass instrument
  if gOnOff == 0 then     // sense if fltk instrument on/off switch is not off (in which case skip the next line)
  turnoff                 // turn this instrument off immediately
  endif                   // a label
  gvfn@global:i = ftgenonce(0, 0, 256, 10, 1) // vibrato waveform (a sine wave)
  iporttime:i = 0.03
  kporttime:k = linseg:k(0, 0.001, iporttime, 1, iporttime)
  freq:k = portk(gfreq, kporttime)
  tens:k = portk(gtens, kporttime)
  trig:k = changed(gMinFrq)
  if trig == 1 then
  reinit UPDATE
  endif
UPDATE:
  res:a = wgbrass(gamp, freq, tens, i(gatt), gvibf, gvamp, gvfn, i(gMinFrq))
  rireturn
  outall (res * goutamp) * 6.4
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>

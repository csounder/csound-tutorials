<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-pvs-filter-modern.csd: One Spectrum Filters Another
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label       | width | height | x | y

// borders    type | font | size | width | height | x | y

// buttons      on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                           // On/Off

// value display boxes label  | width | height | x |  y

// counters       min | max | STEP1 | STEP2 | type | width | height | x |  y  | opcode p1 p2  p3
gpartials@global:k init 8                        // No of partials, 1 to 60
goffset@global:k init 0                          // Offset, 0 to 59
gmode@global:k init 1                            // Mode, 1 to 2
// sliders                     min | max   | exp | type |   disp     | width | height | x   | y
gpow@global:k init 1                             // Power, 0.01 to 2
gfreq@global:k init 250                          // Frequency, 20 to 10000
gmltfreq@global:k init 1                         // Mult frequency, 0.1 to 2
gDrySigGain@global:k init 0                      // Mixer: Dry signal, 0 to 1
gFiltSigGain@global:k init 0                     // Mixer: Filter signal, 0 to 1
gResSigGain@global:k init 1                      // Mixer: Resultant signal, 0 to 10
// modify valuator label sizes

// general_text_settings   size | font |  align | red | green | blue

// button banks         type | numx | numy | width | height | x | y | opcode
ginput@global:k init 1
gFFTattributes@global:k init 1
// general_text_settings   size | font |  align | red | green | blue

// text boxes          type | font | size | width | height | x  |  y

// set initial values for sliders  |value | handle

// instructions and info panel                 width | height | x | y
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
// tables that store FFT analysis attributes data
gFFTattributes0@global:i = ftgen(1, 0, 4, -2, 512, 256, 1024, 1)
gFFTattributes1@global:i = ftgen(2, 0, 4, -2, 1024, 256, 1024, 1)
gFFTattributes2@global:i = ftgen(3, 0, 4, -2, 2048, 128, 2048, 1)
gFFTattributes3@global:i = ftgen(4, 0, 4, -2, 4096, 128, 4096, 1)
gsine@global:i = ftgen(0, 0, 4096, 10, 1)        // sine wave
zakinit 1, 1
instr 1999                                       // the end
  event_i "e", 0, 30
endin

instr 5                                          // generates partial instances for filter signal
  turnon 3                                       // turn on instr 3 (filtering instrument) with a held note
  turnoff2 2, 0, 1                               // clear all instances of instr 2 (filter signal partials) before starting again
  kcount:k init i(goffset) + 1                   // set initial value of counter
begin:                                           // label
  // P1 | P2 | P3 |    P4
  event "i", 2, 0, 3600, kcount                  // trigger instr 2 - i.e. a partial
  kcount = kcount + 1                            // increment counter
  if (kcount <= i(gpartials)) kgoto begin        // if max number of partials not yet reached go back to label 'begin'
  turnoff                                        // tunoff this instrument - its job os done
endin

instr 2                                          // partial for filter signal (may be called multiples time by instr 1)
  if gOnOff=0 then                               // if on/off button is off...
  turnoff2 2, 0, 0
  endif                                          // end of conditional branching
  iporttime:i = 0.1                              // generate a ramping-up variable for portamento time
  kporttime:k = linseg:k(0, 0.001, iporttime, 1, iporttime) // generate a ramping-up variable for portamento time
  freq:k = portk(gfreq, kporttime)               // apply portamento to smooth slider movement
  kpow:k = portk(gpow, kporttime)                // apply portamento to smooth slider movement
  mltfreq:k = portk(gmltfreq, kporttime)         // apply portamento to smooth slider movement
  if gmode=1 then
  frq:k = limit:k(p4 * freq * (mltfreq^p4), 20, sr / 2) // limit frequency of partial to below nyquist freq.
  elseif gmode=2 then
  frq = limit:k(gfreq * (1 + gmltfreq^(p4 - 1)), 20, sr / 2) // limit frequency of partial to below nyquist freq.
  endif
  a1:a = oscili:a((1 / gpartials) * (kpow^p4), frq, gsine) // generate a partial
  zawm a1, 1                                     // add it to ZAK variable
endin

instr 3                                          // filtering instrument
  kSwitch:k = changed(gFFTattributes)            // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                              // if i-rate variable is changed...
  reinit UPDATE                                  // BEGIN A REINITIALISATION PASS IN ORDER TO EFFECT THIS CHANGE. BEGIN THIS PASS AT LABEL ENTITLED 'UPDATE' AND CONTINUE UNTIL rireturn OPCODE
  endif                                          // end of conditional branching
UPDATE:                                          // label
  if ginput=0 then                               // IF 'INPUT' SWITCH IS SET TO 'Live Input' THEN IMPLEMENT THE NEXT LINE OF CODE
  sig:a = diskin2:a("fox.wav", 1, 0, 1)          // the live input
  elseif ginput=1 then                           // IF 'INPUT' SWITCH IS SET TO 'Voice' THEN IMPLEMENT THE NEXT LINE OF CODE
  // output  opcode  file_path    | speed | inskip | wraparound (1=on)
  sig, aR:a diskin2 "Songpan.wav", 1, 0, 1       // read a stored audio file from the hard drive
  else                                           // if 'input' switch is not set to 'stored file' then implement the next line of code
  // output  opcode  file_path       | speed | inskip | wraparound (1=on)
  sig = diskin2:a("loop.wav", 1, 0, 1)           // read a stored audio file from the hard drive
  endif                                          // end of 'if'...'then' branching
  if gOnOff != 0 kgoto CONTINUE                  // sense fltk on/off switch. if on, skip the next line
  turnoff                                        // turn this instrument off immediately
CONTINUE:                                        // label
  FFTsize:i = table:i(0, i(gFFTattributes) + 1)  // read FFT size from appropriate table
  overlap:i = table:i(1, i(gFFTattributes) + 1)  // read overlap size from appropriate table
  winsize:i = table:i(2, i(gFFTattributes) + 1)  // read window size from appropriate table
  wintype:i = table:i(3, i(gFFTattributes) + 1)  // read window type from appropriate table
  fsigIn:f = pvsanal(sig, FFTsize, overlap, winsize, wintype) // analyse the audio signal. output an f-signal.
  FiltSig:a = zar(1)                             // read in filter signal from ZAK variable
  BalSig:a = oscili:a(1, 1000, gsine)            // specify a balancing signal reference
  FiltSig = balance(FiltSig, BalSig)             // balance filter signal
  env:k = linseg:k(0, 0.1, 1, 1, 1)              // amp envelope
  fsigFilt:f = pvsanal(FiltSig * env, FFTsize, overlap, winsize, wintype) // analyse the filter audio signal. output an f-signal.
  fsigOut:f = pvsfilter(fsigIn, fsigFilt, 1)     // PERFORM fsig FILTERING
  aresyn:a = pvsynth(fsigOut)                    // resynthesize the f-signal as an audio signal
  aout:a = sum:a(sig * gDrySigGain, FiltSig * gFiltSigGain, aresyn * gResSigGain) // mixer
  outs aout * 3.6, aout * 3.6                    // send the resynthesized signal to the audio outputs
  zacl 0, 1
  rireturn
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
i 5    0 14
</CsScore>
</CsoundSynthesizer>

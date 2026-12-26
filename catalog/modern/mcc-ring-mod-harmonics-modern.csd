<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-ring-mod-harmonics-modern.csd: Ring Modulator with More Harmonics
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2012)
// http://iainmccurdy.org/csound.html

gsaw@global:i = ftgen(0, 0, 4096, 7, 1, 4096, -1) // source modulating waveform (unbandlimited sawtooth waveform) before harmonic filtering

opcode RingModulator(ain:a, mix:k, freq:k, env:k, att:k, dec:k, ifn:i, iphs:i):a
  // read in input arguments
  iWet:i = ftgentmp(0, 0, 1024, -7, 0, 512, 1, 512, 1) // rescaling function for wet level control
  iDry:i = ftgentmp(0, 0, 1024, -7, 1, 512, 1, 512, 0) // rescaling function for dry level control
  kWet:k = table:k(mix, iWet, 1)                // RESCALE WET LEVEL CONTROL ACCORDING TO FUNCTION TABLE iWet
  kDry:k = table:k(mix, iDry, 1)                // RESCALE DRY LEVEL CONTROL ACCORDING TO FUNCTION TABLE iDry
  aFollow:a = follow2(ain, att, dec)            // AMPLITUDE FOLLOWING kModFrq + (cpsoct(kFollow*kenv*30)) ;CREATE A LEFT CHANNEL MODULATING FREQUENCY BASE ON THE STATIC VALUE CREATED BY kfreq AND THE AMOUNT OF DYNAMIC ENVELOPE FOLLOWING GOVERNED BY kenv
  kFollow:k = downsamp(aFollow)
  kFollow = logcurve(kFollow / 0dbfs, 2)
  freq = freq + (kFollow * env * 8000)          // CREATE A LEFT CHANNEL MODULATING FREQUENCY BASE ON THE STATIC VALUE CREATED BY kfreq AND THE AMOUNT OF DYNAMIC ENVELOPE FOLLOWING GOVERNED BY kenv
  Mod:a = poscil:a(1, freq, ifn, iphs)          // create ring modulating signal
  aout:a = sum:a(ain * kDry, ain * Mod * kWet)  // mix dry and wet signals
  xout aout                                     // send audio back to caller instrument
endop

instr 1
  porttime:k = linseg:k(0, 0.001, 0.1)
  gfreq@global:k = 800                          // Frequency, 0 to 15000
  gfreq = portk(gfreq, porttime)
  gmix@global:k init 1                          // Mix, 0 to 1
  gwidth@global:k init 0.3                      // Width, 0 to 1
  genv@global:k init 0.5                        // Envelope, 0 to 1
  gatt@global:k init 0.01                       // Attack, 0.001 to 2
  gdec@global:k init 0.1                        // Decay, 0.001 to 2
  gthresh@global:k init 0                       // Threshold, 0 to 1
  gmin@global:k init 5                          // Minimum, 0 to 13
  gmax@global:k init 8                          // Maximum, 0 to 13
  glevel@global:k init 1                        // Level, 0 to 1
  gharms@global:k init 1                        // Harmonics, 1 to 40
  goffset@global:k init 0                       // Offset, 0 to 20

  ga1@global:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  ga2@global:a = ga1
  // ga1,ga2 diskin2 "808loop.wav",1,0,1

  ginput@global:k init 1                        // Input

  if changed(ginput) == 1 && ginput == 1 then
  event "i", 2, 0, -1
  endif
endin

instr 2
  // MIDI and gui interoperability
  MIDIflag:i = 0                                // if MIDI activated = 1, non-MIDI = 0
  mididefault 1, MIDIflag                       // IF NOTE IS MIDI ACTIVATED REPLACE iMIDIflag WITH '1'

  if MIDIflag == 1 then                         // if this is a MIDI activated note...
  cps:i = cpsmidinn(p4)                         // read MIDI pitch values - this value can be mapped to grain density and/or pitch depending on the setting of the MIDI mapping switches
  freq:k = cps
  else
  freq = gfreq
  endif                                         // end of this conditional branch

  if ginput != 1 && MIDIflag != 1 then
  turnoff
  endif

  if gthresh > 0 then
  a1:a, a2:a init 0
  krms:k = rms(a1 + a2)
  RTrig:k init 1
  freq = trandom(RTrig, gmin, gmax)
  freq = cpsoct(freq)
  if changed(freq) == 1 then
  chnset freq, "freq"
  endif
  RTrig = trigger(krms, gthresh, 0)
  endif

  if metro(8) == 1 then
  if changed(gharms, goffset, gwidth) == 1 then
  reinit UPDATE
  endif
UPDATE:
  endif
  ifn:i = ftgen(1, 0, 4096, 30, gsaw, 1 + i(goffset), i(gharms) + i(goffset)) // generate a waveform based on chosen source waveform with user-set modifications
  // ifn ftgen 1, 0, 4096, 10, 1
  a1 = RingModulator(ga1, gmix, freq, genv, gatt, gdec, ifn, i(gwidth))
  a2 = RingModulator(ga2, gmix, freq, genv, gatt, gdec, ifn, 0)
  rireturn
  a1 = a1 * glevel
  a2 = a2 * glevel
  outs a1, a2
endin
</CsInstruments>
<CsScore>
i 1 0 36
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>

<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-aqua-string-modern.csd: Aqua String
// Jason Wan. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// aqua string

// granular synthesis with a dynamic wavetable (scanu) as the "source". Adjustable grain size, chorusing, vibrato amount, portamento, low-pass filter cutoff, keytracking amount, and reverb send amount. Scanned wavetable is a modified version of a scanned synthesis instrument created by Shengzheng Zhang.

// generate tables needed
tmp:i = ftgen(1, 0, 128, 7, 0, 64, 1, 64, 0)
tmp = ftgen(2, 0, 128, -7, 1, 128, 1)
tmp = ftgen(3, 0, 16384, -23, "string-128.matrix")
tmp = ftgen(4, 0, 128, -7, 0.5, 128, 0)
tmp = ftgen(5, 0, 128, -7, 1, 128, 1)
tmp = ftgen(6, 0, 128, -7, 0, 128, 0)
tmp = ftgen(7, 0, 128, -7, 0.001, 128, 128)
tmp = ftgen(8, 0, 4096, 10, 1)
tmp = ftgen(9, 0, 512, 20, 2)

// getting reverb ready
grevl@global:a init 0
grevr@global:a init 0

instr 1

  ain:a init 0
  kpan:k = randomi:k(0.2, 0.8, 0.2, 3)  // random panning
  kpitch:k = cpsmidinn(p4)
  ipitch:i = cpsmidinn(p4)
  envm:k = madsr:k(0.02, 0.6, 0.2, 1)
  envstf:k = madsr:k(0.8, 0.6, 0.8, 1)
  kvib:k = lfo:k(1, 5)
  fnvel:i = 1
  fnmass:i = 2
  fnstif:i = 3
  fncentr:i = 4
  fndamp:i = 5
  stif:k = 0.3 + 0.1 * kvib * envstf
  mass:k = 10 - (5 * envm)              // mass decreases as note is held
  centr:k = 0.1
  damp:k = -0.02
  left:i = 0.2
  right:i = 0.8
  pos:k = 0.2
  strngth:k = 0.005

  // set up dynamic wavetable (scanned synthesis)
  scanu 1, 0.1, fnvel, fnmass, fnstif, fncentr, fndamp, mass, stif, centr, damp, left, right, pos, strngth, ain, 0.2, -8

  amp:k = madsr:k(0.01, 20, 1, 2.5)     // amp env
  vibamt:i = 8                          // controller 23, 1 to 15
  kvibr:k = linsegr:k(0, 2, vibamt, 120, vibamt, 2.2, 0) // make vibrato fade in
  avib:a = lfo:a(kvibr, 6)              // vibrato
  pchoff:k init 25                      // controller 22, 0.0 to 50.0
  gdur:k init 0.055                     // controller 21, 0.01 to 0.1
  vol:k init 0.175                      // controller 25, 0.0 to 0.35
  porta:k init 0.25                     // controller 24, 0 to 0.5
  freq:k = portk(ipitch, porta)         // portamento

  // granular synthesis using the scanned waveform as the source
  a1:a = grain((1 - vol) * amp, freq + avib, 1200, 0.4, pchoff, gdur, 8, 9, 0.3)
  a1 = a1 * 0.01

  lpf:k init 550                        // controller 26, 100 to 1000
  cut:k = port(lpf, 0.02)               // make cutoff modulation smoother
  keytrk:i = (ipitch * -1) + (ipitch * 4 - ((ipitch * -1))) * 0.5 // controller 27, (ipitch*-1) to ipitch*4
  key:i = ipitch + keytrk
  key = limit:i(key, 0, 8000)           // limit keytrack amount to avoid crazy blowups (something to do with sr?)

  a1 = dcblock(a1)
  sig:a = butterlp(a1, cut + (ipitch + key))

  fin:i = 1 * p5 / 127                  // velocity controls amp
  sig = sig * fin

  sig = sig * amp

  al:a = sig * kpan
  ar:a = sig * (1 - kpan)

  outs al * 7.1, ar * 7.1

  rev:i = 0.5                           // controller 28, 0 to 1
  vincr grevl, al * rev
  vincr grevr, ar * rev

endin

instr 2                                 // reverb

  adl:a, adr:a reverbsc grevl, grevr, 0.85, 18000
  outs adl * 7.1, adr * 7.1
  clear grevl
  clear grevr

endin
</CsInstruments>
<CsScore>
i 2 0 14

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

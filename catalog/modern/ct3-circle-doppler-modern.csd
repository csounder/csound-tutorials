<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-circle-doppler-modern.csd: Sounds in a Circle
// Peter Esch. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 19, 1, 1, 0, 1)  // FUNCTION TABLE FOR CLOCKWISE ROTATION
Tab2@global:i = ftgen(2, 0, 1024, 19, 1, 1, 180, 1)  // FUNCTION TABLE FOR ANTI-CLOCKWISE ROTATION
Tab3@global:i = ftgen(3, 0, 1024, 9, .5, 1, 0)  // FUNCTION TABLE FOR DISTANCE
Tab4@global:i = ftgen(4, 0, 1024, 9, .5, 1, 90)  // FUNCTION TABLE FOR DOPPLER SHIFT
Tab5@global:i = ftgen(5, 0, 0, 1, "b603a.wav", 0, 4, 0)  // INPUT WAV.FILE ISLOOP 4041 IELOOP 19848
Tab6@global:i = ftgen(6, 0, 0, 1, "b603o.wav", 0, 4, 0)  // INPUT WAV.FILE ISLOOP 4385 IELOOP 19765

// rotation of sounds in circles with doppler shift
// wav-files loops using loscil
// peter esch, july 1998

gal@global:a init 0
gar@global:a init 0

instr 1

  dur:i = p3            // duration
  note:i = p4           // note in PCH notation
  sloop:i = p5          // start loop (in samples) of wavfile
  eloop:i = p6          // end loop (in samples) of wavfile
  nrot:i = p7           // NUMBER OF ROTATIONS DURING idur
  drot:i = p8           // DIRECTION OF ROTATION, ANTI-CLOCKWISE (idrot=1), CLOCKWISE (idrot=2)
  srot:i = p9           // startposition of the rotation (0-1)
  // clockwise      front(0), left(0.25), back(0.5), right(0.75)
  // anti-clockwise front(0), left(0.75), back(0.5), right(0.25)
  wavf:i = p10          // wavfile
  diam:i = p11          // diameter of the "circle" (5-15)

  cfreq:i = nrot / dur  // "circle" frequency

  k1:k = phasor:k(cfreq)
  k2:k = tablei:k(k1, drot, 1, srot, 1)
  k3:k = tablei:k(k1, 3, 1, srot, 1)
  k4:k = tablei:k(k1, 4, 1, srot, 1)

  degree:k = k2 * 90    // pan
  distance:k = 1 + diam * k3 // distance
  freq:k = (340 / (340 + 3.14 * diam * k4 * cfreq)) * cpspch(note) // doppler shift

  env:k = linseg:k(0, 0.005 * dur, 1, 0.99 * dur, 1, 0.005 * dur, 0)
  wav:a loscil env * 0.916, freq, wavf, cpspch(8.09), 1, sloop, eloop

  al:a, ar:a locsig wav, degree, distance, 0.1
  arl:a, arr:a locsend

  gal = gal + arl + 0.1 * arr
  gar = gar + arr + 0.1 * arl

  outs al, ar
endin

instr 99

  rvbt:k = p4           // reverb time

  al:a = reverb2(gal, rvbt, 0.5)
  ar:a = reverb2(gar, rvbt, 0.5)

  outs al, ar
  gal = 0
  gar = 0

endin
</CsInstruments>
<CsScore>
//     idur  inote isloop   ieloop  inrot idrot  isrot iwavf idiam
i 1 0  8 8.09 4041 19848 1   1 .5  5 13
i 1 4  8 9.00 4385 19765 1.5 2 .25 6 13
i 1 8  5 8.09 4041 19848 1   2 .75 5 13
i 1 14 8 8.09 4041 19848 1   1 .5  5 13
i 1 14 8 9.00 4385 19765 1   2 .5  6 13

// idur krvbt
i 99 0 25 2.5

e
</CsScore>
</CsoundSynthesizer>

<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-covell-modern.csd: Texture from Half a Second
// Grant Chu Covell. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, -1, "hellorcb.aif", 0, 4, 0)  // mono, 0.71 sec

// ; gcc.orc
// ; Grant Chu Covell
// ; 24 May 98
// ; or

// ; This orchestra and score represents a technique I've developed to
// ; generate complex textures from exceedingly short sound sources. Much
// ; of the implementation is somewhat arbitrary ( panning, envelope ),
// ; but should be enough to indicate this technique's potential.
// ; There can be clear similarities in the results with granular synthesis,
// ; but I have found more control and better surprises with this technique.
// ; I've used this technique extensively in _I.X. Talking about Counterpoint_.

gpan@global:i = 0
gsigl@global:a init 0
gsigr@global:a init 0
grvb@global:i = 0

instr 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39
  // ; parameters
  durtotal:i = p3 // duration of the resulting sound
  lenmin:i = p4  // min and
  lenmax:i = p5  // max sample length ( in seconds )
  devstr:i = p6  // start and
  devend:i = p7  // end deviation of the playback rate ( relative to 1.0 )
  offstr:i = p8  // start and
  offend:i = p9  // end offset ( in seconds )
  fnum:i = p10   // function table with the stored sound
  ampl:i = p11   // amp adjustment here
  rvb:i = p12    // reverb strength ( can be enhanced )

  // ; "envelope" shape

  // ; this can obviously be "sculpted" in any desired way
  shape:k = linseg:k(0, 1, 0, 20, 1, durtotal - 25, 1, 4, 0)

  // ; internal shapes
  kdevline:k = line:k(devstr, durtotal, devend)
  koffline:k = line:k(offstr, durtotal, offend)

  // ; initialize panning start ( the panning technique is arbitrary )
  gpan = unirand:i(1.99)
  gpan = int(gpan)

  // ; initialize for loop
  rnddur:i = unirand:i((lenmax - lenmin))
  rnddur = rnddur + lenmin

  // ; the loop
core:

  // ; "reinit" loop parameters
  rnddur = unirand:i((lenmax - lenmin))
  rnddur = rnddur + lenmin
  timout 0, rnddur, again

  // ; deviation
  idevline:i = i(kdevline)
  idevline = (idevline=0 ? devstr : idevline)

  // ; the change in sampling rate can either follow a set line...
  change:i = idevline

  // ; ...or the change can deviate randomly from within a range
  // ; ichange iunirand ( idevline - ( 1 / idevline ) )
  // ; ichange =        ichange + ( 1 / idevline )
  // ; offset
  ioffline:i = i(koffline)
  ioffline = (ioffline=0 ? offstr : ioffline)
  offset:i = ioffline * sr

  // ; this panning technique is somewhat arbitrary
  pans:i = gpan
  pane:i = abs(pans - 1)
  gpan = pane

  reinit core

again:
  panenv:k = line:k(pans, rnddur, pane)
  intshape:k = linen:k(1, rnddur * 0.1, rnddur, rnddur * 0.1)
  sdex:a init 0
  a1:a = tablei:a(sdex, fnum, 0, offset, 0)
  outs (a1 * panenv * intshape * shape * ampl) * 0.29, (a1 * (1 - panenv) * intshape * shape * ampl) * 0.29
  gsigl = gsigl + a1 * panenv * intshape * shape
  gsigr = gsigr + a1 * (1 - panenv) * intshape * shape
  grvb = rvb
  sdex = sdex + (1 * change)

  rireturn
endin

instr 99

  al:a = reverb(gsigl, grvb)
  ar:a = reverb(gsigr, grvb)

  outs (al * 0.15) * 0.29, (ar * 0.15) * 0.29
  gsigl = 0
  gsigr = 0

endin
</CsInstruments>
<CsScore>
// gcc.sco
// Grant Chu Covell
// 24 May 98
// or

// SOURCE

// REVERB
i 99 0 65

// SIMPLE EXAMPLE
i 20 0 60 0.15 0.35 1.00 1.25 0.00 0.35 1 1 .15
s
f 0 2
s
// SIMPLE TEXTURE
i 20 0 60 0.15 0.25 1.01 1.25 0.00 0.30 1 1 .15
i 21 0 60 0.15 0.25 1.02 1.25 0.00 0.30 1 1 .15
i 22 0 60 0.15 0.35 1.00 0.85 0.35 0.00 1 1 .15
i 23 0 60 0.15 0.35 0.99 0.85 0.35 0.00 1 1 .15
s
f 0 2
s
// COMPLEX TEXTURE
i 20 0 60 0.15 0.35 1.00 1.25 0.00 0.20 1 1 .15
i 21 0 60 0.15 0.35 1.00 1.25 0.00 0.20 1 1 .15
i 22 0 60 0.15 0.35 1.00 0.85 0.00 0.20 1 1 .15
i 23 0 60 0.15 0.35 1.00 0.85 0.00 0.20 1 1 .15
i 24 0 60 0.05 0.10 0.40 0.50 0.70 0.50 1 1 .15
i 25 0 60 0.05 0.10 0.40 0.55 0.70 0.50 1 1 .15
i 26 0 60 0.05 0.10 0.40 0.45 0.70 0.50 1 1 .15
i 27 0 60 0.05 0.10 0.40 0.40 0.70 0.50 1 1 .15
i 28 0 60 0.25 0.40 3.00 8.00 0.20 0.30 1 1 .15
i 29 0 60 0.25 0.40 3.00 8.00 0.20 0.30 1 1 .15
i 30 0 60 0.25 0.40 3.00 8.00 0.20 0.30 1 1 .15
i 31 0 60 0.25 0.40 3.00 8.00 0.20 0.30 1 1 .15
i 32 0 60 0.45 0.15 2.00 0.80 0.20 0.30 1 1 .15
i 33 0 60 0.45 0.16 2.00 0.80 0.20 0.30 1 1 .15
i 34 0 60 0.45 0.17 2.00 0.80 0.20 0.30 1 1 .15
i 35 0 60 0.45 0.18 2.00 0.80 0.20 0.30 1 1 .15
i 36 0 60 0.65 0.50 0.50 3.00 0.00 0.10 1 1 .15
i 37 0 60 0.65 0.50 0.50 3.00 0.00 0.10 1 1 .15
i 38 0 60 0.65 0.50 0.50 3.00 0.00 0.10 1 1 .15
i 39 0 60 0.65 0.50 0.50 3.00 0.00 0.10 1 1 .15
</CsScore>
</CsoundSynthesizer>

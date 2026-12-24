<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-hilbert-modern.csd: Frequency Shifter
// Roger Klaveness. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, -10, 1, 2, 4, 1, 3)  // ssb-pitch
Tab2@global:i = ftgen(2, 0, 256, -7, 0, 28, 1, 200, 1, 28, 0)  // amp

// ssb.orc
// an implementation of a hilbert-transformer frequency shifter.
// Roger Klaveness , March 1999

gsintab@global:i = ftgen(0, 0, 4096, 10, 1)

zakinit 2, 1

// diskin stereo
instr 1

  amp:i = p4
  ipitch:i = p5
  fil:i = p6
  offset:i = p7
  zakl:i = p8
  zakr:i = p9

  al:a = diskin:a("hamlet.aif", ipitch, offset)
  zaw amp * al, zakl
  zaw amp * al, zakr

endin

// diskin mono
instr 2

  amp:i = p4
  ipitch:i = p5
  fil:i = p6
  offset:i = p7
  zak:i = p8

  disk:a = diskin:a("hamlet.aif", ipitch, offset)
  zaw amp * disk, zak

endin

// ssb instrument
instr 10
  dur:i = p3
  amp:i = p4
  envtab:i = p5
  pitchtab:i = p6
  zak:i = p7

  env:k = oscili:k(amp, 1 / dur, envtab)
  kpitch:k = oscili:k(1, 1 / dur, pitchtab)  // sin

  sinmod:a = oscili:a(1, kpitch, gsintab)
  cosmod:a = oscili:a(1, kpitch, gsintab, 0.25)

  ain:a = zar(zak)

  // hilbert transform, 11-order fir

  igain:i = 1.570796327

  xv0:a init 0
  xv1:a init 0
  xv2:a init 0
  xv3:a init 0
  xv4:a init 0
  xv5:a init 0
  xv6:a init 0
  xv7:a init 0
  xv8:a init 0
  xv9:a init 0
  xv10:a init 0

  xv0 = xv1
  xv1 = xv2
  xv2 = xv3
  xv3 = xv4
  xv4 = xv5
  xv5 = xv6
  xv6 = xv7
  xv7 = xv8
  xv8 = xv9
  xv9 = xv10
  xv10 = ain / igain

  hilb:a = 0.0160000000 * (xv0 - xv10) + 0.1326173942 * (xv2 - xv8) + 0.9121478174 * (xv4 - xv6)

  mod1:a = hilb * sinmod
  mod2:a = ain * cosmod

  outs mod2 - mod1, mod1 + mod2

endin
</CsInstruments>
<CsScore>
// ssb.sco

// f1   0   256 -7 5 128 3000 128 0 ;ssb-pitch

// diskin
// amp pitch fil offset zakl zakr
i 1 0 19 1 1 5 0 1 2

// ssb
//   start dur amp envtab pitchtab zak
i 10 0     19  1   2      1        1
e
</CsScore>
</CsoundSynthesizer>

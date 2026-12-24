<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-xscanmap-modern.csd: Sixteen Oscillators Follow a Net
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 10, 1)  // Initial condition
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 128, .5)  // Masses
Tab4@global:i = ftgen(4, 0, 128, -7, .2, 64, 1, 64, .4)  // Centering force
Tab5@global:i = ftgen(5, 0, 128, -7, 1, 64, .1, 64, .6)  // Damping
Tab6@global:i = ftgen(6, 0, 128, -7, 2, 64, .1, 64, 4)  // Initial velocity

// example by Richard Boulanger
seed 0

instr 1

  a0:a = a(0)
  amp:i = p4
  frq:i = p5
  scanrate:i = p6
  posgain:i = p7
  velgain:i = p8
  node:i = p9

  xscanu 1, scanrate, 6, 2, "128-stringcircular.XmatrxT", 4, 5, 2, 0.1, 0.1, -0.01, 0.1, 0.5, 0, 0, a0, 0, 0
  k1:k, k2:k xscanmap 0, posgain, velgain, int(abs((rnd(node))))
  k3:k, k4:k xscanmap 0, posgain, velgain, int(abs((rnd(node))))
  k5:k, k6:k xscanmap 0, posgain, velgain, int(abs((rnd(node))))
  k7:k, k8:k xscanmap 0, posgain, velgain, int(abs((rnd(node))))
  k9:k, k10:k xscanmap 0, posgain, velgain, int(abs((rnd(node))))
  k11:k, k12:k xscanmap 0, posgain, velgain, int(abs((rnd(node))))
  k13:k, k14:k xscanmap 0, posgain, velgain, int(abs((rnd(node))))
  k15:k, k16:k xscanmap 0, posgain, velgain, int(abs((rnd(node))))

  a1:a = poscil3:a(amp, rnd(frq) + k1)
  a2:a = poscil3:a(amp, rnd(frq) + k2)
  a3:a = poscil3:a(amp, rnd(frq) + k3)
  a4:a = poscil3:a(amp, rnd(frq) + k4)
  a5:a = poscil3:a(amp, rnd(frq) + k5)
  a6:a = poscil3:a(amp, rnd(frq) + k6)
  a7:a = poscil3:a(amp, rnd(frq) + k7)
  a8:a = poscil3:a(amp, rnd(frq) + k8)
  a9:a = poscil3:a(amp, rnd(frq) + k9)
  a10:a = poscil3:a(amp, rnd(frq) + k10)
  a11:a = poscil3:a(amp, rnd(frq) + k11)
  a12:a = poscil3:a(amp, rnd(frq) + k12)
  a13:a = poscil3:a(amp, rnd(frq) + k13)
  a14:a = poscil3:a(amp, rnd(frq) + k14)
  a15:a = poscil3:a(amp, rnd(frq) + k15)
  a16:a = poscil3:a(amp, rnd(frq) + k16)

  aL:a = sum:a(a1, a3, a5, a7, a9, a11, a13, a15)
  aR:a = sum:a(a2, a4, a6, a8, a10, a12, a14, a16)

  env:k = adsr:k(0.3, 0.1, 0.8, 0.3)
  outs (aL * env) * 0.6, (aR * env) * 0.6

endin

instr 2  // with audio injection

  ain:a = diskin2:a("fox.wav", 1, 0, 1)
  a0:a = ain / 32000
  amp:i = p4
  frq:i = p5
  scanrate:i = p6
  posgain:i = p7
  velgain:i = p8
  node:i = p9

  xscanu 1, scanrate, 6, 2, "128-stringcircular.XmatrxT", 4, 5, 2, 0.1, 0.1, -0.01, 0.1, 0.5, 0, 0, a0, 0, 0
  k1:k, k2:k xscanmap 0, posgain, velgain, int(abs((rnd(node))))
  k3:k, k4:k xscanmap 0, posgain, velgain, int(abs((rnd(node))))
  k5:k, k6:k xscanmap 0, posgain, velgain, int(abs((rnd(node))))
  k7:k, k8:k xscanmap 0, posgain, velgain, int(abs((rnd(node))))
  k9:k, k10:k xscanmap 0, posgain, velgain, int(abs((rnd(node))))
  k11:k, k12:k xscanmap 0, posgain, velgain, int(abs((rnd(node))))
  k13:k, k14:k xscanmap 0, posgain, velgain, int(abs((rnd(node))))
  k15:k, k16:k xscanmap 0, posgain, velgain, int(abs((rnd(node))))

  a1:a = poscil3:a(amp, rnd(frq) + k1)
  a2:a = poscil3:a(amp, rnd(frq) + k2)
  a3:a = poscil3:a(amp, rnd(frq) + k3)
  a4:a = poscil3:a(amp, rnd(frq) + k4)
  a5:a = poscil3:a(amp, rnd(frq) + k5)
  a6:a = poscil3:a(amp, rnd(frq) + k6)
  a7:a = poscil3:a(amp, rnd(frq) + k7)
  a8:a = poscil3:a(amp, rnd(frq) + k8)
  a9:a = poscil3:a(amp, rnd(frq) + k9)
  a10:a = poscil3:a(amp, rnd(frq) + k10)
  a11:a = poscil3:a(amp, rnd(frq) + k11)
  a12:a = poscil3:a(amp, rnd(frq) + k12)
  a13:a = poscil3:a(amp, rnd(frq) + k13)
  a14:a = poscil3:a(amp, rnd(frq) + k14)
  a15:a = poscil3:a(amp, rnd(frq) + k15)
  a16:a = poscil3:a(amp, rnd(frq) + k16)

  aL:a = sum:a(a1, a3, a5, a7, a9, a11, a13, a15)
  aR:a = sum:a(a2, a4, a6, a8, a10, a12, a14, a16)

  env:k = adsr:k(0.3, 0.1, 0.8, 0.3)
  outs (aL * env) * 0.6, (aR * env) * 0.6

endin
</CsInstruments>
<CsScore>
//ins strt dur amp frq scanrate pgain vgain inode
i 1   0    3   .1  500 .1       200   800   27
i 1   +    .   .1  500 .1       300   900   27
i 1   +    .   .1  500 .1       400   1000  27
i 1   +    .   .1  500 .1       500   2100  27
s
//ins strt dur amp frq  scanrate pgain vgain inode
i 1   0    3   .1  1500 .21      500   1100  47
i 1   +    .   .1  500  .31      1500  1800  47
i 1   +    .   .1  1000 .41      2500  2800  47
i 1   +    .   .1  200  .51      4500  4800  47
s
//ins strt dur amp frq  scanrate pgain vgain inode
i 1   0    2   .1  4500 .1       1800  1800  97
i 1   +    .   .1  4500 .1       1800  1800  97
i 1   +    .   .1  4500 .1       1800  1800  97
i 1   +    .   .1  4500 .1       1800  1800  97
s
//ins strt dur amp frq scanrate pgain vgain inode
i 1   0    3   .1  500 .01      200   800   27
i 1   +    .   .1  500 .01      200   800   27
i 1   +    .   .1  500 .01      200   800   27
//  ins strt dur amp frq   scanrate   pgain  vgain  inode
//  ins strt dur amp frq   scanrate   pgain  vgain  inode
//  ins strt dur  amp    frq   scanrate   pgain  vgain  inode
//  ins strt dur amp frq  scanrate   pgain  vgain  inode
//  ins strt dur amp frq  scanrate   pgain  vgain  inode
//  ins strt dur amp frq   scanrate   pgain  vgain  inode
//  ins strt dur amp frq   scanrate   pgain  vgain  inode
//  ins strt dur  amp    frq   scanrate   pgain  vgain  inode
</CsScore>
</CsoundSynthesizer>

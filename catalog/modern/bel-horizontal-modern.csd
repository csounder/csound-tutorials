<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bel-horizontal-modern.csd: Horizontal Composing
// Ludo Smissaert. From The Csound Catalog: Dr.B's Bela Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // Sine
Tab3@global:i = ftgen(3, 0, 513, 7, 0, 56, 1, 200, .8, 256, 0)  // env
Tab101@global:i = ftgen(101, 0, 32, -2, 12, .02, 12, .01, 12, 0, 8, 0, 8, .1, 8, .25, 4, 0, 16, .02, 16, 0, 16, 0, 16, 0, 16, .02, 16, 0, 16, .05, 16, 0, -1, -1)
Tab102@global:i = ftgen(102, 0, 32, -2, 7.01, 9.01, 6.06, 7.06, 8.11, 8.06, 9.06)  // pitches
Tab103@global:i = ftgen(103, 0, 32, -2, 10, 3, 11, 3, 4)  // fm indexes
Tab104@global:i = ftgen(104, 0, 32, -2, 1.7, .5, 1.7, .5, .5)  // relative amps
Tab105@global:i = ftgen(105, 0, 32, -2, .5, .2, .5, .6, -1)  // pan pos

// Horizontal Csound Composing (HCC), coded by Ludikidee (Ludo Smissaert), 4 oct 2003
// based on Drummach by Hans Mikelson, version 1.01 with macros; the macros are written out here

instr 1

  dur_ind:i = 0.
  rst_ind:i = 1.
  pch_ind:i = 0
  ndx_ind:i = 0
  amp_ind:i = 0
  pan_ind:i = 0

synth:

  dur:i = table:i(dur_ind, p4)
  dur0:i = table:i(dur_ind + 2, p4)
  rst:i = table:i(rst_ind, p4)
  rst0:i = table:i(rst_ind + 2, p4)
  pch:i = table:i(pch_ind, p5)
  pch0:i = table:i(pch_ind + 1, p5)
  ndx:i = table:i(ndx_ind, p6)
  ndx0:i = table:i(ndx_ind + 1, p6)
  amp:i = table:i(amp_ind, p7)
  amp0:i = table:i(amp_ind + 1, p7)
  ipan:i = table:i(pan_ind, p8)
  pan0:i = table:i(pan_ind + 1, p8)

  env:k = oscil1(0, amp * 25000, (1 / dur), 3)  // oscil1!!!
  sig1:a = foscil(env, cpspch(pch), 0.0125, 0.6, ndx, 1)
  sig2:a = foscil(env, cpspch(pch) * 0.99, 0.0125, 0.6, ndx, 1)
  sig3:a = foscil(env, cpspch(pch) * 1.01, 0.0125, 0.6, ndx, 1)

  sig:a = (sig1 + sig2 + sig3) / 3

  timout 0, (1 / dur + rst), output

  dur_ind = (dur0 == -1 ? 0 : dur_ind + 2)
  rst_ind = (rst0 == -1 ? 1 : rst_ind + 2)
  pch_ind = (pch0 == 0 ? 0 : pch_ind + 1)
  ndx_ind = (ndx0 == 0 ? 0 : ndx_ind + 1)
  amp_ind = (amp0 == 0 ? 0 : amp_ind + 1)
  pan_ind = (pan0 == 0 ? 0 : pan_ind + 1)
  reinit synth
output:
  outs (sig * (1 - ipan)) / 32768, (sig * ipan) / 32768
endin
</CsInstruments>
<CsScore>
// note rest note rest note rest
// p1 p2 p3 p4 p5 p6 p7 p8
//i s d  dur pch indx iamp pan
i 1 0 20 101 102 103  104  105
e
</CsScore>
</CsoundSynthesizer>

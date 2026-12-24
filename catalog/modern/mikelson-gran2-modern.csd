<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-gran2-modern.csd: Grains That Come Together
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 1024, 7, 0, 224, 1, 800, 0)
Tab3@global:i = ftgen(3, 0, 8192, 7, 1, 8192, -1)
Tab4@global:i = ftgen(4, 0, 1024, 7, 0, 512, 1, 512, 0)
Tab5@global:i = ftgen(5, 0, 1024, 10, 1, .3, .1, 0, .2, .02, 0, .1, .04)
Tab6@global:i = ftgen(6, 0, 1024, 10, 1, 0, .5, 0, .33, 0, .25, 0, .2, 0, .167)
Tab7@global:i = ftgen(7, 0, 1024, 10, 1, .5, .333, .24, .2, .1667, .14286, .1111, .1, .09091, .08333)
Tab10@global:i = ftgen(10, 0, 1024, -7, .21, 512, .01, 512, .001)
Tab11@global:i = ftgen(11, 0, 1024, -7, .31, 512, .01, 512, .001)
Tab12@global:i = ftgen(12, 0, 1024, -7, .21, 512, .01, 512, .001)
Tab20@global:i = ftgen(20, 0, 1024, -7, 8, 512, .99, 512, 1.00)
Tab21@global:i = ftgen(21, 0, 1024, -7, .125, 512, 1.01, 512, 1.00)
Tab22@global:i = ftgen(22, 0, 1024, -7, .5, 512, 1.02, 512, 1.00)

// granular synthesis v. 2
instr 2
  dur:i = p3
  iamp:i = p4
  fqc:i = cpspch(p5)
  grtab:i = p6
  wintab:i = p7
  frngtab:i = p8
  dens:i = p9
  fade:i = p10
  bndtab:i = p11
  gdur:i = 0.2
  kamp:k = linseg:k(0, fade, 1, dur - 2 * fade, 1, fade, 0)
  bend:k = oscil:k(1, 1 / dur, bndtab)
  frng:k = oscil:k(1, 1 / dur, frngtab)
  // amp  fqc         dense  ampoff pitchoff    grdur  grtable wintable  maxgrdur
  outl:a = grain(p4, fqc * bend, dens, 100, fqc * frng, gdur, grtab, wintab, 5)
  outr:a = grain(p4, fqc * bend, dens, 100, fqc * frng, gdur, grtab, wintab, 5)
  outs (outl * kamp) / 32768, (outr * kamp) / 32768
endin
</CsInstruments>
<CsScore>
// SCORE
// FREQUENCY RANGE TABLE
// PITCH BEND TABLE
//  Start Dur Amp  Freq  GrTab WinTab FqcRng Dens Fade PBend
i 2 0.0   6.4 1500 6.00  7     4      10     100  .01  20
i 2 0.0   6.4 1500 8.00  7     4      11     100  .01  21
i 2 0.0   6.4 1500 10.00 7     4      12     100  .01  22
i 2 0.0   6.4 1500 6.07  7     4      10     100  .01  20
i 2 0.0   6.4 1500 8.07  7     4      11     100  .01  21
e
i 2 0.0 6.4 1500 10.07 7 4 12 100 .01 22
</CsScore>
</CsoundSynthesizer>

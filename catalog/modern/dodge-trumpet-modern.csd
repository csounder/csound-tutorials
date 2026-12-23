<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-trumpet-modern.csd: FM Trumpet with All the Details
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 129, 9, .35, 1, 0)
Tab3@global:i = ftgen(3, 0, 129, 9, .4, 1, 0)
Tab4@global:i = ftgen(4, 0, 129, 9, .25, 1, 0)
Tab5@global:i = ftgen(5, 0, 129, 9, .3875, 1.4142, 0)

instr 1
  randev:i = 0.007
  freqrand:i = 125
  vibatt:i = 0.6
  vibdec:i = 0.2
  vibwth:i = 0.007
  vibrate:i = 7
  portdev:i = 0.03
  portatt:i = 0.06
  portdec:i = 0.01
  ampfac:i = 0.833
  ifund:i = cpspch(p4)
  afrmfac:i = 1 - ampfac
  imax:i = 2.66
  ratio:i = 1.8 / imax
  freqfrm:i = int(1500 / ifund + 0.5) * ifund
  freqmod:i = ifund
  fundatt:i = 0.03
  funddec:i = 0.15
  frmatt:i = 0.03
  frmdec:i = 0.3
  modatt:i = 0.03
  moddec:i = 0.01

  kphs:k = linen:k(vibwth, vibatt, p3, vibdec)
  vfac:k = tablei:k(kphs, 4, 1)
  vibgate:k = vfac * vibwth
  kport:k = envlpx:k(portdev, portatt, p3, portdec, 5, 1, 0.01)
  krand:k = randi:k(randev, freqrand, -1)
  osc:k = oscil:k(vibgate, vibrate, 1)
  vib:k = (krand + 1) * (osc + 1) * (kport + 1)

  gatemod:k = envlpx:k(imax * freqmod, modatt, p3, moddec, 3, 1.2, 0.01, 0.2)
  gatefd:k = envlpx:k(ampfac, fundatt, p3, funddec, 2, 1, 0.01)
  gatefrm:k = envlpx:k(afrmfac, frmatt, p3, frmdec, 2, 1, 0.01)
  mod:a = oscili:a(gatemod, freqmod * vib, 1)
  afund:a = oscili:a(gatefd, ifund * vib + mod, 1)
  frm:a = oscili:a(gatefrm, freqfrm * vib + mod * ratio, 1)
  outall (afund + frm) * p5
endin
</CsInstruments>
<CsScore>
i 1 1    4   8.00  .61
i 1 6    .25 8.00  .153
i 1 6.25 .   8.02  .183
i 1 6.50 .   8.04  .214
i 1 6.75 .   8.05  .244
i 1 7    .   8.07  .275
i 1 7.25 .   8.09  .305
i 1 7.50 .   8.10  .336
i 1 7.75 .   9.00  .366
i 1 8    .   9.02  .397
i 1 8.25 .   9.03  .427
i 1 8.5  .   9.05  .458
i 1 8.75 .   9.07  .488
i 1 9    .   9.08  .519
i 1 9.25 .   9.10  .549
i 1 9.5  4.5 10.00 .58

e
</CsScore>
</CsoundSynthesizer>

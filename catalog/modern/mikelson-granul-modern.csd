<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-granul-modern.csd: Four Clouds of Grains
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 1024, 7, 0, 224, 1, 800, 0)
Tab3@global:i = ftgen(3, 0, 8192, 7, 1, 8192, -1)
Tab5@global:i = ftgen(5, 0, 1024, 10, 1, .3, .1, 0, .2, .02, 0, .1, .04)
Tab6@global:i = ftgen(6, 0, 1024, 10, 1, 0, .5, 0, .33, 0, .25, 0, .2, 0, .167)
Tab7@global:i = ftgen(7, 0, 1024, 10, 1, 0, .2, .2, .03, .12, .22, .11, .022, .0101, .0167)
Tab4@global:i = ftgen(4, 0, 1024, 8, 0, 512, 1, 512, 0)

// your basic granular synthesis
instr 1

  dur:i = p3
  iamp:i = p4
  fqc:i = cpspch(p5)
  grtab:i = p6
  wintab:i = p7
  frng:i = p8
  dens:i = p9
  fade:i = p10
  gdur:i = 0.2

  kamp:k = linseg:k(0, fade, 1, dur - 2 * fade, 1, fade, 0)

  // amp  fqc   dense  ampoff pitchoff    grdur  grtable   wintable  maxgrdur
  outl:a = grain(p4, fqc, dens, 100, fqc * frng, gdur, grtab, wintab, 5)
  outr:a = grain(p4, fqc, dens, 100, fqc * frng, gdur, grtab, wintab, 5)

  outs (outl * kamp) / 32768, (outr * kamp) / 32768

endin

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

  // amp  fqc         dense  ampoff pitchoff    grdur  grtable   wintable  maxgrdur
  outl:a = grain(p4, fqc * bend, dens, 100, fqc * frng, gdur, grtab, wintab, 5)
  outr:a = grain(p4, fqc * bend, dens, 100, fqc * frng, gdur, grtab, wintab, 5)

  outs (outl * kamp) / 32768, (outr * kamp) / 32768

endin

// your basic granular synthesis
instr 3

  dur:i = p3
  iamp:i = p4
  fqc:i = cpspch(p5)
  grtab:i = p6
  wintab:i = p7
  frng:i = p8
  dens:i = p9
  fade:i = p10
  gdur:i = p11

  kamp:k = linseg:k(0, fade, 1, dur - 2 * fade, 1, fade, 0)

  // amp  fqc   dense  ampoff pitchoff    grdur  grtable   wintable  maxgrdur
  outl:a = grain(p4, fqc, dens, 100, fqc * frng, gdur, grtab, wintab, 5)
  outr:a = grain(p4, fqc, dens, 100, fqc * frng, gdur, grtab, wintab, 5)

  outs (outl * kamp) / 32768, (outr * kamp) / 32768

endin

// basic granular sampler synthesis
instr 4

  dur:i = p3
  iamp:i = p4
  fqc:i = p5
  grtab:i = p6
  wintab:i = p7
  frng:i = p8
  dens:i = p9
  fade:i = p10
  gdur:i = p11
  amprng:i = p12

  kamp:k = linseg:k(0, fade, 1, dur - 2 * fade, 1, fade, 0)

  // amp  fqc   dense  ampoff       pitchoff    grdur  grtable   wintable  maxgrdur
  outl:a = grain(p4, fqc, dens, 100 * amprng, fqc * frng, gdur, grtab, wintab, 5)
  outr:a = grain(p4, fqc, dens, 100 * amprng, fqc * frng, gdur, grtab, wintab, 5)

  outs (outl * kamp) / 32768, (outr * kamp) / 32768

endin
</CsInstruments>
<CsScore>
// f1 0 65536 1 "hahaha.aif" 0 4 0

//  Start Dur Amp  Freq GrTab WinTab FqcRng Dens Fade
i 1 0.0   6.0 1400 9.00 7     4      .080   200  1.5
i 1 4.0   4.0 1000 8.07 7     4      .150   200  2.5
i 1 7.0   6.0 1700 9.05 7     4      .250   100  2.5
</CsScore>
</CsoundSynthesizer>

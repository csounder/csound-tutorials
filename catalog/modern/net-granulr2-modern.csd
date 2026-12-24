<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-granulr2-modern.csd: Basic Granular Synthesis
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 1024, 7, 0, 224, 1, 800, 0)
Tab3@global:i = ftgen(3, 0, 8192, 7, 1, 8192, -1)
Tab4@global:i = ftgen(4, 0, 1024, 7, 0, 512, 1, 512, 0)
Tab5@global:i = ftgen(5, 0, 1024, 10, 1, .3, .1, 0, .2, .02, 0, .1, .04)
Tab6@global:i = ftgen(6, 0, 1024, 10, 1, 0, .5, 0, .33, 0, .25, 0, .2, 0, .167)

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

  // amp fqc  dense  ampoff pitchoff   grdur  grtable   wintable  maxgrdur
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

  // amp fqc    dense  ampoff pitchoff    grdur grtable wintable maxgrdur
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

  // amp fqc  dense  ampoff pitchoff   grdur  grtable   wintable  maxgrdur
  outl:a = grain(p4, fqc, dens, 100, fqc * frng, gdur, grtab, wintab, 5)
  outr:a = grain(p4, fqc, dens, 100, fqc * frng, gdur, grtab, wintab, 5)

  outs (outl * kamp) / 32768, (outr * kamp) / 32768

endin
</CsInstruments>
<CsScore>
// f1 0 65536 1 "hahaha.aif" 0 4 0

// a0 14 50

//  Start Dur  Amp  Freq  GrTab WinTab FqcRng Dens Fade
i 1 0.0   6.5  700  9.00  5     4      .210   200  1.8
i 1 3.2   3.5  800  7.08  .     4      .042   100  0.8
i 1 5.1   5.2  600  7.10  .     4      .032   100  0.9
i 1 7.2   6.6  900  8.03  .     4      .021   150  1.6
i 1 21.3  4.5  1000 9.00  .     4      .031   150  1.2
i 1 26.5  13.5 1100 6.09  .     4      .121   150  1.5
i 1 30.7  9.3  900  8.05  .     4      .014   150  2.5
i 1 34.2  8.8  700  10.02 .     4      .14    150  1.6

//  Start Dur  Amp  Freq  GrTab WinTab FqcRng Dens Fade
i 1 8.0   6.7  700  8.02  6     4      .140   200  1.8
i 1 10.2  5.5  800  9.08  .     4      .010   100  0.8
i 1 12.1  5.2  600  7.11  .     4      .112   100  0.9
i 1 15.2  6.6  900  8.02  .     4      .21    150  1.6
i 1 22.3  8.5  1000 9.02  .     4      .031   150  1.2
i 1 30.5  8.5  1100 10.01 .     4      .121   150  1.5
i 1 31.7  12.3 900  8.05  .     4      .014   150  2.5
i 1 36.2  3.8  700  9.02  .     4      .34    150  1.6
</CsScore>
</CsoundSynthesizer>

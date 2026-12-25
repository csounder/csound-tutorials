<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smd-gaussian-grains-modern.csd: Grains with Gaussian Lives
// Victor Lazzarini. From The Csound Catalog: Spectral Music Design, by Victor Lazzarini. Modern (Csound 7) style.
// From the book Spectral Music Design by Victor Lazzarini (Oxford University Press): https://find.library.upenn.edu/catalog/9978022934003681

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1999                      // the end
  event_i "e", 0, 45
endin

instr 1
  igs:i = gauss(p4, p5)         // start time
  igd:i = gauss(p6, p7)         // duration
  iga:i = gauss(p8, p9) * 0dbfs // amp
  icf:i = abs(gauss(p10, p11))  // centre freq
  ibw:i = abs(gauss(p12, p13))  // bandwidth
  ist:i = gauss(p14, p15) + p18 // start pos
  ifn:i = p16                   // envelope table
  ifw:i = p17                   // wave table

  ai:a = line:a(0, p3, ftlen(ifn))
  ae:a = table:a(ai, ifn)
  aph:a = phasor:a(sr / (ftlen(ifw)))
  as:a = tablei:a(aph, ifw, 1, ist, 1)
  as = butterbp(butterbp(as, icf, ibw), icf, ibw)
  outall ae * as * iga

  ist = ist > 1 ? ist - 1 : (ist < 0 ? ist + 1 : ist)
  if times() < p19 then
  schedule(p1, igs, igd, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, ist, p19)
  endif
endin

seed (0)                        // seed from system clock
gsm:i = 0.02                    // start mu
gsd:i = 0.01                    // start sigma
ism:i = 0.002                   // pos mu
ist = 0.001                     // pos sigma
gdm:i = 0.25                    // dur mu
gdd:i = 0.05                    // dur sigma
gam:i = 0.7                     // amp mu
gad:i = 0.05                    // amp sigma
gfm:i = 1500                    // cf mu
gfd:i = 3000                    // cf sigma
gbm:i = 500                     // bw mu
gbd:i = 250                     // bw sigma

// env table and total duration
ifw = ftgen(0, 0, 0, 1, "fox.wav", 0, 0, 0, 1)
ifn = ftgen(0, 0, 1024, 20, 3, 1)
dur:i = 24

schedule(1, 0, gdm, gsm, gsd, gdm, gdd, gam, gad, gfm, gfd, gbm, gbd, ism, ist, ifn, ifw, 0, dur)

instr 2

  ifn:i = p4
  ifw:i = p5
  p3 = ftlen(ifw) * sr
  ai:a = line:a(0, p3, ftlen(ifn))
  ae:a = table:a(ai, ifn)
  aph:a = phasor:a(sr / (ftlen(ifw)))
  as:a = tablei:a(aph, ifw, 1, 0, 1)
  outall as * 0dbfs
endin

// schedule(2,0,0,ifn,ifw)
</CsInstruments>
<CsScore>
i 1999 0 45  // stops after 45 seconds
</CsScore>
</CsoundSynthesizer>

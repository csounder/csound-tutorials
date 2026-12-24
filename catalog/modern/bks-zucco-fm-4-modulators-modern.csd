<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-fm-4-modulators-modern.csd: FM with Four Modulators
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab2@global:i = ftgen(2, 0, 129, -7, 0, 128, 1)

// Esempio Cap.7.4_FMsynth4Mod(nogui)

instr 1

  amp:i = p4
  freq:i = p5

  freqmod1:k = p6
  freqmod2:k = p7
  freqmod3:k = p8
  freqmod4:k = p9

  // indice di modulazione con inviluppo

  rise:i = 0.2
  dec:i = 0.5
  dur:i = p3 - dec

  ifn:i = 2
  atdec:i = 0.01

  envindx1:k = envlpx:k(0.6, rise, dur, dec, ifn, p10, atdec)
  envindx2:k = envlpx:k(0.6, rise, dur, dec, ifn, p11, atdec)
  envindx3:k = envlpx:k(0.6, rise, dur, dec, ifn, p12, atdec)
  envindx4:k = envlpx:k(0.6, rise, dur, dec, ifn, p13, atdec)

  index:k = p14

  cps:i = freq  // frequenza osc portante

  fm1:a = foscili(amp, 1, cps, cps * freqmod1, index * envindx1, 1)
  fm2:a = foscili(amp, 1, cps, cps * freqmod2, index * envindx2, 1)
  fm3:a = foscili(amp, 1, cps, cps * freqmod3, index * envindx3, 1)
  fm4:a = foscili(amp, 1, cps, cps * freqmod4, index * envindx4, 1)

  aout:a = sum:a(fm1, fm2, fm3, fm4)

  aclip:a = clip(aout, 2, 0.8)

  outs aclip, aclip

endin
</CsInstruments>
<CsScore>
// a linear rising envelope

i 1 0 1.2 .6 80 .1 2 3 4 1.1 .2 2.3 .4 1
s
i 1 0 1.3 .6 180 1 .2 3 4 1.1 .2 2.3 .4 2
s
i 1 0 1.4 .6 280 1 2 .3 4 1.1 .2 2.3 .4 3
s
i 1 0 1.5 .6 380 1 2 3 .4 1.1 .2 2.3 .4 4
s
i 1 0 2 .6 480 1 2 .3 4 1.1 .2 2.3 .4 5
s
i 1 0 4 .6 580 1 .2 3 4 1.1 .2 2.3 .4 6
s
</CsScore>
</CsoundSynthesizer>

<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-fm105-modern.csd: FM 105: A Stack of Four
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// FM instrument 5
// one carrier and a four modulator stack
// five independent envelope generators
// four independent modulation index

instr 5

  dur:i = p3

  icaramp:i = ampdbfs(p4)
  carfreq:i = p5

  mod1freq:i = p6
  mod2freq:i = p7
  mod3freq:i = p8
  mod4freq:i = p9

  ndex1:i = p10
  ndex2:i = p11
  ndex3:i = p12
  ndex4:i = p13

  mod1index:i = mod1freq * ndex1
  mod2index:i = mod2freq * ndex2
  mod3index:i = mod3freq * ndex3
  mod4index:i = mod4freq * ndex4

  carrise:i = p14
  cardec:i = p15

  mod1rise:i = p16
  mod1dec:i = p17
  mod2rise:i = p18
  mod2dec:i = p19
  mod3rise:i = p20
  mod3dec:i = p21
  mod4rise:i = p22
  mod4dec:i = p23

  mod4amp:k = linen:k(mod4index, mod4rise, dur, mod4dec)
  mod4sig:a = oscil:a(mod4amp, mod4freq, 1)

  mod3amp:k = linen:k(mod3index, mod3rise, dur, mod3dec)
  mod3sig:a = oscil:a(mod3amp, mod3freq + mod4sig, 1)

  mod2amp:k = linen:k(mod2index, mod2rise, dur, mod2dec)
  mod2sig:a = oscil:a(mod2amp, mod2freq + mod3sig, 1)

  mod1amp:k = linen:k(mod1index, mod1rise, dur, mod1dec)
  mod1sig:a = oscil:a(mod1amp, mod1freq + mod2sig, 1)

  kcaramp:k = linen:k(icaramp, carrise, dur, cardec)
  carsig:a = oscil:a(kcaramp, carfreq + mod1sig, 1)

  outall carsig

endin
</CsInstruments>
<CsScore>
// Fm instrument 5
// One Carrier and a Four Modulator Stack
// Five Independent Envelope Generators
// Four Independent Modulation Index

// idur = p3

// icaramp = ampdb(p4)
// icarfreq = p5

// imod1freq = p6
// imod2freq = p7
// imod3freq = p8
// imod4freq = p9

// index1 = p10
// index2 = p11
// index3 = p12
// index4 = p13

// icarrise = p14
// icardec = p15

// imod1rise = p16
// imod1dec = p17
// imod2rise = p18
// imod2dec = p19
// imod3rise = p20
// imod3dec = p21
// imod4rise = p22
// imod4dec = p23

i 5 0 .5 -1.4 100 102 97 1327 1486 4 1 4 6 .001 .002 .25 .05 .01 .09 .024 .06 .02 .1
i 5 + .  -1.4 >   >   >  >    >    > > > > >    >    >   >   .01 .09 .024 .06 .02 .1
i 5 + .  -1.4 50  51  47 1876 196  8 4 1 1 .1   2    5   3   .01 .09 .024 .06 .02 .1
s
i 5 0 10 -1.4 100 100 200 300 400 4 3 2 1 .1 2 3 5 8 10 12 6 14 6
e
</CsScore>
</CsoundSynthesizer>

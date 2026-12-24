<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-nails-modern.csd: Nails
// Patrick Montgomery. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, 0, .333, 0, .2, 0, .142, 0, .111, 0, .09, 0, .076, 0, .066, 0)
Tab3@global:i = ftgen(3, 0, 1024, 10, 1)
Tab4@global:i = ftgen(4, 0, 4096, 20, 2, 1)
Tab5@global:i = ftgen(5, 0, 4096, 10, 1, .333, .2)
Tab6@global:i = ftgen(6, 0, 256, 7, 1, 256, -1)
Tab7@global:i = ftgen(7, 0, 1024, 7, 1, 1024, 1)

grvb1@global:a init 0
grvb2@global:a init 0
grvb3@global:a init 0
grvb4@global:a init 0
gdist@global:a init 0
gdistb@global:a init 0
gdist2@global:a init 0

// saw ping

instr 1
  amp:i = p4
  freq:i = p5
  ffreq:i = p6
  ibw:i = p7
  fdstart:i = p8
  fdend:i = p9
  kpan:k = line:k(1, p3, 0)
  fdepth:k = expon:k(fdstart, p3, fdend)
  filtmod:k = oscil:k(fdepth, ffreq, 2)
  buzz1:a = buzz(amp / 4, freq, 100, 1)
  buzz2:a = buzz(amp / 4, freq, 10, 1)
  buzz3:a = buzz(amp / 4, freq / 0.99, 100, 1)
  buzz4:a = buzz(amp / 4, freq / 0.99, 10, 1)
  mix:a = buzz1 + buzz2 + buzz3 + buzz4
  filt1:a = butterlp(mix, filtmod, ibw)
  outs (filt1 * kpan) / 32768, (filt1 * (1 - kpan)) / 32768
  grvb@global:a = filt1 * 0.1
endin

// bass left

instr 2

  iamp:i = p4
  freq:i = p5
  pndpth:i = p6
  pnmod:i = p7
  stfreq:i = p8
  enfreq:i = p9
  ibw:i = p10
  kamp:k = linen:k(iamp, p3 * 0.035, p3, p3 * 0.04)
  kpn:k = oscil:k(pndpth, pnmod, 1)
  filtmod:k = line:k(stfreq, p3, enfreq)
  buzz1:a = buzz(kamp / 4, freq, 100, 1)
  buzz2:a = buzz(kamp / 4, freq, 10, 1)
  buzz3:a = buzz(kamp / 4, freq / 0.99, 100, 1)
  buzz4:a = buzz(kamp / 4, freq / 0.99, 10, 1)
  mix:a = buzz1 + buzz2 + buzz3 + buzz4
  filt:a = butterlp(mix, filtmod, ibw)
  outs filt / 32768, (filt * 0) / 32768
  // garvb  =  garvb+(afilt*.20)
  gdist = gdist + (filt * 0.25)
endin

// bass right

instr 3

  iamp:i = p4
  freq:i = p5
  pndpth:i = p6
  pnmod:i = p7
  stfreq:i = p8
  enfreq:i = p9
  ibw:i = p10
  kamp:k = linen:k(iamp, p3 * 0.035, p3, p3 * 0.04)
  kpn:k = oscil:k(pndpth, pnmod, 1)
  filtmod:k = line:k(stfreq, p3, enfreq)
  buzz1:a = buzz(kamp / 4, freq, 100, 1)
  buzz2:a = buzz(kamp / 4, freq, 10, 1)
  buzz3:a = buzz(kamp / 4, freq / 0.99, 100, 1)
  buzz4:a = buzz(kamp / 4, freq / 0.99, 10, 1)
  mix:a = buzz1 + buzz2 + buzz3 + buzz4
  filt:a = butterlp(mix, filtmod, ibw)
  outs (filt * 0) / 32768, filt / 32768
  // garvb  =   garvb+(afilt*.20)
endin

// noise instr 1

instr 4
  iamp:i = p4
  freq:i = p5
  left:i = p6
  right:i = p7
  ibw:i = p8
  kamp:k = linen:k(iamp, p3 * 0.035, p3, p3 * 0.04)
  anoise:a = randh:a(iamp, freq)
  kfmod:k = line:k(1000, p3, 100)
  filt:a = butterlp(anoise, kfmod)
  outs (filt * left) / 32768, (filt * right) / 32768
endin

// sweeper

instr 5
  amp:i = p4
  freq:i = p5
  fstart:i = p6
  fend:i = p7
  ibw:i = p8
  kpan:k = line:k(1, p3, 0)
  kfmod:k = line:k(fstart, p3, fend)
  buzz1:a = buzz(amp, freq, 10, 2)
  buzz2:a = buzz(amp, freq / 0.99, 10, 2)
  mix:a = buzz1 + buzz2
  filt1:a = butterlp(mix, kfmod, ibw)
  filt2:a = butterlp(filt1, kfmod, ibw)
  filt3:a = butterlp(filt2, kfmod, ibw)
  outs (filt3 * (1 - kpan)) / 32768, (filt3 * kpan) / 32768
  grvb3 = filt3
  grvb4 = filt3
endin

// hi beep 2

instr 6

  iamp:i = p4
  freq:i = p5
  pleft:i = p6
  pright:i = p7
  stfreq:i = p8
  enfreq:i = p9
  ibw:i = p10
  filtmod:k = line:k(stfreq, p3, stfreq)
  kamp:k = linen:k(iamp, p3 * 0.035, p3, p3 * 0.04)
  buzz1:a = oscil:a(iamp / 4, freq, 1)
  buzz2:a = oscil:a(iamp / 4, freq, 1)
  buzz3:a = oscil:a(iamp / 4, freq / 0.99, 1)
  buzz4:a = oscil:a(iamp / 4, freq / 0.99, 1)
  mix:a = buzz1 + buzz2 + buzz3 + buzz4
  filt:a = butterlp(mix, filtmod, ibw)
  outs (filt * pleft) / 32768, (filt * pright) / 32768

  // garvb  =  garvb+(afilt*.20)
endin

// mid synth

instr 7

  iamp:i = p4
  freq:i = p5
  pndpth:i = p6
  pnmod:i = p7
  stfreq:i = p8
  enfreq:i = p9
  ibw:i = p10
  kamp:k = linen:k(iamp, p3 * 0.035, p3, p3 * 0.04)
  kpn:k = oscil:k(pndpth, pnmod, 1)
  filtmod:k = line:k(stfreq, p3, stfreq)
  buzz1:a = buzz(iamp / 4, freq, 100, 1)
  buzz2:a = buzz(iamp / 4, freq, 10, 1)
  buzz3:a = buzz(iamp / 4, freq / 0.99, 100, 1)
  buzz4:a = buzz(iamp / 4, freq / 0.99, 10, 1)
  mix1:a = buzz1 + buzz2 + buzz3 + buzz4

  filt1:a = butterlp(mix1, filtmod, ibw)

  outs (filt1 * 0) / 32768, filt1 / 32768
  // garvb  =  garvb+(afilt*.20)
endin

// knocking noise

instr 8
  iamp:i = p4
  freq:i = p5
  left:i = p6
  right:i = p7
  ibw:i = p8
  fstart:i = p9
  fend:i = p10
  kamp:k = linen:k(iamp, p3 * 0.035, p3, p3 * 0.04)
  osc1:k = oscil:k(freq, 440, 1)
  osc2:k = oscil:k(freq, 10, 1)
  kfmod:k = line:k(fstart, p3, fend)
  noise1:a = randh:a(iamp, osc1)
  noise2:a = randh:a(iamp, osc2)
  filt1:a = reson(noise1, kfmod, ibw)
  filt2:a = reson(noise2, kfmod, ibw)
  mix:a = filt1 + filt2 * 0.2
  outs (mix * left) / 32768, (mix * right) / 32768
endin

// snare

instr 9
  ampenv4:k = linseg:k(0, 0.001, 1, p3 - 0.021, 1, 0.02, 0)
  ptchenv:k = linseg:k(50, 0.01, 400, 0.2, 100, 0.01, 100)
  kfmod:k = line:k(4000, p3, 4000)
  sig:a = pluck(p4, ptchenv, 50, 7, 4, 0.8, 5)
  anoise:a = randh:a(p4, 10000)
  filt:a = butterlp(anoise, kfmod)
  filt2:a = butterlp(sig, 4000, 100)
  aout:a = (((ampenv4 * filt2) * 3) + filt)

  outs aout / 32768, aout / 32768
  gdist = gdist + (aout * 0.25)
endin

// noise kick

instr 10
  amp:i = p4
  freq:i = p5
  left:i = p6
  right:i = p7
  ibw:i = p8
  kfmod:k = line:k(880, p3, 440)
  mod1:k = expon:k(440, 0.05, 55)
  mod2:k = line:k(amp, p3, 10)
  mod3:k = line:k(amp, p3, 100)
  abuzz:a = oscil:a(mod3, 55, 1)
  anoise:a = randh:a(mod2, freq)
  osc:a = oscil:a(mod2, mod1, 1)
  filt:a = butterlp(anoise + (osc * 2) + (abuzz * 7), kfmod)
  outs (filt * left) / 32768, (filt * right) / 32768
  gdist = gdist + (filt * 0.25)
endin

// wow bass

instr 11
  iamp:i = p4
  freq:i = p5
  fstart:i = p6
  fend:i = p7
  ibw:i = p8
  kamp:k = linen:k(iamp, p3 * 0.035, p3, p3 * 0.04)
  filtmod:k = linseg:k(fstart * 0.6, p3 * 0.1, fstart, p3 * 0.9, fend + (fend * 0.2), p3 * 0.1, fend)
  saw1:a = oscil:a(kamp, freq, 6)
  saw2:a = oscil:a(kamp, freq / 0.99, 6)
  filt1:a = reson(saw1, filtmod, ibw)
  filt2:a = reson(saw2, filtmod, ibw)
  mix:a = filt1 + filt2

  outs mix / 32768, (mix * 0) / 32768
  gdist = gdist + (mix * 0.25)
endin

// noise snare 2

instr 12
  amp:i = p4
  freq:i = p5
  left:i = p6
  right:i = p7
  ibw:i = p8
  anoise:a = randh:a(amp, freq)
  kfmod:k = line:k(4000, p3, 2000)
  filt:a = butterlp(anoise, kfmod)
  outs (filt * left) / 32768, (filt * right) / 32768
endin

// grainy-type instrument

instr 13
  iamp:i = p4
  freq:i = p5
  kamp:k = linen:k(iamp, p3 * 0.005, p3, p3 * 0.005)
  trem1:k = oscil:k(880, 8, 1)
  trem2:k = oscil:k(880, 5, 1)
  flut1:a = buzz(kamp, freq, 15, 1)
  flut2:a = buzz(kamp, freq / 0.99, 1, 1)
  filt1:a = butterlp(flut1, trem1, 100)
  filt2:a = butterlp(flut1, trem2, 100)
  filt1b:a = butterlp(flut2, trem1, 100)
  filt2b:a = butterlp(flut2, trem2, 100)
  mix1:a = filt1 + filt1b
  mix2:a = filt2 + filt2b
  filt3:a = butterhp(mix1, 300, 100)
  filt4:a = butterhp(mix2, 300, 100)
  filt5:a = butterhp(filt3, 300, 100)
  filt6:a = butterhp(filt4, 300, 100)
  filt7:a = butterlp(filt5, 1000, 100)
  filt8:a = butterlp(filt6, 1000, 100)
  outs (filt7 * 0.4) / 32768, (filt8 * 0.4) / 32768
  grvb1 = filt7 * 0.25
  grvb2 = filt8 * 0.25
  gdist = gdist + (filt7 * 0.25)
endin

// hi hat

instr 14
  bal:i = p4
  k1:k = expon:k(20000, 0.25, 2500)
  a0:a = expon:a(150, 0.25, 10)
  a1:a = rand:a(a0)
  a3:a = butterlp(a1, k1)
  a4:a = butterlp(a3, k1)
  a5:a = butterhp(a4, 3500)
  a6:a = butterhp(a5, 3500)
  a8:a = linen:a((a6 + a1), 0, p3, 0.05)

  outs a8 / 32768, a8 / 32768
  gdist = gdist + (a8 * 0.25)
endin

// sweeper

instr 15
  amp:i = p4
  freq:i = p5
  fstart:i = p6
  fend:i = p7
  ibw:i = p8
  kpan:k = line:k(1, p3, 0)
  kfmod:k = line:k(fstart, p3, fend)
  buzz1:a = buzz(amp, freq, 10, 2)
  buzz2:a = buzz(amp, freq / 0.99, 10, 2)
  mix:a = buzz1 + buzz2
  filt1:a = butterlp(mix, kfmod, ibw)
  filt2:a = butterlp(filt1, kfmod, ibw)
  filt3:a = butterlp(filt2, kfmod, ibw)
  outs filt3 / 32768, filt3 / 32768

endin

// rising noise
instr 16
  amp:i = p4
  open:i = p5  // .1 closed /1 open
  ffreq:i = p6
  left:i = p7
  right:i = p8
  ramp:k = expon:k(amp, p5, 10)
  hihat:a = rand:a(ramp)
  filt1:a = reson(hihat, ffreq, 100)
  filt2:a = butterlp(filt1, ffreq, 100)
  filt3:a = butterlp(filt2, ffreq, 100)
  outs (filt3 * left) / 32768, (filt3 * right) / 32768
  gdist = gdist + (filt3 * 0.25)
endin

// end hiss

instr 17
  amp:i = p4
  open:i = p5  // .1 closed /1 open
  ffreq:i = p6
  left:i = p7
  right:i = p8
  ramp:k = expon:k(amp, p5, 10)
  hihat:a = rand:a(ramp)
  filt1:a = butterlp(hihat, ffreq, 100)
  outs (filt1 * left) / 32768, (filt1 * right) / 32768
  gdist = gdist + (filt1 * 0.25)
endin

instr 18
  iamp:i = p4
  freq:i = p5
  kamp:k = linseg:k(iamp * 0.01, p3 * 0.005, iamp, p3 * 0.85, 0)

  filtmod:k = line:k(880, p3, 1000)
  pluck1:a = pluck(kamp, freq, freq, 0, 1)
  pluck2:a = pluck(kamp, freq / 0.99, freq / 0.99, 0, 1)
  filt1:a = reson(pluck1, filtmod, 100)
  filt2:a = reson(pluck2, filtmod, 100)
  outs filt1 / 32768, filt2 / 32768

endin

// end noise1

instr 19
  amp:k = expon:k(10, p3, 3000)
  noise1:a = randh:a(amp, 5000)
  noise2:a = randh:a(amp, 5000 / 0.99)
  outs noise1 / 32768, noise2 / 32768
  gdist = gdist + (noise1 * 0.25)
endin

// end noise2

instr 23
  amp:k = expon:k(10, p3, 1000)
  noise1:a = randh:a(amp, 5000)
  noise2:a = randh:a(amp, 5000 / 0.99)
  outs noise1 / 32768, noise2 / 32768
  gdist = gdist + (noise1 * 0.25)
endin

// end noise3

instr 24
  amp:k = expon:k(1000, p3, 8000)
  noise1:a = randh:a(amp, 5000)
  noise2:a = randh:a(amp, 5000 / 0.99)
  outs noise1 / 32768, noise2 / 32768
  gdist = gdist + (noise1 * 0.25)
endin

// hi beep 2

instr 21

  amp:i = p4
  freq:i = cpspch(p5)
  freqmod:i = p6
  ibw:i = p7
  harm:i = p8
  buzz1:a = buzz(amp, freq, harm, 1)
  buzz2:a = buzz(amp, freq / 0.99, harm, 1)
  filt1:a = butterbp(buzz1, freqmod, ibw)
  filt2:a = butterbp(buzz2, freqmod, ibw)
  outs (filt1 * 7) / 32768, (filt1 * 0) / 32768
  gdist = gdist + (filt1 * 0.25)
  grvb3 = filt1
  grvb4 = filt1
endin

// kamp  linen  iamp, p3*.035, p3, p3*.6
// garvb3  = (afilt*.1)
// garvb4  = (afilt*.1)
// abuzz3  buzz iamp / 4 , ifreq / .99,iharm, 1

// hi beep 2

instr 22

  amp:i = p4
  freq:i = cpspch(p5)
  freqmod:i = p6
  ibw:i = p7
  harm:i = p8
  buzz1:a = buzz(amp, freq, harm, 1)
  buzz2:a = buzz(amp, freq / 0.99, harm, 1)
  filt1:a = butterbp(buzz1, freqmod, ibw)
  filt2:a = butterbp(buzz2, freqmod, ibw)
  outs (filt1 * 0) / 32768, (filt1 * 4) / 32768
  gdist = gdist + (filt1 * 0.25)
  // garvb3  = (afilt*.1)
  // garvb4  = (afilt*.1
endin

// kamp  linen  iamp, p3*.035, p3, p3*.6
// garvb3  = (afilt*.1)
// garvb4  = (afilt*.1)
// abuzz3  buzz iamp / 4 , ifreq / .99,iharm, 1
// reverb

instr 98
  rvbtim:i = p4
  rvb1:a = reverb2(grvb1, rvbtim, 1)
  rvb2:a = reverb2(grvb2, rvbtim, 0.9)
  outs rvb1 / 32768, rvb2 / 32768
  grvb = 0
endin

// distortion

instr 99
  prest:i = p4
  prend:i = p5
  posta:i = p6
  poend:i = p7
  shap1:i = p8
  shap2:i = p9
  pre:k = line:k(prest, p3, prend)
  post:k = line:k(posta, p3, poend)
  out1:a = distort1(gdist, pre, post, shap1, shap2)
  outs out1 / 32768, out1 / 32768
  gdist = 0
  gdistb = 0
endin

// reverb

instr 100
  rvbtim:i = p4
  rvb1:a = reverb2(grvb3, rvbtim, 1)
  rvb2:a = reverb2(grvb4, rvbtim, 0.9)
  outs rvb1 / 32768, rvb2 / 32768
  grvb3 = 0
  grvb4 = 0

endin

// distortion 2

instr 101
  pre:i = p4
  post:i = p5
  shap1:i = p6
  shap2:i = p7
  aout:a = distort1(gdist2, pre, post, shap1, shap2)
  outs aout / 32768, aout / 32768
  gdist2 = 0
endin
</CsInstruments>
<CsScore>
// measure 1
t 0 90

// [Pan LFO] [Filter]
//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 2    0     .5  30000 55    0       0      110     110     110
i 3    .5    .5  30000 55    0       0      110     110     110
i 2    1     .5  30000 55    0       0      110     110     110
i 3    1.5   .5  30000 55    0       0      110     110     110

i 2 2   .5 30000 55 0 0 110 110 110
i 3 2.5 .5 30000 55 0 0 110 110 110
i 2 3   .5 30000 55 0 0 110 110 110
i 3 3.5 .5 30000 55 0 0 110 110 110

i 2 4   .5 30000 55 0 0 110 110 110
i 3 4.5 .5 30000 55 0 0 110 110 110
i 2 5   .5 30000 55 0 0 110 110 110
i 3 5.5 .5 30000 55 0 0 110 110 110

s
t 0 90

i 2 0   .5 20000 55 0 0 110  750  500
i 3 .5  .5 15000 55 0 0 750  1500 500
i 2 1   .5 12500 55 0 0 1500 2500 500
i 3 1.5 .5 10000 55 0 0 2500 5000 500

// measure 2
s
t 0 90

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur iamp  ifreq iffreq ibw ifdstart ifdend
i 1    0     5   15000 440   10     100 2500     100

// [Pan LFO] [Filter]
//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 2    0     .5  30000 55    0       0      110     110     110
i 3    .5    .5  30000 55    0       0      110     110     110
i 2    1     .5  30000 55    0       0      110     110     110
i 3    1.5   .5  30000 55    0       0      110     110     110

i 2 2   .5 30000 55 0 0 110 110 110
i 3 2.5 .5 30000 55 0 0 110 110 110
i 2 3   .5 30000 55 0 0 110 110 110
i 3 3.5 .5 30000 55 0 0 110 110 110

i 2 4   .5 30000 55 0 0 110 110 110
i 3 4.5 .5 30000 55 0 0 110 110 110
i 2 5   .5 30000 55 0 0 110 110 110
i 3 5.5 .5 30000 55 0 0 110 110 110

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur iamp ifreq ileft iright ibw
i 4    1.75  2   1000 5000  .2    .8     1000

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

i 9 3 .175 1000 10000 1 1 100

s
t 0 90
i 2 0   .5 20000 55 0 0 110  750  500
i 3 .5  .5 15000 55 0 0 750  1500 500
i 2 1   .5 12500 55 0 0 1500 2500 500
i 3 1.5 .5 10000 55 0 0 2500 5000 500

// measure 3

s
t 0 90
i 2 0   .5 30000 49 0 0 110 110 110
i 3 .5  .5 30000 49 0 0 110 110 110
i 2 1   .5 30000 49 0 0 110 110 110
i 3 1.5 .5 30000 49 0 0 110 110 110

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur iamp ifreq ileft iright ibw
i 4    1.75  2   1000 5000  .2    .8     1000

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur  iamp ifreq ileft iright ibw
i 9    3     .175 1000 10000 1     1      100

i 2 2   .5 30000 49 0 0 110 110 110
i 3 2.5 .5 30000 49 0 0 110 110 110
i 2 3   .5 30000 49 0 0 110 110 110
i 3 3.5 .5 30000 49 0 0 110 110 110

s
t 0 90
i 2 0   .5 30000 49 0 0 110 110 110
i 3 .5  .5 30000 49 0 0 110 110 110
i 2 1   .5 30000 49 0 0 110 110 110
i 3 1.5 .5 30000 49 0 0 110 110 110

s
t 0 90
i 2 0   .5 20000 49 0 0 110  750  500
i 3 .5  .5 15000 49 0 0 750  1500 500
i 2 1   .5 12500 49 0 0 1500 2500 500
i 3 1.5 .5 10000 49 0 0 2500 5000 500

// measure 4
s

t 0 90

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur  iamp ifreq iffreq  ibw   ifdstart ifdend

i 1 0 5 15000 440 10 100 2500 100

// [Pan LFO] [Filter]
//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 2    0     .5  30000 55    0       0      110     110     110
i 3    .5    .5  30000 55    0       0      110     110     110
i 2    1     .5  30000 55    0       0      110     110     110
i 3    1.5   .5  30000 55    0       0      110     110     110

i 2 2   .5 30000 55 0 0 110 110 110
i 3 2.5 .5 30000 55 0 0 110 110 110
i 2 3   .5 30000 55 0 0 110 110 110
i 3 3.5 .5 30000 55 0 0 110 110 110

i 2 4   .5 30000 55 0 0 110 110 110
i 3 4.5 .5 30000 55 0 0 110 110 110
i 2 5   .5 30000 55 0 0 110 110 110
i 3 5.5 .5 30000 55 0 0 110 110 110

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur iamp ifreq ileft iright ibw
i 4    1.75  2   1000 5000  .2    .8     1000

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur  iamp ifreq ileft iright ibw
i 9    3     .175 1000 10000 1     1      100

s
t 0 90
i 2 0   .5 20000 55 0 0 110  750  500
i 3 .5  .5 15000 55 0 0 750  1500 500
i 2 1   .5 12500 55 0 0 1500 2500 500
i 3 1.5 .5 10000 55 0 0 2500 5000 500

// measure 5

s
t 0 90

// [Pan LFO] [Filter]
//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 2    0     .5  30000 55    0       0      110     110     110
i 3    .5    .5  30000 55    0       0      110     110     110
i 2    1     .5  30000 55    0       0      110     110     110
i 3    1.5   .5  30000 55    0       0      110     110     110

i 2 2   .5 30000 55 0 0 110 110 110
i 3 2.5 .5 30000 55 0 0 110 110 110
i 2 3   .5 30000 55 0 0 110 110 110
i 3 3.5 .5 30000 55 0 0 110 110 110

i 2 4   .5 30000 55 0 0 110 110 110
i 3 4.5 .5 30000 55 0 0 110 110 110
i 2 5   .5 30000 55 0 0 110 110 110
i 3 5.5 .5 30000 55 0 0 110 110 110

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur iamp ifreq ileft iright ibw
i 4    1.75  2   1000 5000  .2    .8     1000

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ilft    irt   ibw   ifstart  ifend

i 8 0    .1 20 10000 1 0 250 440  440
i 8 .25  .  .  .     > > .   >    >
i 8 .5   .  .  .     . . .   1760 1760
i 8 .75  .  .  .     . . .   >    >
i 8 1    .  .  .     . . .   .    .
i 8 1.25 .  .  .     . . .   .    .
i 8 1.5  .  .  .     . . .   .    .
i 8 1.75 .  .  .     . . .   1200 1200
i 8 2    .  .  .     . . .   >    >
i 8 2.25 .  .  .     . . .   .    .
i 8 2.5  .  .  .     . . .   .    .
i 8 2.75 .  .  .     . . .   .    .
i 8 3    .  .  .     . . .   .    .
i 8 3.25 .  .  .     . . .   .    .
i 8 3.5  .  .  .     . . .   .    .
i 8 3.75 .  .  .     0 1 .   880  880

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur  iamp ifreq ileft iright ibw
i 9    1     .175 1000 10000 1     1      100
i 9    3     .175 1000 10000 1     1      100
i 9    5     .175 1000 10000 1     1      100

s
t 0 90

i 2 0   .5 20000 55 0 0 110  750  500
i 3 .5  .5 15000 55 0 0 750  1500 500
i 2 1   .5 12500 55 0 0 1500 2500 500
i 3 1.5 .5 10000 55 0 0 2500 5000 500

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//inst start dur iamp ifreq   ipleft ipright istfreq ienfreq ibw
i 6    .5    .5  1000 1108.73 1      1       1108.73 1108.73 100
i 6    1.5   .5  1000 1108.73 1      1       1108.73 1108.73 100

// measure 6

s
t 0 90

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur iamp  ifreq iffreq ibw ifdstart ifdend
i 1    0     5   15000 440   10     100 2500     100

// [Pan LFO] [Filter]
//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 2    0     .5  30000 55    0       0      110     110     110
i 3    .5    .5  30000 55    0       0      110     110     110
i 2    1     .5  30000 55    0       0      110     110     110
i 3    1.5   .5  30000 55    0       0      110     110     110

i 2 2   .5 30000 55 0 0 110 110 110
i 3 2.5 .5 30000 55 0 0 110 110 110
i 2 3   .5 30000 55 0 0 110 110 110
i 3 3.5 .5 30000 55 0 0 110 110 110

i 2 4   .5 30000 55 0 0 110 110 110
i 3 4.5 .5 30000 55 0 0 110 110 110
i 2 5   .5 30000 55 0 0 110 110 110
i 3 5.5 .5 30000 55 0 0 110 110 110

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur iamp ifreq ileft iright ibw
i 4    1.75  2   1000 5000  .2    .8     1000

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur  iamp ifreq ileft iright ibw
i 9    1     .175 1000 10000 1     1      100
i 9    3     .175 1000 10000 1     1      100
i 9    5     .175 1000 10000 1     1      100

s
t 0 90

i 2 0   .5 20000 55 0 0 110  750  500
i 3 .5  .5 15000 55 0 0 750  1500 500
i 2 1   .5 12500 55 0 0 1500 2500 500
i 3 1.5 .5 10000 55 0 0 2500 5000 500

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//inst start dur iamp ifreq   ipleft ipright istfreq ienfreq ibw
i 6    .5    .5  1000 1108.73 1      1       1108.73 1108.73 100
i 6    1.5   .5  1000 1108.73 1      1       1108.73 1108.73 100

// measure 7

s
t 0 90

i 2 0   .5 30000 49 0 0 110 110 110
i 3 .5  .5 30000 49 0 0 110 110 110
i 2 1   .5 30000 49 0 0 110 110 110
i 3 1.5 .5 30000 49 0 0 110 110 110

i 2 2   .5 30000 49 0 0 110 110 110
i 3 2.5 .5 30000 49 0 0 110 110 110
i 2 3   .5 30000 49 0 0 110 110 110
i 3 3.5 .5 30000 49 0 0 110 110 110

i 2 4   .5 30000 49 0 0 110 110 110
i 3 4.5 .5 30000 49 0 0 110 110 110
i 2 5   .5 30000 49 0 0 110 110 110
i 3 5.5 .5 30000 49 0 0 110 110 110

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

i 4 1.75 2 1000 5000 .2 .8 1000

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ilft    irt   ibw   ifstart  ifend

i 8 0    .1 20 10000 1 0 250 440  440
i 8 .25  .  .  .     > > .   >    >
i 8 .5   .  .  .     . . .   1760 1760
i 8 .75  .  .  .     . . .   >    >
i 8 1    .  .  .     . . .   .    .
i 8 1.25 .  .  .     . . .   .    .
i 8 1.5  .  .  .     . . .   .    .
i 8 1.75 .  .  .     . . .   1200 1200
i 8 2    .  .  .     . . .   >    >
i 8 2.25 .  .  .     . . .   .    .
i 8 2.5  .  .  .     . . .   .    .
i 8 2.75 .  .  .     . . .   .    .
i 8 3    .  .  .     . . .   .    .
i 8 3.25 .  .  .     . . .   .    .
i 8 3.5  .  .  .     . . .   .    .
i 8 3.75 .  .  .     0 1 .   880  880

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur  iamp ifreq ileft iright ibw
i 9    1     .175 1000 10000 1     1      100
i 9    3     .175 1000 10000 1     1      100
i 9    5     .175 1000 10000 1     1      100

s
t 0 90
i 2 0   .5 20000 49 0 0 110  750  500
i 3 .5  .5 15000 49 0 0 750  1500 500
i 2 1   .5 12500 49 0 0 1500 2500 500
i 3 1.5 .5 10000 49 0 0 2500 5000 500

// measure 8
s

t 0 90

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur iamp  ifreq iffreq ibw ifdstart ifdend
i 1    0     5   15000 440   10     100 2500     100

// [Pan LFO] [Filter]
//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 2    0     .5  30000 55    0       0      110     110     110
i 3    .5    .5  30000 55    0       0      110     110     110
i 2    1     .5  30000 55    0       0      110     110     110
i 3    1.5   .5  30000 55    0       0      110     110     110

i 2 2   .5 30000 55 0 0 110 110 110
i 3 2.5 .5 30000 55 0 0 110 110 110
i 2 3   .5 30000 55 0 0 110 110 110
i 3 3.5 .5 30000 55 0 0 110 110 110

i 2 4   .5 30000 55 0 0 110 110 110
i 3 4.5 .5 30000 55 0 0 110 110 110
i 2 5   .5 30000 55 0 0 110 110 110
i 3 5.5 .5 30000 55 0 0 110 110 110

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur iamp ifreq ileft iright ibw
i 4    1.75  2   1000 5000  .2    .8     1000

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur  iamp ifreq ileft iright ibw
i 9    1     .175 1000 10000 1     1      100
i 9    3     .175 1000 10000 1     1      100
i 9    5     .175 1000 10000 1     1      100

s
t 0 90

i 2 0   .5 20000 55 0 0 110  750  500
i 3 .5  .5 15000 55 0 0 750  1500 500
i 2 1   .5 12500 55 0 0 1500 2500 500
i 3 1.5 .5 10000 55 0 0 2500 5000 500

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//inst start dur iamp ifreq   ipleft ipright istfreq ienfreq ibw
i 6    .5    .5  1000 1108.73 1      1       1108.73 1108.73 100
i 6    1.5   .5  1000 1108.73 1      1       1108.73 1108.73 100

// measure 9

s

t 0 90

// [Pan LFO] [Filter]
//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 2    0     .5  30000 55    0       0      110     110     110
i 3    .5    .5  30000 55    0       0      110     110     110
i 2    1     .5  30000 55    0       0      110     110     110
i 3    1.5   .5  30000 55    0       0      110     110     110

i 2 2   .5 30000 55 0 0 110 110 110
i 3 2.5 .5 30000 55 0 0 110 110 110
i 2 3   .5 30000 55 0 0 110 110 110
i 3 3.5 .5 30000 55 0 0 110 110 110

i 2 4   .5 30000 55 0 0 110 110 110
i 3 4.5 .5 30000 55 0 0 110 110 110
i 2 5   .5 30000 55 0 0 110 110 110
i 3 5.5 .5 30000 55 0 0 110 110 110

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur iamp ifreq ileft iright ibw
i 4    1.75  2   1000 5000  .2    .8     1000
i 4    5.75  .25 3000 5000  .2    .8     1000

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 7    0     .25 15000 110   0       0      220     220     100
i 7    .25   .   .     .     .       .      440     440     .
i 7    .5    .   .     110   .       .      220     220     .
i 7    1     .   .     .     .       .      .       .       .
i 7    1.5   .   .     .     .       .      .       .       .
i 7    1.75  .   .     110   .       .      220     220     .
i 7    2.25  .   .     .     .       .      220     220     .
i 7    2.75  .   .     .     .       .      .       .       .
i 7    3     .   .     .     .       .      .       .       .
i 7    3.25  .   .     .     .       .      .       .       .
i 7    3.5   .   .     .     .       .      .       .       .
i 7    3.75  .   .     .     .       .      .       .       .
i 7    4     .25 15000 .     0       0      220     220     100
i 7    4.25  .   .     .     .       .      440     440     .
i 7    4.5   .   .     110   .       .      220     220     .
i 7    5     .   .     .     .       .      .       .       .
i 7    5.5   .   .     .     .       .      .       .       .
i 7    5.75  .   .     110   .       .      220     220     .

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ilft    irt   ibw   ifstart  ifend

i 8 0    .1 20 10000 1 0 250 440  440
i 8 .25  .  .  .     > > .   >    >
i 8 .5   .  .  .     . . .   1760 1760
i 8 .75  .  .  .     . . .   >    >
i 8 1    .  .  .     . . .   .    .
i 8 1.25 .  .  .     . . .   .    .
i 8 1.5  .  .  .     . . .   .    .
i 8 1.75 .  .  .     . . .   1200 1200
i 8 2    .  .  .     . . .   >    >
i 8 2.25 .  .  .     . . .   .    .
i 8 2.5  .  .  .     . . .   .    .
i 8 2.75 .  .  .     . . .   .    .
i 8 3    .  .  .     . . .   .    .
i 8 3.25 .  .  .     . . .   .    .
i 8 3.5  .  .  .     . . .   .    .
i 8 3.75 .  .  .     0 1 .   880  880

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur  iamp ifreq ileft iright ibw
i 9    1     .175 1000 10000 1     1      100
i 9    3     .175 1000 10000 1     1      100
i 9    5     .175 1000 10000 1     1      100

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur iamp ifreq ileft iright ibw
i 10   0     1   1000 2200  1     1      100
i 10   3.5   .25 1000 2200  1     1      100
i 10   .5    .25 1000 2200  1     1      100
i 10   4     1   1000 2200  1     1      100
i 10   4.5   .25 .    .     .     .      .

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw
i 12 .5  .4  1000 2200 1  0  100
i 12 2.5 .15 1000 4400 .2 .8 100
i 12 4.5 .4  1000 2200 0  1  100

i 13 0   1.5 3000 440    3500
i .  1.5 2.5 .    466.16 7500
i .  4   1.5 3000 523.25 1000
i .  5.5 .5  3000 554.37 1500

i 98 0 6 1

s
t 0 90

i 2 0   .5 20000 55 0 0 110  750  500
i 3 .5  .5 15000 55 0 0 750  1500 500
i 2 1   .5 12500 55 0 0 1500 2500 500
i 3 1.5 .5 10000 55 0 0 2500 5000 500

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ifstart  ifend  ibw
i 5 0 2 7500 440 500 5000

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//inst start dur iamp ifreq   ipleft ipright istfreq ienfreq ibw
i 6    .5    .5  1000 1108.73 1      1       1108.73 1108.73 100
i 6    1.5   .5  1000 1108.73 1      1       1108.73 1108.73 100

i 7 0    .25 15000 110 0 0 220 220 100
i 7 .25  .   .     .   . . 440 440 .
i 7 .5   .   .     110 . . 220 220 .
i 7 1    .   .     .   . . .   .   .
i 7 1.5  .   .     .   . . .   .   .
i 7 1.75 .   .     110 . . 220 220 .

i 9 .25 .175 1000
i 9 1   .175 1000 10000 1 1 100

i 12 .5 .15 1000 1100 .8 .2 100

i 13 0 2 3000 554.37

i 98 0 2 1

// measure 10

s
t 0 90

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur iamp  ifreq iffreq ibw ifdstart ifdend
i 1    0     5   15000 440   10     100 2500     100

// [Pan LFO] [Filter]
//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 2    0     .5  30000 55    0       0      110     110     110
i 3    .5    .5  30000 55    0       0      110     110     110
i 2    1     .5  30000 55    0       0      110     110     110
i 3    1.5   .5  30000 55    0       0      110     110     110

i 2 2   .5 30000 55 0 0 110 110 110
i 3 2.5 .5 30000 55 0 0 110 110 110
i 2 3   .5 30000 55 0 0 110 110 110
i 3 3.5 .5 30000 55 0 0 110 110 110

i 2 4   .5 30000 55 0 0 110 110 110
i 3 4.5 .5 30000 55 0 0 110 110 110
i 2 5   .5 30000 55 0 0 110 110 110
i 3 5.5 .5 30000 55 0 0 110 110 110

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur iamp ifreq ileft iright ibw
i 4    1.75  2   1000 5000  .2    .8     1000
i 4    5.75  .25 3000 5000  .2    .8     1000

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 7    0     .25 15000 110   0       0      220     220     100
i 7    .25   .   .     .     .       .      440     440     .
i 7    .5    .   .     110   .       .      220     220     .
i 7    1     .   .     .     .       .      .       .       .
i 7    1.5   .   .     .     .       .      .       .       .
i 7    1.75  .   .     110   .       .      220     220     .
i 7    2.25  .   .     .     .       .      220     220     .
i 7    2.75  .   .     .     .       .      .       .       .
i 7    3     .   7500  .     .       .      440     440     .
i 7    3.25  .   10000 .     .       .      880     880     .
i 7    3.5   .   15000 .     .       .      440     440     .
i 7    3.75  .   .     .     .       .      220     220     .
i 7    4     .25 .     .     0       0      220     220     100
i 7    4.25  .   .     .     .       .      440     440     .
i 7    4.5   .   .     110   .       .      220     220     .
i 7    5     .   .     .     .       .      .       .       .
i 7    5.5   .   .     .     .       .      .       .       .
i 7    5.75  .   .     110   .       .      220     220     .

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur  iamp ifreq ileft iright ibw
i 9    1     .175 1000 10000 1     1      100
i 9    3     .175 1000 10000 1     1      100
i 9    5     .175 1000 10000 1     1      100

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur iamp ifreq ileft iright ibw
i 10   0     1   1000 2200  1     1      100
i 10   3.5   .25 1000 2200  1     1      100
i 10   .5    .25 1000 2200  1     1      100
i 10   4     1   1000 2200  1     1      100
i 10   4.5   .25 .    .     .     .      .

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw
i 12 .5  .4  1000 2200 1  0  100
i 12 2.5 .15 1000 4400 .2 .8 100
i 12 4.5 .4  1000 2200 0  1  100

i 13 0   1.5 3000 440    1000 5000 100
i .  1.5 2.5 .    466.16
i .  4   1.5 3000 523.25
i .  5.5 .5  3000 554.37

i 98 0 6 1
s
t 0 90

i 2 0   .5 20000 55 0 0 110  750  500
i 3 .5  .5 15000 55 0 0 750  1500 500
i 2 1   .5 12500 55 0 0 1500 2500 500
i 3 1.5 .5 10000 55 0 0 2500 5000 500

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//inst start dur iamp ifreq   ipleft ipright istfreq ienfreq ibw
i 6    .5    .5  1000 1108.73 1      1       1108.73 1108.73 100
i 6    1.5   .5  1000 1108.73 1      1       1108.73 1108.73 100

i 7 0    .25 15000 110 0 0 220 220 100
i 7 .25  .   .     .   . . 440 440 .
i 7 .5   .   .     110 . . 220 220 .
i 7 1    .   .     .   . . .   .   .
i 7 1.5  .   .     .   . . .   .   .
i 7 1.75 .   .     110 . . 220 220 .

i 9 .25 .175 1000
i 9 1   .175 1000 10000 1 1 100

i 12 .5 .15 1000 1100 .8 .2 100

i 13 0 2 3000 554.37

i 98 0 2 1

// measure 11

s
t 0 90

i 2 0   .5 30000 49 0 0 110 110 110
i 3 .5  .5 30000 49 0 0 110 110 110
i 2 1   .5 30000 49 0 0 110 110 110
i 3 1.5 .5 30000 49 0 0 110 110 110

i 2 2   .5 30000 49 0 0 110 110 110
i 3 2.5 .5 30000 49 0 0 110 110 110
i 2 3   .5 30000 49 0 0 110 110 110
i 3 3.5 .5 30000 49 0 0 110 110 110

i 2 4   .5 30000 49 0 0 110 110 110
i 3 4.5 .5 30000 49 0 0 110 110 110
i 2 5   .5 30000 49 0 0 110 110 110
i 3 5.5 .5 30000 49 0 0 110 110 110

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur iamp ifreq ileft iright ibw
i 4    5.75  .25 3000 5000  .2    .8     1000
i 4    1.75  2   1000 5000  .2    .8     1000

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 7    0     .25 15000 98    0       0      220     220     100
i 7    .25   .   .     .     .       .      440     440     .
i 7    .5    .   .     .     .       .      220     220     .
i 7    1     .   .     .     .       .      .       .       .
i 7    1.5   .   .     .     .       .      .       .       .
i 7    1.75  .   .     .     .       .      220     220     .
i 7    2.25  .   .     .     .       .      220     220     .
i 7    2.75  .   .     .     .       .      .       .       .
i 7    3     .   7500  .     .       .      440     440     .
i 7    3.25  .   10000 .     .       .      880     880     .
i 7    3.5   .   15000 .     .       .      440     440     .
i 7    3.75  .   .     .     .       .      220     220     .
i 7    4     .25 .     .     0       0      220     220     100
i 7    4.25  .   .     .     .       .      440     440     .
i 7    4.5   .   .     .     .       .      220     220     .
i 7    5     .   .     .     .       .      .       .       .
i 7    5.5   .   .     .     .       .      .       .       .
i 7    5.75  .   .     .     .       .      220     220     .

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ilft    irt   ibw   ifstart  ifend

i 8 0    .1 20 10000 1 0 250 440  440
i 8 .25  .  .  .     > > .   >    >
i 8 .5   .  .  .     . . .   1760 1760
i 8 .75  .  .  .     . . .   >    >
i 8 1    .  .  .     . . .   .    .
i 8 1.25 .  .  .     . . .   .    .
i 8 1.5  .  .  .     . . .   .    .
i 8 1.75 .  .  .     . . .   1200 1200
i 8 2    .  .  .     . . .   >    >
i 8 2.25 .  .  .     . . .   .    .
i 8 2.5  .  .  .     . . .   .    .
i 8 2.75 .  .  .     . . .   .    .
i 8 3    .  .  .     . . .   .    .
i 8 3.25 .  .  .     . . .   .    .
i 8 3.5  .  .  .     . . .   .    .
i 8 3.75 .  .  .     0 1 .   880  880

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur  iamp ifreq ileft iright ibw
i 9    1     .175 1000 10000 1     1      100
i 9    3     .175 1000 10000 1     1      100
i 9    5     .175 1000 10000 1     1      100

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur iamp ifreq ileft iright ibw
i 10   0     1   1000 2200  1     1      100
i 10   3.5   .25 1000 2200  1     1      100
i 10   .5    .25 1000 2200  1     1      100
i 10   4     1   1000 2200  1     1      100
i 10   4.5   .25 .    .     .     .      .

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw
i 12 .5  .4  1000 2200 1  0  100
i 12 2.5 .15 1000 4400 .2 .8 100
i 12 4.5 .4  1000 2200 0  1  100

i 13 0 1.5 3000 440
i .  + 2.5 .    392
i .  . 1.5 .    349.23
i .  . .5  .    329.63

i 98 0 6 1

s
t 0 90

i 2 0   .5 20000 49 0 0 110  750  500
i 3 .5  .5 15000 49 0 0 750  1500 500
i 2 1   .5 12500 49 0 0 1500 2500 500
i 3 1.5 .5 10000 49 0 0 2500 5000 500

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ifstart  ifend  ibw
i 5 0 2 7500 392 500 5000

i 7 0    .25 15000 98     0 0 220 220 100
i 7 .25  .   .     .      . . 440 440 .
i 7 .5   .   .     .      . . 220 220 .
i 7 1    .   .     .      . . .   .   .
i 7 1.5  .   .     103.83 . . .   .   .
i 7 1.75 .   .     .      . . 220 220 .

i 9 .25 .175 1000
i 9 1   .175 1000 10000 1 1 100

i 12 .5 .15 1000 1100 .8 .2 100

i 13 0 2 3000 329.63

i 98 0 2 1

// measure 12
s

t 0 90

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur iamp  ifreq iffreq ibw ifdstart ifdend
i 1    0     5   15000 440   10     100 2500     100

// [Pan LFO] [Filter]
//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 2    0     .5  30000 55    0       0      110     110     110
i 3    .5    .5  30000 55    0       0      110     110     110
i 2    1     .5  30000 55    0       0      110     110     110

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 7    0     .25 15000 110   0       0      220     220     100
i 7    .25   .   .     .     .       .      440     440     .
i 7    .5    .   .     .     .       .      220     220     .
i 7    1     .   .     .     .       .      .       .       .

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur  iamp ifreq ileft iright ibw
i 9    1     .175 1000 10000 1     1      100

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//inst start dur iamp ifreq ileft iright ibw
i 10   0     1   1000 2200  1     1      100
i 10   .5    .25 1000 2200  1     1      100

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw
i 12 .5 .4 1000 2200 1 0 100

i 13 0 1.5 3000 440 1000 5000 100

i 98 0 6 1

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

// measure 13

//  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
// i . 1.25 .25 . . . 800 .

// [Pan LFO] [Filter]
//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

// i 5 0 1.5 10000 880   1000 5000 100
// i . 1.5 .5 .  554.37  3000 10000
// i . 2 1.0 .  523.25  2000 6000
// i . 3 1.0 .  466.16  3000 2000
// i . 4 1.5 25000 523.25  1000 1000
// i . 5.5 .5 25000 554.37  1000 1000

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ilft    irt   ibw   ifstart  ifend

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ifstart  ifend  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

// measure 14

//  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
// i . 1.25 .25 . . . 800 .

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur  iamp ifreq iffreq  ibw   ifdstart ifdend

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

// measure 15

//  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
// i . 1.25 .25 . . . 800 .

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ilft    irt   ibw   ifstart  ifend

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ifstart  ifend  ibw

// measure 16

//  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
// i . 1.25 .25 . . . 800 .

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur  iamp ifreq iffreq  ibw   ifdstart ifdend

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

// measure 17

// [Pan LFO] [Filter]
//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ilft    irt   ibw   ifstart  ifend

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
// i . 1.25 .25 . . . 800 .

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6  p7  p8

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10 p11
//  inst start dur     iamp   ifreq ifreqmod   ibw  iharm

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10 p11
//  inst start dur     iamp   ifreq ifreqmod   ibw  iharm

// i 99  0  6  1  25  .005  .01  0  0

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ifstart  ifend  ibw
// i .  0  2  25000 554.37  1000 1000

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

// i 99  0  2  25  75  .01  .02  0  0

// measure 18

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur  iamp ifreq iffreq  ibw   ifdstart ifdend

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
// i . 1.25 .25 . . . 800 .

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6  p7  p8

// i 99  0  6  75  200  .02  .04  0  0

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

// i 99  0  2  200  400  .04  .05  0  0

// measure 19

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ilft    irt   ibw   ifstart  ifend

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
// i . 1.25 .25 . . . 800 .

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6  p7  p8

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10 p11
//  inst start dur     iamp   ifreq ifreqmod   ibw  iharm

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10 p11
//  inst start dur     iamp   ifreq ifreqmod   ibw  iharm

// i 99  0  6  400  750  .05  .075  0  0

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ifstart  ifend  ibw

// i 99  0  2  750  1000  .075  .1  0  0

// measure 20

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur  iamp ifreq iffreq  ibw   ifdstart ifdend

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
// i . 1.25 .25 . . . 800 .

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6  p7  p8

// i 99  0  6  75  200  .02  .04  0  0

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

// i 99  0  2  200  400  .04  .05  0  0

// measure 21

// [Pan LFO] [Filter]
//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ilft    irt   ibw   ifstart  ifend

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
// i . 1.25 .25 . . . 800 .

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6  p7  p8

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10 p11
//  inst start dur     iamp   ifreq ifreqmod   ibw  iharm

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10 p11
//  inst start dur     iamp   ifreq ifreqmod   ibw  iharm

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ifstart  ifend  ibw
// i .  0  2  25000 554.37  1000 1000

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

// i 99  0  2  25  75  .01  .02  0  0
// measure 22

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur  iamp ifreq iffreq  ibw   ifdstart ifdend

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
// i . 1.25 .25 . . . 800 .

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6  p7  p8

// i 99  0  6  75  200  .02  .04  0  0

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

// i 99  0  2  200  400  .04  .05  0  0
// measure 23

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ilft    irt   ibw   ifstart  ifend

//  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
// i . 1.25 .25 . . . 800 .

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6  p7  p8

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10 p11
//  inst start dur     iamp   ifreq ifreqmod   ibw  iharm

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10 p11
//  inst start dur     iamp   ifreq ifreqmod   ibw  iharm

// i 99  0  6  400  750  .05  .075  0  0

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ifstart  ifend  ibw

// i 99  0  2  750  1000  .075  .1  0  0

// measure 24

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur  iamp ifreq iffreq  ibw   ifdstart ifdend

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
// i . 1.25 .25 . . . 800 .

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6  p7  p8

// i 99  0  6  75  200  .02  .04  0  0

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

// i 99  0  2  200  400  .04  .05  0  0

// measure 25

// [Pan LFO] [Filter]
//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ilft    irt   ibw   ifstart  ifend

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
// i . 1.25 .25 . . . 800 .

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6  p7  p8

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10 p11
//  inst start dur     iamp   ifreq ifreqmod   ibw  iharm

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10 p11
//  inst start dur     iamp   ifreq ifreqmod   ibw  iharm

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ifstart  ifend  ibw
// i .  0  2  25000 554.37  1000 1000

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

// measure 26

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur  iamp ifreq iffreq  ibw   ifdstart ifdend

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
// i . 1.25 .25 . . . 800 .

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6  p7  p8

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

// measure 27

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ilft    irt   ibw   ifstart  ifend

//  p1  p2  p3  p4  p5  p6   p7   p8   p9
//  inst start dur     iamp   ifreq ileft    iright  ibw

//  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
// i . 1.25 .25 . . . 800 .

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

//  p1  p2  p3  p4  p5  p6  p7  p8

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10 p11
//  inst start dur     iamp   ifreq ifreqmod   ibw  iharm

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10 p11
//  inst start dur     iamp   ifreq ifreqmod   ibw  iharm

//  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
//  inst start dur     iamp   ifreq ifstart  ifend  ibw

// measure 28
</CsScore>
</CsoundSynthesizer>

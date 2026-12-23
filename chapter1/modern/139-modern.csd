<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 139-modern.csd - Filtered Noise with Random Panning
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

reverbBus@global:a = init(0)

opcode Cascade(in:a, cutoff:k, poles:i):(a)
  out1:a = tone(in, cutoff)
  if poles > 1 then
    out1 = Cascade(out1, cutoff, poles - 1)
  endif
  xout(out1)
endop

instr 139
  amp:i     = p4
  noise:i   = p5
  attack:i  = p6
  release:i = p7
  revSend:i = linrand(.25)            // a new send and a new position for every note
  pan:i     = betarand(1, 1, 1)

  env:a    = linen(amp, attack, p3, release)
  cutoff:k = expon(p8, p3, p9)
  sig:a    = Cascade(rand:a(noise), cutoff, 4) * env
  out(sig * pan, sig * (1 - pan))
  reverbBus += sig * revSend
endin

instr 199                             // global reverb
  revTime:i = p4
  highCut:i = p5

  outall(nreverb(reverbBus, revTime, highCut))
  reverbBus = 0
endin

</CsInstruments>
<CsScore>
//ins  strt  dur  rvbtim  hfroll
i 199  0     18   2.1     .8

//ins  strt  dur  amp  noise  atk  rel  cut1   cut2
i 139  0     .15  1    0.6    .01  .01  10000  50
i 139  +     .    <    .      .    .    <
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .5   .      .    .    100
i 139  .     .    <    .      .    .    <
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     .    .    .      .    .    .
i 139  .     3    1    .      .    .    10000

</CsScore>
</CsoundSynthesizer>

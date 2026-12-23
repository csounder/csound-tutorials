<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 137-modern.csd - Global Reverb and Echo
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Voice@global:i      = ftgen(5, 0, 0, 1, "hellorcb.aif", 0, 0, 0)

combBus@global:a   = init(0)
reverbBus@global:a = init(0)

instr 137
  amp:i      = ampdbfs(p4)
  freq:i     = cpspch(p5)
  sample:i   = p6
  attack:i   = p7
  release:i  = p8
  revSend:i  = p9
  combSend:i = p10

  env:a = linen(amp, attack, p3, release)
  sig:a = loscil:a(1, freq, sample, 440) * env
  outall(sig)
  reverbBus += sig * revSend
  combBus   += sig * combSend
endin

instr 198                             // global echo
  ringTime:i = p4
  loopTime:i = p5

  env:a = linen(1, .01, p3, .01)
  outall(comb(combBus, ringTime, loopTime) * env)
endin

instr 199                             // global reverb
  revTime:i = p4
  highCut:i = p5

  outall(nreverb(reverbBus, revTime, highCut))
  reverbBus = 0
endin

instr 200                             // runs last and empties the echo bus
  combBus = 0
endin

</CsInstruments>
<CsScore>
//ins  strt  dur  rvbtim  hfroll
i 199  0     3    2.6     .1
i 199  3     9    8.6     .9
i 199  12    2    1.6     .5
i 199  46    6    4.6     .8

//ins  strt  dur  time  loop
i 198  15    10   10    .25
i 198  25    10   10    .56
i 198  35    5    5     .1
i 198  40    2.1  1     .01
i 198  42.2  3    3     .02
i 198  46    6    10    .8
i 198  46    6    10    .3
i 198  46    6    10    .5

//ins  strt  dur   dBFS  frq    sample  atk  rel  rvbsnd  cmbsnd
i 137  0     .4    -20   8.09   5       .01  .01  .3      0
i 137  3     .4    -20   8.085  5       .01  .01  .6      0
i 137  12    .4    -20   8.095  5       .01  .01  .1      0
i 137  15    .4    -20   8.08   5       .01  .01  0       .2
i 137  25    .4    -20   8.10   5       .01  .01  0       .4
i 137  35    .4    -20   8.10   5       .01  .01  0       .3
i 137  40    2.1   -10   8.105  5       .01  .01  0       .4
i 137  42.2  2.36  -10   8.085  5       .01  .01  0       .7
i 137  46    2.1   -20   8.09   5       .01  .01  .3      .6
i 137  47    2.1   -20   8.09   5       .01  .01  .5      .6

// empties the echo bus
i 200  0    52

</CsScore>
</CsoundSynthesizer>

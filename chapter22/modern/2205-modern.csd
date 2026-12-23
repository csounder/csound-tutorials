<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2205-modern.csd: A Stereo Flanger
// Russell Pinkston. From The Csound Book, chapter 22. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Hamming@global:i = ftgen(1, 0, 512, 20, 1)  // a Hamming window, for the sweep

send@global:a = init(0)                      // the effects send

instr 2205                                   // the source sound
  voice:a = soundin("speech1.aiff")
  outall(voice * p4)                         // p4: how much goes straight out
  send += voice * p5                         // p5: how much goes to the flanger
endin

instr 2206                                   // stereo flanger
  longest:i = p7
  sweep1:a = oscili(p8 * longest, p5, Hamming)
  sweep2:a = oscili(p9 * longest, p6, Hamming, 0.5)     // starts out of phase
  buffer:a delayr longest
  left:a = deltapi(0.001 + sweep1)           // two moving taps
  right:a = deltapi(0.0005 + sweep2)
  delayw(balance(send + (left + right) * p4, send))
  outch(1, left, 2, right)
  send = 0
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  main  send
i 2205  0     5.5  .4    .8
//ins   strt  dur  feedbk  lfohz1  lfohz2  maxdel  depth1  depth2
i 2206  0     5.5  .9      .2      .7      .005    .8      .9
</CsScore>
</CsoundSynthesizer>

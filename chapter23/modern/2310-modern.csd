<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2310-modern.csd: Allpass Filters in Series
// Eric Lyon. From The Csound Book, chapter 23. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

send@global:a = init(0)                      // the effects send

instr 2307                                   // speech, p4: how much of it is wet
  voice:a = soundin("speech1.aiff")
  send += voice * p4
  outall(voice * (1 - p4))
endin

instr 2310                                   // allpass filters to build up reflections
  stretch:i = p4 / 3
  one:a = alpass(send, 0.2 * stretch, 0.04)
  two:a = alpass(one, 0.5 * stretch, 0.09653)
  three:a = alpass(two, 2.1 * stretch, 0.065)
  four:a = alpass(three, 3.06 * stretch, 0.043)
  // each one is a little darker than the one before
  outall((tone(one, 5000) + tone(two, 3000) + tone(three, 1500) + tone(four, 500)) * 3)
  send = 0
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  wet
i 2307  0     8    .5
//ins   strt  dur  stretch
i 2310  0     10   2
</CsScore>
</CsoundSynthesizer>

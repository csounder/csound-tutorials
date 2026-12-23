<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2301-modern.csd: A Noise Burst into a Reverb
// Eric Lyon. From The Csound Book, chapter 23. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

send@global:a = init(0)                      // the effects send

instr 2301                                   // noise burst
  send += randi:a(linseg:k(0.27, 0.1, 0.03, p3 - 0.1, 0), sr / 2, 0.5)
endin

instr 2302                                   // reverb unit
  outall(reverb(send, p4))
  send = 0                                   // clear the send
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 2301  0     .15
//ins   strt  dur  time
i 2302  0     5.3  5
</CsScore>
</CsoundSynthesizer>

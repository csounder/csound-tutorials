<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2316-modern.csd: A Strange Reverb
// Eric Lyon. From The Csound Book, chapter 23. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Peak1@global:i = ftgen(1, 0, 513, 7, 0, 112, 1, 400, 0)  // rises for 112, falls for 400
Peak2@global:i = ftgen(2, 0, 513, 7, 0, 212, 1, 300, 0)  // rises for 212, falls for 300
Peak3@global:i = ftgen(3, 0, 513, 7, 0, 312, 1, 200, 0)  // rises for 312, falls for 200
Peak4@global:i = ftgen(4, 0, 513, 7, 0, 412, 1, 100, 0)  // rises for 412, falls for 100

send@global:a = init(0)                      // the effects send

// one frequency band, that slowly fades in and out
opcode band(in:a, freq:i, speed:i, shape:i):(a)
  xout(reson(in, freq, freq / 2, 1) * oscil:a(1, speed, shape))
endop

// an echo and two combs in a row
opcode combs(in:a, dark:a, echo:i, loop1:i, loop2:i):(a)
  sum:a = in + delay(dark, echo) * 1.5
  xout(sum + comb(comb(sum, 2, loop1) + sum, 0.5, loop2) * 0.1)
endop

// a very long comb, and a darker copy of it a little later
opcode tail(in:a, loop:i, late:i):(a)
  ring:a = comb(in, 2.8, loop)
  xout(ring * 0.1 + delay(tone(ring, 500), late))
endop

instr 2307                                   // speech, p4: how much of it is wet
  voice:a = soundin("speech1.aiff")
  send += voice * p4
  outall(voice * (1 - p4))
endin

instr 2316                                   // a strange reverb
  bands:a = band(send, p8, p4, Peak1) + band(send, p9, p5, Peak2) + band(send, p10, p6, Peak3) + band(send, p11, p7, Peak4)
  dark:a = tone(bands, 1000)
  dense:a = alpass(bands, 3, 0.085)
  left:a = tail(dense, 0.526, 0.095) + combs(bands, dark, 0.215, 0.059, 0.031)
  right:a = tail(dense, 0.746, 0.11) + combs(bands, dark, 0.178, 0.063, 0.026)
  outch(1, left * 0.95 + send * 0.05, 2, right * 0.95 + send * 0.05)
  send = 0
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  wet
i 2307  0     8    .6
//ins   strt  dur  sped1  sped2  sped3  sped4  cf1   cf2   cf3   cf4
i 2316  0     12   12     11     10     9      8700  2900  5300  1500
</CsScore>
</CsoundSynthesizer>

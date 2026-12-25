<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-duyne-timbre-modern.csd: From One Pitch and Timbre to Another
// Scott Van Duyne. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab51@global:i = ftgen(51, 0, 513, -8, 200, 257, 800, 256, 200)
Tab52@global:i = ftgen(52, 0, 513, -8, 50, 257, 150, 256, 50)
Tab53@global:i = ftgen(53, 0, 513, -8, 700, 257, 1300, 256, 2200)
Tab54@global:i = ftgen(54, 0, 513, -8, 70, 257, 150, 256, 100)
Tab55@global:i = ftgen(55, 0, 513, -8, 2200, 257, 2500, 256, 3000)
Tab56@global:i = ftgen(56, 0, 513, -8, 150, 257, 200, 256, 150)
Tab57@global:i = ftgen(57, 0, 513, -8, 3500, 257, 3500, 256, 3700)
Tab58@global:i = ftgen(58, 0, 513, -8, 150, 257, 300, 256, 150)

instr 1

  dur:i = p3
  pch1:i = cpspch(p5)
  pch2:i = cpspch(p6)
  tmb1:i = p7
  tmb2:i = p8
  amp1:i = p9
  amp2:i = p10

  amp:k = linseg:k(0, 0.075, amp1, dur / 3 - 0.075, amp1, dur / 3, amp2, dur / 3 - 0.075, amp2, 0.075, 0)
  cps:k = linseg:k(pch1, dur / 3, pch1, dur / 3, pch2, dur / 3, pch2)
  vib:k = oscil:k(cps / 50, 4.6, 1)
  tmb:k = linseg:k(tmb1, dur / 3, tmb1, dur / 3, tmb2, dur / 3, tmb2)
  cf1:k = table:k(tmb, 51, 1)
  bw1:k = table:k(tmb, 52, 1)
  cf2:k = table:k(tmb, 53, 1)
  bw2:k = table:k(tmb, 54, 1)
  cf3:k = table:k(tmb, 55, 1)
  bw3:k = table:k(tmb, 56, 1)
  cf4:k = table:k(tmb, 57, 1)
  bw4:k = table:k(tmb, 58, 1)
  a1:a = buzz(amp, cps + vib, int(sr / (2 * (cps + vib))), 1)
  a2:a = reson(a1, cf1, bw1)
  a2 = reson(a2, cf2, bw2)
  a2 = reson(a2, cf3, bw3)
  a2 = reson(a2, cf4, bw4)
  sig:a = balance(a2, a1)
  outall sig
endin

instr 2

  dur:i = p3
  pch1:i = cpspch(p5)
  pch2:i = cpspch(p6)
  tmb1:i = p7
  tmb2:i = p8
  amp1:i = p9
  amp2:i = p10
  inoise:i = p11

  amp:k = linseg:k(0, 0.075, amp1, dur / 3 - 0.075, amp1, dur / 3, amp2, dur / 3 - 0.075, amp2, 0.075, 0)
  cps:k = linseg:k(pch1, dur / 3, pch1, dur / 3, pch2, dur / 3, pch2)
  vib:k = oscil:k(cps / 50, 4.6, 1)
  tmb:k = linseg:k(tmb1, dur / 3, tmb1, dur / 3, tmb2, dur / 3, tmb2)
  cf1:k = table:k(tmb, 51, 1)
  bw1:k = table:k(tmb, 52, 1)
  cf2:k = table:k(tmb, 53, 1)
  bw2:k = table:k(tmb, 54, 1)
  cf3:k = table:k(tmb, 55, 1)
  bw3:k = table:k(tmb, 56, 1)
  cf4:k = table:k(tmb, 57, 1)
  bw4:k = table:k(tmb, 58, 1)
  a0:a = rand:a(amp)
  a1:a = buzz(amp, cps + vib, int(sr / (2 * (cps + vib))), 1)
  a2:a = reson(a1 * (1 - inoise) + a0 * inoise, cf1, bw1)
  a2 = reson(a2, cf2, bw2)
  a2 = reson(a2, cf3, bw3)
  a2 = reson(a2, cf4, bw4)
  sig:a = balance(a2, a1)
  outall sig
endin
</CsInstruments>
<CsScore>
// CF AND BW FOR 4-POLE RESON COMBO

//     st   dur       pch1 pch2 tmb1 tmb2 amp1 amp2
i 1 0  2.5 0 7.09667 7.10167 .1 .2 1.53 1.22
i 1 .3 2.9 0 7.09333 7.09500 .9 .8 1.22 1.53
i 1 .7 2.5 0 7.06167 7.05500 .6 .7 1.83 .916
e
</CsScore>
</CsoundSynthesizer>

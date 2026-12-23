<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3507-modern.csd: Et Vitam Venturi III, a New Rendition
// Arthur B. Hunkins. From The Csound Book, CD-ROM chapter 35. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i    = ftgen(1, 0, 2048, 10, 1)  // SINE
Curve@global:i   = ftgen(2, 0, 512, 8, 0, 256, .3, 256, 1, 256, 2)  // LOUDNESS CURVE
Bells@global:i   = ftgen(3, 0, 8, -2, .44, .42, .39, .37, .31, .29, .24, .22)  // THE EIGHT BELLS: MODULATOR FREQUENCIES
Quarter@global:i = ftgen(4, 0, 8193, -9, .25, 1, 0)  // A QUARTER OF A SINE, FOR THE PANNING

gfreq1@global:i = 400     // the first pitch, from 350 to 500 HZ
gcar@global:i = 1         // modulation: 1 = little, 2 = little, variable, 3 = a lot, 4 = a lot, variable
gcar1@global:i = (gcar == 1 ? 0.38 : 1.1)

instr 10                  // the work of score-11: random times and bells
  seed p4                 // 0: another piece every time
  dur:i = random:i(13, 19)
  event_i "i", 1, 0, dur, 1, 0, 5, 3
  event_i "i", 1, dur, 99, 2, 0, 6, 0
  event_i "i", 1, 33, 3, 0, 0, 0, 3
  ix:i = random:i(0.7, 1.2)
  event_i "i", 2, 36, 99, 0, 0, 7, 0, ix
  ion:i = random:i(48, 58)
  bell:i = random:i(0, 40)
  ix = random:i(0.7, 1.2)
  event_i "i", 3, ion, 99, int(bell), 0, 7, 0, ix
  icount:i = 0
  while icount < 10 do
  // end the old bell in six seconds, rest, and start a new one
  istart:i = 70 + 33 * icount
  ins:i = 2 + icount % 2
  event_i "i", ins, istart, 6, 0, 0, 0, 6, 0
  rest:i = random:i(5, 15)
  bell = random:i(0, 40)
  ix = random:i(0.7, 1.2)
  event_i "i", ins, istart + 6 + rest, 99, int(bell), 0, 7, 0, ix
  icount = icount + 1
  od
  event_i "i", 2, 400, 6, 0, 0, 0, 6, 0
  rest = random:i(5, 15)
  event_i "i", 1, 406 + rest, 99, 2, 0, 6, 0
  event_i "i", 3, 432, 6, 0, 0, 0, 6, 0
  dur = random:i(14, 20)
  event_i "i", 1, 432, dur, 0, 0, 0, 3
  event_i "i", 1, 432 + dur, 99, 1, 0, 5, 0
  event_i "i", 1, 461, 4.5, 0, 0, 0, 4.5
endin

instr 1                   // the fundamental
  tigoto skip             // a tied note keeps its frequency
  freq:i = gfreq1
  if p4 == 2 igoto over
  iamp:i = 0.24
  ipan:i = 1
  camp:i = (gcar > 2 ? 0.3 : 0)
  igoto skip
over:
  iamp = 0.382
  ipan = 2
  camp = (gcar > 2 ? 0.7 : 0.2)
skip:
  kamp:k = linen:k(1, p6, p3, p7)
  kamp = table:k(kamp * 511, 2)
  amp2:k = linseg:k(0, p6, 1, p3 - p6 - p7, 1, p7, camp * 0.5)
  amp2 = table:k(amp2 * 511, 2)
  krand:k = randi:k(kamp * freq * 0.0086, 500, -0.5) // random frequency modulation
  a1:a = foscil(iamp * kamp, freq + krand, 1, 1, amp2 * camp, 1, -1)
  kpan:k = (ipan == 1 ? amp2 * 0.5 : 1 - (amp2 * 0.5))
  a2:a, a3:a, a4:a, a5:a pan a1, kpan, 1, 4, 1
  outch 1, a2, 2, a3
  if p3 < 99 goto fin
  ihold
fin:
endin

instr 2, 3                // the bells. each one changes the frequency of the next
  tigoto skip
  freq:i = gfreq1
  ipan:i = (p4 < 20 ? 1 : 2)
  camp:i = (int(gcar * 0.5) == (gcar * 0.5) ? p8 : gcar1)
  camp = (gcar == 2 ? camp * 0.4 : camp)
  div:i = int(p4 / 8)
  fac:i = p4 - (div * 8)  // which of the eight bells
  cfreq:i = table:i(fac, 3)
  cfreq2:i = (p4 > 23 ? -cfreq : cfreq)
  freq2:i = gfreq1 * cfreq2
  freq3:i = gfreq1 + freq2
  // stay between 260 and 1050 HZ
  freq3 = (freq3 > 1050 ? gfreq1 - freq2 : freq3)
  gfreq1 = (freq3 < 260 ? gfreq1 - freq2 : freq3)
skip:
  amp:k = linen:k(1, p6, p3, p7)
  amp = table:k(amp * 511, 2)
  amp2:k = linseg:k(0, p6, 1, p3 - p6 - p7, 1, p7, 0.5)
  amp2 = table:k(amp2 * 511, 2)
  krand:k = randi:k(amp * freq * 0.0028, 500, -0.5)
  a1:a = foscil(0.424 * amp, freq + krand, 1, cfreq, amp2 * camp, 1, -1)
  kpan:k = (ipan == 1 ? 0.5 - (amp2 * 0.5) : (amp2 * 0.5) + 0.5)
  a2:a, a3:a, a4:a, a5:a pan a1, kpan, 1, 4, 1
  outch 1, a2, 2, a3
  if p3 < 99 goto fin
  ihold
fin:
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  seed
i 10   0     .1   5
f0 466
</CsScore>
</CsoundSynthesizer>

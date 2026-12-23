<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3902-modern.csd: A Voice through Random Comb Filters
// Jon Christopher Nelson. From The Csound Book, CD-ROM chapter 39. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Env@global:i = ftgen(1, 0, 1024, 8, 0, 299, .5, 100, 1, 226, 1, 100, .5, 299, 0)  // ENVELOPE OF EVERY GRAIN

ga1@global:a init 0

instr 3                             // the sound that goes into the filters
  env:k = linseg:k(0, 0.1, 1, p3 - 0.2, 1, 0.1, 0)
  a1:a = diskin2:a(p4, 1, p5, 1)    // 1, 1: original speed, and a loop
  ga1 = a1 * env * p6
endin

instr 2                             // a random stream of comb filter grains
doagain:
  rrate:k = randh:k(p5, p4, -1)     // rate deviation
  rate:k = p4 + rrate
  time:k = 1 / rate                 // grain duration
  revtime:k = time / 5
  place:k = randh:k(0.5, rate, -1)  // -.5 to .5, for the pan
  chnl1:k = place + 0.5
  rcps:k = randh:k(p6, rate, -1)    // random pitch, in octaves
  rcps = abs(rcps) + p7             // above the base
  oct:i = i(rcps)
  oct = (oct < 4 ? p7 : oct)
  dur:i = (i(time) > 0 ? i(time) : 0.1)
  lpt:i = 1 / cpsoct(oct)           // the loop time makes the pitch
  timout 0, dur, comb
  reinit doagain
comb:
  env:k = oscil1(dur / 4, 1, dur / 2, 1) // the grain
  env2:k = oscil1(0, 1, dur, 1)     // smoothing 1elope
  a1:a = ga1 * env
  acomb:a = comb(a1, revtime, lpt)
  acomb = acomb * env2
  rireturn
  blnc:a = balance(acomb, a1)
  blnc = blnc * p8
  outch 1, blnc * chnl1, 2, blnc * (1 - chnl1)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  file          skip  amp
i 3    0     24   "voice.flac"  0     1

// ONE STREAM
//ins  strt  dur    rate  dev  octs  base  amp
i 2    0     8      4     2.1  3     7     1.2

// SIX STREAMS
//ins  strt  dur    rate  dev  octs  base  amp
i 2    8     16     4     2.1  3     7     .42
i 2    8.03  15.97  7     3    3     7     .42
i 2    8.06  15.94  11    4    3     8     .42
i 2    8.09  15.91  5     2    3     6     .42
i 2    8.12  15.88  16    8    3     8     .42
i 2    8.15  15.85  9     4    3     7     .42
</CsScore>
</CsoundSynthesizer>

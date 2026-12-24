<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-buzzly-modern.csd: Buzz with Four Filters
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

instr 1

  // linen    amp,   rise, dur, fall
  fen1:k = linen:k(1000, 0.5 * p3, p3, 0.5 * p3)
  fen2:k = linen:k(2000, 0.5 * p3, p3, 0.5 * p3)

  // buzz     pitch, amp, #partials, function
  abuzz:a = buzz(p5, p4, 10, 1)
  res1:a = reson(abuzz, fen1, 100)
  ton1:a = tone(abuzz, fen1)
  res2:a = reson(abuzz, fen2, 200)
  ton2:a = tone(abuzz, fen2)
  fin:a = balance(res1 + ton1 + res2 + ton2, abuzz)
  outall fin * 0.0305
endin
</CsInstruments>
<CsScore>
// score
//   istart idur ifq  ivol (1000-10000)
i 1 0 2 220 20
i 1 0 4 330 20
i 1 4 2 280 10

e
</CsScore>
</CsoundSynthesizer>

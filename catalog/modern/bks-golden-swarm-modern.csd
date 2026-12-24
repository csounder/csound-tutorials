<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-golden-swarm-modern.csd: A Swarm on a Golden Scale
// Victor Lazzarini. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// by Victor Lazzarini

seed 0
gir@global:i = (1 + sqrt(5)) / 2  // golden ratio
icf:i = 4000                      // scale centre
instr 1999                        // the end
  event_i "e", 0, 30
endin

instr 1
  dur:i = 5                       // max dur
  ist:i = 0.01                    // min start time
  step:i = floor(birnd(28))
  iff:i = gir^(step / 9)
  amp:i = p4
  freq:i = p5 * iff
  att:i = rnd(0.05)
  ka:k = expseg:k(0.001, att, amp, p3 - att, 0.001)
  kf:k = expseg:k(freq, att, freq, p3 - att, freq * (1 + birnd(0.2)))
  sig:a = oscili(ka, kf)
  outall sig
  schedule(1, ist + rnd(ist), rnd(dur), rnd(0.1), p5)
endin

schedule(1, 0, 5, 0.1, icf)
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>

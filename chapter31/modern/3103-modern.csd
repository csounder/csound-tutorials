<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3103-modern.csd: CHAOS: A New Opcode, without C
// New in this edition, for chapter 31 of The Csound Book. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// The opcode of this chapter, written in Csound itself. chaos.c is the same in C.
opcode chaos(seed:i, growth:k, freq:O):(a)    // the last argument is optional, 0 if missing
  x:k init seed
  phase:k init 0
  out:a init 0
  stepSize:k = freq > 0 ? freq / sr : 1
  n:k = 0
  while n < ksmps do
    phase += stepSize
    if phase >= 1 then
      phase -= 1
      x = growth * x * (1 - x)                // the logistic map
    endif
    out[n] = 2 * x - 1
    n += 1
  od
  xout(out)
endop

instr 3103                                    // from order to chaos
  sound:a = chaos(0.3, line:k(p4, p3, p5), p6)
  outall(dcblock2(sound) * linseg:k(0, 0.02, 1, p3 - 0.12, 1, 0.1, 0) * 0.35)
endin
</CsInstruments>
<CsScore>
// 880 VALUES A SECOND: THE PERIOD DOUBLES, AND DOUBLES AGAIN
//ins   strt  dur  growth1  growth2  freq
i 3103  0     10   3        3.99     880

// A NEW VALUE FOR EVERY SAMPLE
//ins   strt  dur  growth1  growth2  freq
i 3103  10.5  2    3.7      3.99     0
</CsScore>
</CsoundSynthesizer>

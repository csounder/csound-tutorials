<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3201-modern.csd: IMPULSE: The First Opcode of the Chapter
// New in this edition, for chapter 32 of The Csound Book. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// The opcode impulse, written in Csound itself. impulse.c is the same in C.
opcode impulse(amp:i):(a)
  isFirstTime:k init 1                       // the internal state
  out:a = 0                                  // everything is zero...
  if isFirstTime == 1 then
    out[0] = amp                             // ...except the first sample of the note
    isFirstTime = 0
  endif
  xout(out)
endop

instr 3201                                   // an impulse rings three filters
  click:a = impulse(p4)
  bar:a = mode(click, p5, 400) + mode(click, p5 * 2.76, 300) * 0.5 + mode(click, p5 * 5.4, 200) * 0.25
  outall((click + bar * p6) * linseg:k(1, p3 - 0.05, 1, 0.05, 0))
endin
</CsInstruments>
<CsScore>
// THE IMPULSE ALONE
//ins   strt  dur  amp  freq  ring
i 3201  0     .5   .5   440   0
i 3201  .5    .5   .5   440   0

// THE SAME IMPULSE AS A MALLET
//ins   strt  dur  amp  freq  ring
i 3201  1.5   2    .5   440   .6
i 3201  2     2    .5   550   .6
i 3201  2.5   2    .5   660   .6
i 3201  3     3    .5   880   .6
</CsScore>
</CsoundSynthesizer>

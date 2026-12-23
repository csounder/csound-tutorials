<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1704-modern.csd: Making Popcorn
// Russell Pinkston. From The Csound Book, chapter 17. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1704                                   // a popcorn simulator
  random:k = rand(0.5, p7)                   // p7 is the random seed
  longest:k = init(p5)                       // begin with the longest possible gap
  longest = expseg(p5, p3 / 2, p6, p3 / 2, p5)
start:
  chance:i = 0.5 + i(random)                 // between 0 and 1
  gap:i = 0.035 + chance * i(longest)
  width:k = 50 + 100 * chance                // each pop is a little different
  timout 0, gap, pop
  reinit start
pop:
  env:a = expseg(0.0001, 0.005, 1, 0.07, 0.0001)
  rireturn                                   // nothing below here starts again
  outall(reson(rand:a(p4), 400, width, 2) * env)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp   maxgap  mingap  seed
i 1704  0     30   0.48  5       .035    .12345
</CsScore>
</CsoundSynthesizer>

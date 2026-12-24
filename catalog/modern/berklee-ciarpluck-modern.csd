<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-ciarpluck-modern.csd: Six Ways to Pluck
// Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// pluck        kamp,kcps,icps,ifn,imeth[,IPARM1,IPARM2]
// kamp =  amplitude
// kcps
// icps =  intended pitch, see the book
// ifn  =  file no of a stored function used to init cyclic decay buffer 0=rand
// imeth = p4 method of natural decay
// 1 = simple averaging
// 2 = stretched averaging
// 3 = simple drum
// 4 = stretched drum
// 5 = weighted averaging
// 6 = 1st order recrsive filter

instr 1
  meth:i = p4
  strch1:i = p5
  strch2:i = p6

  apluck:a = pluck(0.61, 220, 220, 0, meth, strch1, strch2)
  outall apluck
endin
</CsInstruments>
<CsScore>
// PLUCK.SCO
//  pluck        kamp,kcps,icps,ifn,imeth[,iparm1,iparm2]
// KAMP = AMPLITUDE
// KCPS
// ICPS = INTENDED PITCH, SEE THE BOOK
// Ifn = file no of a stored function used to init cyclic decay buffer 0=rand
// IMETH = P4 METHOD OF NATURAL DECAY
// 1 = SIMPLE AVERAGING
// 2 = STRETCHED AVERAGING
// 3 = SIMPLE DRUM
// 4 = STRETCHED DRUM
// 5 = WEIGHTED AVERAGING
// 6 = 1ST ORDER RECRSIVE FILTER

i 1 0 2 1 1 1
f 0 3
s
i 1 0 2 2 1 1
f 0 3
s
i 1 0 2 3 1 1
f 0 3
s
i 1 0 2 4 1 1
f 0 3
s
i 1 0 2 5 .5 .5
f 0 3
s
i 1 0 2 6 1 1
e
</CsScore>
</CsoundSynthesizer>

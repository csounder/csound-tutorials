<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-60_23_2-modern.csd: Phase Vocoder: Speech Changing Pitch
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// accci:      60_23_2.orc
// synthesis:  phase vocoder(60)
// kfmod variable(23)
// transposition control by LINSEG, speech1.pvc(2)
// coded:      jpg 12/93

instr 1                      // *****************************************************************
  dur:i = p3
  beg:i = p4
  fqsc:i = cpspch(p5) / 200  // scale frequency down, towards unity
  mid:i = p6                 // assuming fundamental of 200 Hz...
  end:i = p7

  timpnt:k = line:k(0, dur, 5.1)
  kfmod:k = linseg:k(beg, dur / 2, mid, dur / 2, end)
  aout:a = pvoc(timpnt, fqsc * kfmod, "speech1.pvc")
  outall aout
endin
</CsInstruments>
<CsScore>
// ACCCI: 60_23_2.SCO
// coded: jpg 12/93

// score
//            idur  ibeg    ipch  imid   iend
i 1 0.0 5 .5 8.00 .4  .8
i 1 +   . .9 7.09 1.0 .7
e
</CsScore>
</CsoundSynthesizer>

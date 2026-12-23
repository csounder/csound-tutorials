<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-60_22_1b-modern.csd: Phase Vocoder: Speech at Many Speeds
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// accci:      60_22_1b.orc
// synthesis:  phase vocoder(60)
// ktimpnt variable(22)
// pointer control by LINSEG, speech1.pvc(1B)
// coded:      jpg 12/93

instr 1  // *****************************************************************
  dur:i = p3
  ifmod:i = p4

  timpnt:k = linseg:k(0, dur / 6, 1.1, dur / 6, 1.2, dur / 24, 1.3, 3 * dur / 24, 1.6, dur / 2, 5)

  aout:a = pvoc(timpnt, ifmod, "speech1.pvc", 0)
  outall aout
endin
</CsInstruments>
<CsScore>
// ACCCI: 60_22_1B.SCO
// coded: jpg 12/93

// score
//          idur   ifmod

i 1 0 5 1.0  // long note

i 1 6 3.8 .69

e
</CsScore>
</CsoundSynthesizer>

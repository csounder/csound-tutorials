<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-60_22_2-modern.csd: Phase Vocoder: Exponential Time
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// accci:      60_22_2.orc
// synthesis:  phase vocoder(60)
// ktimpnt variable(22)
// pointer control by EXPON, santur1.pvc(2)
// coded:      jpg 12/93

instr 1  // *****************************************************************
  dur:i = p3
  fildur:i = 5

  timpnt:k = expon:k(0.1, dur, fildur)
  aout:a = pvoc(timpnt, 1.0, "santur1.pvc")
  outall aout
endin

instr 2  // *****************************************************************
  dur:i = p3
  fildur:i = 5

  timpnt:k = expon:k(fildur, dur, 0.1)
  aout:a = pvoc(timpnt, 1.0, "santur1.pvc")
  outall aout
endin
</CsInstruments>
<CsScore>
// ACCCI: 60_22_2.SCO
// coded: jpg 12/93

// score
// idur
i 1 0 5  // forward up
i 2 5 10  // and backwards down
e
</CsScore>
</CsoundSynthesizer>

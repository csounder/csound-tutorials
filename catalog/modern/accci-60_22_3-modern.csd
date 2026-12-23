<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-60_22_3-modern.csd: Phase Vocoder: Scrubbing the Santur
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // sinus

// accci:      60_22_3.orc
// synthesis:  phase vocoder(60)
// ktimpnt variable(22)
// pointer control by LFO, santur1.pvc(3)
// coded:      jpg 12/93

instr 1         // *****************************************************************
  dur:i = p3
  fildur:i = 5  // original audio file length

  timpnt:k = oscil:k(fildur / 20, 0.25, 1, 0.75)
  timpnt = timpnt + fildur / 2
  aout:a = pvoc(timpnt, 1.0, "santur1.pvc")
  outall aout
endin
</CsInstruments>
<CsScore>
// ACCCI: 60_22_3.SCO
// coded: jpg 12/93

// GEN functions

// score
// idur

i 1 0 5
e
</CsScore>
</CsoundSynthesizer>

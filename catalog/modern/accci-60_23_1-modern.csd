<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-60_23_1-modern.csd: Phase Vocoder: Santur Changing Pitch
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 8193, 10, 1)  // sinus

// accci:      60_23_1.orc
// synthesis:  phase vocoder(60)
// kfmod variable(23)
// transposition control by EXPON, santur1.pvc(1)
// coded:      jpg 12/93

instr 1  // *****************************************************************
  dur:i = p3
  target:i = p4
  oct:i = octpch(p5)

  timpnt:k = line:k(0, dur, 5)
  kfmod:k = expon:k(0.1, dur, 0.1 + target)
  aout:a = pvoc(timpnt, cpsoct(oct - 0.3 * kfmod) / 440, "santur1.pvc")
  outall aout / 3
endin
</CsInstruments>
<CsScore>
// ACCCI: 60_23_1.SCO
// coded: jpg 12/93

// GEN functions
// carrier

// score
//            idur  itarget     ipch
i 1 0.0 5 3 10.00
i 1 6.0 1 1 9.11
i 1 +   . . 10.00
i 1 .   . . 10.02
e
</CsScore>
</CsoundSynthesizer>

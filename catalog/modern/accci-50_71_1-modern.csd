<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-50_71_1-modern.csd: Two Formants from a Pulse
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)

// accci:     50_71_1.orc
// synthesis: subtractive synthesis(50)
// two fixed formant regions(71)
// buzz pulse as source(1)
// coded:     jpg 11/93

instr 1                              // *****************************************************************
  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  nmh:i = sr / 2 / fqc

  src:a = buzz(amp, fqc, nmh, 1)     // buzz source

  a1:a = reson(src, 1000, 100, 0)    // formant regions
  a2:a = reson(a1, 3000, 500, 0)

  sig:a = balance(a2, src)           // in/out balance
  sig = linen:a(sig, 0.1, dur, 0.1)  // envelope
  outall sig * 4
endin
</CsInstruments>
<CsScore>
// ACCCI: 50_71_1.SCO
// coded: jpg 11/93

// GEN functions
// sinus

// score

t 0 300

//        idur  iamp   ipch
i 1 0 2 .244 7.00
i 1 + 1 .    7.02
i 1 . . .    7.04
i 1 . . .    7.05
i 1 . . .    7.07
i 1 . . .    7.09
i 1 . . .    7.11
i 1 . 2 .    8.00

s
t 0 60

i 1 1 1 .122 7.00
i 1 . . .    7.04
i 1 . . .366 7.07
i 1 . . .122 8.00

e
</CsScore>
</CsoundSynthesizer>

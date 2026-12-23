<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-60_01_1-modern.csd: Four Partials, a Test Tone
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 2048, 10, 1, 1, 1, 1)  // 4 partials

// accci:      60_01_1.orc
// synthesis:  phase vocoder(60)
// testfiles(01)
// 4 partials, 1 second(1)
// coded:      jpg 8/93

instr 1  // *****************************************************************
  amp:i = p4
  ifq:i = p5

  a1:a = oscil:a(amp, ifq, 11)
  outall a1
endin
</CsInstruments>
<CsScore>
// ACCCI: 60_01_1.SCO
// coded: jpg 8/93

// GEN functions
// carrier

// score

//      idur  iamp   ifq
i 1 0 1 .244 1000
e
</CsScore>
</CsoundSynthesizer>

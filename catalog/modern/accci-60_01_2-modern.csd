<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-60_01_2-modern.csd: Four Partials, Longer Test Tone
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 2048, 10, 1)  // sinus

// accci:      60_01_2.orc
// synthesis:  phase vocoder(60)
// testfiles(01)
// 4 partials, .2 seconds(2)
// coded:      jpg 8/93

instr 1  // *****************************************************************
  amp:i = p4 / 4

  a1:a = oscili:a(amp, 1000, 11)
  a2:a = oscili:a(amp, 2200, 11)
  a3:a = oscili:a(amp, 4400, 11)
  a4:a = oscili:a(amp, 8000, 11)

  a1 = a1 + a2 + a3 + a4
  outall a1
endin
</CsInstruments>
<CsScore>
// ACCCI: 60_01_1.SCO
// coded: jpg 8/93

// GEN functions
// carrier

// score

//      idur  iamp
i 1 0 .2 .244
e
</CsScore>
</CsoundSynthesizer>

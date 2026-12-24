<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-shear-modern.csd: Delay for the Negative Half
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                 // Delays negative half of signal

  levl:i = p4 * 2       // Output level
  idelay:i = p5 / 1000  // Delay in ms
  imix:i = p6           // Mix: 0=Neg 1=Pos

  ain:a = soundin("dl_break1.aif")

  pos:a = limit:a(ain, 0, 0.65)
  neg:a = limit:a(ain, -0.65, 0)
  del:a = delay(neg, idelay)
  amix:a = pos * imix + del * (1 - imix)
  outall amix * levl

endin
</CsInstruments>
<CsScore>
// Delay in ms

//  Strt Leng Levl Delay Balance+/
i 1 0.00 1.50 1.00 5.00  0.50
i 1 2.00 .    .    .     0.75
i 1 4.00 .    .    .     0.25
i 1 6.00 .    .    50.0  0.50
e
</CsScore>
</CsoundSynthesizer>

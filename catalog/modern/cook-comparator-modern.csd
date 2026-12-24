<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-comparator-modern.csd: Comparator
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1  // Comparator (Input > 0)
  setksmps 1

  levl:i = p4
  bal:i = p5

  ain:a = soundin("marimba.aif")

  kin:k = downsamp(ain)
  kcom:k = (kin > 0 ? 0.35 : -0.35)
  acom:a = upsamp(kcom)
  outall acom * bal + ain * (1 - bal)

endin

instr 2  // Comparator (Input1 > Input2)
  setksmps 1

  levl:i = p4

  ain1:a = soundin("marimba.aif")
  ain2:a = soundin("oboe.aif")

  kin1:k = downsamp(ain1)
  kin2:k = downsamp(ain2)
  kcom:k = (kin1 > kin2 ? 0.35 : -0.35)
  acom:a = upsamp(kcom)
  outall acom * levl

endin
</CsInstruments>
<CsScore>
// Input > 0
//    Strt  Leng  Levl  Mix(0=Input, 1=Output)
i 1 0.00 1.47 1.00 1.00

// Input1 > Input2
//  Strt Leng Levl
i 2 2.00 1.47 1.00
</CsScore>
</CsoundSynthesizer>

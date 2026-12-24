<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-fog-modern.csd: A Drum Loop in Fog
// Gadi Sassoon. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2097152, 1, "eisenberg phrazett.aif", 0, 4, 1)
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)

instr 1414
  a3:a = linseg:a(0, p3 * 0.01, 1, p3 * 9, 1, p3 * 0.03, 0)
  i1:i = sr / ftlen(1.7)    // speed factor (relative to sr and table length)
  a2:a = phasor:a(i1 * p5)  // phase input for speed
  a1:a = fog(0.458, 200, p4 * 2, a2 * 0.2, 0.1, 0.5, 0.01, 0.01, 0.0, 2, 1, 2, p3, 0, 1)
  outall a1 * a3
endin
</CsInstruments>
<CsScore>
//    start   dur xptch   xspd

i 1414 0 20 1 1
</CsScore>
</CsoundSynthesizer>

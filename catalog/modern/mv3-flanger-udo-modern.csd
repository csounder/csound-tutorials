<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-flanger-udo-modern.csd: A Flanger from Macros
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// Esempio Cap3.13_macros

// flangerx

opcode FX_Flanger(sig1:a, depthx:i, rate1x:i):(a, a)

  lfx1:a = oscili:a(depthx / 2000, rate1x, 1)
  lfx1 = lfx1 + depthx / 2000

  fl1:a = flanger(sig1, lfx1 + 0.25 / 1000, 0.5)
  fl2:a = flanger(sig1, lfx1 + 0.25 / 1000, 0.5)
  left:a = fl1 * 0.5
  right:a = fl2 * 0.5

  xout left, right  // write output

endop

// declick

opcode declick(ain:a):a

  env:a = linseg:a(0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0)
  xout ain * env    // apply envelope and write output

endop

instr 1

  a1:a = pluck(0.6, 440, 220, 0, 1)
  a2:a, a3:a FX_Flanger a1, 2, 1.5
  adeclick:a = declick((a2 + a3))
  outs adeclick, adeclick

endin
</CsInstruments>
<CsScore>
i 1 0 8
</CsScore>
</CsoundSynthesizer>

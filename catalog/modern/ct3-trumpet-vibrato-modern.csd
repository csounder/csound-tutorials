<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-trumpet-vibrato-modern.csd: A Tone with Vibrato
// Skupinsk. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, .8, 1, .6, .4)
Tab2@global:i = ftgen(2, 0, 512, 10, 1)
Tab3@global:i = ftgen(3, 0, 512, 10, .5, .7, .3, .9)

instr 1
  i1:i = cpspch(p4)
  k2:k = expseg:k(0.01, p3 * 0.25, 2000, p3 * 0.65, 1500, p3 * 0.1, 0.01)
  k1:k = oscil:k(i1 * 0.02, 7, 2)
  a1:a = oscili:a(k2, i1 + k1, 3)
  outall a1 / 2341
endin
</CsInstruments>
<CsScore>
i 1 1 5 8.09
i 1 8 2 8.04
</CsScore>
</CsoundSynthesizer>

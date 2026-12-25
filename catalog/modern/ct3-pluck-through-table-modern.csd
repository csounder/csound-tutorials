<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-pluck-through-table-modern.csd: A String through a Shaping Table
// Paris Smaragdis. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1025, -8, -.3, 200, -.3, 312, 0, 312, .3, 200, .3)
Tab3@global:i = ftgen(3, 0, 1025, -7, -.5, 200, -.5, 312, 0, 312, .5, 200, .5)

instr 1  // distortion guitar (ks-ws)
  ikfreq:i = cpsmidinn(p4)
  freq:k = cpsmidinn(p4)
  iveloc:i = p5
  gate:k = linenr:k(iveloc / (128 * 3), 0, 0.1, 0.1)

  k1:k = oscil:k(0.1, 6, 1)
  a1:a = pluck(2, freq / 2 + k1, ikfreq / 2, 0, 2, 3)
  a1 = table:a(a1 + 0.5, 3, 1)
  a1 = butterlp(a1, 3000)
  ga1@global:a = a1 * 2.05 * gate
endin

instr 129
  ga1 = butterhp(ga1, 20)
  ab:a = ga1
  a1:a = reverb2(ga1, 2.1, 0.2)
  outall a1 / 4 + ab
  ga1 = 0
endin
</CsInstruments>
<CsScore>
i 129 0 12
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>

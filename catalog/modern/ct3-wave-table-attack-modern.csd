<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-wave-table-attack-modern.csd: Waveshaping that Moves
// Paris Smaragdis. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab5@global:i = ftgen(5, 0, 513, 3, -1, 1, 0, 0, 3, 0, -10.5, 0, 6)
Tab100@global:i = ftgen(100, 0, 128, 7, 0, 128, 1)

instr 1  // waveshaping
  cps:i = cpsmidinn(p4)
  iamp:i = 256 * p5 / 127
  iscale:i = iamp * 20
  kamp:k = linseg:k(0, 0.01, iamp, 0.35, iamp - 30, 5, 0)
  tabmov:k = linseg:k(0, 0.01, 512, 0.35, 1024, 2, 1536, 5, 0)
  wtosc:a = oscil:a(kamp, cps, 1)
  sig:a = table:a(wtosc + 256 + tabmov, 5, 0, 0, 1)
  aeg:a = linenr:a(iscale, 0.01, 0.5, 0.01)
  outall (sig * aeg) / 32768
endin
</CsInstruments>
<CsScore>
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

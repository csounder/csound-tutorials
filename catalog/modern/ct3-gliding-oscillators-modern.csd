<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-gliding-oscillators-modern.csd: Three Detuned Oscillators with Vibrato
// Paris Smaragdis. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab3@global:i = ftgen(3, 0, 4096, 7, -1, 96, 1, 4000, -1)

instr 1  // slow strings (sub)
  freq:k = cpsmidinn(p4)
  iveloc:i = p5
  gate:k = linenr:k(iveloc / 128, 0, 0.5, 0.1)

  k1:k = linseg:k(0, 0.5, 0.703, 0.5, 0.549)
  k2:k = oscil:k(freq * 0.005, 3, 1)
  a1:a = oscil:a(k1, freq + k2, 3)
  a2:a = oscil:a(k1, freq + k2 + 1, 3)
  a3:a = oscil:a(k1, 2 * (freq + k2), 3)
  a1 = butterlp(a1 + a2 + a3, 1200)
  outall a1 / 4 * gate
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

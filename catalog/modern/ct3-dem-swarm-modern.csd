<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-dem-swarm-modern.csd: Swelling Swarm with Reverb
// Paris Smaragdis. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 7, -1, 24, 1, 1000, -1)

instr 1  // celesta (add)
  freq:k = cpsmidinn(p4)
  iveloc:i = p5
  gate:k = linenr:k(iveloc / (128 * 3), 0, 1, 0.1)

  k1:k = line:k(32000, 2, 0)
  k2:k = oscil:k(1000, 3, 1)
  k1 = k1 + k2
  a1:a = oscil:a(k1, freq + k2 * 0.005, 1)
  a2:a = oscil:a(k1, 4.1 * freq + k2 * 0.005, 1)
  // out      (a1 + a2/2) * kgate
  ga1@global:a = (a1 + a2 / 2) * gate
endin

instr 2
  ikfreq:i = cpsmidinn(p4)
  freq:k = cpsmidinn(p4)
  iveloc:i = p5
  gate:k = linenr:k(iveloc / 128, 0, 0.1, 0.1)

  a1:a = pluck(35000, freq / 2, ikfreq / 2, 0, 1)
  a1 = butterlp(a1, 100)
  // out      a1 * kgate * 7
  ga1 = ga1 + a1 * gate * 7
endin

instr 3  // slow strings (sub)
  freq:k = cpsmidinn(p4)
  iveloc:i = p5
  gate:k = linenr:k(iveloc / 128, 0, 0.5, 0.1)

  k1:k = linseg:k(0, 0.5, 32000, 0.5, 25000)
  k2:k = oscil:k(freq * 0.005, 3, 1)
  a1:a = oscil:a(k1, freq + k2, 2)
  a2:a = oscil:a(k1, freq + k2 + 1, 2)
  a3:a = oscil:a(k1, 2 * (freq + k2), 2)
  a1 = butterlp(a1 + a2 + a3, 1200)
  // out      a1/4 * kgate
  ga1 = ga1 + a1 / 4 * gate
endin

instr 129
  ga1 = butterhp(ga1, 20)
  ab:a = ga1
  a1:a = reverb2(ga1, 1.7, 0.5)
  outall ((ab + a1 / 10)) / 46152
  // out      ga1
  ga1 = 0
endin
</CsInstruments>
<CsScore>
i 129 0 30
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

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 17.6 0.66 48 100
i 3 18.2 0.66 55 80
i 3 18.8 0.66 60 90
i 3 19.4 0.66 63 85
i 3 20   0.66 67 95
i 3 20.6 0.66 72 110
i 3 21.2 0.66 70 90
i 3 21.8 1.32 67 80
i 3 23   3    48 85
i 3 23   3    60 85
i 3 23   3    63 85
i 3 23   3    67 85
</CsScore>
</CsoundSynthesizer>

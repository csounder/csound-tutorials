<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-cross-noise-modern.csd: A Voice Shapes Noise
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab3@global:i = ftgen(3, 0, 8192, 20, 2)

instr 1
  note:i = p4
  ipch:i = note / 60
  ip6:i = 0.944882                      // controller 7, 0 to 1
  kp4:k init 0.801575                   // controller 8, .1 to 1
  kpch:k init 0.015748                  // controller 1, -2 to 2
  a1:a = rand:a(22050)
  a2:a = diskin:a("hellorcb.aif", ipch + kpch, 0, 1)
  a2 = a2 * 32768
  a3:a = cross2(a1 * kp4, a2, 512, 2, 3, 0.25)
  mgate:k = linsegr:k(0, 0.01, ip6, 1, 0)
  outall (a3 * mgate) / 252062
endin

instr 2
  note:i = p4
  ipch:i = note / 60
  ip6:i = 0.944882                      // controller 7, 0 to 1
  kp4:k init 0.801575                   // controller 8, .1 to 1
  kpch:k init 0.015748                  // controller 1, -2 to 2

  a1:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  a1 = a1 * 32768
  a2:a = diskin:a("hellorcb.aif", ipch + kpch, 0, 1)
  a2 = a2 * 32768
  a3:a = cross2(a1 * kp4, a2, 512, 2, 3, 0.95)
  mgate:k = linsegr:k(0, 0.01, ip6, 1, 0)
  outall (a3 * mgate) / 252062
endin

instr 3
  ip6:i = 0.944882                      // controller 7, 0 to 1
  kp4:k init 0.801575                   // controller 8, .1 to 1
  a1:a = rand:a(44100)
  a2:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  a2 = a2 * 32768
  a3:a = cross2(a1, a2, 512, 2, 3, 0.25)
  mgate:k = linsegr:k(0, 0.01, ip6, 1, 0)
  outall (a3 * mgate) / 252062
endin
</CsInstruments>
<CsScore>
i 3 0 17
s

s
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
</CsScore>
</CsoundSynthesizer>

<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-fibonacci-modern.csd: Harmonic Sweep with Fibonacci Numbers
// Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1025, 13, 1, 1, 0, 1)  // 1 2^0
Tab2@global:i = ftgen(2, 0, 1025, 13, 1, 1, 0, 1, 1)  // 2
Tab3@global:i = ftgen(3, 0, 1025, 13, 1, 1, 0, 1, 0, 1)  // 3
Tab4@global:i = ftgen(4, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 1)  // 5
Tab5@global:i = ftgen(5, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 1)  // 8
Tab6@global:i = ftgen(6, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)  // 13
Tab7@global:i = ftgen(7, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)  // 21
Tab11@global:i = ftgen(11, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)  // 21
Tab12@global:i = ftgen(12, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)  // 13
Tab13@global:i = ftgen(13, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 1)  // 8
Tab14@global:i = ftgen(14, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 1)  // 5
Tab15@global:i = ftgen(15, 0, 1025, 13, 1, 1, 0, 1, 0, 1)  // 3
Tab16@global:i = ftgen(16, 0, 1025, 13, 1, 1, 0, 1, 1)  // 2 2^1
Tab17@global:i = ftgen(17, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 1)  // 4
Tab18@global:i = ftgen(18, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 1)  // 6
Tab19@global:i = ftgen(19, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1)  // 10
Tab20@global:i = ftgen(20, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)  // 16
Tab21@global:i = ftgen(21, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)  // 26
Tab22@global:i = ftgen(22, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)  // 16
Tab23@global:i = ftgen(23, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1)  // 10
Tab24@global:i = ftgen(24, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 1)  // 6
Tab25@global:i = ftgen(25, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 1)  // 4 2^2
Tab26@global:i = ftgen(26, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 1)  // 8
Tab27@global:i = ftgen(27, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)  // 12
Tab28@global:i = ftgen(28, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)  // 20
Tab29@global:i = ftgen(29, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)  // 12
Tab30@global:i = ftgen(30, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 1)  // 8 2^3
Tab31@global:i = ftgen(31, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)  // 16
Tab32@global:i = ftgen(32, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)  // 24
Tab33@global:i = ftgen(33, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)  // 16 2^4
Tab34@global:i = ftgen(34, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)  // 32 ^5
Tab50@global:i = ftgen(50, 0, 1025, 10, 1)  // Sine

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

instr 1                     // Harmonic sweep generator.

  amp:i = 5000 * p5 / 127
  pitchb:i = cpsmidinn(p4)  // Pitch
  kb:k init 0               // controller 1, 0 to 3
  kpitch:k = portk(pitchb, kb, -1)
  tabl1:i = 1               // controller 1, 1 to 35
  tabl2:i = 18              // controller 2, 1 to 35
  lev3:k init 1.2           // controller 3, 0 to 2.4
  env:k = madsr:k(0.2, 1, amp, 5) // envelope

  a1:a = oscili:a(0.5, kpitch, 50, -1)
  a2:a = tablei:a(a1, tabl1, 1, 0.5)
  a3:a = tablei:a(a1, tabl2, 1, 0.5)

  aout:a = a2 * env + a3 * (1 - env)
  res3:a = clip(aout, 0, 30000)
  res4:a = nreverb(res3, 20, 0.3)
  outall (res4 * lev3) / 74473

endin
</CsInstruments>
<CsScore>
f 8 0 1025 13 1 1 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1  // 35

f 9 0 1025 13 1 1 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1  // 56

f 10 0 1025 13 1 1 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1  // 35

f 35 0 1025 13 1 1 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1  // 64 ^6

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>

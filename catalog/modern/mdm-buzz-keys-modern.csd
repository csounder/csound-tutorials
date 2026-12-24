<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-buzz-keys-modern.csd: How Many Harmonics?
// Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

instr 1
  cps:i = cpsmidinn(p4)
  amp:i = 0.305 * p5 / 127
  atk:i = rnd(0.02) + 0.003
  vol:k init 0.787402  // controller 7, 0 to 1
  ctrl:k init 8.93701  // controller 73, 1 to 64
  kmp:k = linsegr:k(0, atk, amp, 1, amp, 10, amp * 0.2, 1, 0)
  a1:a = buzz(kmp, cps, ctrl, 1)
  outs a1 * vol, a1 * vol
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

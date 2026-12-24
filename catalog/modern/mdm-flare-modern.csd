<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-flare-modern.csd: Flare
// Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 9, 1, 1, 0)  // GEN9
Tab2@global:i = ftgen(2, 0, 512, 7, 0, 256, 1, 256, 0)  // GEN7

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

instr 1

  note:k = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc, 0, 0.5, 0.01)

  k1:k = expseg:k(0.0116 * 0.001, 5 * 0.05, 0.0116, 5 * 0.7, 0.0116, 5 * 0.2, 0.0116 * 0.05) // ampseg
  // p9=scaling of cresc
  k2:k = expseg:k(0.5, 5 * 0.1, 20, 5 * 0.9, 20)          // indx seg
  k3:k = expseg:k(100 * 1.03, 5 * 0.05, 100, 5 * 0.95, 100) // carrier seg
  k4:k = expseg:k(200 * 1.02, 5 * 0.05, 200, 5 * 0.95, 200) // mod seg
  k5:k = expseg:k(200 * 1.05, 5 * 0.05, 200 * 0.95, 5 * 0.85, 200, 5 * 0.1, 200 * 5)
  k6:k = linseg:k(500, 5, 500 * 0.1)                      // p9=kcf
  k7:k = linseg:k(1000 * 0.5, 5, 1000 * 2)                // p10=kbw
  a1:a = foscili(k1, 1, note, 200, k2, 1, 0)
  a2:a = reson(a1, k6, k7, 0, 0)
  outs (a2 * gate) * 0.2, (a2 * gate) * 0.2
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

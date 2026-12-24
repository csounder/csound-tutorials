<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-buzztalk-modern.csd: Buzztalk
// Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // GEN10

// buzztalk - test of term analgoue model of speech
// uses slawson's formants

instr 1

  note:k = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc, 0, 2, 0.01)

  a1:a = buzz(0.543, note, 20, 1)  // p4=amp,p5=cps,p6=knh
  a2:a = reson(a1, 800, 150, 1, 0)
  a3:a = reson(a1, 1300, 150, 1, 0)
  a4:a = reson(a1, 2500, 200, 1, 0)
  a5:a = reson(a1, 2500, 300, 1, 0)

  a6:a = balance((a2 + a3 + a4 + a5), a1)
  outs a6 * gate, a6 * gate
  ga1@global:a = a6 * gate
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

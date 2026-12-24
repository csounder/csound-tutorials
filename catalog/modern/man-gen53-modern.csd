<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-gen53-modern.csd: An Impulse Response with Minimum Phase
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 131072, 1, "ir.wav", 0, 0, 1)
Tab2@global:i = ftgen(2, 0, 131072, 53, 1, 3)
Tab3@global:i = ftgen(3, 0, 1024, 20, 1, 1)
Tab4@global:i = ftgen(4, 0, 1024, 7, 0, 100, 0, 24, 1, 900, 1)
Tab5@global:i = ftgen(5, 0, 2048, 53, 4, 4, 3)

instr 1

  a1:a = diskin:a("fox.wav")
  a2:a = ftconv:a(a1, p5, 256)
  outall a2 * p4

endin
</CsInstruments>
<CsScore>
// impulse response
// minimum-phase version

// Hann window
// low-pass frequency response
// low-pass linear-phase IR

//         scale  IR
i 1 0 3 0.25 2
i 1 + 3 1    5
</CsScore>
</CsoundSynthesizer>

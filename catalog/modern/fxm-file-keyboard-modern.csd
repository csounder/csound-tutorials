<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-file-keyboard-modern.csd: Every Key Plays the Loop
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)

instr 1
  note:i = p4
  cps:i = cpsmidinn(p4)
  amp:i = 0dbfs * p5 / 127
  cut:k init 5076.38  // controller 73, 100 to 8000
  vib:k init 0        // controller 72, 0 to 12
  depth:k init 0      // controller 74, 0 to 2
  klfo:k = lfo:k(depth, vib)
  a1:a = diskin2:a("sa_Flavio_Arpeggio03.wav", rnd(1) + 1 + klfo)
  a1 = butterlp(a1, 100 + cut)
  outs a1 * 0.54, a1 * 0.54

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

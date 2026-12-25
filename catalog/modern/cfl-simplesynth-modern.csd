<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-simplesynth-modern.csd: Simple Synth
// Unknown author. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gsin@global:i = ftgen(1, 0, 1024, 10, 1)
gtri@global:i = ftgen(2, 0, 1024, 7, 0, 1024 / 4, 1, 1024 / 2, -1, 1024 / 4, 0)
gsaw@global:i = ftgen(3, 0, 1024, 7, 1, 1024, -1)
gbsq@global:i = ftgen(4, 0, 1024, 7, 1, 1024 / 2, 1, 0, -1, 1024 / 2, -1)

instr 1
  amp:k = 0.5
  frq:i = cpsmidinn(p4)
  enabled:k init 1  // Enable, 0 to 1
  sig:a = oscil:a(amp * enabled, frq, 2)

  outs sig * 0.5, sig * 0.5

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

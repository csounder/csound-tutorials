<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-partialmorphsynth001-modern.csd: Partial Morph Synth
// Unknown author. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gMndx@global:i = ftgen(1, 0, 32, -2, 0)
gMres@global:i = ftgen(2, 0, 1024, 10, 1)

seed 0

// Worker builds a repeatable initial harmonic bank, ready before first MIDI block.
ii:i = 0
while ii < 32 do
gTbl@global:i = ftgen(100 + ii, 0, 1024, 10, 1, ii / 31, (31 - ii) * ii / 480, ii * ii / 961)
tablew 100 + ii, ii, gMndx
ii += 1
od
turnon 13
instr 1999         // the end
  event_i "e", 0, 11
endin

instr 13
  Mtndx_:k init 0  // Modulation index, 0 to 30.99
  Mtndx:k = Mtndx_
  Mtndx = port(Mtndx, 0.1, -1)
  ftmorf Mtndx, gMndx, gMres
endin

instr 1
  amp:k = 0.5
  ifrq:i = cpsmidinn(p4)
  kfrq:k = ifrq
  sig:a = oscili:a(amp, kfrq, 2)
  outs sig * 0.45, sig * 0.45

endin
</CsInstruments>
<CsScore>
i 1999 0 11  // stops after 11 seconds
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
</CsScore>
</CsoundSynthesizer>

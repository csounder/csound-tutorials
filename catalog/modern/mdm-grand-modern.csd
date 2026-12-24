<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-grand-modern.csd: A Grand Piano from a SoundFont
// Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gi2@global:i = sfload("sf_GrandPiano.sf2")

// sfilist gi2
// sfplist gi2
sfpassign 0, gi2

instr 1  // Sound Font : Piano

  ifreq:i = cpsmidinn(p4)
  iamp:i = 2 * p5 / 127
  num:i = p4
  vel:i = p5

  kamp:k = linsegr:k(1, 1, 1, 0.1, 0)
  kfreq:k init 1
  a1:a, a2:a sfplay vel, num, kamp * iamp, kfreq, 0, 0
  outs a1 / 32768, a2 / 32768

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

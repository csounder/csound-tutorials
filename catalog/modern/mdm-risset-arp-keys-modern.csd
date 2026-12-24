<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-risset-arp-keys-modern.csd: Risset's Arpeggio on the Keys
// Jean-Claude Risset. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, 0, 0, 0, .7, .7, .7, .7, .7, .7)  // GEN10

instr 1                                               // Risset Arpeggio

  note:k = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127

  // p4   =   freq of fundamental (HZ)
  // p5   =   amp
  // p6   =   initial offset of freq - .03 HZ
  // init values correspond to freq. offsets for oscillators based on original p6

  i1:i = 1 * 0.03
  i2:i = 2 * 0.03
  i3:i = 3 * 0.03
  i4:i = 4 * 0.03

  mpenv:a = linenr:a(iveloc * 0.0473, 0.01, 1, 0.01)  // a simple envelope to prevent clicking.
  a1:a = oscili:a(mpenv, note, 1)                     // nine oscillators with the same amplitude env
  a2:a = oscili:a(mpenv, note + i1, 1)                // and waveform, but slightly different
  a3:a = oscili:a(mpenv, note + i2, 1)                // frequencies to create the beating effect
  a4:a = oscili:a(mpenv, note + i3, 1)
  a5:a = oscili:a(mpenv, note + i4, 1)
  a6:a = oscili:a(mpenv, note - i1, 1)
  a7:a = oscili:a(mpenv, note - i2, 1)
  a8:a = oscili:a(mpenv, note - i3, 1)
  a9:a = oscili:a(mpenv, note - i4, 1)
  outall (a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9)

endin
</CsInstruments>
<CsScore>
// RISSET'S ARPEGGIO SCORE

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

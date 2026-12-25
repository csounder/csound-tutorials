<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-detuned-bass-modern.csd: Detuned Bass
// René Nyffenegger. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1, 1, 1, 1, .7, .5, .3, .1)  // pulse
Tab2@global:i = ftgen(2, 0, 1024, 10, 1)

instr 1
  frq:i = cpspch(p5)
  len:i = p3
  amp:i = p4

  k2:k = expseg:k(3000, 0.08, 9000, len, 1)

  sweep:k = k2 - 3000

  a1:a = oscil:a(amp * 0.40, frq * 0.998 - 0.12, 1)
  a2:a = oscil:a(amp * 0.40, frq * 1.002 - 0.12, 2)
  a3:a = oscil:a(amp * 0.40, frq * 1.002 - 0.12, 1)
  a4:a = oscil:a(amp * 0.70, frq - 0.24, 2)

  all:a = a1 + a2 + a3 + a4
  a6:a = butterlp(all, sweep)
  a8:a = butterlp(a6, sweep)
  a9:a = butterhp(a8, 65)
  a10:a = butterhp(a9, 65)
  a11:a = butterlp(a10, 1000)
  sig:a = linen:a(a11, p6, len, p7)
  outall sig
endin
</CsInstruments>
<CsScore>
i 1 0 .4     .9 5.00 .02 .01
i 1 + .      .  5.02 .   .
i 1 + .26667 .  5.04 .   .
i 1 + .26667 .  5.05 .   .
i 1 + .26667 .  5.07 .   .
</CsScore>
</CsoundSynthesizer>

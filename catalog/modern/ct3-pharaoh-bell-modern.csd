<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-pharaoh-bell-modern.csd: Bell from Seven Sines
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 7, 1, 4096, 0)
Tab2@global:i = ftgen(2, 0, 4096, 7, 0, 512, 1, 512, 0, 512, 1, 1024, -1, 512, 0, 512, -1, 512, 0)
Tab3@global:i = ftgen(3, 0, 4096, 10, 1)
Tab4@global:i = ftgen(4, 0, 4096, 7, -.5, 96, .5, 4000, -.5)
Tab100@global:i = ftgen(100, 0, 128, 7, 0, 128, 1)

instr 1
  wave:i = 2
  envp:i = 1
  cps:i = cpsmidinn(p4)
  iamp:i = 0.061 * p5 / 127
  kamp:k = linenr:k(iamp, 0.1, 0.333, 0.5)

  kop1:k = oscil:k(kamp, 2, envp)
  kop2:k = oscil:k(kamp, 2.2, envp)
  kop3:k = oscil:k(kamp, 7.2, envp)
  kop4:k = oscil:k(kamp, 5.2, envp)
  kop5:k = oscil:k(kamp, 3.2, envp)
  kop6:k = oscil:k(kamp, 4.2, envp)

  aop1:a = oscil:a(kop1, cps, wave)
  aop2:a = oscil:a(kop2, cps * 2, wave)
  aop3:a = oscil:a(kop3, cps * 3, wave)
  aop4:a = oscil:a(kop4, cps * 4, wave)
  aop5:a = oscil:a(kop5, cps * 5, wave)
  aop6:a = oscil:a(kop6, cps * 6, wave)

  aout:a = (aop1 + aop2 + aop3 + aop4 + aop5 + aop6)
  kpan:k = oscil:k(0.5, 1, 1)

  kpan = (kpan + 0.5) * 1.3

  outs aout * kpan, aout * (1 - kpan)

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

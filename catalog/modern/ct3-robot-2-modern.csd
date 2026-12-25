<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-robot-2-modern.csd: Robot with a Throat
// René Nyffenegger. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 2048, 10, 1)  // SINE WAVE hi-res
Tab17@global:i = ftgen(17, 0, 1024, 7, .5, 256, 1, 256, .5, 256, 0, 256, .5)  // triangle with offset

instr 1

  len:i = p3
  rnd_seed:i = p4
  rnd_frq:i = p5

  rnd_val:k = randh:k(8000, rnd_frq, rnd_seed)

  sin600:a = oscil:a(1.2, 600, 11)
  a4:a = reson(sin600, rnd_val + 1000, 50)
  env:k = linen:k(10, len / 2, len, len / 2)
  kpan:k = oscil:k(1, 0.14, 17)

  sig1:a = a4 * env * kpan
  sig2:a = a4 * env * (1 - kpan)

  outs sig1 / 32768, sig2 / 32768
endin
</CsInstruments>
<CsScore>
// f1  0 512   9 1 1 0                                    ;sine lo-res
// f2  0 512   5 4096 512 1                               ;exp env
// f3  0 512   9 10 1 0 16 1.5 0 22 2 0 23 1.5 0          ;inharm wave
// f4  0 512   9 1 1 0                                    ;sine
// f8  0 512   5 256 512 1                                ;exp env
// f9  0 512   5 1   512 1                                ;constant value of 1
// F10 0 512   7 0 50 1 50 .5 300 .5 112 0                ;adsr
// f13 0 1024  7 0 256 1 256 0 256 -1 256 0               ;triangle
// f14 0 512   7 1 17  1 0   0 495                        ;pulse for S&H clk osc
// f15 0 512   7 0 512 1 0                                ;ramp up;;;left=>right
// f16 0 512   7 1 512 0 0                                ;ramp down;;;right=>left
// f18 0 512   5 1 512 256                                ;reverse exp env
// f20 0 1024 10 1 0 0 0 .7 .7 .7 .7 .7 .7 ;approaching square

i 1 0 40 .3 60
</CsScore>
</CsoundSynthesizer>

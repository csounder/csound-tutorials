<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-band-limited-ex-9-modern.csd: Band Limits 9: A Filter That Narrows
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sawtooth wave
i_:i = ftgen(30000, 0, 16384, 7, 1, 16384, -1)

// tables of bw freqs based on midi nums
// GEN16 ;create a straight line function of numbers from imaxbw to 1
// for each midi pitch num up to 136 = 21,096

num:i = sr / 2
midi:i = 12 * (log(num / 220) / log(2)) + 57
midi = round(midi)                                    // max midi num

i1:i = 0
loop1:
maxbw:i = 440.0 * exp(log(2.0) * (i1 - 69.0) / 12.0)  // convert to freq
i_ = ftgen(midi - i1, 0, 4096, -16, maxbw, 4096, 0, 1)
// print i1, imaxbw
i1 = i1 + 1
if (i1 < midi - 0.5) igoto loop1

instr 1

  midi:k = 30                                         // enter a midi number

  kphs:k = phasor:k(0.043)
  kbw:k = tablekt:k(kphs * 4096, midi, 0)
  // printk2 kbw, 5

  // convert midi pitch nums to hertz
  cps:k = 440.0 * exp(log(2.0) * (midi - 69) / 12)

  a2:a = oscilikt:a(1000, cps, 30000)                 // uses rich sawtooth only
  filt:a = resonx(a2, cps, kbw, 4)                    // but bw changes
  sig:a = balance(filt, a2)

  outall sig / 1425
endin
</CsInstruments>
<CsScore>
i 1 0 23
e
</CsScore>
</CsoundSynthesizer>

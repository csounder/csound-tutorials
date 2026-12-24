<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-longo-synth-modern.csd: Two VCOs, Two LFOs and Ring Modulation
// Ignacio Longo, after Steven Cook. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 4096, 7, 0, 1024, 1, 2048, -1, 1024, 0)  // Triangle
Tab3@global:i = ftgen(3, 0, 1024, 7, 1, 512, 1, 0, -1, 512, -1)  // Square
Tab4@global:i = ftgen(4, 0, 4096, -7, 0, 1024, .5, 2048, -.5, 1024, 0)  // Half Level Tri for Shallow PWM
Tab5@global:i = ftgen(5, 0, 4096, 10, 1, .007127, 8.5829, 4.129, 11.045, 1.001, .0011, .2, .001, 1.9, 3.4, 9.238, .0647, .00923, .00923, .0012, .2393, .28)  // randomly assigned harmonics
Tab6@global:i = ftgen(6, 0, 8, -2, 100, 200, 400, 800, 400, 200, 100, 800)

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

grvb@global:a init 0

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

instr 1

  cps:i = cpsmidinn(p4)
  amp:i = 10000 * p5 / 127

  if (cps > 440) kgoto a
  if (cps <= 440) kgoto b

a:
  resom:k init 0        // controller 71, 0 to 200
  harmm:k init 1.46457  // controller 72, 1 to 60
  cutoffm:k init 5000   // controller 74, 30 to 6000
  panfrqm:k init 0.01   // controller 73, .01 to 100
  level:k init 127      // controller 7, 0 to 127
  kpan:k = oscil:k(0.5, panfrqm, 1)
  panlfo:k = kpan + 0.5

  a1:a = buzz(level * 8, cps, harmm, 1)
  a2:a = buzz(level * 8, cps + 1, harmm, 1)
  a3:a = buzz(level * 8, cps - 1, harmm, 1)
  a4:a = buzz(level * 8, cps * 0.5, harmm, 1)
  a5:a = a1 + a2 + a3 + a4
  lowp:a = butterlp(a5, cutoffm)
  lowp1:a = butterlp(lowp, cutoffm)
  lowp2:a = butterlp(lowp1, cutoffm)
  lowp3:a = butterlp(lowp2, cutoffm)
  abp:a = butterbp(a1 + a4 * 2, cutoffm, cutoffm * 0.5)
  bp1:a = butterbp(abp, cutoffm, cutoffm * 0.5)
  bp2:a = butterbp(bp1, cutoffm, cutoffm * 0.5)
  bp3:a = butterbp(bp2, cutoffm, cutoffm * 0.5)
  mix:a = lowp3 + (bp3 * resom)
  bal:a = balance(mix, a5)
  a6:a = linenr:a(bal, 0.01, 0.4, 0.5)
  outs (panlfo * a6) / 21845, ((1 - panlfo) * a6) / 21845
  kgoto contin

b:
  cutoffm init 5000     // controller 74, 30 to 5000
  resom init 40         // controller 71, 40 to 200
  panfrqm init 0.01     // controller 73, .01 to 50
  depthm:k init 4.03622 // controller 72, 0.1 to 500
  level init 127        // controller 7, 0 to 127
  ratem:i = 10
  k1:k = randh:k(depthm, ratem)
  klfo:k = oscil:k(depthm * 0.5, ratem * 0.5, 1)
  kpan = oscil:k(0.5, panfrqm * 0.6, 1)
  panlfo = kpan + 0.5
  a1 = vco(level * 4, cps * 2, 2, 0.7, 1, 1 / 480)
  a2 = foscil(level * 4, cps * 2 + 10, 1, 2, depthm + ratem, 1)
  a3 = pluck(level * 4 + klfo * 2, cps + klfo / 90, cps, 5, 1)
  a4 = a3 + a2 + a1
  a5 = butterlp(a4, cutoffm + k1)
  a6 = rezzy(a5, cutoffm + k1, resom)
  a7:a = rezzy(a6, cutoffm + k1, resom)
  mix = linenr:a(a7 + a3 * 3.35, 0.1, 0.4, 0.2)
  outs (mix * panlfo) / 21845, (mix * (1 - panlfo)) / 21845
  kgoto contin

contin:

endin

instr 2

  cps:i = cpsmidinn(p4)
  amp:i = 10000 * p5 / 127

  index:k init 0        // controller 71, 0 to 8
  lforate:k init 1.11811 // controller 72, 1 to 16
  cutoffm:k init 5000   // controller 74, 30 to 6000
  method:k init 0       // controller 73, 0 to 127
  level:k init 127      // controller 7, 0 to 127

  if (method == 0) kgoto direct
  if (method < 127) kgoto lfo
  if (method == 127) kgoto random

direct:
  kreson:k = table:k(index, 6)
  kgoto contin

lfo:
  index = phasor:k(lforate)
  kreson = table:k(index * 8, 6)
  kgoto contin

random:
  index = randh:k(int(7), lforate)
  kreson = table:k(abs(index), 6)
  kgoto contin

contin:
  a1:a = buzz(level * 9, kreson, 30, 1)
  a2:a = buzz(level * 9, kreson + 1, 30, 1)
  a3:a = buzz(level * 9, kreson - 1, 30, 1)
  a4:a = buzz(level * 9, kreson * 0.5, 30, 1)
  a5:a = a1 + a2 + a3 + a4
  lowp:a = butterlp(a5, cutoffm)
  lowp1:a = butterlp(lowp, cutoffm)
  lowp2:a = butterlp(lowp1, cutoffm)
  lowp3:a = butterlp(lowp2, cutoffm)
  abp:a = butterbp(a1 + a4 * 2, cutoffm, cutoffm * 0.5)
  bp1:a = butterbp(abp, cutoffm, cutoffm * 0.5)
  bp2:a = butterbp(bp1, cutoffm, cutoffm * 0.5)
  bp3:a = butterbp(bp2, cutoffm, cutoffm * 0.5)
  mix:a = lowp3 + (bp3 * kreson)
  bal:a = balance(mix, a5)
  a2 = linenr:a(bal, 0.01, 0.4, 0.5)
  outs a2 / 21845, a2 / 21845

endin

instr 3                 // Synth With 2 VCO's, 2 LFO's And Ringmod. Created by Cook. MIDIfied by Ignacio Longo on 04/09/02.

  cps:i = cpsmidinn(p4)
  amp:i = 10000 * p5 / 127

  ringm:k init 0.0551181 // controller 72, 0 to 7
  resom:k init 20       // controller 71, 20 to 150
  cutoffm:k init 5000   // controller 74, 30 to 5000
  cpsm:k init 0         // controller 73, 0 to 30
  rev:k init 0          // controller 1, 0 to 127
  level:k init 127      // controller 7, 0 to 127
  vco1:a = vco(level * 2, cps + cpsm, 1, 1, 3, 1)
  avco2:a = vco(level * 2, cps + cpsm, 1, 4, 4, 1)
  ring:a = vco1 * avco2 / 32767
  mix:a = (vco1 + avco2) * (1 - ringm) + ring * ringm
  vcf:a = rezzy(mix, cutoffm, resom)
  mix1:a = balance(vcf, avco2)
  a2:a = linenr:a(mix1, 0.01, 0.2, 0.1)
  outs a2 / 21845, a2 / 21845

  if (rev >= 1) kgoto Rev
  if (rev == 0) kgoto Cont

Rev:
  grvb = grvb + (mix * 0.3)
  kgoto Cont

Cont:

endin

instr 109

  rvb:a = nreverb(grvb, 6, 0.1)
  outs rvb / 21845, rvb / 21845
  grvb = 0

endin
</CsInstruments>
<CsScore>
i 109 0 40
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

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 17.6 0.66 48 100
i 3 18.2 0.66 55 80
i 3 18.8 0.66 60 90
i 3 19.4 0.66 63 85
i 3 20   0.66 67 95
i 3 20.6 0.66 72 110
i 3 21.2 0.66 70 90
i 3 21.8 1.32 67 80
i 3 23   3    48 85
i 3 23   3    60 85
i 3 23   3    63 85
i 3 23   3    67 85
</CsScore>
</CsoundSynthesizer>

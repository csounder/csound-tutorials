<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-03_40_1-modern.csd: Siren Glissandi
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 512, 9, 1, 1, 0)
Tab12@global:i = ftgen(12, 0, 512, 9, 21, 1, 0, 29, 1, 0, 39, 1, 0)
Tab31@global:i = ftgen(31, 0, 512, 7, .99, 25, .99, 206, .318, 50, .318, 206, .99, 25, .99)
Tab32@global:i = ftgen(32, 0, 512, 7, .377, 256, .99, 256, .377)
Tab33@global:i = ftgen(33, 0, 512, 7, .5, 15, .5, 226, .9, 30, .9, 226, .5, 15, .5)
Tab34@global:i = ftgen(34, 0, 512, 7, .333, 8, .333, 240, .999, 16, .999, 240, .333, 8, .333)

// accci:      03_40_1.orc
// timbre:     chaotic sinusoid field
// synthesis:  additive with different units:
// units: various continuous pitch control functions applied
// to sinus or complex wave.
// source:     #510   Siren-like Glissandi, Risset(1969)
// coded:      jpg 9/93

instr 1                            // *****************************************************************
  amp1:i = p4                      // unit 1
  fq1:i = p5
  rate1:i = p6
  ampr:i = p7                      // unit 2
  fqr:i = p8
  fq2:i = p9
  rate2:i = p10
  amp3:i = p11                     // unit 3
  fq3:i = p12
  rate3:i = p13
  amp4:i = p14                     // unit 4
  fq4:i = p15
  rate4:i = p16

  a1:a = oscili:a(fq1, rate1, 31)  // unit 1
  a1 = oscili:a(amp1, a1, 11)

  a99:a = randi:a(ampr, fqr)       // unit 2
  a2:a = oscili:a(fq2, rate2, 32)
  a2 = oscili:a(a99, a2, 11)

  a3:a = oscili:a(fq3, rate3, 33)  // unit 3
  a3 = oscili:a(amp3, a3, 12)

  a4:a = oscili:a(fq4, rate4, 34)  // unit 4
  a4 = oscili:a(amp4, a4, 11)

  a5:a = a1 + a2 + a3 + a4
  outall (a5 * 10) / 32768
endin
</CsInstruments>
<CsScore>
// ACCCI: 03_40_1.SCO
// coded: jpg 9/93

// GEN functions
// waveforms
// envelopes

// score
//        unit 1          unit 2              unit 3          unit 4
//        amp1 fq1 rate1  ampr fqr fq2 rate2  amp3 fq3 rate3  amp4 fq4 rate4
i 1 0 24 450 880 .12 400 200 1660 .17 12 200 .05 70 2400 .33

e
</CsScore>
</CsoundSynthesizer>

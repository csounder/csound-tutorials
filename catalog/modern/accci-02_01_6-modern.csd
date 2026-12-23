<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-02_01_6-modern.csd: Three Approximations to a Bell
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 1025, 9, 1, 1, 0)
Tab51@global:i = ftgen(51, 0, 513, 5, 4096, 512, 1)

// accci:     02_01_6.orc
// timbre:    bell
// synthesis: additive with same units(02)
// basic instrument(01)
// additive bell by Risset(6)
// source:    #430  3 approximations to a Bell-like Sound, Risset(1969)
// also: risset3.orc  M.I.T.(1993)
// coded:     jpg 8/93

instr 1                // *****************************************************************

  dur1:i = p3
  dur2:i = p3 * 0.9
  dur3:i = p3 * 0.65
  dur4:i = p3 * 0.55   // Durations of the partials are a function of
  dur5:i = p3 * 0.325  // the duration of the lowest partial
  dur6:i = p3 * 0.35
  dur7:i = p3 * 0.25
  dur8:i = p3 * 0.2
  dur9:i = p3 * 0.15
  dur10:i = p3 * 0.1
  dur11:i = p3 * 0.075

  amp1:i = p4
  amp2:i = p4 * 0.67
  amp3:i = p4 * 1.35
  amp4:i = p4 * 1.80
  amp5:i = p4 * 2.67
  amp6:i = p4 * 1.67
  amp7:i = p4 * 1.46
  amp8:i = p4 * 1.33   // Peak amps of the partials
  amp9:i = p4 * 1.33   // are a function of the amp
  amp10:i = p4 * 0.75  // of the lowest partial
  amp11:i = p4 * 1.33

  fq1:i = p5 * 0.56
  fq2:i = (p5 * 0.56) + 1
  fq3:i = p5 * 0.92    // Frequencies of the partials are a function of
  fq4:i = (p5 * 0.92) + 1.7 // the frequency of the fundamental
  fq5:i = p5 * 1.19
  fq6:i = p5 * 1.7
  fq7:i = p5 * 2
  fq8:i = p5 * 2.74
  fq9:i = p5 * 3
  fq10:i = p5 * 3.75
  fq11:i = p5 * 4.07

  // The instrument consists of pairs of oscil1i/oscili
  // where oscil1i provides the envelope of the partial
  // and oscili the partial itself

  k1:k = oscil1i(0, amp1, dur1, 51)
  a1:a = oscili:a(k1, fq1, 11)

  k2:k = oscil1i(0, amp2, dur2, 51)
  a2:a = oscili:a(k2, fq2, 11)

  k3:k = oscil1i(0, amp3, dur3, 51)
  a3:a = oscili:a(k3, fq3, 11)

  k4:k = oscil1i(0, amp4, dur4, 51)
  a4:a = oscili:a(k4, fq4, 11)

  k5:k = oscil1i(0, amp5, dur5, 51)
  a5:a = oscili:a(k5, fq5, 11)

  k6:k = oscil1i(0, amp6, dur6, 51)
  a6:a = oscili:a(k6, fq6, 11)

  k7:k = oscil1i(0, amp7, dur7, 51)
  a7:a = oscili:a(k7, fq7, 11)

  k8:k = oscil1i(0, amp8, dur8, 51)
  a8:a = oscili:a(k8, fq8, 11)

  k9:k = oscil1i(0, amp9, dur9, 51)
  a9:a = oscili:a(k9, fq9, 11)

  k10:k = oscil1i(0, amp10, dur10, 51)
  a10:a = oscili:a(k10, fq10, 11)

  k11:k = oscil1i(0, amp11, dur11, 51)
  a11:a = oscili:a(k11, fq11, 11)

  outall (a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9 + a10 + a11) / 32768
endin
</CsInstruments>
<CsScore>
// ACCCI: 02_01_6.SCO
// coded: jpg 8/93

// GEN functions
// waveform

// envelopes

// score
//  start idur iamp ifq
i 1 0     4    2500 999  // 224

i 1 + 4 . 633
i 1 . . . 211
i 1 . . . 999

s

i 1 1 20 1500 633
i 1 + 4  .    211
i 1 . .  .    999
i 1 . .  .    80

e
</CsScore>
</CsoundSynthesizer>

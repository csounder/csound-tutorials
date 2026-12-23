<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-02_13_1b-modern.csd: Simplified Brass, Another Envelope
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 9, 1, 1, 0)  // sinus

// accci:     02_13_1b.orc
// timbre:    brass
// synthesis: additive with equal units(02),
// basic unit with modified envelopes(13)
// source:    #210 Simplified Brass-like Sounds,  Risset(1969)
// coded:     jpg 8/93

instr 1  // *****************************************************************
  dur:i = p3
  amp:i = p4
  fq1:i = p5
  rise:i = p6 / 128
  dec:i = p7 / 128
  isum:i = p6 + p7

  // ratios of maxamps of partials / range
  ratio2:i = 0.2 / 67
  ratio3:i = 0.3 / 60
  ratio4:i = 0.4 / 57
  ratio5:i = 0.5 / 55
  ratio6:i = 0.6 / 54
  ratio7:i = 0.7 / 54

  // constants from slope formula
  const2:i = 0.054
  const3:i = 0.049
  const4:i = 0.3
  const5:i = 0.409
  const6:i = 0.511
  const7:i = 0.596

  // partials
  fq2:i = fq1 * 2
  fq3:i = fq1 * 3
  fq4:i = fq1 * 4
  fq5:i = fq1 * 5
  fq6:i = fq1 * 6
  fq7:i = fq1 * 7

  ae:a = linseg:a(0, rise * 100, 0.99, rise * 10, 0.65, rise * 18, 0.8, dur - isum, 0.6, dec * 44, 0.3, dec * 45, 0)

  amp1:a = amp * ae
  amp2:a = ((ratio2 * amp1) - const2) * 1000
  amp3:a = ((ratio3 * amp1) - const3) * 2000
  amp4:a = ((ratio4 * amp1) - const4) * 1900
  amp5:a = ((ratio5 * amp1) - const5) * 1250
  amp6:a = ((ratio6 * amp1) - const6) * 1000
  amp7:a = ((ratio7 * amp1) - const7) * 850

  a1:a = oscili:a(amp1, fq1, 1)
  a2:a = oscili:a(amp2, fq2, 1)
  a3:a = oscili:a(amp3, fq3, 1)
  a4:a = oscili:a(amp4, fq4, 1)
  a5:a = oscili:a(amp5, fq5, 1)
  a6:a = oscili:a(amp6, fq6, 1)
  a7:a = oscili:a(amp7, fq7, 1)
  outall (a1 + a2 + a3 + a4 + a5 + a6 + a7) / 5461
endin
</CsInstruments>
<CsScore>
// ACCCI: 02_13_1B.SCO
// coded: jpg 8/93

// GEN functions
// waveforms

// score

//  instr 1  idur  iamp ifq1   irise  idec

i 1 0   .3 45 554 .05 .01
i 1 .5  .  50
i 1 1   .  55
i 1 1.5 .  80
i 1 2   .  60
i 1 2.5 .  65
i 1 3   .  70
i 1 3.5 .  75
i 1 4   .  80

e
</CsScore>
</CsoundSynthesizer>

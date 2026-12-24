<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-molpiano-modern.csd: Koto, Seven Notes
// Garth Molyneux. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 7, 0, 513, 1)
Tab3@global:i = ftgen(3, 0, 513, 7, 1, 513, 0)
Tab4@global:i = ftgen(4, 0, 513, 5, .001, 513, 1)
Tab5@global:i = ftgen(5, 0, 513, 5, 1, 513, .001)
Tab6@global:i = ftgen(6, 0, 512, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1)

// basic koto orchestra file
// p3 = duration        p4 = amplitude
// p5 = pitch in PCH    p6 = pitch bend in oct.decimal

instr 1
  ihz:i = cpspch(p5)
  ihz2:i = ihz * 2.0006
  ihz3:i = ihz * 1.9999
  ihz4:i = ihz * 1.0005
  ihz5:i = ihz * 0.9998
  oct:k init octcps(ihz)
  oct2:k init octcps(ihz2)
  oct3:k init octcps(ihz3)
  oct4:k init octcps(ihz4)
  oct5:k init octcps(ihz5)
  bend:k = oscil1i(0.15, p6, p3, 4)  // ; p6 in oct.decimal
  khz:k = cpsoct(oct + bend)
  khz2:k = cpsoct(oct2 + bend)
  khz3:k = cpsoct(oct3 + bend)
  khz4:k = cpsoct(oct4 + bend)
  khz5:k = cpsoct(oct5 + bend)
  plk1:a = pluck((p4 * 0.42), khz, ihz, 6, 3, 1)
  timout 0.0, p3 * 0.2, resume       // .002 not p3;
koto2:
  plk2:a = pluck((p4 * 0.62), khz2, ihz2, 6, 3, 1)
  timout 0.0, p3 * 0.4, resume       // .004 not p3;
koto3:
  plk3:a = pluck((p4 * 0.62), khz3, ihz3, 6, 3, 1)
  timout 0.0, p3 * 0.6, resume       // .005 not p3;
koto4:
  plk4:a = pluck((p4 * 0.62), khz4, ihz4, 6, 3, 1)
  timout 0.0, p3 * 0.8, resume       // .007 not p3;
koto5:
  plk5:a = pluck((p4 * 0.62), khz5, ihz5, 6, 3, 1)

resume:
  signal:a = plk1 + plk2 + plk3 + plk4 + plk5
  sig:a = envlpx:a(signal, 0.001, p3, (p3 * 0.001), 4, 1.02, 0.008)
  // asig          envlpx    asignal,.06,p3,(p3*.1),4,1.02,.008
  outall sig
endin
</CsInstruments>
<CsScore>
// KOTO SCORE FILE
// SINE WAVE
// LINEAR RISE
// LINEAR FALL
// EXPONENTIAL RISE
// EXPONENTIAL RISE
// BUZZ-LIKE WAVE
// INSTRUMENT CARDS
i 1 0.00 20.5  .153 7.060 .05
i 1 0.00 20.5  .153 7.061 .10
i 1 0.00 20.5  .153 7.062 .15
i 1 0.00 20.75 .153 7.063 .2
i 1 0.00 20.75 .153 7.064 .25
i 1 0.00 20.5  .153 7.065 .3
i 1 0.00 20.5  .153 7.066 .35
e
</CsScore>
</CsoundSynthesizer>

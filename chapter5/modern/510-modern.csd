<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 510-modern.csd: Macros and Expressions Together
// John ffitch. From The Csound Book, chapter 5. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Hollow@global:i  = ftgen(1, 0, 4096, 10, 5, 0, 3, 0, 1)  // harmonics 1, 3 and 5
Falling@global:i = ftgen(2, 0, 4096, 10, 6, 5, 4, 2, 2, 1)  // six falling harmonics
Rising@global:i  = ftgen(3, 0, 4096, 10, 10, 1, 2, 3, 4, 5, 6, 7, 8, 9)  // ten harmonics

instr 510
  amp:i = p4
  freq:i = cpspch(p5)
  ratio2:i = p6
  ratio3:i = p7
  band:i = p8

  env:k = linseg(0, p3 * 0.01, amp, p3 * 0.3, amp * 0.7, p3 * 0.69, 0)
  osc1:a = oscil(env, freq, Hollow)
  osc2:a = oscil(env, freq * ratio2, Falling)
  osc3:a = oscil(env, freq * ratio3, Rising)
  mix:a = osc1 + osc2 + osc3
  filtered:a = butterbp(mix, band * 10, band)
  outall(balance(filtered, mix))
endin
</CsInstruments>
<CsScore>
#define C      #0.00+#
#define Csharp #0.01+#
#define Dflat  #0.01+#
#define D      #0.02+#
#define Dsharp #0.03+#
#define Eflat  #0.03+#
#define E      #0.04+#
#define F      #0.05+#
#define oct(N) #6+$N.#

#define ARGSA #1.01 1.99 138#
#define ARGSB #2.02 3.99 838#

// ins  strt  dur  amp   pch                rat2 rat3 band
i 510  0     2    0.15  [$C.$oct(2)]       $ARGSA.
i 510  2     2    0.18  [$Csharp.$oct(2)]  $ARGSB.
i 510  4     2    0.21  [$D.$oct(1)]       $ARGSA.
i 510  6     4    0.24  [$Eflat.$oct(0)]   $ARGSB.
</CsScore>
</CsoundSynthesizer>

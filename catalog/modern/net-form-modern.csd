<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-form-modern.csd: Formant Instrument
// Howard Fredrics. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 7, 0, 512, 1)

// howard fredrics
// 7:41PM  2/23/1989
// MUS329J
// formant instrument
// header

// parameter fields
// p1   =       instrument #
// p2   =       start time
// p3   =       duration in seconds     (idur)
// p4   =       max peak amp of note    (ipkamp)
// p5   =       fundamental frequency   (ifund)
// p6   =       formant frequency (CPS) (iwishform)
// p7   =       max freq. mod. index    (index)
// p8   =       FM m:c ratio for fund   (iratio)
// p9   =       attack time in sec.     (itak)
// p10  =       decay time in sec.      (idec)
// p11  =       relative amp of formant (iformamp)
// p12  =       initial p3 (to be used in converting att & dec from beats to secs.
// p13  =       dummy p-field
// initialization block
instr 1, 2, 3, 4
  dummy:i = p13                              // dummy p-field to suppress warning
  octmid:i = 3 + (p5 / 12)                   // fundamental (p5) converted from MIDI nn to oct (yes, i like MIDI note numbers...getting caught in the rain....(r.holmes)
  ifund:i = cpsoct(octmid)                   // fundamental converted from oct to CPS
  wishform:i = p6                            // desired formant frequency in CPS
  actform:i = int((wishform / ifund) + 0.5) * ifund // formant freq. shifted to nearest integer harmonic
  ratio:i = p8                               // m:c ratio for fund (where fund[carrier] ratio always = 1)
  imod:i = ifund * ratio                     // fmod is a multiple of the fund[carrier]
  ndex:i = p7 * imod                         // fmi for fundamental
  findex:i = p11 * ndex                      // fmi for formant as function of rel amplitude
  funfordex:i = ndex / findex                // cause formant index to be varied along with fund index
  pkamp:i = p4                               // peak amp is to be entered in vals 0-1. val later scaled to 16 bit DAC
  formamp:i = p11                            // relative formant weight in vals 0-1
  fundamp:i = (1 - p11)                      // relative fund weighting as remaining factor of val between 0-1
  dur:i = p3                                 // duration in secs
  itempo:i = dur / p12                       // ratio of secs/beats
  tak:i = p9 * itempo                        // attack time
  dec:i = p10 * itempo                       // decay time
  modtak:i = tak * 1.5                       // attack for mod gate
  moddec:i = dec * 0.8                       // decay for mod gate
  // performance block
  mgate:k = linen:k(1, modtak, dur, moddec)  // linear envelope for modulator
  amod:a = oscili:a(ndex * mgate, imod, 1)   // modulator signal
  gate:k = linen:k(pkamp, tak, dur, dec)     // linear envelope
  afund:a = oscili:a(gate * fundamp, ifund + amod, 1) // fundamental signal
  form:a = oscili:a(gate * formamp, actform + (funfordex * amod), 1) // formant signal
  outall (afund + form)                      // send it out scaled to 16 bit DAC
endin
</CsInstruments>
<CsScore>
// HOWARD FREDRICS
// 7:41PM  2/23/1989
// MUS329J
// FORMANT SCORE
// TEMPO IN BEATS/MIN
t00 60 5 60 5 120
// SIMPLE SINE FUNCTION
// Ramp
// EXPONENTIAL RISE
// F03     0       513     5       .001    512     1
// Quarter sine wave in 128 locs + extended guard point
// F04     0       129     9       .25     1       0
// QUARTER COSINE
// F05     0       129     9       .25     1       90
// TRIANGULAR WAVE
// F06     0       512     10      1   0 .111   0  .04    0  .02    0 .012
// SAWTOOTH WAVE
// F07     0       512     10      1  .5   .3 .25   .2 .167  .14 .125 .111
// SQUARE WAVE
// F08     0       512     10      1   0   .3   0   .2    0  .14    0 .111
// NARROW PULSE
// F09     0       512     10      1 1  1   1 .7 .5 .3 .1
// EXPONENTIAL RISE AND DECAY
// F10     0       513     5       .1      32      1       480     .01
// REVERSE PYRAMID
// F11     0       513     7       1       256     0       256     1
// PARAMETER FIELDS
// P1 = INSTRUMENT #
// P2 = START TIME
// P3 = DURATION IN SECONDS (IDUR)
// P4 = MAX PEAK AMP OF NOTE (IPKAMP)
// P5 = FUNDAMENTAL FREQUENCY (IFUND)
// P6 = FORMANT FREQUENCY (IFORM)
// P7 = MAX FREQ. MOD. INDEX (INDEX)
// P8 = FM M:C RATIO FOR FUND (IRATIO)
// P9 = ATTACK TIME IN SEC. (ITAK)
// P10 = DECAY TIME IN SEC. (IDEC)
// P11 = relative amp of formant (iformamp)
// P12 = initial p3 (to be used in converting att & dec from beats to secs.
// P13 = DUMMY P-FIELD
//ins strt dur amp fund form index ratio att dec famp b/s  dummy
i 1   0    1   .8  60   1000 5     2     .1  .2  .3   np13 0
i 1   1    .5  .   50   .    .     .     .   .   .    .    pp3
i 1   +    .   .   52
i 1   +    2   .   52   2000 .     .     .5  .   .    2
e
</CsScore>
</CsoundSynthesizer>

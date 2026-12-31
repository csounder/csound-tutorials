<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-hunkins-lux-hominum-modern.csd: Lux Hominum
// Arthur B. Hunkins. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)  // hi-res sine
Tab2@global:i = ftgen(2, 0, 2048, 9, 1, 1, 0, 3, .111, 180, 5, .004, 0)  // hi-res pseudo-triangle
Tab3@global:i = ftgen(3, 0, 2048, -8, -1, 1, -.995, 511, 1, 511, -.995, 1, -1)  // single peak hi-res sine
Tab4@global:i = ftgen(4, 0, 2048, -8, -1, 1, -.995, 511, 1, 511, -.995, 1, -1, 1, -.995, 511, 1, 511, -.995, 1, -1)  // double peak hi-res sine
Tab5@global:i = ftgen(5, 0, 512, -8, 0, 256, .3, 256, 1, 256, 3.33, 256, 11)  // sone curve conversion table
Tab6@global:i = ftgen(6, 0, 16, -2, .5, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12)  // mod freq mult fac
Tab7@global:i = ftgen(7, 0, 32, -2, .5, 1.05, 2, 1.35, 1, 1.05, .5, .75, 2, .95, 1, .9, .5, 1.15, 2, 1.25, 1, 1.3, .5, 1.3, 2, 1.45, 1, 1.15)  // carrier freq mult fac 1
Tab8@global:i = ftgen(8, 0, 32, -2, 1, 1.3, .5, .95, 2, 1, 1, .85, .5, .9, 2, 1.2, 1, 1.4, .5, 1.1, 2, 1.1, 1, 1.25, .5, 1.4, 2, 1.45)  // carrier freq mult fac 2
Tab9@global:i = ftgen(9, 0, 32, -2, 2, .9, 1, 1.05, .5, .95, 2, .9, 1, .95, .5, 1.1, 2, 1.1, 1, 1.2, .5, 1.25, 2, 1.2, 1, 1.15, .5, 1.15)  // carrier freq mult fac 3
Tab10@global:i = ftgen(10, 0, 32, -2, .5, .85, 2, .95, 1, 1.3, .5, .8, 2, 1.05, 1, .85, .5, .8, 2, 1.15, 1, 1.2, .5, 1.15, 2, 1.2, 1, 1.3)  // carrier freq mult fac 1--triangle
Tab11@global:i = ftgen(11, 0, 32, -2, 1, 1, .5, 1.15, 2, .9, 1, 1, .5, .8, 2, .95, 1, 1, .5, .95, 2, 1, 1, 1.15, .5, 1.05, 2, 1.15)  // carrier freq mult fac 2--triangle
Tab12@global:i = ftgen(12, 0, 32, -2, 2, 1.05, 1, 1.1, .5, 1.1, 2, .85, 1, .9, .5, .95, 2, 1.1, 1, 1.15, .5, 1.2, 2, 1.25, 1, 1.1, .5, 1.2)  // carrier freq mult fac 3--triangle
Tab13@global:i = ftgen(13, 0, 8193, -9, .25, 1, 0)  // first quad sin

// lux hominum arthur b. hunkins 1995
// programmed in csound
// version without SCORE11 preprocessing
// USE WITH lux.sco

// In him was life
// and that life was the light of men.
// John 1:4

// sr        =         44100
// quality/clarity deteriorates below about 30000
// kr        =         4410
// set to sr / 10
// ksmps     =         10

gtrans@global:i = 0  // transpose range (1.0=octave): -.25 to +.58
gwave@global:i = 1   // wave choices: 1=sine, 2=pseudo-triangle
gvers@global:i = 1   // version choices: 1, 2, 3 (diff mod indexes)
gvers = (gwave == 1 ? gvers : gvers + 3)

instr 1, 16

  amp:k = linen:k(1, 12, p3, 12)
  amp2:k = table:k(amp * 511, 5)
  freq:i = cpsoct(8.00 + gtrans)
  freq = (p1 == 1 ? freq : freq * 2)
  amult:i = (p1 == 1 ? 6000 : 4500)
  amp3:k = amp2 * amult
  amp4:k = randi:k(amp3 * 0.075, 22)
  a1:a = oscil:a(amp3 + amp4, freq, 1)
  kpan:k = linseg:k(0, 12, 0.5, p3 - 24, 0.5, 12, 0.42)
  a2:a, a3:a, a4:a, a5:a pan a1, (p1 == 1 ? 1 - kpan : kpan), 1, 13, 1
  outs (a2 / 10923)*0.143, (a3 / 10923)*0.143
endin

instr 2, 15

  amp:k = linen:k(1, 12, p3, 12)
  amp2:k = table:k(amp * 511, 5)
  freq:i = cpsoct(8.00 + gtrans)
  amult:i = (p1 == 2 ? 8500 : 9000)
  amp3:k = amp2 * amult
  amp4:k = randi:k(amp3 * 0.09, 22)
  a1:a = oscil:a(amp3 + amp4, freq, (p1 == 2 ? 3 : 4))
  kpan:k = linseg:k(0, 12, 0.5, p3 - 24, 0.5, 12, 0.42)
  a2:a, a3:a, a4:a, a5:a pan a1, (p1 == 2 ? kpan : 1 - kpan), 1, 13, 1
  outs (a2 / 10923)*0.143, (a3 / 10923)*0.143
endin

instr 3, 4

  amp:k = linen:k(1, 12, p3, 12)
  amp2:k = table:k(amp * 511, 5)
  car:i = table:i(p4 * 2 - 2, gvers + 6)
  amult:i = table:i(p4 * 2 - 1, gvers + 6)
  amp3:k = amp2 * amult
  amp4:k = randi:k(amp3 * 0.04, 22)
  mod:i = table:i(p4 - 1, 6)
  freq:i = cpsoct(8.00 + gtrans)
  freqc:i = freq * car
  freqm:i = freq * mod
  index:k = randi:k(0.15, 20)
  a1:a = oscil:a(freqm * amp * (4.85 + index), freqm, gwave)
  a2:a = oscil:a(10000 * (amp3 + amp4), freqc + a1, 1)
  kpan:k = linseg:k(0.5, 12, 1, p3 - 24, 1, 12, 0.85)
  a3:a, a4:a, a5:a, a6:a pan a2, (p1 == 3 ? 1 - kpan : kpan), 1, 13, 1
  outs (a3 / 10923)*0.143, (a4 / 10923)*0.143
endin
</CsInstruments>
<CsScore>
// LUX HOMINUM ARTHUR B. HUNKINS 1995
// PROGRAMMED IN CSOUND
// FIXED START TIMES
// THIS SCORE NOT PROCESSED BY SCORE11
// FOR USE WITH lux.orc

// The tempo indicated below (60) may be changed to any speed between 40-66

t0 40

// modify the final (tone color) values for i3 and i4 lines below as follows:
// if 1-6, any other integer between 1-6 (i3)
// if 7-12, any other integer between 7-12 (i4)
// use each integer ONCE ONLY

i 1  1   56
i 2  25  72
i 3  65  72 1  // exchange 1 with any exclusive integer 1-6
i 4  105 72 7  // exchange 7 with any exclusive integer 7-12
i 3  145 72 2  // exchange 2 with any exclusive integer 1-6
i 4  185 72 8  // exchange 8 with any exclusive integer 7-12
i 3  225 72 3  // exchange 3 with any exclusive integer 1-6
i 4  265 72 9  // exchange 9 with any exclusive integer 7-12
i 3  305 72 4  // exchange 4 with any exclusive integer 1-6
i 4  345 72 10  // exchange 10 with any exclusive integer 7-12
i 3  385 72 5  // exchange 5 with any exclusive integer 1-6
i 4  425 72 11  // exchange 11 with any exclusive integer 7-12
i 3  465 72 6  // exchange 6 with any exclusive integer 1-6
i 4  505 72 12  // exchange 12 with any exclusive integer 7-12
i 15 545 72
i 16 585 54
</CsScore>
</CsoundSynthesizer>

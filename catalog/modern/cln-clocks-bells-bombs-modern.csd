<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cln-clocks-bells-bombs-modern.csd: Clocks, Bells and Bombs
// Richard Boulanger. From The Csound Catalog: Dr.B's Collections: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 5, 1, 513, .0001)
Tab3@global:i = ftgen(3, 0, 513, 5, 1, 513, .001)

// ;; Boulanger - Clocks, Bells and Bombs (2021) - an FM+Noise study
// ;; - based on an instrument from 'Deepest Red' by John ffitch

gaL@global:a init 0
gaR@global:a init 0

alwayson "verb"
instr 1999  // the end
  event_i "e", 0, 26
endin

instr 2     // Clocks, Bells & Bombs
  Dur:i = p3
  Amp:i = p4
  CPS:i = cpsoct(p5)
  PnSt:i = p6
  PnNd:i = p7
  Rvb:i = p8
  NsDur:i = p9
  NsCut:i = p10
  NsSt:i = p11
  Pls1A:i = p12 * (1 / Dur)
  Pls1B:i = p13 * (1 / Dur)
  Pls2A:i = p14 * (1 / Dur)
  Pls2B:i = p15 * (1 / Dur)
  iMax:i = p16

  Env1:a = oscili:a(Amp, 1 / Dur, 2)
  Dyn1:a = oscili:a(iMax * (CPS * 7), 1 / Dur, 3)
  Ns1:a = rand:a(100)
  Mod1:a = oscili:a(Dyn1 + Ns1, CPS * 7, 1)
  FM1:a = oscili:a(Env1, Mod1 + (CPS * 5), 1)
  Vrb1:a = reverb2(FM1, 2, 0.9)

  Pls1:k = expon:k(Pls1A, Dur, Pls1B)
  Env2:a = oscili:a(Amp, Pls1, 2)
  Dyn2:a = oscili:a(iMax * (CPS * 7), Pls1, 3)
  Ns2:a = rand:a(200)
  Mod2:a = oscili:a(Dyn2 + Ns2, CPS * 13, 1)
  FM2:a = oscili:a(Env2 * 2, Mod2 + (CPS * 5), 1)

  Pls2:k = expon:k(Pls2A, Dur, Pls2B)
  Env3:a = oscili:a(Amp, Pls2, 2)
  Dyn3:a = oscili:a(iMax * (CPS * 7), Pls2, 3)
  Ns3:a = rand:a(300)
  Mod3:a = oscili:a(Dyn3 + Ns3, CPS * 19, 1)
  FM3:a = oscili:a(Env3 * 4, Mod3 + (CPS * 5), 1)

  timout NsSt, Dur, NsEnd
  Nenv:k = expon:k(1, NsDur, 0.0001)
  Ns4:a = rand:a(Nenv)
  Flt:a = butterbp(Ns4, NsCut, 100)
  NsB:a = balance(Flt, Ns4)
  Ns2 = FM2 + NsB
NsEnd:

  Env:k = adsr:k(0.01, 0.1, 1, 0.5)
  Mix:a = (FM1 + FM2 + FM3) + (Vrb1 + Ns2) * Env
  kPan:k = line:k(PnSt, Dur, PnNd)
  aL:a, aR:a pan2 Mix, kPan
  outs aL * 0.45, aR * 0.45
  gaL += aL * Rvb
  gaR += aR * Rvb
endin

instr verb
  denorm gaL, gaR
  aL:a, aR:a reverbsc gaL, gaR, 0.93, sr / 2
  outs aL * 0.45, aR * 0.45
  clear gaL, gaR
endin
</CsInstruments>
<CsScore>
i 1999 0 26  // stops after 26 seconds

//2 strt   dur  amp frq  pnA pnB vrb NsDr NsSt NsFq pls1A pls1B pls2A pls2B Max
i 2 000.00 3.03 .1  8.04 .01 .99 .26 0.03 0.06 60   2     1     4     1     93
// I2 000.00 2.03 .1  2.05 .91 .09 .06  1.03  0.6  60  8    300    80    801     23

i 2 000.00 8.03 .1 6.04 .01 .99 .16 0.03 0.6 6000 822 41 651 61 .22

i 2 000.00 1.03 .1 5.34 .41 .69 .16 2.03 .6 600 22 41 51 1 42
b 4
i 2 000.00 1.06 .07 4.39 .99 .01 .7 0.05 0.9 200 130 89 40 300 8
b 8
i 2 000.00 1.01 .09 1.34 .01 .99 .46 3.00 0.6 200 120 100 130 90 38

i 2 011.00 23.07 .05 7.39 .99 .01 .89 0.05 0.19 234 1 1 1 1 8
i 2 020.00 23.71 .15 0.39 .99 .01 .51 0.35 0.19 134 1 1 1 1 29

i 2 029.00 14.00 .13 5.99 .91 .09 .62 0.2  0.19 100 800 10 1000 100 6
i 2 029.04 14.00 .15 5.49 .09 .91 .42 0.32 0.29 200 600 40 800  80  7

i 2 038.00 24.00 .16 4.99 .91 .09 .62 0.02 0.09 300 40 70 90 200 8
i 2 038.04 24.00 .19 4.49 .09 .91 .42 0.12 0.19 400 30 90 50 380 9
i 2 038.09 24.00 .21 4.29 .49 .01 .52 0.22 0.29 200 20 80 30 180 10

i 2 045.00 22.00 .10 5.89 .91 .09 .42 0.32 0.39 80 900  90  40 740 10
i 2 045.07 22.00 .11 6.09 .09 .91 .32 0.42 0.49 90 1100 110 80 880 11

i 2 049.01 21.00 .10 4.89 .41 .29 .82 0.52 0.79 480 590 190 190 590 12
i 2 049.09 21.00 .11 5.19 .69 .99 .72 0.62 0.99 390 610 210 210 610 12

i 2 051.00 21.00 .16 0.99 .41 .61 .22 0.42 0.89 80 50 60 52 59 22

i 2 053.10 14.00 .15 5.79 .91 .09 .12 0.12 0.09 60 80 10 100 120 6
i 2 053.24 14.00 .16 5.19 .09 .91 .12 0.11 0.19 70 60 40 800 680 7

i 2 056.00 20.00 .16 0.99 .71 .31 .12 0.62 1.89 90 60 50 72 49 21

i 2 059.02 22.00 .20 1.54 .91 .09 .46 3.00 0.6 100 120 100 130 90 21

i 2 062.07 23.23 .21 0.49 .49 .61 .61 0.35 0.19 134 1 1 1 1 29

i 2 067.02 22.10 .22 1.04 .21 .79 .56 4.00 0.5 800 320 100 430 90 31

i 2 070.07 23.03 .23 0.79 .89 .11 .71 2.00 0.79 634 21 1 81 1 35

i 2 080.00 34.24 .03 6.39 .99 .01 .79 0.05 0.19 234 11 12 12 11 7
i 2 082.00 32.06 .03 6.54 .01 .99 .56 0.03 0.16 300 12 13 13 12 8
i 2 083.60 31.24 .03 6.79 .29 .71 .69 0.08 0.29 434 13 14 15 13 9
i 2 085.00 29.24 .03 6.89 .09 .41 .89 0.05 0.15 134 14 24 27 17 6
i 2 086.40 28.06 .03 6.24 .41 .09 .36 0.03 0.26 200 15 25 39 19 7
i 2 088.60 27.24 .03 6.99 .59 .21 .59 0.08 0.39 334 46 16 51 11 10

i 2 094.03 22.00 .07 5.89 .91 .09 .62 0.23 0.19 100 900  10 1100 50  8
i 2 098.01 18.00 .08 5.59 .09 .91 .42 0.32 0.29 200 800  40 700  80  9
i 2 099.09 17.00 .06 5.09 .99 .01 .72 0.42 0.39 300 1100 20 1200 180 10

i 2 104.09 11.00 .06 5.29 .79 .41 .52 0.52 0.49 150 700 17 800 28 16

i 2 116.00 31.38 .01 0.29 .98 .01 .81 1.05 1.99 104 4.51 1.61 2.81 7.41 29
i 2 116.01 33.38 .01 0.30 .98 .81 .01 1.55 1.59 144 6.51 3.61 2.81 5.41 29
</CsScore>
</CsoundSynthesizer>

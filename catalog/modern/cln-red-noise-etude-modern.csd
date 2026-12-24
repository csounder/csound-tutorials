<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cln-red-noise-etude-modern.csd: Red Noise Etude
// Richard Boulanger. From The Csound Catalog: Dr.B's Collections: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 5, 1, 513, .001)
Tab3@global:i = ftgen(3, 0, 513, 5, 1, 513, .01)

gaL@global:a init 0
gaR@global:a init 0

alwayson "verb"
instr 1999  // the end
  event_i "e", 0, 72
endin

instr 1

  Dur:i = p3
  Amp:i = ampdbfs(p4)
  Rvb:i = p11
  Atk:i = p12
  Rel:i = p13

  Frq:k = line:k(p5, Dur, p6)
  Band:k = line:k(p7, Dur, p8)
  kPan:k = line:k(p9, Dur, p10)
  Fade:k = line:k(1, Dur, ampdbfs(p14))
  Env:k = adsr:k(Atk, 0.1, 1, Rel)

  aNoise:a = rand:a(Amp)
  Filt:a = butterbp(aNoise, Frq, Band)
  Sig:a = Filt * Env * Fade
  aL:a, aR:a pan2 Sig, kPan
  outs aL, aR

  gaL += aL * Rvb
  gaR += aR * Rvb

endin

instr 2     // Bombs & Bells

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
  aL:a, aR:a pan2 Mix * 0.43, kPan
  outs aL, aR

  gaL += aL * Rvb
  gaR += aR * Rvb

endin

instr verb
  denorm gaL, gaR
  arL:a, arR:a reverbsc gaL, gaR, 0.93, sr / 2
  outs arL, arR
  clear gaL, gaR
endin
</CsInstruments>
<CsScore>
i 1999 0 72  // stops after 72 seconds

//2 st     dur   amp  frq  pnA pnB vrb NsDr NsSt NsFq pls1A pls1B pls2A pls2B Max
i 2 000.00 13.07 .008 9.09 .99 .01 .89 .05  .19  334  900   1     1000  1     .1

//1 st     dur amp cfSt cfNd bwSt bwNd PnSt PnNd rev Atk   Rel   Fade
i 1 000.00 60  -20 0354 0144 100  040  0.15 0.99 .62 02.00 03.00 -22
i 1 011.00 49  -16 0054 0544 040  140  0.85 0.09 .52 03.00 03.00 -22

//2 st     dur   amp  frq  pnA pnB vrb NsDr NsSt NsFq pls1A pls1B pls2A pls2B Max
i 2 012.00 13.07 .007 7.06 .01 .91 .89 .15  .09  234  900   1     1000  1     .41

//2 st     dur   amp  frq  pnA pnB vrb NsDr NsSt NsFq pls1A pls1B pls2A pls2B Max
i 2 020.00 13.07 .007 8.03 .99 .01 .89 .05  .19  334  1100  90    10    600   .1

//1 st     dur amp cfSt cfNd bwSt bwNd PnSt PnNd rev Atk   Rel   Fade
i 1 026.00 34  -15 0374 0134 100  240  0.45 0.19 .72 03.00 03.00 -23

//2 st     dur   amp  frq  pnA pnB vrb NsDr NsSt NsFq pls1A pls1B pls2A pls2B Max
i 2 031.00 18.07 .007 9.06 .11 .91 .89 .15  .09  134  200   1209  300   1600  .21
i 2 031.04 18.07 .007 6.03 .91 .11 .89 .15  .09  234  100   1303  200   2300  .31

//1 st     dur amp cfSt cfNd bwSt bwNd PnSt PnNd rev Atk   Rel   Fade
i 1 033.00 27  -12 0074 0474 200  050  0.25 0.01 .60 02.00 06.00 -23

//2 st     dur   amp  frq  pnA pnB vrb NsDr NsSt NsFq pls1A pls1B pls2A pls2B Max
i 2 040.00 28.07 .001 5.07 .99 .01 .49 1.55 1.19 234  1300  29    2800  6     .01
i 2 040.02 28.07 .001 6.07 .09 .91 .39 2.15 1.09 434  1800  29    3800  6     .01

//1 st     dur amp cfSt cfNd bwSt bwNd PnSt PnNd rev Atk   Rel   Fade
i 1 041.00 19  -13 0304 0059 190  080  0.45 0.31 .52 02.00 04.00 +01
i 1 045.00 15  -14 0294 0068 180  070  0.95 0.01 .42 02.00 04.00 +02
i 1 048.00 12  -15 0334 0049 150  060  0.05 0.91 .32 02.00 04.00 +03

i 1 050.00 19.00 -22 2354 2044 060 140 0.15 0.99 .82 02.00 03.00 -18
i 1 050.02 17.01 -24 1834 2194 050 100 0.95 0.09 .72 02.00 03.00 -22
i 1 058.00 2     -18 0254 0184 100 040 0.15 0.99 .62 06.00 03.00 -22

// 2   st      dur     amp  frq  pnA  pnB   vrb  NsDr   NsSt  NsFq    pls1A  pls1B   pls2A    pls2B   Max

// 1  st    dur  amp cfSt  cfNd  bwSt  bwNd  PnSt  PnNd  rev  Atk  Rel  Fade

// 2   st      dur     amp  frq  pnA  pnB   vrb  NsDr   NsSt  NsFq    pls1A  pls1B   pls2A    pls2B   Max

// 1  st    dur  amp cfSt  cfNd  bwSt  bwNd  PnSt  PnNd  rev  Atk  Rel  Fade

// 2   st      dur     amp  frq  pnA  pnB   vrb  NsDr   NsSt  NsFq    pls1A  pls1B   pls2A    pls2B   Max
// 1  st    dur  amp cfSt  cfNd  bwSt  bwNd  PnSt  PnNd  rev  Atk  Rel  Fade

// 2   st      dur     amp  frq  pnA  pnB   vrb  NsDr   NsSt  NsFq    pls1A  pls1B   pls2A    pls2B   Max

// 1  st    dur  amp cfSt  cfNd  bwSt  bwNd  PnSt  PnNd  rev  Atk  Rel  Fade

// 2   st      dur     amp  frq  pnA  pnB   vrb  NsDr   NsSt  NsFq    pls1A  pls1B   pls2A    pls2B   Max

// 1  st    dur  amp cfSt  cfNd  bwSt  bwNd  PnSt  PnNd  rev  Atk  Rel  Fade

// 2   st      dur     amp  frq  pnA  pnB   vrb  NsDr   NsSt  NsFq    pls1A  pls1B   pls2A    pls2B   Max

// 1  st    dur  amp cfSt  cfNd  bwSt  bwNd  PnSt  PnNd  rev  Atk  Rel  Fade

// 2   st      dur     amp  frq  pnA  pnB   vrb  NsDr   NsSt  NsFq    pls1A  pls1B   pls2A    pls2B   Max

// 2   st      dur     amp  frq  pnA  pnB  vrb  NsDr   NsSt  NsFq    pls1A  pls1B   pls2A    pls2B   Max

// 1  st   dur  amp cfSt  cfNd  bwSt  bwNd  PnSt  PnNd  rev  Atk  Rel  Fade

// 2   st     dur    amp  frq  pnA  pnB   vrb  NsDr   NsSt   NsFq   pls1A  pls1B pls2A pls2B  Max
</CsScore>
</CsoundSynthesizer>

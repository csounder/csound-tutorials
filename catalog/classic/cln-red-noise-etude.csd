<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cln-red-noise-etude.csd: Red Noise Etude
; Richard Boulanger. From The Csound Catalog: Dr.B's Collections: Friends and Colleagues. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaL       init      0
gaR       init      0

          alwayson  "verb"
          instr     1999  ; the end
          event_i   "e", 0, 72
          endin

          instr     1

iDur      =         p3
iAmp      =         ampdbfs(p4)
iRvb      =         p11
iAtk      =         p12
iRel      =         p13

kFrq      line      p5, iDur, p6
kBand     line      p7, iDur, p8
kPan      line      p9, iDur, p10
kFade     line      1, iDur, ampdbfs(p14)
kEnv      adsr      iAtk, .1, 1, iRel

aNoise    rand      iAmp
aFilt     butterbp  aNoise, kFrq, kBand
aSig      =         aFilt * kEnv * kFade
aL, aR    pan2      aSig, kPan
          outs      aL, aR

gaL       +=        aL * iRvb
gaR       +=        aR * iRvb

          endin

          instr     2     ; Bombs & Bells

iDur      =         p3
iAmp      =         p4
iCPS      =         cpsoct(p5)
iPnSt     =         p6
iPnNd     =         p7
iRvb      =         p8
iNsDur    =         p9
iNsCut    =         p10
iNsSt     =         p11
iPls1A    =         p12 * (1/iDur)
iPls1B    =         p13 * (1/iDur)
iPls2A    =         p14 * (1/iDur)
iPls2B    =         p15 * (1/iDur)
iMax      =         p16

aEnv1     oscili    iAmp, 1/iDur, 2
aDyn1     oscili    iMax * (iCPS * 7), 1/iDur, 3
aNs1      rand      100
aMod1     oscili    aDyn1 + aNs1, iCPS * 7, 1
aFM1      oscili    aEnv1, aMod1 + (iCPS * 5), 1
aVrb1     reverb2   aFM1, 2, 0.9

kPls1     expon     iPls1A, iDur, iPls1B
aEnv2     oscili    iAmp, kPls1, 2
aDyn2     oscili    iMax * (iCPS * 7), kPls1, 3
aNs2      rand      200
aMod2     oscili    aDyn2 + aNs2, iCPS * 13, 1
aFM2      oscili    aEnv2 * 2, aMod2 + (iCPS * 5), 1

kPls2     expon     iPls2A, iDur, iPls2B
aEnv3     oscili    iAmp, kPls2, 2
aDyn3     oscili    iMax * (iCPS * 7), kPls2, 3
aNs3      rand      300
aMod3     oscili    aDyn3 + aNs3, iCPS * 19, 1
aFM3      oscili    aEnv3 * 4, aMod3 + (iCPS * 5), 1

          timout    iNsSt, iDur, NsEnd
kNenv     expon     1, iNsDur, .0001
aNs4      rand      kNenv
aFlt      butterbp  aNs4, iNsCut, 100
aNsB      balance   aFlt, aNs4
aNs2      =         aFM2 + aNsB
NsEnd:

kEnv      adsr      .01, .1, 1, .5

aMix      =         (aFM1 + aFM2 + aFM3) + (aVrb1 + aNs2) * kEnv

kPan      line      iPnSt, iDur, iPnNd
aL, aR    pan2      aMix * .43, kPan
          outs      aL, aR

gaL       +=        aL * iRvb
gaR       +=        aR * iRvb

          endin

          instr     verb
          denorm    gaL, gaR
arL, arR  reverbsc  gaL, gaR, .93, sr/2
          outs      arL, arR
          clear     gaL, gaR
          endin
</CsInstruments>
<CsScore>
i 1999 0 72  ; stops after 72 seconds
f 1 0 8192 10 1
f 2 0 513 5 1 513 .001
f 3 0 513 5 1 513 .01

; 2 st     dur   amp  frq  pnA pnB vrb NsDr NsSt NsFq pls1A pls1B pls2A pls2B Max
i 2 000.00 13.07 .008 9.09 .99 .01 .89 .05  .19  334  900   1     1000  1     .1

; 1 st     dur amp cfSt cfNd bwSt bwNd PnSt PnNd rev Atk   Rel   Fade
i 1 000.00 60  -20 0354 0144 100  040  0.15 0.99 .62 02.00 03.00 -22
i 1 011.00 49  -16 0054 0544 040  140  0.85 0.09 .52 03.00 03.00 -22

; 2 st     dur   amp  frq  pnA pnB vrb NsDr NsSt NsFq pls1A pls1B pls2A pls2B Max
i 2 012.00 13.07 .007 7.06 .01 .91 .89 .15  .09  234  900   1     1000  1     .41

; 2 st     dur   amp  frq  pnA pnB vrb NsDr NsSt NsFq pls1A pls1B pls2A pls2B Max
i 2 020.00 13.07 .007 8.03 .99 .01 .89 .05  .19  334  1100  90    10    600   .1

; 1 st     dur amp cfSt cfNd bwSt bwNd PnSt PnNd rev Atk   Rel   Fade
i 1 026.00 34  -15 0374 0134 100  240  0.45 0.19 .72 03.00 03.00 -23

; 2 st     dur   amp  frq  pnA pnB vrb NsDr NsSt NsFq pls1A pls1B pls2A pls2B Max
i 2 031.00 18.07 .007 9.06 .11 .91 .89 .15  .09  134  200   1209  300   1600  .21
i 2 031.04 18.07 .007 6.03 .91 .11 .89 .15  .09  234  100   1303  200   2300  .31

; 1 st     dur amp cfSt cfNd bwSt bwNd PnSt PnNd rev Atk   Rel   Fade
i 1 033.00 27  -12 0074 0474 200  050  0.25 0.01 .60 02.00 06.00 -23

; 2 st     dur   amp  frq  pnA pnB vrb NsDr NsSt NsFq pls1A pls1B pls2A pls2B Max
i 2 040.00 28.07 .001 5.07 .99 .01 .49 1.55 1.19 234  1300  29    2800  6     .01
i 2 040.02 28.07 .001 6.07 .09 .91 .39 2.15 1.09 434  1800  29    3800  6     .01

; 1 st     dur amp cfSt cfNd bwSt bwNd PnSt PnNd rev Atk   Rel   Fade
i 1 041.00 19  -13 0304 0059 190  080  0.45 0.31 .52 02.00 04.00 +01
i 1 045.00 15  -14 0294 0068 180  070  0.95 0.01 .42 02.00 04.00 +02
i 1 048.00 12  -15 0334 0049 150  060  0.05 0.91 .32 02.00 04.00 +03

i 1 050.00 19.00 -22 2354 2044 060 140 0.15 0.99 .82 02.00 03.00 -18
i 1 050.02 17.01 -24 1834 2194 050 100 0.95 0.09 .72 02.00 03.00 -22
i 1 058.00 2     -18 0254 0184 100 040 0.15 0.99 .62 06.00 03.00 -22

; 2   st      dur     amp  frq  pnA  pnB   vrb  NsDr   NsSt  NsFq    pls1A  pls1B   pls2A    pls2B   Max

; 1  st    dur  amp cfSt  cfNd  bwSt  bwNd  PnSt  PnNd  rev  Atk  Rel  Fade

; 2   st      dur     amp  frq  pnA  pnB   vrb  NsDr   NsSt  NsFq    pls1A  pls1B   pls2A    pls2B   Max

; 1  st    dur  amp cfSt  cfNd  bwSt  bwNd  PnSt  PnNd  rev  Atk  Rel  Fade

; 2   st      dur     amp  frq  pnA  pnB   vrb  NsDr   NsSt  NsFq    pls1A  pls1B   pls2A    pls2B   Max
; 1  st    dur  amp cfSt  cfNd  bwSt  bwNd  PnSt  PnNd  rev  Atk  Rel  Fade

; 2   st      dur     amp  frq  pnA  pnB   vrb  NsDr   NsSt  NsFq    pls1A  pls1B   pls2A    pls2B   Max

; 1  st    dur  amp cfSt  cfNd  bwSt  bwNd  PnSt  PnNd  rev  Atk  Rel  Fade

; 2   st      dur     amp  frq  pnA  pnB   vrb  NsDr   NsSt  NsFq    pls1A  pls1B   pls2A    pls2B   Max

; 1  st    dur  amp cfSt  cfNd  bwSt  bwNd  PnSt  PnNd  rev  Atk  Rel  Fade

; 2   st      dur     amp  frq  pnA  pnB   vrb  NsDr   NsSt  NsFq    pls1A  pls1B   pls2A    pls2B   Max

; 1  st    dur  amp cfSt  cfNd  bwSt  bwNd  PnSt  PnNd  rev  Atk  Rel  Fade

; 2   st      dur     amp  frq  pnA  pnB   vrb  NsDr   NsSt  NsFq    pls1A  pls1B   pls2A    pls2B   Max

; 2   st      dur     amp  frq  pnA  pnB  vrb  NsDr   NsSt  NsFq    pls1A  pls1B   pls2A    pls2B   Max

; 1  st   dur  amp cfSt  cfNd  bwSt  bwNd  PnSt  PnNd  rev  Atk  Rel  Fade

; 2   st     dur    amp  frq  pnA  pnB   vrb  NsDr   NsSt   NsFq   pls1A  pls1B pls2A pls2B  Max
</CsScore>
</CsoundSynthesizer>

<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1602.csd: A Bidirectional Associative Memory
; Pedro A. G. Batista. From The Csound Book, CD-ROM chapter 16. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giOne     ftgen     11, 0, 0, -1, "one.wav", 0, 0, 0
giTwo     ftgen     12, 0, 0, -1, "two.wav", 0, 0, 0
giThree   ftgen     13, 0, 0, -1, "three.wav", 0, 0, 0
giRes1    ftgen     21, 0, 8192, 2, 0
giRes2    ftgen     22, 0, 8192, 2, 0
          zakinit   1, 600

          instr     1                 ; THE NET LEARNS AND ANSWERS IN EVERY CONTROL PERIOD
istep     =         p4                ; IT TAKES ONE SAMPLE OUT OF ISTEP
inoise    =         p5                ; NOISE IN THE STIMULUS
iresp     =         p6                ; TABLE FOR THE RESPONSE
inump     =         3                 ; NUMBER OF PATTERNS (MAXIMUM 3)
ibin      =         1+(iresp-21)*288  ; 16 CELLS
ibout     =         ibin+16           ; 16 CELLS
ipes      =         ibin+32           ; 256 CELLS
kcnt      init      0
; TRAINING PATTERNS, AS 16-BIT NUMBERS
ksigi1    table     kcnt*istep, giOne
ksigi2    table     kcnt*istep, giTwo
ksigi3    table     kcnt*istep, giThree
ksigi1    =         int(ksigi1*32768)
ksigi2    =         int(ksigi2*32768)
ksigi3    =         int(ksigi3*32768)
ksigo1    =         ksigi1
ksigo2    =         ksigi2
ksigo3    =         ksigi3
; STIMULUS PATTERN
knoise    rand      inoise*32768
kstim     =         int(ksigi1*(1-inoise)+knoise)
; INITIALIZE WEIGHTS
kndi      =         0
loopi:
kndj      =         0
loopj:
          zkw       0, ipes+kndi*16+kndj
kndj      =         kndj+1
          if        kndj<16 kgoto loopj
kndi      =         kndi+1
          if        kndi<16 kgoto loopi
kpass     =         1
restrt:
; SELECT TRAINING SIGNALS
          if        kpass==1 kgoto case1
          if        kpass==2 kgoto case2
          if        kpass==3 kgoto case3
          kgoto     skip
case1:
ksigi     =         ksigi1
ksigo     =         ksigo1
          kgoto     skip
case2:
ksigi     =         ksigi2
ksigo     =         ksigo2
          kgoto     skip
case3:
ksigi     =         ksigi3
ksigo     =         ksigo3
skip:
; CONVERT INPUT SIGNAL TO BINARY
kndx      =         0
ksigi     =         ksigi+32768
loop1:
kbit      =         (frac(ksigi/2)==0 ? 0 : 1)
          zkw       kbit, ibin+kndx
ksigi     =         int(ksigi/2)
kndx      =         kndx+1
          if        kndx<16 kgoto loop1
; CONVERT OUTPUT SIGNAL TO BINARY
kndx      =         0
ksigo     =         ksigo+32768
loop2:
kbit      =         (frac(ksigo/2)==0 ? 0 : 1)
          zkw       kbit, ibout+kndx
ksigo     =         int(ksigo/2)
kndx      =         kndx+1
          if        kndx<16 kgoto loop2
; TRAIN PATTERN
train:
kndi      =         0
loop3:
kndj      =         0
loop4:
kbi       zkr       ibin+kndi
kbo       zkr       ibout+kndj
kw        zkr       ipes+kndi*16+kndj
kw        =         kw+((kbi*2-1)*(kbo*2-1))
          zkw       kw, ipes+kndi*16+kndj
kndj      =         kndj+1
          if        kndj<16 kgoto loop4
kndi      =         kndi+1
          if        kndi<16 kgoto loop3
kpass     =         kpass+1
; PROCEED WITH NEXT PATTERN
          if        kpass<=inump kgoto restrt
; CONVERT STIMULUS SIGNAL TO BINARY
kndx      =         0
kstim     =         kstim+32768
loop5:
kbit      =         (frac(kstim/2)==0 ? 0 : 1)
          zkw       kbit, ibin+kndx
          zkw       0, ibout+kndx
kstim     =         int(kstim/2)
kndx      =         kndx+1
          if        kndx<16 kgoto loop5
; CALCULATE RESPONSE FROM STIMULUS PATTERN
prop:
kerr      =         0
kndi      =         0
loop6:
kbo       zkr       ibout+kndi
kact      =         0
kndj      =         0
loop7:
kbi       zkr       ibin+kndj
kw        zkr       ipes+kndj*16+kndi
kact      =         kact+kw*kbi
kndj      =         kndj+1
          if        kndj<16 kgoto loop7
          if        kact==0 kgoto skp1
kact      =         (kact>0 ? 1 : 0)
kerr      =         kerr+abs(kact-kbo)
          zkw       kact, ibout+kndi
skp1:
kndi      =         kndi+1
          if        kndi<16 kgoto loop6
kndi      =         0
loop8:
kbi       zkr       ibin+kndi
kact      =         0
kndj      =         0
loop9:
kbo       zkr       ibout+kndj
kw        zkr       ipes+kndj*16+kndi
kact      =         kact+kw*kbo
kndj      =         kndj+1
          if        kndj<16 kgoto loop9
          if        kact==0 kgoto skp2
kact      =         (kact>0 ? 1 : 0)
kerr      =         kerr+abs(kact-kbi)
          zkw       kact, ibin+kndi
skp2:
kndi      =         kndi+1
          if        kndi<16 kgoto loop8
          if        kerr>0 kgoto prop ; UNTIL STABLE
; CONVERT BINARY RESPONSE TO AUDIO VALUE
kndx      =         0
ksigo     =         0
kpow2     =         1
loop10:
kbit      zkr       ibout+kndx
ksigo     =         ksigo+kbit*kpow2
kpow2     =         kpow2*2
kndx      =         kndx+1
          if        kndx<16 kgoto loop10
ksigo     =         ksigo-32768
          tablew    ksigo/32768, kcnt, iresp
kcnt      =         kcnt+1
          endin


          instr     2                 ; PLAYS THE RESPONSE
andx      line      0, p3, p5
asig      tablei    andx, p4
          outall    asig*p6
          endin

          instr     3                 ; PLAYS A SOUND
asig      oscili    p5, sr/ftlen(p4), p4
          outall    asig
          endin
</CsInstruments>
<CsScore>
; THE STIMULUS IS THE FIRST SOUND
; ins  strt  dur     step  noise  resp
i 1    0     1.7415  10    0      21

; THE STIMULUS IS THE FIRST SOUND WITH NOISE
; ins  strt  dur     step  noise  resp
i 1    1.8   1.7415  10    .1     22

; MEANWHILE, THE THREE SOUNDS THAT IT LEARNS
; ins  strt  dur  table  amp
i 3    0     .54  11     .7
i 3    1.1   .54  12     .7
i 3    2.2   .54  13     .7
; ins  strt  dur  table  num   amp
i 2    3.8   .54  21     2400  .7
i 2    4.8   .54  22     2400  .7
</CsScore>
</CsoundSynthesizer>

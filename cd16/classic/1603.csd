<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1603.csd: Learning the Exclusive-Or
; Pedro A. G. Batista. From The Csound Book, CD-ROM chapter 16. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giOut1    ftgen     11, 0, 1024, 2, 0
giOut2    ftgen     12, 0, 1024, 2, 0
giOut3    ftgen     13, 0, 1024, 2, 0
giOut4    ftgen     14, 0, 1024, 2, 0
gilast    init      0

          instr     1                 ; LEARNS THE FOUR PATTERNS OF THE EXCLUSIVE-OR
ieta      =         p4                ; TRAINING COEFFICIENT
inump     =         4                 ; NUMBER OF PATTERNS
imaxit    =         20000             ; MAXIMUM NUMBER OF ITERATIONS
; THE ACTIVATION ARRAY
i_a1_1    =         0
i_a1_2    =         0
i_a2_1    =         0
; THE DELTA ARRAY
i_d1_1    =         0
i_d1_2    =         0
i_d2_1    =         0
; THE WEIGHT ARRAY (INITIALIZED WITH RANDOM VALUES)
i_w1_11   =         (rnd(99)+1)/100
i_w1_12   =         (rnd(99)+1)/100
i_w1_21   =         (rnd(99)+1)/100
i_w1_22   =         (rnd(99)+1)/100
i_w2_11   =         (rnd(99)+1)/100
i_w2_21   =         (rnd(99)+1)/100
; THE INPUT ARRAY
i_i1      =         0
i_i2      =         0
; THE OUTPUT ARRAY
i_o1      =         0
; ITERATION LOOP
iter      =         0
newitr:
ihit      =         1
ipat      =         0
newpat:
; LOAD INPUT/OUTPUT PATTERNS
          if        ipat>0 igoto skp0
i_i1      =         0
i_i2      =         0
i_o1      =         0
          igoto     skp3
skp0:
          if        ipat>1 igoto skp1
i_i1      =         0
i_i2      =         1
i_o1      =         1
          igoto     skp3
skp1:
          if        ipat>2 igoto skp2
i_i1      =         1
i_i2      =         0
i_o1      =         1
          igoto     skp3
skp2:
          if        ipat>3 igoto skp3
i_i1      =         1
i_i2      =         1
i_o1      =         0
skp3:
; PROPAGATE INPUT
; ACTIVATION OF NEURON 1 FROM LAYER 1
inet      =         i_i1*i_w1_11+i_i2*i_w1_21
i_a1_1    =         1/(1+exp(-inet))
; ACTIVATION OF NEURON 2 FROM LAYER 1
inet      =         i_i1*i_w1_12+i_i2*i_w1_22
i_a1_2    =         1/(1+exp(-inet))
; ACTIVATION OF NEURON 1 FROM LAYER 2
inet      =         i_a1_1*i_w2_11+i_a1_2*i_w2_21
i_a2_1    =         1/(1+exp(-inet))
; KEEP THE OUTPUT OF THE NET
itims     =         20                ; EVERY 20 TIMES
          if        frac(iter/itims)!=0 igoto prskp
          tableiw   i_a2_1, iter/itims, 11+ipat
prskp:
; CHECK IF OUTPUT WITHIN RANGE
irange    =         p5
idst      =         abs(i_a2_1-i_o1)
          if        idst<irange igoto yes
ihit      =         0                 ; NO
yes:
          if        ipat<3 igoto sk1
          if        ihit==1 igoto done
sk1:
; ERROR SIGNAL DETERMINATION
; FIND DELTA FOR OUTPUT LAYER
i_d2_1    =         (i_o1-i_a2_1)*(i_a2_1*(1-i_a2_1))
; FIND DELTA FOR HIDDEN LAYER
; DELTA FOR CELL 1
ibp       =         i_d2_1*i_w2_11
i_d1_1    =         ibp*(i_a1_1*(1-i_a1_1))
; DELTA FOR CELL 2
ibp       =         i_d2_1*i_w2_21
i_d1_2    =         ibp*(i_a1_2*(1-i_a1_2))
; WEIGHT CORRECTION
; LAYER 1 CONNECTIONS
i_w1_11   =         i_w1_11+ieta*i_d1_1*i_i1
i_w1_12   =         i_w1_12+ieta*i_d1_2*i_i1
i_w1_21   =         i_w1_21+ieta*i_d1_1*i_i2
i_w1_22   =         i_w1_22+ieta*i_d1_2*i_i2
; LAYER 2 CONNECTIONS
i_w2_11   =         i_w2_11+ieta*i_d2_1*i_a1_1
i_w2_21   =         i_w2_21+ieta*i_d2_1*i_a1_2
ipat      =         ipat+1
          if        ipat<inump igoto newpat
iter      =         iter+1
          if        iter<imaxit igoto newitr
done:
gilast    =         iter/itims
; PRINT DOWN RESULTS
          print     iter
          print     i_w1_11
          print     i_w1_12
          print     i_w1_21
          print     i_w1_22
          print     i_w2_11
          print     i_w2_21
          endin

          instr     2                 ; THE OUTPUT FOR ONE PATTERN, AS A TONE THAT GLIDES
kndx      line      0, p3-1, int(gilast)
kndx      limit     kndx, 0, int(gilast)
kout      tablei    kndx, 11+p4
kenv      linen     p5, .05, p3, .5
asig      foscili   kenv, 220*2^kout, 1, 1, 1+kout, 1
          outch     1, asig*(1-p6), 2, asig*p6
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine wave

; ins  strt  dur  eta  range
i 1    0     .1   .25  .2

; PATTERNS 0 0, 0 1, 1 0 AND 1 1. THE TARGETS ARE 0, 1, 1 AND 0
; ins  strt  dur  pattern  amp  pan
i 2    .2    9    0        .12  .2
i 2    .2    9    1        .12  .4
i 2    .2    9    2        .12  .6
i 2    .2    9    3        .12  .8
</CsScore>
</CsoundSynthesizer>

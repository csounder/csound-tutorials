<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2205.csd: A Stereo Flanger
; Russell Pinkston. From The Csound Book, chapter 22. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

          instr     2205
imain     =         p4                   ; MAIN AMP FACTOR
isend     =         p5                   ; SEND AMP FACTOR
gasend    init      0
asig      soundin   "speech1.aiff"       ; THE SOURCE SOUND
amain     =         asig*imain           ; ATTEN MAIN SIG
          outall    amain
gasend    =         gasend+asig*isend    ; ADD TO EFFECTS SEND
          endin

          instr     2206
ifeed     =         p4                   ; FEEDBACK FACTOR
ilfohz1   =         p5                   ; 1ST LFO SPEED
ilfohz2   =         p6                   ; 2ND LFO SPEED
imaxdel   =         p7                   ; MAX DELAY TIME
ivdel1    =         p8*imaxdel           ; TAP1 VARY AMOUNT
ivdel2    =         p9*imaxdel           ; TAP2 VARY AMOUNT
avary1    oscili    ivdel1, ilfohz1, 1   ; HAMMING WINDOW FN
avary2    oscili    ivdel2, ilfohz2, 1, .5 ; START OUT OF PHASE
afixed    delayr    imaxdel              ; IMAXDEL SEC BUFFER
aout1     deltapi   .001+avary1          ; TWO VARYING TAPS
aout2     deltapi   .0005+avary2         ; STAGGER A LITTLE
afeed     =         (aout1+aout2)*ifeed  ; FEEDBACK BOTH
ainput    balance   gasend+afeed, gasend ; BALANCE WITH ORIG
          delayw    ainput               ; DELAY W/FEEDBK
          outch     1, aout1, 2, aout2   ; SPLIT OUTPUTS
gasend    =         0                    ; ZERO SEND VAR
          endin
</CsInstruments>
<CsScore>
f1   0  512   20 1 ; a Hamming window, for the sweep

; ins   strt  dur  main  send
i 2205  0     5.5  .4    .8
; ins   strt  dur  feedbk  lfohz1  lfohz2  maxdel  depth1  depth2
i 2206  0     5.5  .9      .2      .7      .005    .8      .9
</CsScore>
</CsoundSynthesizer>

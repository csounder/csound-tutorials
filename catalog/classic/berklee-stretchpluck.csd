<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-stretchpluck.csd: Funky Pluck
; Olivier Karfis. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; STRETCHY PLUCK   WORKING!

; NEW PANNED PLUCKED INSTRUMENT WITH
; CHOICE OF DYNAMIC PANNING, STRETCH FACTOR AND PITCH

          instr     1

imethod   =         p4                              ; TYPE OF PLUCK
ipitch    =         cpspch(p5)                      ; PITCH OF THE PLUCK OPCODE

istrtpos  =         p6                              ; PANNING INFORMATION
ipantime  =         p7
istereopos =         p8

iamp      =         ampdbfs(p9)                     ; AMPLITUDE ID DB OF PLUCK SIGNAL

iparm1    =         p10                             ; ROUGHNESS AND STRETCH FACTORS
iparm2    =         p11

klocapan  line      istrtpos, ipantime, istereopos  ; PANNING EFFECT WITH START,RATE AND END
kloca     =         sqrt(limit(klocapan, 0, 1))     ; TRANSFORMS INTO LINEAR STEREO

asound    pluck     iamp, ipitch, ipitch, 1, imethod, iparm1, iparm2

          outs      (asound*kloca)*0.457, (asound*(1-kloca))*0.457  ; OUTPUTS IN STEREO WITH
; DYNAMIC PANNING
          endin
</CsInstruments>
<CsScore>
; FUNKY PLUCK

; test score for the wahpluck.orc file

f 1 0 1024 10 1

; ins strt dur imethod ipitch istrtpos ipantime istereopos kamp  iparm1 iparm2
i 1   0    .5  4       6.0    .1       .5       1          -11.4 .1     10
i 1   +    .   4       6.0    1        .5       .1         -6.4  .      9
i 1   +    .   4       6.0    .1       .5       .5         -1.4  .      8
i 1   +    .   4       5.0    .1       .3       1          -6.4  .4     7
i 1   +    .   4       6.0    .1       .5       .7         -11.4 .      6
i 1   +    .   4       6.0    .8       .5       .8         -1.4  .      5
i 1   +    .   4       6.0    .3       .5       1          -11.4 .      4
i 1   +    .   4       5.0    1        .5       .3         -6.4  .3     3
i 1   +    .   4       5.02   .1       .5       .4         -1.4  .      2
i 1   +    .   4       7.03   .1       .5       .5         -1.4  .      1
i 1   +    .   4       5.05   .1       .5       1          -21.4 .8     2
i 1   +    .   4       7.11   .1       .5       .7         -11.4 .      3
i 1   +    .   4       5.01   .1       .5       .8         3.6   .      4
i 1   +    .   4       7.11   1        .5       1          -1.4  .      5
i 1   +    .   4       8.0    .1       .5       .3         -6.4  .2     6
i 1   +    .   4       8.03   1        .5       .4         -6.4  .      7
i 1   +    .   4       8.10   .1       .5       .5         -4.4  .      8
i 1   +    .   4       6.10   .1       .5       .6         -1.4  .9     9
i 1   +    .   4       8.02   1        .5       .1         -11.4 .      10
; I2   0     7.5  1         5.00     .5       7.5        1       60   0    0
; I2   7.5   7.5  1         5.00     .5       7.5        .1      60   0     0
e
</CsScore>
</CsoundSynthesizer>

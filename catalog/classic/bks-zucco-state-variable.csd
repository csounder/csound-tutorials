<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-zucco-state-variable.csd: Four Filters Dissolve into Each Other
; Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.6.9_statevar-dissolvenze

          instr     1

a1        rand      1

kcutoff   =         1000
kQ        =         .9
iosamps   =         20              ; oversampling del processamento
; ,aumenta la componente acuta di Q
ahp, alp, abp, abr statevar  a1, kcutoff, kQ, iosamps

k1        line      0, p3, 1
k2        linseg    1, p3/2, 0, p3/2, 1

aout1     =         ahp*k1          ; uscita moltiplicata per 0 e 1
aout2     =         alp*k2
aout3     =         abp*(1-k1)
aout4     =         abr*(1-k2)

aright    sum       aout1, aout2
aleft     sum       aout3, aout4

aclip1    clip      aright, 0, .9
aclip2    clip      aleft, 0, .9

          outs      aclip1*0.26, aclip2*0.26  ; uscita stereo

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

i 1 0 20
</CsScore>
</CsoundSynthesizer>

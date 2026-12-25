<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-pitch-lock.csd: A Pitch Tracker that Locks On
; Unknown author. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    Lp, a, akk

asig, kf, kQ xin
adel1     init      0
adel2     init      0
adel3     init      0
adel4     init      0

k1        changed   kf, kQ

          if k1 > 0 then
kK        =         tan(3.1415927*kf/sr)
ksq       =         kK*kK
ksqQ      =         ksq*kQ
kN        =         ksqQ+kK+kQ
ka1       =         (2*kQ*(ksq-1))/kN
ka2       =         (ksqQ-kK+kQ)/kN                      ;
kb0       =         ksqQ/kN                              ;
kb1       =         2*kb0
kb2       =         kb0
          endif

ares      biquad    asig, kb0, kb1, kb2, 1, ka1, ka2
          xout      ares

          endop

          opcode    Plltrack, aa, akkkkk

          setksmps  1
asig, kd, kf, kq, klf, khf xin

asig      butterhp  asig/0dbfs, klf
asig      butterlp  asig, khf
asig      butterlp  asig, khf
asig      butterlp  asig, khf

aenv      butterlp  abs(asig), 10

kenv      downsamp  aenv
          if kenv < 0.001 then
asig      =         0
          else
asig      =         asig/aenv
          endif

ace       init      0
icef      =         0.99
axm1      delay1    asig
ace       =         (1-icef)*(asig + axm1)/2 + icef*ace  ;

acos      init      0
asin      init      0
axd       =         ace*acos*kd*sr
aloc      =         ace*asin
axd_lp    Lp        axd, kf, kq
afo       =         abs(2*axd_lp)
afosc     =         axd_lp + axd

ax1       init      0
ax2       init      1
asin      =         ax1
acos      =         ax2
aoc       =         2*3.1415927*afosc/sr
ac        =         cos(aoc)                             ;
as        =         sin(aoc)                             ;
ax1       =         ac * asin + as * acos
ax2       =         -as * asin + ac * acos

          xout      afo, aloc
          endop

          instr     1

; a1 diskin2 "pianoc2.wav", 1
a1        diskin2   "mu_oboeScale.aif", 1
; a1 diskin2 "mu_piano.aif", 1
; a1 diskin2 "mu_fluteStone.aif", 1
apitch, aloc Plltrack  a1, 0.1, 20, 1/3, 20, 1500
asig      oscil3    0dbfs*0.5, apitch, 1

          outall    asig

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1
i 1 0 10
</CsScore>
</CsoundSynthesizer>

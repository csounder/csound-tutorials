<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-04g04-lin-reson.csd: A Resonator from Newton
; Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    lin_reson, a, akk
          setksmps  1
avel      init      0  ; velocity
ax        init      0  ; deflection x
ain, kf, kdamp xin
kc        =         2-sqrt(4-kdamp^2)*cos(kf*2*3.1415927/sr)
aacel     =         -kc*ax
avel      =         avel+aacel+ain
avel      =         avel*(1-kdamp)
ax        =         ax+avel
          xout      ax
          endop

          instr     1
aexc      rand      p4
aout      lin_reson aexc, p5, p6
          outall    aout*5.6
          endin
</CsInstruments>
<CsScore>
;    p4   p5  p6
;    excitaion  freq  damping
i 1 0 5 .0001 440 .0001
</CsScore>
</CsoundSynthesizer>

<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-state-variable.csd: A State Variable Filter as an Opcode
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    statevar, aaaa, akk

          setksmps  1

abpd      init      0
alpd      init      0
alp       init      0
ipi       =         4.*taninv(1)             ;

asig, kcf, kres xin

kf        =         2*sin(ipi*kcf/(3*sr))
kq        =         1/kres
klim      =         ((2-kf)/2)*0.33

          if kq < klim then
kq        =         klim
          endif

ahp       =         asig - kq*abpd - alp
abp       =         ahp*kf + abpd
alp       =         abpd*kf + alpd
abr       =         alp + ahp
abpd      =         abp
alpd      =         alp

ahp       =         asig - kq*abpd - alp
abp       =         ahp*kf + abpd
alp       =         abpd*kf + alpd
abr       =         alp + ahp
abpd      =         abp
alpd      =         alp

ahp       =         asig - kq*abpd - alp
abp       =         ahp*kf + abpd
alp       =         abpd*kf + alpd
abr       =         alp + ahp
abpd      =         abp
alpd      =         alp

          xout      ahp, alp, abp, abr

          endop

          instr     1
kenv      linseg    0, 0.1, 1, p3-0.2, 1, 0.1, 0
asig      buzz      16000*kenv, 100, 100, 1  ;
kf        expseg    100, p3/2, 2000, p3/2, 1000
ahp, alp, abp, abr statevar  asig, kf, 5
          outs      alp/32768, ahp/32768
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
i 1 0 6
</CsScore>
</CsoundSynthesizer>

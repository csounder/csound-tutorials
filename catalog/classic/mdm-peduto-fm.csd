<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-peduto-fm.csd: FM in a Hall
; Alfonso Peduto. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gasendL   init      0
gasendR   init      0
          alwayson  "reverber"
          instr     1999  ; the end
          event_i   "e", 0, 11
          endin

          instr     1
iamp      =         0.5
icps      =         cpsmidinn(p4)
ivel      =         p5
ivel      =         0.1 + (ivel/128)

kline     line      0, 2, 3
idur      =         1
ifun      =         1
iatk      =         .23
irel      =         1
iatkfun   =         10

kenv      envlpx    ivel, iatk, idur, irel, iatkfun, .7, .01

asig3     oscil     kenv, icps*.99, ifun
asig2     oscil     kenv, icps*1.01, ifun
asig1     oscil     kenv, icps, ifun

asig4     foscil    kenv, icps*0.98, 1, 4, 5, ifun
asig5     foscil    kenv, icps*0.99, 1, 3, 2, ifun
asig6     foscil    kenv, icps*1.01, 1, 1, 1, ifun
asig7     foscil    kenv, icps*1.02, 1, 5, 4, ifun

asig8     pluck     kenv, icps*1.000001, icps*1.0000001, ifun, 1
asig9     pluck     kenv, icps*0.9999999, icps*0.999999, ifun, 1

amix      =         (asig1+asig2+asig3)*0.1*kline+(asig4+asig5+asig6+asig7)*kline*0.3+(asig8+asig9)*0.1
          outs      amix, amix

gasendL   =         gasendL+amix
gasendR   =         gasendR+amix
          outs      amix, amix

          endin

          instr     reverber
aL, aR    reverbsc  gasendL, gasendR, 0.85, 10000
          outs      aL, aR
          clear     gasendL, gasendR
          endin
</CsInstruments>
<CsScore>
i 1999 0 11  ; stops after 11 seconds
f 1 0 4096 10 1
f 10 0 513 5 .01 64 1 64 .5 64 .99 64 .6 64 .98 64 .7 64 .97 32 .8 32 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 .00885
i 1 0.6 0.66 55 .00708
i 1 1.2 0.66 60 .00797
i 1 1.8 0.66 63 .00752
i 1 2.4 0.66 67 .00841
i 1 3   0.66 72 .00974
i 1 3.6 0.66 70 .00797
i 1 4.2 1.32 67 .00708
i 1 5.4 3    48 .00752
i 1 5.4 3    60 .00752
i 1 5.4 3    63 .00752
i 1 5.4 3    67 .00752
</CsScore>
</CsoundSynthesizer>

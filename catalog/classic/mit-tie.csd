<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-tie.csd: Four Notes in One Breath
; Van Duyne. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1

idur      =         abs(p3)
iamp      =         p6
icps      =         cpspch(p5)
itie      tival
itieing   =         (abs(p3) != p3 ? 1 : 0)
ioldcps   =         cpspch(p7)
ioldamp   =         p8
ic        =         p9
kc        init      ic
ib        =         p10
kb        init      ib

kcps      linseg    ioldcps, .1, icps, idur-.1, icps
kamp      linseg    (itie == 1 ? ioldamp : 0), .1, iamp, idur-.2, iamp, .2, (itieing==1?iamp : 0)
          tigoto    end
kvib      oscil     kcps/60, 7.5, 1
kcf       port      kc, .05, ic
kbw       port      kb, .05, ib
a1        buzz      kamp, kcps+kvib, int(sr/(kcps*2)), 1
a2        reson     a1, kcf, kbw
asig      balance   a2, a1
          outall    asig
end:
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1

; instr    st   dur  x    pch  amp  oldpch    oldamp
i 1.1 0   .8  0 8.0000 1.65 8.00 0   200  50
i 1.1 .8  -.5 . 8.0250 >    pp5  pp6 1000 100
i 1.1 1.3 -.6 . 8.0167 >    .    .   700  25
i 1.1 1.9 .3  . 8.0133 3.3  .    .   1500 300
i 1.1 2.2 .5  . 8.0216 2.47 .    .   1000 200

e
</CsScore>
</CsoundSynthesizer>

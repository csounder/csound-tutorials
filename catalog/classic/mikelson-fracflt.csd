<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-fracflt.csd: Speech through a Fractal Filter
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

idur      =         p3

axn       init      0
axnm1     init      0
axnm2     init      0
ayn       init      0
aynm1     init      0
aynm2     init      0

kc1       linseg    .2, idur*.5, .8, idur*.5, .1
kc2       linseg    3.5, idur*.2, .4, idur*.8, 3.1

ax1n      diskin    "hellorcb.aif", 1

ax2n      =         ax1n
; axn       =         ax1n/32000
axn       rand      1

; DIGITAL FILTER WITH ARBITRARILY COMPLEX FUNCTION.
ayn       =         kc1*sin(axn*2+3*cos(kc2*aynm2))-.3*axnm1*aynm1+.1*ayn*axnm2*sqrt(ayn*ayn+axnm1*axnm1)

axnm2     =         axnm1
axnm1     =         axn
aynm2     =         aynm1
aynm1     =         ayn

          outs      ayn*.83, ayn*.83

          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1

;    Sta  Dur
i 1 0.0 2.0
</CsScore>
</CsoundSynthesizer>

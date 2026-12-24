<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-lorenz3.csd: Lorenz Attractor in Stereo
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; LORENZ ATTRACTOR
          instr     1
ax        init      p5
ay        init      p6
az        init      p7
as        init      p8
ar        init      p9
ab        init      p10
ah        init      p11
kampenv   linseg    0, .01, p4, p3-.02, p4, .01, 0
axnew     =         ax+ah*as*(ay-ax)
aynew     =         ay+ah*(-ax*az+ar*ax-ay)
aznew     =         az+ah*(ax*ay-ab*az)
ax        =         axnew
ay        =         aynew
az        =         aznew
          outs      ax*kampenv, ay*kampenv
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
t 0 400
;   Start Dur Amp   X  Y  Z  S  R  B     h
i 1 0     8   .0183 .6 .6 .6 10 28 2.667 .01
i 1 +     .   .0183 .6 .6 .6 22 28 2.667 .01
i 1 .     .   .0183 .6 .6 .6 32 28 2.667 .01
</CsScore>
</CsoundSynthesizer>

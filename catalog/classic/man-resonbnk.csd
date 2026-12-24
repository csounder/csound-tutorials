<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-resonbnk.csd: Resonators from a Voice
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gifw      ftgen     0, 0, 1024, 20, 2, 1
          instr     1
a1        diskin    "fox.wav", 1, 0, 1
kcfs[], krms, kerr, kcps lpcanal   a1, 1, 512, 1024, 50, gifw
a2        rand      0dbfs
kpar[]    apoleparams kcfs
kmin      expseg    8000, p3/4, 200, 3*p3/4, 600
a3        resonbnk  a2*krms*kerr/4, kpar, kmin, 16000-kmin, 512, 1
          outall    a3*.86
          endin
</CsInstruments>
<CsScore>
i 1 0 32
</CsScore>
</CsoundSynthesizer>

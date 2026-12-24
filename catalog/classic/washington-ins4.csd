<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; washington-ins4.csd: FM inside the Grains
; Hoffman. From The Csound Catalog: University of Washington, students of Richard Karpen. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     4

a3        linseg    0, p3*.6, 1.02, p3*.2, .92, p3*.05, .409, p3*.05, .164, p3*.1, 0

acarr     linseg    280, p3, 230
index     =         1.5
imodfr    =         40
idev      =         index*imodfr
ifreq     =         p4
kenv      =         p5
amodsig   oscil     idev, imodfr, 1

a1        fof       .15, 2, acarr+amodsig*p4, 0, 1, .00003, .5, .1, 300, 2, 4, p3, 0, 1

          outs      a1*.9*a3, a1*5.5*a3
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 2 0 1024 9 .5 .5 270 .5
f 4 0 512 5 .01 50 .25 50 .75 350 .75 62 .01

i 4 0 20 .3 1
</CsScore>
</CsoundSynthesizer>

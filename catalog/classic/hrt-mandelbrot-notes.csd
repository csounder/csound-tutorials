<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-mandelbrot-notes.csd: Notes from the Mandelbrot Set
; Unknown author. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1

ksig      oscil     1, 4

ktrig     trigger   ksig, 0, 2

kx        linseg    p9, p3, p10  ; in the range -1 1
ky        linseg    p7, p3, p8   ; in the range -1 1
kmaxIter  linseg    p5, p3*0.5, p6, p3*0.5, p5

kiter, koutrig mandel    ktrig, kx, ky, kmaxIter

asig      foscili   0.3, 1, p4, kiter, 10, 1
          outs      (asig*2.8)*0.195, (asig*2.8)*0.195

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1 1 0 1

i 1 0 10 440 110 2000 -1 1 -1 1

e
</CsScore>
</CsoundSynthesizer>

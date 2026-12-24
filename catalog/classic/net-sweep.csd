<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-sweep.csd: Two Filters Sweep Noise
; Barry Vercoe. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

iduration =         p3
iamp      =         p4
inoiseamp =         .673
istartfilt =         p5
iendfilt  =         p6
iattack   =         .01
irelease  =         .1

kenvelope linen     iamp, iattack, iduration, irelease
kcutoffrq line      istartfilt, iduration, iendfilt

anoise    rand      inoiseamp
afilter1  butterbp  anoise, kcutoffrq, kcutoffrq / 10
afilter2  butterbp  afilter1, kcutoffrq, kcutoffrq  / 10
asignal   =         afilter2 * kenvelope

          outall    asignal
          endin
</CsInstruments>
<CsScore>
; sweep.sco
; from "Making Music with Csound"
; copyright 1997 MIT Press ed. Richard Boulanger & Barry Vercoe

;    strt  dur   amp  strtflt endflt

i 1 0.0  10.0 1.5 10000 20
i 1 10.0 5.0  1.5 20    10000
i 1 15.0 5.0  1.5 5000  500
i 1 20.0 2.5  1.5 50    5000
i 1 22.5 2.5  1.5 12000 100
s
i 1 0.0  20.0 1.3 10000 20
i 1 5.0  15.0 1.0 20    10000
i 1 10.0 10.0 0.9 5000  500
i 1 12.0 8.0  0.9 50    5000
i 1 15.0 5.0  1.2 12000 100
</CsScore>
</CsoundSynthesizer>

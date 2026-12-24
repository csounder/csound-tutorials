<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-timbre-seq.csd: A New Wave for Each Note
; Gabriel Maldonado. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

          instr     1

icps      =         cpsmidinn(p4)
ivol      =         .183                                        ; controller 7, 500 to 10000
iamp      =         ivol*p5/127
ifn       init      rnd(9.5)+1
ipan      init      rnd(1.1)*.9
iatk      init      rnd(.02)+.003
idetune   =         0                                           ; controller 1, 0 to 50
kmp       linsegr   0, iatk, iamp, 1, iamp*.2, 10, iamp*.2, iatk*8, 0 ; **use relase < 7 secs
amp       interp    kmp
a1        oscili    amp, icps, ifn
a2        oscili    amp, icps*(1+ .0017*idetune), ifn
a3        oscili    amp, icps*(1+ .003 *idetune), ifn
a4        oscili    amp, icps*(1+ .00441*idetune), ifn
a5        =         a1 + a2 + a3 + a4
          outs      a5*ipan, a5*(1-ipan)

          endin
</CsInstruments>
<CsScore>
f 1 0 128 10 1 .5 .333 .25 .2 .125 .0625 .03 .01 .005
f 2 0 128 10 1 0 .6 0 .3 0 .2  ; AUDIO FUNCTION
f 3 0 128 10 0 0 0 1 1 1  ; AUDIO FUNCTION
f 4 0 128 10 1 .5 .2 .1 .05 .02  ; AUDIO FUNCTION
f 5 0 128 10 1 0 .2 0 .1  ; AUDIO FUNCTION
f 6 0 128 10 1 1
f 7 0 128 10 0 0 1 0 1 1  ; AUDIO FUNCTION
f 8 0 128 10 0 0 0 1 1 1  ; AUDIO FUNCTION
f 9 0 128 10 0 1 0 .5 .4  ; AUDIO FUNCTION
f 10 0 128 10 1 0 0 0 0 .3 .1  ; AUDIO FUNCTION

; F1 0 1048576 10 1 0 1 0 1 0 1 ; audio function
; f1 0 1048576 10 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>

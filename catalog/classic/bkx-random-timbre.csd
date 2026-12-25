<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-random-timbre.csd: A New Timbre on Each Key
; Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvb     init      0

; turn default MIDI routing off

; route note events on channel 1 to instr 1

; Define MIDI controllers

          instr     1

krev      init      0.2                                         ; controller 22, 0 to .4

icps      =         cpsmidinn(p4)
iamp      =         .25*p5/127
ifn       init      rnd(9.5)+1
; print ifn
ipan      init      rnd(1.1)*.9
; print ipan
iatk      init      rnd(.02)+.003
idetune   =         2.5                                         ; controller 21, 0 to 5
kmp       linsegr   0, iatk, iamp, 1, iamp*.2, 10, iamp*.2, iatk*8, 0 ; **use relase < 7 secs
amp       interp    kmp
a1        oscili    amp, icps, ifn
a2        oscili    amp, icps*(1+ .0017*idetune), ifn
a3        oscili    amp, icps*(1+ .003 *idetune), ifn
a4        oscili    amp, icps*(1+ .00441*idetune), ifn
amix      =         a1 + a2 + a3 + a4

garvb     =         garvb+(amix*krev)

          outs      (amix*ipan)*.64, (amix*(1-ipan))*.64

          endin

          instr     2                                           ; reverb instrument

arev      nreverb   garvb, 2.1, .1
          outs      arev*.64, arev*.64
garvb     =         0

          endin
</CsInstruments>
<CsScore>
f 1 0 2048 10 1 .5 .333 .25 .2 .125 .0625 .03 .01 .005
f 2 0 2048 10 1 0 .6 0 .3 0 .2  ; AUDIO FUNCTION
f 3 0 2048 10 0 0 0 1 1 1  ; AUDIO FUNCTION
f 4 0 2048 10 1 .5 .2 .1 .05 .02  ; AUDIO FUNCTION
f 5 0 2048 10 1 0 .2 0 .1  ; AUDIO FUNCTION
f 6 0 2048 10 1 1
f 7 0 2048 10 0 0 1 0 1 1  ; AUDIO FUNCTION
f 8 0 2048 10 0 0 0 1 1 1  ; AUDIO FUNCTION
f 9 0 2048 10 0 1 0 .5 .4  ; AUDIO FUNCTION
f 10 0 2048 10 1 0 0 0 0 .3 .1  ; AUDIO FUNCTION

i 2 0 14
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
</CsScore>
</CsoundSynthesizer>

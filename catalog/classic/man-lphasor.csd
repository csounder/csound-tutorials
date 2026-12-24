<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-lphasor.csd: A Pointer for Loops
; Jonathan Murphy. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Example by Jonathan Murphy Dec 2006

          instr     1

ifn       =         1           ; table number
ilen      =         nsamp(ifn)  ; return actual number of samples in table
itrns     =         1           ; no transposition
ilps      =         0           ; loop starts at index 0
ilpe      =         ilen        ; ends at value returned by nsamp above
imode     =         3           ; loop forwards & backwards
istrt     =         10000       ; commence playback at index 10000 samples
; lphasor provides index into f1
alphs     lphasor   itrns, ilps, ilpe, imode, istrt
atab      tablei    alphs, ifn
; amplify signal
atab      =         atab * 10000

          outall    atab/11703

          endin
</CsInstruments>
<CsScore>
f 1 0 262144 1 "beats.wav" 0 4 1
i 1 0 30
e
</CsScore>
</CsoundSynthesizer>

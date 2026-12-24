<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; flx-snd-warp.csd: Sndwarp: Time and Pitch Apart
; Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

; waveform used for granulation
giSound   ftgen     1, 0, 0, 1, "ClassGuit.wav", 0, 0, 0

; window function - used as an amplitude envelope for each grain
; (first half of a sine wave)
giWFn     ftgen     2, 0, 16384, 9, 0.5, 1, 0

          instr     1
kamp      =         0.1
ktimewarp expon     p4, p3, p5  ; amount of time stretch, 1=none 2=double
kresample line      p6, p3, p7  ; pitch change 1=none 2=+1oct
ifn1      =         giSound     ; sound file to be granulated
ifn2      =         giWFn       ; window shaped used to envelope every grain
ibeg      =         0
iwsize    =         3000        ; grain size (in sample)
irandw    =         3000        ; randomization of grain size range
ioverlap  =         50          ; density
itimemode =         0           ; 0=stretch factor 1=pointer
aSigL, aSigR sndwarpst kamp, ktimewarp, kresample, ifn1, ibeg, iwsize, irandw, ioverlap, ifn2, itimemode
          outs      aSigL, aSigR
          endin
</CsInstruments>
<CsScore>
; p4, p5 = stretch factor (or pointer) at the beginning and the end, p6, p7 = resample at the beginning and the end
i 1 0    8 1 1  1 1    "No time stretch. No pitch shift."
i 1 8.5  8 2 2  1 1    "Time stretch x 2."
i 1 17   8 1 20 1 1    "The time stretch grows from x 1 to x 20."
i 1 25.5 8 1 1  2 2    "One octave higher."
i 1 34   8 1 1  4 0.25 "The pitch glides from two octaves up to two octaves down."
e
</CsScore>
</CsoundSynthesizer>

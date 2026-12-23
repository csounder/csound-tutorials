<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2102.csd: A Pitch Tracker and Harmonizer
; Barry Vercoe. From The Csound Book, chapter 21. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2102              ; PITCH TRACKING HARMONIZER
a1        diskin2   "sing.aif", 1     ; FOR A MICROPHONE: a1 = inch(1)
a1        reson     a1, 0, 3000, 1    ; APPLY SOME EQ
w1        spectrum  a1*32768, .02, 6, 24, 12, 1, 3 ; FORM A SPECTRAL DATA TYPE
; FIND THE PITCH
koct, kamp specptrk w1, 1, 6.5, 8.9, 7.5, 10, 7, .7, 0, 3, 1
a2        delay     a1, 1024/sr       ; TIME ALIGN PITCH AND AUDIO
a3        harmon4   a2, koct, 1.25, .75, 1.5, 1.875, 0, 6.5 ; ADD 4 NEW PARTS
          outch     1, a2*.5, 2, a3*.25 ; AND SEND ALL 5 TO OUTPUT
          endin
</CsInstruments>
<CsScore>
; ins   strt  dur
i 2102  0     3
</CsScore>
</CsoundSynthesizer>

<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2811.csd: PVREAD with Globally Controlled FM
; Richard Karpen. From The Csound Book, chapter 28. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gktime        init    0
gkfmdevscale  init    0

              instr   2811  ; GLOBAL TIME-POINTER
iend          =       p4                      ; CONTAINS A GLOBAL TIME
gktime        line    0, p3, iend             ; ...POINTER AND FM INDEX
gkfmdevscale  expseg  5, p3*.4, 5, p3*.6, .001 ; ...THAT WILL BE APPLIED
              endin                           ; ...TO ALL OF THE NOTES
                                              ; ...PRODUCED BY INSTR 2812

              instr   2812  ; GLOBALLY CONTROLLED FM SYNTHESIZER
kfreq, kamp   pvread  gktime, "hellorcb.pvx", p4
amod          oscili  kfreq*gkfmdevscale, kfreq, 1
acar          oscili  kamp, kfreq+amod, 1
              outall  acar*p5
              endin
</CsInstruments>
<CsScore>
f1   0  16384 10 1 ; sine

; ins   strt  dur  srcdur
i 2811  0     25   2.2
; ins   strt  dur  bin  gain
i 2812  0     25   8    3.7
i 2812  1     24   10   2.22
i 2812  5     20   12   1.11
i 2812  9     16   14   0.74
i 2812  13    12   18   0.74
i 2812  17    8    26   1.48
i 2812  21    4    43   3.7
</CsScore>
</CsoundSynthesizer>

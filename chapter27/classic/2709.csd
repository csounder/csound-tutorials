<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2709.csd: LPC Speech Resynthesis
; Magdalena Klapper. From The Csound Book, chapter 27. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2709              ; LPC RESYNTHESIZER
iosdur    =         p3
igain     =         p4
iresa3    =         p5                ; 0: PULSES OR NOISE, 1: THE SOUNDFILE, -1: NOISE
isrcdur   =         p6
ktimp     line      0, iosdur, isrcdur
krmsr, krmso, kerr, kcps lpread ktimp, p7
asig1     buzz      krmso, kcps, int(sr/2/kcps), 1
asig2     rand      kcps
asig3     soundin   p8
          if (iresa3 > 0) goto contin2
          if (iresa3 < 0) goto contin1
          if (kerr > .3) goto contin1
asig      =         asig1
          goto contin
contin1:
asig      =         asig2
          goto contin
contin2:
asig      =         asig3*32768
contin:
aout      lpreson   asig
          outall    aout*igain/32768
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine

; PULSES (2709)
; ins   strt  dur  gain   source  srcdur  analysis    sound
i 2709  0     .27  .31    0       .27     "a3_1.lpc"  "a3.aif"

; NOISE (2710)
; ins   strt  dur  gain   source  srcdur  analysis    sound
i 2709  0.67  .28  1.9    -1      .27     "a3_1.lpc"  "a3.aif"

; THE SOUNDFILE ITSELF (2711)
; ins   strt  dur  gain   source  srcdur  analysis    sound
i 2709  1.35  .27  .0053  1       .27     "a3_1.lpc"  "a3.aif"

; PULSES, WITH THE SECOND ANALYSIS (2712)
; ins   strt  dur  gain   source  srcdur  analysis    sound
i 2709  2.02  .27  .32    0       .27     "a3_2.lpc"  "a3.aif"

; TEN TIMES AS LONG (2713)
; ins   strt  dur  gain   source  srcdur  analysis    sound
i 2709  2.69  2.7  .3     0       .27     "a3_1.lpc"  "a3.aif"

; HALF AS LONG (2714)
; ins   strt  dur  gain   source  srcdur  analysis    sound
i 2709  5.79  .12  .31    0       .27     "a3_1.lpc"  "a3.aif"

; TWICE AS LONG (2715)
; ins   strt  dur  gain   source  srcdur  analysis    sound
i 2709  6.31  .55  .31    0       .27     "a3_1.lpc"  "a3.aif"
</CsScore>
</CsoundSynthesizer>

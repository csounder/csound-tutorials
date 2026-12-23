<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2716.csd: LPC Resynthesis of Glass and a Gong
; Magdalena Klapper. From The Csound Book, chapter 27. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2716              ; LPC RESYNTHESIZER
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

; GLASS: PULSES (2716)
; ins   strt  dur  gain  source  srcdur  analysis       sound
i 2716  0     2.1  .28   0       2.1     "glass_1.lpc"  "glass.aif"

; GLASS: NOISE (2717)
; ins   strt  dur  gain  source  srcdur  analysis       sound
i 2716  2.5   2.1  .12   -1      2.1     "glass_1.lpc"  "glass.aif"

; GLASS: THE SOUNDFILE ITSELF (2718)
; ins   strt  dur  gain  source  srcdur  analysis       sound
i 2716  5     2.1  .014  1       2.1     "glass_1.lpc"  "glass.aif"

; GONG: PULSES (2719)
; ins   strt  dur  gain  source  srcdur  analysis       sound
i 2716  7.5   5.4  .93   0       5.4     "gong2_1.lpc"  "gong2.aif"

; GONG: NOISE (2720)
; ins   strt  dur  gain  source  srcdur  analysis       sound
i 2716  13.3  5.4  .33   -1      5.4     "gong2_1.lpc"  "gong2.aif"

; GONG: THE SOUNDFILE ITSELF (2721)
; ins   strt  dur  gain  source  srcdur  analysis       sound
i 2716  19.1  5.4  .045  1       5.4     "gong2_1.lpc"  "gong2.aif"
</CsScore>
</CsoundSynthesizer>

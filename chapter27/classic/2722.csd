<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2722.csd: A Gong Controls a String
; Magdalena Klapper. From The Csound Book, chapter 27. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2722              ; LPREAD MAPPER
iosdur    =         p3
igain     =         p4
imeth     =         p5
ktimpt    line      0, iosdur, iosdur
krmsr, krmso, kerr, kcps lpread ktimpt, "gong1_1.lpc"
          if (imeth == 1) goto method1
          if (imeth == 2) goto method2
          if (imeth == 3) goto method3
          if (imeth == 4) goto method4
method1:
asig      pluck     10000, 300+.1*kcps, 200, 0, 1
          goto contin
method2:
asig      pluck     krmso, 300, 200, 0, 1
          goto contin
method3:
asig      pluck     krmso, 300+.1*kcps, 200, 0, 1
          goto contin
method4:
asig1     pluck     krmso, 300+.1*kcps, 200, 0, 1
asig2     pluck     krmso, 300+50*kerr, 200, 0, 1
asig      =         asig1+asig2
contin:
          outall    asig*igain/32768
          endin
</CsInstruments>
<CsScore>
; METHOD 1: THE PITCH OF THE GONG (2722)
; ins   strt  dur  gain  method
i 2722  0     3    2.6   1

; METHOD 2: THE LOUDNESS OF THE GONG (2723)
; ins   strt  dur  gain  method
i 2722  3.4   5.4  3.1   2

; METHOD 3: BOTH (2724)
; ins   strt  dur  gain  method
i 2722  9.2   3    3.2   3

; METHOD 4: TWO STRINGS (2725)
; ins   strt  dur  gain  method
i 2722  12.6  3    1.8   4
</CsScore>
</CsoundSynthesizer>

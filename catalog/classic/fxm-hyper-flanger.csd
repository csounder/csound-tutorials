<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-hyper-flanger.csd: Hyperflanger
; Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                        ; 'Hyperflanger': 4 flangers in series with staggered delays

ilevl     =         p4*.09                   ; Output level
idely     =         p5                       ; Manual delay (0 to 1)
idpth     =         p6/2                     ; LFO depth (0 to 1)
irate     =         p7                       ; LFO rate (Hz)
iwave     =         p8                       ; LFO waveform

ain       diskin2   "fox.wav", 1, 0, 1       ; the live input

alfo      oscili    idpth, irate, iwave      ; Generate LFO
alfo      =         alfo + idpth             ; Make single ended
alfo      tablei    alfo + idely, 1, 1       ; Convert to exponential
alfo      =         1/alfo                   ; Convert to delay time
aflng1    flanger   ain, alfo, 0, 1          ; Delay 1
aflng1    =         aflng1 + ain             ; Sum with input
aflng2    flanger   aflng1, alfo*1.25, 0, 1  ; Delay 2
aflng2    =         aflng2 + aflng1          ; Sum with input
aflng3    flanger   aflng2, alfo*1.50, 0, 1  ; Delay 3
aflng3    =         aflng3 + aflng2          ; Sum with input
aflng4    flanger   aflng3, alfo*1.75, 0, 1  ; Delay 4
aflng4    =         aflng4 + aflng3          ; Sum with input
          outall    (aflng4*ilevl)*.78       ; Level and output
          endin
</CsInstruments>
<CsScore>
f 1 0 8193 -5 100 8192 7500  ; Exponential convertor
f 2 0 8193 10 1  ; Sine
f 3 0 8193 7 -1 4096 1 4096 -1  ; Triangle
f 4 0 8193 10 1 0 0 0 0 0 0 0 0 .1  ; Fast and slow sines
f 5 0 33 21 1  ; Random

; Delay and Depth: 0 to 1
;   Strt Leng Levl Delay Depth Rate Wave
i 1 0.00 8.50 1.00 0.25  0.50  0.67 03
i 1 9.00 .    .    0.00  1.00  1.00 05
</CsScore>
</CsoundSynthesizer>

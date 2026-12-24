<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-fm1.csd: FM Test Bench
; Unknown author. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Simple FM Instrument
; with swept modulation index

          instr     1
iamp      =         ampdbfs(p4)                            ; p4 = AMPLITUDE IN dB
kamp      linseg    0, p3*.1, iamp, p3*.8, iamp, p3*.1, 0  ; p5 = OSCILLATOR FREQ IN Hz
kind      linseg    p8, p3*.7, p9, p3*.3, p8               ; p6 = CARRIER FREQ RATIO
a1        foscili   kamp, p5, p6, p7, kind, 1              ; p7 = MOD FREQ RATIO
          outall    a1                                     ; p8 = START MOD SWEEP
          endin                                            ; p9 = PEAK MOD SWEEP
</CsInstruments>
<CsScore>
; Testing Modulation Index and C:M Ratios
; Example Csound Note List

f 1 0 2048 10 1

;     Start    Dur      Amp    Pitch Carrier  Mod    Start   Peak
;     in Sec   in Sec   in Db  in Hz Ratio    Ratio  Index   Index

i 1 0   30 -4 55 1 1 0 20
i 1 30  30 -4 55 1 1 0 40
i 1 60  30 -4 55 1 1 0 80
i 1 90  30 -4 55 1 1 0 160
i 1 120 30 -4 55 1 1 0 320
s
i 1 0   30 -4 55 1 1 0 640
i 1 30  30 -4 55 1 1 0 1280
i 1 60  30 -4 55 1 1 0 2560
i 1 90  30 -4 55 1 1 0 5120
i 1 120 30 -4 55 1 1 0 10240
e
</CsScore>
</CsoundSynthesizer>

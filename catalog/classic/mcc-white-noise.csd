<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-white-noise.csd: White Noise, Smoothed
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kporttime linseg    0, 0.001, 0.05
konoff    init      1                   ; On
          if konoff==0 goto SKIP        ; if on/off switch is off jump to skip label
kamp      =         0.1                 ; Amplitude, 0 to 1
kamp      portk     kamp, kporttime
kbeta     init      0                   ; Beta, -0.999 to 0.999
asigL     noise     kamp, kbeta         ; GENERATE WHITE NOISE
asigR     noise     kamp, kbeta         ; GENERATE WHITE NOISE
          outs      (asigL*11)*0.157, (asigR*11)*0.157  ; SEND AUDIO SIGNAL TO OUTPUT
SKIP:                                   ; A label. Skip to here is on/off switch is off
          endin
</CsInstruments>
<CsScore>
i 1 0 36  ; instrument that reads in widget data
</CsScore>
</CsoundSynthesizer>

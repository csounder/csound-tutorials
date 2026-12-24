<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-03c20.csd: A Clock That Changes Its Mind
; Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; example by joachim heintz

giSine    ftgen     0, 0, 2^10, 10, 1
          seed      0

          instr     1
kfreq     init      1                   ; give a start value for the trigger frequency
kTrig     metro     kfreq
          if kTrig == 1 then            ; if trigger impulse:
kdur      random    1, 5                ; random duration for instr 2
          event     "i", 2, 0, kdur     ; call instr 2
kfreq     random    .5, 2               ; set new value for trigger frequency
          endif
          endin

          instr     2
ifreq1    random    600, 1000           ; starting frequency
idiff     random    100, 300            ; difference to final frequency
ifreq2    =         ifreq1 - idiff      ; final frequency
kFreq     expseg    ifreq1, p3, ifreq2  ; glissando
iMaxdb    random    -12, 0              ; peak randomly between -12 and 0 dB
kAmp      transeg   ampdb(iMaxdb), p3, -10, 0 ; envelope
aTone     poscil    kAmp, kFreq, giSine
          outs      aTone*.78, aTone*.78
          endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>

<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-hrtf-spin.csd: Two Turns around the Head
; Brian Carty. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

gasrc     init      0

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

          instr     1           ; a plucked string

kamp      =         p4
kcps      =         cpspch(p5)
icps      =         cpspch(p5)

a1        pluck     kamp, kcps, icps, 0, 1

gasrc     =         a1

          endin

          instr     10          ; uses output from instr1 as source

kaz       linseg    0, p3, 720  ; 2 full rotations

aleft, aright hrtfmove2 gasrc, kaz, 0, "hrtf-44100-left.dat", "hrtf-44100-right.dat"
          outs      aleft/32768, aright/32768

          endin
</CsInstruments>
<CsScore>
; Play Instrument 1: a simple arpeggio
i 1 0 .2  15000 8.00
i 1 + .2  15000 8.04
i 1 + .2  15000 8.07
i 1 + .2  15000 8.11
i 1 + .2  15000 9.02
i 1 + 1.5 15000 8.11
i 1 + 1.5 15000 8.07
i 1 + 1.5 15000 8.04
i 1 + 1.5 15000 8.00
i 1 + 1.5 15000 7.09
i 1 + 1.5 15000 8.00

; Play Instrument 10 for 10 seconds.
i 10 0 10
</CsScore>
</CsoundSynthesizer>

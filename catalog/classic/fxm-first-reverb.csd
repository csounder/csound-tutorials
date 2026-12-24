<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-first-reverb.csd: The First Reverb You Write
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

; Initialize the global variables.

; init an audio receiver/mixer
ga1       init      0

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

          instr     1                    ; Instrument #1. (there may be many copies)

a1        oscili    .214, cpspch(p4), 1  ; generate a source signal
          outall    a1                   ; output the direct sound

ga1       =         ga1 + a1             ; and add to audio receiver

          endin

          instr     99                   ; (highest instr number executed last)

a3        reverb    ga1, 1.5             ; reverberate whatever is in ga1
          outall    a3                   ; and output the result

ga1       =         0                    ; empty the receiver for the next pass

          endin
</CsInstruments>
<CsScore>
; Table #1, a sine wave.
f 1 0 128 10 1

; p4 = frequency (in a pitch-class)
; Play Instrument #1 for a tenth of a second, p4=6.00
i 1 0 0.1 6.00

; Play Instrument #1 for a tenth of a second, p4=6.02
i 1 1 0.1 6.02

; Play Instrument #1 for a tenth of a second, p4=6.04
i 1 2 0.1 6.04

; Play Instrument #1 for a tenth of a second, p4=6.06
i 1 3 0.1 6.06

; Make sure the reverb remains active.
i 99 0 6
e
</CsScore>
</CsoundSynthesizer>

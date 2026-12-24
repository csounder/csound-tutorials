<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-two-from-one.csd: One Controller, Two Pitches
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                                 ; SIMPLE BEEP INSTRUMENT - CAN BE ACTIVATED VIA A CONNECTED MIDI KEYBOARD

; OUTPUT OPCODE CHANNEL | CTRLNUMBER | MINIMUM | MAXIMUM
koct1     init      8                                 ; controller 1, 8 to 9
koct2     init      8                                 ; controller 1, 8 to 7

; OUTPUT OPCODE AMPLITUDE |  FREQUENCY   | F.N.
asig1     oscili    0.25, cpsoct(koct1), 1            ; TWO OSCILLATORS ARE CREATED WITH DIFFERENT FREQUENCIES - FREQUENCY VARIABLES MUST BE CONVERTED INTO CPS FORMAT FROM OCT FORMAT
asig2     oscili    0.25, cpsoct(koct2), 1            ; TWO OSCILLATORS ARE CREATED WITH DIFFERENT FREQUENCIES - FREQUENCY VARIABLES MUST BE CONVERTED INTO CPS FORMAT FROM OCT FORMAT

          outs      (asig1 + asig2), (asig1 + asig2)  ; THE TWO OSCILLATORS ARE MIXED AND SENT TO THE OUTPUT
          endin
</CsInstruments>
<CsScore>
f 1 0 129 10 1  ; SINE WAVE
i 1 0 36  ; INSTRUMENT 1 PLAYS A NOTE FOR 1 HOUR
</CsScore>
</CsoundSynthesizer>

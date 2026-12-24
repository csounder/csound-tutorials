<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-key-and-velocity.csd: Read the Key, Read the Touch
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1              ; SIMPLE BEEP INSTRUMENT - CAN BE ACTIVATED VIA A CONNECTED MIDI KEYBOARD
icps      =         cpsmidinn(p4)  ; THE OPCODE 'CPSMIDI' OUTPUTS A CYCLES-PER-SECOND REPRESENTATION OF A RECEIVED MIDI NOTE.
; IN THIS EXAMPLE I HAVE CALLED THE OUTPUT VARIABLE 'ICPS'.
; 'CPSMIDI' TAKES NO INPUT ARGUMENTS.
; E.G. IF A4 IS STRUCK ICPS WILL EQUAL 440

iscale    =         0.2
iamp      =         iscale*p5/127
; THE OPCODE 'AMPMIDI' OUTPUTS A VALUE (IN THIS CASE CALLED IAMP) CORRESPONDING TO THE
; KEY VELOCITY OF A RECEIVED NOTE ON MESSAGE.
; THE FIRST ,AND ONLY OBLIGATORY ARGUMENT RESCALES THE RECEIVED VELOCITY VALUE (WHICH WOULD
; NORMALLY BE IN THE RANGE 0-127 TO THE RANGE 0-ISCALE, WHICH IN THIS CASE MEANS THAT THE
; VARIABLE IAMP WILL BE WITHIN THE RANGE 0-10000 DEPENDING ON HOW HARD
; I HIT THE NOTE ON THE KEYBOARD

; OUTPUT OPCODE AMPLITUDE | FREQUENCY | FUNCTION_TABLE
asig      oscili    iamp, icps, 1
          outs      asig, asig     ; SEND AUDIO OUTPUT OF OSCILLATOR TO THE SPEAKERS
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1  ; SINE WAVE

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>

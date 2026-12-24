<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-release-envelope.csd: An Envelope That Waits for the Key
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                   ; SIMPLE BEEP INSTRUMENT - CAN BE ACTIVATED VIA A CONNECTED MIDI KEYBOARD

icps      =         cpsmidinn(p4)
iamp      =         0.2*p5/127

; linsegr IS USED TO CREATE AN ADSR STYLE ENVELOPE
; ATTACK LEVEL IS HIGHER THAN SUSTAIN LEVEL GIVING THE NOTE A HARD ATTACK
; INITIAL_LEVEL | ATTACK_TIME | ATTACK_LEVEL | DECAY_TIME | SUSTAIN_LEVEL |  RELEASE_TIME | RELEASE_LEVEL
aenv      linsegr   0, (.01), 1, (.1), .5, (.5), 0

; OUTPUT OPCODE AMPLITUDE | FREQUENCY | FUNCTION_TABLE
asig      oscili    iamp*aenv, icps, 1
          outs      asig*2.2, asig*2.2  ; SEND AUDIO OUTPUT OF OSCILLATOR TO THE SPEAKERS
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

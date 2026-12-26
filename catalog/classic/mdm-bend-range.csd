<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-bend-range.csd: Pitch Bend with a Range
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                                 ; SIMPLE SINE TONE SYNTHESIZER WITH PITCH BEND
ioct      =         octmidinn(p4)
iamp      =         0.2*p5/127

; PITCH BEND INFORMATION IS READ
kSemitoneBendRange init      12                       ; Bend range, 1 to 24
imin      =         0                                 ; EQUILIBRIUM POSITION
imax      =         i(kSemitoneBendRange) * .0833333  ; MAX PITCH DISPLACEMENT (IN oct FORMAT)
kbend     init      0                                 ; PITCH BEND VARIABLE (IN oct FORMAT)

; INITIAL_LEVEL | ATTACK_TIME | ATTACK_LEVEL | DECAY_TIME | SUSTAIN_LEVEL |  RELEASE_TIME | RELEASE_LEVEL
aenv      linsegr   0, (.01), 1, (.1), .5, (.2), 0

; OUTPUT OPCODE AMPLITUDE |     FREQUENCY      | FUNCTION_TABLE
asig      oscili    iamp*aenv, cpsoct(ioct+kbend), 1
          outs      asig*2.2, asig*2.2                ; SEND AUDIO OUTPUT OF OSCILLATOR TO THE SPEAKERS
          endin
</CsInstruments>
<CsScore>
f 1 0 129 10 1  ; SINE WAVE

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

<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-tscst15.csd: FM for Many Sounds
; Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; TSCST15.ORC   FM SYNTHESIS INSTRUMENT USING FOSCIL
; PRODUCES VARIOUS KINDS OF SOUNDS
; (c) Rajmil Fischman, 1997

          instr     15                                 ; GENERAL FM INSTRUMENT, WITH ENVELOPE CHANGING
; ACCORDING TO FUNCTION TABLE GIVEN BY p10 AND
; INDEX CHANGING ACCORDING TO FUNCTION TABLE GIVEN
; BY p11.
; ; PARAMETER LIST
; p4 : AMPLITUDE
; p5 : PITCH (TO BE CONVERTED TO FREQUENCY)
; p6 : CARRIER/FREQUENCY
; p7 : MODULATOR/FREQUENCY
; p8 : MAXIMUM INDEX
; p9 : MINIMUM INDEX
; p10 : OSCILLATOR FUNCTION (USUALLY A SINE WAVE)
; p11 : AMPLITUDE FUNCTION
; p12 : INDEX FUNCTION
ifreq     =         cpspch(p5)                         ; PICH TO FREQUENCY CONVERSION
kenv      oscil1    0, p4, p3, p11                     ; AMPLITUDE ENVELOPE
kidx      oscil1    0, p8-p9, p3, p12                  ; TIME-VARYING INDEX
aout      foscili   kenv, ifreq, p6, p7, p9+kidx, p10  ; FM OSCILLATOR
          outall    aout/32768                         ; OUTPUT
          endin
</CsInstruments>
<CsScore>
; Tscst15.sco   different sounds obtained by changing
; Envelopes, index functions and durations
; (c) Rajmil Fischman, 1997
; FOSCILI SINEWAVE
f 1 0 8192 10 1
; BELLS
f 11 0 512 5 1 512 .0001  ; AMPLITUDE
f 12 0 512 5 1 512 .2  ; INDEX
; CLARINET TONES, after Chowning (1973)
f 20 0 512 7 0 50 0.4 50 1 156 1 64 0.8 64 0.5 64 0.3 64 0  ; AMPLITUDE FADE-OUT
f 21 0 512 7 0 50 0.4 50 1 348 1 16 0.8 16 0.5 16 0.3 16 0  ; AMPLITUDE
f 22 0 512 7 0 50 0.4 50 1 412 1  ; INDEX
; MEMBRANOPHONE, after Chowning (1973)
f 31 0 2048 7 0.8 256 0.85 256 1 128 0.9 192 0.45 64 0.3 1152 0  ; AMPLITUDE
f 32 0 512 5 1 512 .2  ; INDEX
; BRASS, after Chowning (1973)
f 40 0 512 7 0 64 1 64 .75 128 0.45 128 0.2 128 0  ; AMPL FADE-OUT & INDEX
f 41 0 512 7 0 86 1 86 .75 254 0.6 86 0  ; AMPLITUDE AND INDEX
; TEMPO
t 0 60 10.65 60 11.2 58 11.7 63 12.7 59 13 61 13.1 60 13.2 62 14 59
14.5 55 15.55 32
;            p3    p4    p5    p6   p7     p8  p9  p10 p11 p12
; Inst start dur   amp   pitch carr mod    index   functions
; MAX MIN OSC AMP IDX
; BELLS
i 15 0   4 10000 8.01 1 1.215 6 0 1 11 12
i 15 3   6 .     8.08 . .     . . . .  .
i 15 5.5 . 5000  8.10 . .     . . . .  .
; CLARINET-LIKE
i 15 1.35 2.5   6000  6.09 3 2 4 2 1 21 22
i 15 +    0.23  >     7.03 . . . . . .  .
i 15 +    .     8500  7.07 . . . . . .  .
i 15 4.31 0.7   7000  6.11 . . . . . .  .
i 15 4.31 3.43  7000  6.11 . . . . . 21 .
i 15 +    0.2   >     7.02 . . . . . .  .
i 15 +    0.184 >     7.07 . . . . . .  .
i 15 +    0.163 >     7.10 . . . . . .  .
i 15 +    0.142 >     8.01 . . . . . .  .
i 15 +    0.121 >     8.04 . . . . . .  .
i 15 8.55 0.7   9000  8.05 . . . . . .  .
i 15 8.55 3.43  10000 8.05 . . . . . 20 .
; BRASS-LIKE
i 15 11 0.09 6000  8.03 1 1.0007 8 2 1 41 41
i 15 +  .    >     8.06 . .      . . . .  .
i 15 +  .    >     8.11 . .      . . . .  .
i 15 +  3.5  12000 9.02 . .      . . . .  40
; MEMBRANOPHONE
i 15 6.25  0.2 3000  7.00 1 1.4 2 0 1 31 32
i 15 7.15  .   >     7.05 . .   . . . .  .
i 15 7.95  .   >     6.06 . .   . . . .  .
i 15 8.65  .   >     7.00 . .   . . . .  .
i 15 9.25  .   >     7.05 . .   . . . .  .
i 15 9.75  .   >     6.06 . .   . . . .  .
i 15 10.15 .   >     7.00 . .   . . . .  .
i 15 10.45 .   >     7.05 . .   . . . .  .
i 15 10.65 0.2 8000  7.00 . .   . . . .  .
i 15 10.75 .   >     .    . .   . . . .  .
i 15 10.85 .   >     .    . .   . . . .  .
i 15 10.95 .   >     .    . .   . . . .  .
i 15 11.05 .   >     .    . .   . . . .  .
i 15 11.15 .   >     .    . .   . . . .  .
i 15 11.25 .   >     .    . .   . . . .  .
i 15 11.35 .   >     .    . .   . . . .  .
i 15 11.45 .   >     .    . .   . . . .  .
i 15 11.55 .   >     .    . .   . . . .  .
i 15 11.65 .   >     .    . .   . . . .  .
i 15 11.75 .   13000 .    . .   . . . .  .
i 15 11.85 .   15000 .    . .   . . . .  .
i 15 11.95 .   >     6.09 . .   . . . .  .
i 15 12.05 .   >     6.02 . .   . . . .  .
i 15 12.15 .   >     6.09 . .   . . . .  .
i 15 12.25 .   >     6.02 . .   . . . .  .
i 15 12.35 .   >     6.09 . .   . . . .  .
i 15 12.45 .   >     6.02 . .   . . . .  .
i 15 12.55 .   >     6.09 . .   . . . .  .
i 15 12.65 .   >     6.02 . .   . . . .  .
i 15 12.75 .   >     6.09 . .   . . . .  .
i 15 12.85 .   >     6.02 . .   . . . .  .
i 15 12.95 .   >     6.09 . .   . . . .  .
i 15 13.05 .   >     6.02 . .   . . . .  .
i 15 13.15 .   >     6.09 . .   . . . .  .
i 15 13.25 .   >     6.02 . .   . . . .  .
i 15 13.35 .   >     6.09 . .   . . . .  .
i 15 13.45 .   >     6.02 . .   . . . .  .
i 15 13.55 .   >     6.09 . .   . . . .  .
i 15 13.65 .   >     6.02 . .   . . . .  .
i 15 13.75 .   >     6.09 . .   . . . .  .
i 15 13.85 .   >     6.02 . .   . . . .  .
i 15 13.95 .   >     6.09 . .   . . . .  .
i 15 14.05 .   >     6.02 . .   . . . .  .
i 15 14.15 .   >     6.09 . .   . . . .  .
i 15 14.25 .   >     6.02 . .   . . . .  .
i 15 14.35 .   >     6.09 . .   . . . .  .
i 15 14.45 .   >     6.02 . .   . . . .  .
i 15 14.55 .   >     6.09 . .   . . . .  .
i 15 14.65 .   >     6.02 . .   . . . .  .
i 15 14.75 .   >     6.09 . .   . . . .  .
i 15 14.85 .   >     6.02 . .   . . . .  .
i 15 14.95 .   >     6.09 . .   . . . .  .
i 15 15.05 .   >     6.02 . .   . . . .  .
i 15 15.15 .   >     6.09 . .   . . . .  .
i 15 15.25 .   >     6.02 . .   . . . .  .
i 15 15.35 .   1000  6.09 . .   . . . .  .
i 15 16    .   1000  6.02 . .   . . . .  .
e
</CsScore>
</CsoundSynthesizer>

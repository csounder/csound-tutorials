<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-two-table-morph.csd: Another Wave for Every Key
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; create three GEN10 function tables
gi1       ftgen     0, 0, 1024, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1 ; buzzy
gi2       ftgen     0, 0, 1024, 10, 1, 0, 1/2, 0, 1/4, 0, 1/8  ; square wave-ish
gi3       ftgen     0, 0, 1024, 10, 1                          ; sine

; table that contains a list of the table numbers of the GEN10 tables created above
gitabs    ftgen     0, 0, 4, -2, gi1, gi2, gi3, gi3

; map midi notes to indices
gimap     ftgen     0, 0, 128, -27, 0, 0, 36, 0, 60, 1, 84, 2, 128, 2

          opcode    ftmorfi, 0, iii
iindex, itabs, imorftab xin                                    ; INPUT PARMETERS
; DERIVE TABLE NUMBERS FOR THE TWO TABLES BETWEEN WHICH TO MORPH
itab1     table     int(iindex), itabs                         ; LOWER TABLE
itab2     table     int(iindex)+1, itabs                       ; UPPER TABLE
ilen      =         ftlen(imorftab)                            ; DERIVE LENGTH OF TABLE INTO WHICH THE MORPH WILL BE WRITTEN
; GAIN VALUES FOR THE TWO TABLES
igain1    =         1-frac(iindex)                             ; LOWER
igain2    =         frac(iindex)                               ; UPPER
; CREATE MORPHED TABLE
          tableimix imorftab, 0, ilen, itab1, 0, igain1, itab2, 0, igain2
          endop

          instr     1                                          ; CALL ftmorphi UDO AND CREATE AN AUDIO OSCILLATOR
inote     =         p4
iindex    table     inote, gimap                               ; READ INDEX VALUE (RANGE 0 - 2) FROM INDEX MAP
imorftab  ftgentmp  0, 0, 1024, 10, 1                          ; CREATE MORPHED TABLE FOR THIS NOTE ONLY
          ftmorfi   iindex, gitabs, imorftab                   ; CALL UDO
a1        poscil    0.2, cpsmidinn(inote), imorftab            ; AUDIO OSCILLATOR THAT USES THE MORPHED TABLE
          outall    a1                                         ; SEND AUDIO TO OUTPUT
          endin

          instr     2                                          ; PRINT A MESSAGE TO THE TERMINAL

          endin
</CsInstruments>
<CsScore>
i 2 0 0  ; PRINT A MESSAGE TO THE TERMINAL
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

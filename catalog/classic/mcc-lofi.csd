<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-lofi.csd: Lofi
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Iain McCurdy, 2012
; http://iainmccurdy.org/csound.html

          opcode    LoFi, a, akk
ain, kbits, kfold xin                      ; READ IN INPUT ARGUMENTS
kvalues   pow       2, kbits               ; RAISES 2 TO THE POWER OF kbitdepth. THE OUTPUT VALUE REPRESENTS THE NUMBER OF POSSIBLE VALUES AT THAT PARTICULAR BIT DEPTH
aout      =         (int((ain/0dbfs)*kvalues))/kvalues ; BIT DEPTH REDUCE AUDIO SIGNAL
aout      fold      aout, kfold            ; APPLY SAMPLING RATE FOLDOVER
          xout      aout                   ; SEND AUDIO BACK TO CALLER INSTRUMENT
          endop

          instr     1

; COSMETIC NONSENSE
icount0   =         1                      ; ROW LOOP
loop0:
icount    =         1                      ; COLUMN LOOP
loop:
Smsg      sprintf   "bounds(%d, %d, 10, 10), colour(%d, %d, %d, 150)", (icount-1)*10, (icount0-1)*10, rnd(255), rnd(255), rnd(255)
Schn      sprintf   "boxes_ident%d", icount + ((icount0-1)*23)
          chnset    Smsg, Schn
          loop_le   icount, 1, 23, loop    ; ROW LOOP
          loop_le   icount0, 1, 12, loop0  ; COLUMN LOOP

kbits     init      6                      ; Bits, 1 to 16
kfold     =         6                      ; Foldover, 1 to 1024
klevel    init      1                      ; Level, 0 to 1
a1        diskin2   "fox.wav", 1, 0, 1     ; the live input
a2        =         a1
kporttime linseg    0, 0.001, 0.01
kfold     portk     kfold, kporttime
a1        LoFi      a1, kbits*0.6, kfold
a2        LoFi      a2, kbits*0.6, kfold
a1        =         a1 * klevel
a2        =         a2 * klevel
          outs      a1*.86, a2*.86
          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>

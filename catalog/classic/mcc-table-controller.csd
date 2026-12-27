<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-table-controller.csd: Bend a Controller with a Table
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                          ; BEEP INSTRUMENT - ACTIVATED BY A SCORE NOTE - FREQUENCY VARIABLE USING CONTROLLER 1

; OUTPUT OPCODE CHANNEL | CTRLNUMBER | MINIMUM | MAXIMUM | F.N._USED_TO_RESCALE_SLIDER_VALUES
kctl      linseg    0, 8, 1, 8, 0, 8, 1, 8, 0  ; the fader goes up and down
koct      tablei    kctl, 2, 1                 ; with a real fader: koct ctrl7 1, 1, 0, 1, 2

; OUTPUT OPCODE AMPLITUDE |    FREQ.    | F.N.
asig      oscili    0.2, cpsoct(koct), 1       ; FREQUENCY IS CONVERTED FROM 'OCT' FORMAT INTO 'CPS' (CYCLES PER SECOND) FORMAT AS OSCILI EXPECTS
          outs      asig*4.3, asig*4.3         ; SEND AUDIO SIGNAL TO THE OUTPUTS
          endin
</CsInstruments>
<CsScore>
f 1 0 129 10 1  ; SINE WAVE
f 2 0 129 -7 8 64 9 64 7  ; RESCALING FUNCTION (NOTE: UN-NORMALIZED FUNCTION - THE USE OF A MINUS SIGN IN THE GEN ROUTINE NUMBER). REFER TO CSOUND MANUAL REGARDING GEN 07 FOR MORE INFORMATION
i 1 0 36  ; INSTRUMENT 1 PLAYS A NOTE FOR 1 HOUR
</CsScore>
</CsoundSynthesizer>

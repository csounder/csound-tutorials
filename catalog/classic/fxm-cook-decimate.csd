<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-cook-decimate.csd: Decimator
; Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1                  ; Bit depth reducer - "Decimator"

ibit1     =         p4                 ; Start bit depth (1 to 16)
ibit2     =         p5                 ; End bit depth (1 to 16)

ain       diskin2   "sa_BT_Fast_Satellite.wav", 1, 0, 1
ain       =         ain*32768

kin       downsamp  ain                ; Convert to kr
kin       =         kin + 32768        ; Add DC to avoid (-)
kbits     expon     ibit1, p3, ibit2   ; Generate curve
kbits     =         2^kbits            ; Calc divide factor
kin       =         kin*(kbits/65536)  ; Divide signal level
kin       =         int(kin)           ; Quantise
aout      upsamp    kin                ; Convert to sr
aout      =         aout*(65536/kbits) - 32768 ; Scale and remove DC
          outall    aout/38551

          endin
</CsInstruments>
<CsScore>
;   Strt Leng Bits1 Bits2
i 1 0.00 21   16    2
s
i 1 1.00 21 3 12
e
</CsScore>
</CsoundSynthesizer>

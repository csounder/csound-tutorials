<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-decimator.csd: Bit Crusher
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; Bit depth reducer - "Decimator"
          setksmps  1

ibit1     =         p4                ; Start bit depth (1 to 16)
ibit2     =         p5                ; End bit depth (1 to 16)

ain       soundin   "hamlet.aif"

kin       downsamp  ain               ; Convert to kr
kin       =         kin + 1           ; Add DC to avoid (-)
kbits     expon     ibit1, p3, ibit2  ; Generate curve
kbits     =         2^kbits           ; Calc divide factor
kin       =         kin*(kbits/2)     ; Divide signal level
kin       =         int(kin)          ; Quantise
aout      upsamp    kin               ; Convert to sr
aout      =         aout*(2/kbits) - 1 ; Scale and remove DC
          outall    aout

          endin
</CsInstruments>
<CsScore>
;   Strt Leng Bits1 Bits2
i 1 0.00 21   16    2
s
i 1 0.00 21 3 12
e
</CsScore>
</CsoundSynthesizer>

<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-around-the-head.csd: Four Times around the Head
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.3.12_audio 3d

          instr     1

a1        diskin2   "vocal.aiff", 1, 0, 1
kaz       linseg    0, p3, 1440  ; 4 rotazioni complete (360ï¿½ * 4)
aleft, aright hrtfmove2 a1, kaz, 0, "hrtf-left.dat", "hrtf-right.dat"
          outs      aleft*4.5, aright*4.5

          endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>

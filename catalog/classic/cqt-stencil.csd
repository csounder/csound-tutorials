<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cqt-stencil.csd: Pvstencil: Everything Below the Line
; Joachim Heintz. From The Csound Catalog: CsoundQt Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; pvstencil simple
; example for CsoundQt
; written by joachim heintz
; mai 2009

gifftsize =         1024
gitab     ftgen     0, 0, gifftsize, 7, 1, gifftsize, 1  ; ftable just filled with 1

          opcode    TakeAll, a, Si
; don't care whether your sound is mono or stereo
Sfil, iloop xin
ichn      filenchnls Sfil
          if ichn == 1 then
aout      diskin2   Sfil, 1, 0, iloop
          else                                           ; if stereo, just the first channel is taken
aout, ano diskin2   Sfil, 1, 0, iloop
          endif
          xout      aout
          endop

          instr     1
Sfile     =         "BratscheMono.wav"                   ; _Browse1
asig      TakeAll   Sfile, 1                             ; 1=loop, 0=no loop
fsig      pvsanal   asig, gifftsize, gifftsize/4, gifftsize, 0
klevel    init      -26.8                                ; Level in dB, -80 to 0
fstencil  pvstencil fsig, 0, ampdb(klevel), gitab
aout      pvsynth   fstencil
          outs      aout, aout
          endin
</CsInstruments>
<CsScore>
i 1 0 36
e
</CsScore>
</CsoundSynthesizer>

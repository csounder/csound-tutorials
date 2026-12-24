<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-03f08.csd: An Opcode That Calls Itself
; Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; example by joachim heintz

          opcode    Recursion, a, iip
; input: frequency, number of partials, first partial (default=1)
ifreq, inparts, istart xin
iamp      =         1/inparts/istart          ; decreasing amplitudes for higher partials
          if istart < inparts then            ; if inparts have not yet reached
acall     Recursion ifreq, inparts, istart+1  ; call another instance of this UDO
          endif
aout      oscils    iamp, ifreq*istart, 0     ; execute this partial
aout      =         aout + acall              ; add the audio signals
          xout      aout
          endop

          instr     1
amix      Recursion 400, 8                    ; 8 partials with a base frequency of 400 Hz
aout      linen     amix, .01, p3, .1
          outs      aout*4.1, aout*4.1
          endin
</CsInstruments>
<CsScore>
i 1 0 1
</CsScore>
</CsoundSynthesizer>

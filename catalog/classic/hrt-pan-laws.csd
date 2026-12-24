<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-pan-laws.csd: Four Ways to Pan
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kpan      init      0.44                  ; Pan
kgain     init      0.46                  ; Gain
kmode     init      0                     ; Mode

asig      pinkish   kgain                 ; GENERATE PINK NOISE

kSwitch   changed   kmode                 ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE
          if kSwitch=1 then               ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    UPDATE                ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif
UPDATE:
a1, a2    pan2      asig, kpan, i(kmode)  ; APPLY PANNING TO INPUT SIGNAL gasig USING THE MODE SELECTED BY i(gkmode)
          rireturn                        ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          outs      a1*2.6, a2*2.6        ; SEND AUDIO SIGNAL TO OUTPUTS
          endin
</CsInstruments>
<CsScore>
i 1 0 12
</CsScore>
</CsoundSynthesizer>

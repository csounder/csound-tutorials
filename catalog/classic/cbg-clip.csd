<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-clip.csd: Three Ways to Clip
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr is set by the host

i_        ftgen     1000, 0, 256, 10, 1

; Author: Iain McCurdy (2012)

          instr     1
kInGain   init      1                   ; Input gain, 1 to 10
kGainComp init      0                   ; Gain compressor
klimit    init      1                   ; Limit, 0.001 to 1
kmethod   init      1                   ; Method, 1 to 3: B.D.J. | Sine | Tanh

karg      init      0.5                 ; Argument, 0 to 1
klevel    init      0.7                 ; Level, 0 to 10
aIn       diskin2   "fox.wav", 1, 0, 1  ; the live input
asigL     =         aIn * kInGain
asigR     =         aIn * kInGain

; CLIP METER
krmsL     =         rms:k(asigL, 10) * 3
krmsR     =         rms:k(asigR, 10) * 3
          if ( trigger:k(krmsL,klimit,0)==1 || trigger:k(krmsR,klimit,0)==1 ) then

          elseif ( trigger:k(krmsL,klimit,1)==1 ||trigger:k(krmsR,klimit,1)==1 ) then

          endif

          if changed(klimit,kmethod,karg)==1 then ; IF A VARIABLE CHANGE INDICATOR IS RECEIVED...
          reinit    UPDATE              ; ...BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif                         ; END OF CONDITIONAL BRANCHING
UPDATE:                                 ; LABEL
asigL     clip      asigL, i(kmethod)-1, i(klimit), i(karg)
asigR     clip      asigR, i(kmethod)-1, i(klimit), i(karg)

; display transfer function
kPtr      init      0
          while kPtr<ftlen(1000) do
kVal      init      -1
aVal      clip      a(kVal), i(kmethod)-1, i(klimit), i(karg)
          tablew    k(aVal), kPtr, 1000
kPtr      +=        1
kVal      +=        2/ftlen(1000)
          od

          rireturn                      ; RETURN TO PERFORMANCE PASSES FROM INITIALISATION PASS
          if (kGainComp==1) then
asigL     =         asigL * (1/sqrt(klimit))
asigR     =         asigR * (1/sqrt(klimit))
          endif
          outs      asigL * klevel, asigR * klevel
          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>

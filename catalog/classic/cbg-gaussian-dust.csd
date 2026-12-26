<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-gaussian-dust.csd: Gaussian Dust
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr set by host

          instr     1
konoff    init      1             ; On
          if konoff==0 goto SKIP  ; if on/off switch is off jump to skip label
kamp      init      0.5           ; Amplitude, 0 to 1
kfreq     init      40            ; Frequency, 0.1 to 500
kdev      =         1             ; Dev, 0 to 10
kporttime linseg    0, 0.01, 0.1
kdev      portk     kdev, kporttime
kmode     =         2             ; Mode, 1 to 2: Held | Reinit
kmode     =         kmode - 1
kspread   init      1             ; Spread, 0 to 1
ktrig     changed   kmode         ; IF gkmode COUNTER IS CHANGED GENERATE A MOMENTARY '1' IMPULSE
          if ktrig==1 then        ; THEREFORE IF gkmode HAS BEEN CHANGED...
          reinit    UPDATE        ; BEGIN A REINITIALISATION PASS AT LABEL 'UPDATE'
          endif                   ; END OF CONDITIONAL BRANCH
UPDATE:                           ; LABEL 'UPDATE'. REINITIALISATION BEGINS FROM HERE.
asig      gausstrig kamp, kfreq, kdev, i(kmode), 1 ; GENERATE GAUSSIAN TRIGGERS
kpan      random    0.5-(kspread*0.5), 0.5+(kspread*0.5)
asigL, asigR pan2      asig, kpan
          rireturn                ; RETURN FROM REINITIALISATION PASS

; tone variation
kToneVar  init      0             ; Tone var, 0 to 1
          if(kToneVar>0) then
kcfoct    random    14-(kToneVar*10), 14
asig      tonex     asig, cpsoct(kcfoct), 1
          endif

kpan      random    0.5-(kspread*0.5), 0.5+(kspread*0.5)
asigL, asigR pan2      asig, kpan

kporttime linseg    0, 0.001, 0.05

kLPF      =         14            ; Lowpass, 4 to 14
kLPF_pad  init      0             ; Lowpass pad
kHPF      =         4             ; Highpass, 4 to 14
kHPF_pad  init      0             ; Highpass pad

          if changed:k(kLPF_pad)==1 then
          chnset    scale:k(kLPF_pad, 14, 4), "LPF"
          elseif changed:k(kHPF_pad)==1 then
          chnset    scale:k(kHPF_pad, 14, 4), "HPF"
          endif

; Lowpass Filter
          if kLPF<14 then
kLPF      portk     kLPF, kporttime
asigL     clfilt    asigL, cpsoct(kLPF), 0, 2
asigR     clfilt    asigR, cpsoct(kLPF), 0, 2
          endif

; Highpass Filter
          if kHPF>4 then
kHPF      limit     kHPF, 4, kLPF
kHPF      portk     kHPF, kporttime
asigL     clfilt    asigL, cpsoct(kHPF), 1, 2
asigR     clfilt    asigR, cpsoct(kHPF), 1, 2
          endif

          outs      asigL, asigR  ; SEND AUDIO SIGNAL TO OUTPUT
SKIP:                             ; A label. Skip to here is on/off switch is off
          endin
</CsInstruments>
<CsScore>
i 1 0 24
e 25
</CsScore>
</CsoundSynthesizer>

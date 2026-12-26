<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-dust-stereo.csd: Dust
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
konoff    init      1             ; On
          if konoff==0 goto SKIP  ; if on/off switch is off jump to 'SKIP' label
kamp      init      0.5           ; Amplitude, 0 to 1
kfreq     init      500           ; Frequency, 0.1 to 20000
kspread   init      1             ; Spread, 0 to 1
asig      dust2     kamp, kfreq   ; GENERATE 'dust2' IMPULSES

; tone variation
kToneVar  init      0             ; Tone var, 0 to 1
          if(kToneVar>0) then
kcfoct    random    14-(kToneVar*10), 14
asig      tonex     asig, cpsoct(kcfoct), 1
          endif

kpan      random    0.5-(kspread*0.5), 0.5+(kspread*0.5)
asigL, asigR pan2      asig, kpan

kporttime linseg    0, 0.001, 0.05

; Lowpass Filter
kLPF      =         20000         ; Lowpass, 20 to 20000
          if kLPF<20000 then
kLPF      portk     kLPF, kporttime
asigL     clfilt    asigL, kLPF, 0, 2
asigR     clfilt    asigR, kLPF, 0, 2
          endif

; Highpass Filter
kHPF      =         20            ; Highpass, 20 to 20000
          if kHPF>20 then
kHPF      limit     kHPF, 20, kLPF
kHPF      portk     kHPF, kporttime
asigL     clfilt    asigL, kHPF, 1, 2
asigR     clfilt    asigR, kHPF, 1, 2
          endif

          outs      asigL, asigR  ; SEND AUDIO SIGNAL TO OUTPUT
SKIP:                             ; A label. Skip to here is on/off switch is off
          endin
</CsInstruments>
<CsScore>
i 1 0 36  ; instrument that reads in widget data
</CsScore>
</CsoundSynthesizer>

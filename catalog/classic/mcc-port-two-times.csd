<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-port-two-times.csd: Fast Up, Slow Down
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; VALUE DISPLAY BOXES  LABEL | WIDTH | HEIGHT | X  | Y

; SLIDERS                    MIN   |  MAX | EXP | TYPE |   DISP   | WIDTH | HEIGHT | X  | Y
gkoct     init      8     ; Octave (input / kin), 6 to 12
gkUpPort  init      0.01  ; Portamento Time (Up / kUpPort), 0.0001 to 5
gkDnPort  init      5     ; Portamento Time (Down / kDnPort), 0.0001 to 5
gkgain    init      0.5   ; Gain, 0 to 1
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SET INITIAL VALUES FOR VALUATORS  VALUE | HANDLE

; Performance
; kin     -- Input signal.
; kUpPort -- Portamento time when the input signal is rising.
; kDnPort -- Portamento time when the input signal is falling.
          opcode    SwitchPort, k, kkk
kin, kUpPort, kDnPort xin
kold      init      0
kporttime =         (kin<kold?kDnPort : kUpPort)
kout      portk     kin, kporttime
kold      =         kout
          xout      kout
          endop
          instr     1
koct      SwitchPort gkoct, gkUpPort, gkDnPort
asig      vco2      0.2*gkgain, cpsoct(koct), 4, 0.5
          outall    asig*8.5
          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>

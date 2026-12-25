<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-grain-keys.csd: Grains on the Keyboard
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
icps      =         cpsmidinn(p4)
kamp      init      .0154                  ; controller 16, 0 to 2000

kdens     init      553.543                ; controller 18, 100 to 1000
kampd     init      0                      ; controller 74, 0 to 1000
kpitchd   init      0+(icps*2-(0))*64/127  ; controller 17, 0 to icps*2
kgdur     init      0.25                   ; controller 19, .25 to .9

asig      grain     kamp, icps, kdens, kampd, kpitchd, kgdur, 1, 1, 1
          outall    asig
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>

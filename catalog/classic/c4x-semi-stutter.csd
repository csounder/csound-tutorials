<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; c4x-semi-stutter.csd: Semi Stutter
; Chris Konopka. From The Csound Catalog: Csound for Live: More Devices. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    Delay, aa, aa
          setksmps  1
asigL, asigR xin

kPTcp     linseg    0, 0.001, 0.1
kcpT      =         0.35  ; Chop, 0 to 1
kcpT      scale     kcpT, 2, .1
kcpPORT   portk     kcpT, kPTcp

kPTst     linseg    0, 0.01, 0.1
kstut     =         0.4   ; Stutter, 0 to 1
kstut     scale     kstut, 4, .1
kstutPORT portk     kstut, kPTst

kPTrez    linseg    0, 0.001, 0.01
krezo     =         0.6   ; Resonance, 0 to 1
krezo     scale     krezo, .7, .01
krezPORT  portk     krezo, kPTrez

klpf      =         0.1   ; High-pass, 0 to 1
klpf      scale     klpf, 1200, 1

krand     randomh   0.5, kstutPORT, 5

aBuffer   delayr    1
atapR     deltap3   limit(krand * kcpPORT, .002, .98)
aR        butterhp  atapR, klpf
          delayw    (asigR + (aR * krezPORT))

aBuffer   delayr    1
atapL     deltap3   limit(krand * kcpPORT, .002, .98)
aL        butterhp  atapL, klpf
          delayw    (asigL + (aL * krezPORT))

asigL     dcblock2  aL, .5
asigR     dcblock2  aR, .5

          xout      asigL, asigR

          endop

          instr     2

asigL, asigR diskin2   "808loop.wav", 1, 0, 1

; asigL diskin    "drums.wav", 1
; asigR diskin    "drums.wav", 1

; asigL diskin2    "kool.wav", 1
; asigR diskin2    "kool.wav", 1

aOutL, aOutR Delay     asigL, asigR

          outs      aOutL*.73, aOutR*.73
          endin
</CsInstruments>
<CsScore>
i 2 0 14
e
</CsScore>
</CsoundSynthesizer>

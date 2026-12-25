<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-planet-keys.csd: Play a Planet
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
icps      =         cpsmidinn(p4)
km1       init      0.238583   ; controller 1, .1 to .9
km2       init      0.25748    ; controller 3, .1 to .9
ksep      init      2.3937     ; controller 4, 1 to 4
ix        =         0.404724   ; controller 5, .1 to 1
iy        =         0.206299   ; controller 6, .1 to 1
iz        =         0.170866   ; controller 7, .1 to 1
ivx       =         -0.354331  ; controller 8, -1 to 1
ivy       =         -0.275591  ; controller 9, -1 to 1
ivz       =         0.338583   ; controller 10, -1 to 1
id        =         0.3*icps/261.6 ; the step of the orbit follows the key ; controller 11, .1 to 1
ifric     =         0          ; controller 12, -1 to 1
ax, ay, az planet    km1, km2, ksep, ix, iy, iz, ivx, ivy, ivz, id, ifric
kmgate    linsegr   0, .01, 1, 4, 0
          outs      ax * .0961 * kmgate, ay * .0961 * kmgate
          endin
</CsInstruments>
<CsScore>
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

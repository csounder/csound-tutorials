<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-flute-fm-keys.csd: Percussive FM Flute
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
icps      =         cpsmidinn(p4)
kamp      init      5196.85  ; controller 7, 0 to 6000
kc1       init      5.53543  ; controller 12, 1 to 10
kc2       init      4.11811  ; controller 13, 1 to 10
kvdepth   init      50.3937  ; controller 1, 0 to 100
kvrate    init      59.8425  ; controller 14, 0 to 100
asig      fmpercfl  kamp, icps, int(kc1), int(kc2), kvdepth, kvrate, 1, 1, 1, 1, 1
kmgate    linsegr   0, .01, 1, .25, 0
          outs      (asig*kmgate)/12603, (asig*kmgate)/12603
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

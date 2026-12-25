<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-fm-voice-keys.csd: Sing with fmvoice
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
icps      =         cpsmidinn(p4)
kamp      init      .144  ; controller 16, 0 to .2
kvowel    init      49.5  ; controller 17, 0 to 99
ktilt     init      49.5  ; controller 18, 0 to 99
kvibamt   init      49.5  ; controller 19, 0 to 99
kvibrat   init      49.5  ; controller 71, 0 to 99
asig      fmvoice   kamp, icps, kvowel, ktilt, kvibamt, kvibrat, 1, 1, 1, 1, 1
kmgate    linsegr   0, .01, 1, .25, 0
          outall    (asig*kmgate)*24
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

<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-fm-metal-keys.csd: FM Fifteen to Fifteen
; Unknown author. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
inum      =         p4
icps      =         cpsmidinn(p4)

kamp      init      .171  ; controller 16, 0 to 10000
kcar      init      15.5  ; controller 18, 1 to 30
kmod      init      15.5  ; controller 19, 1 to 30
kindx     init      15    ; controller 17, 0 to 30

asig      foscil    kamp, icps, int(kcar), int(kmod), kindx, 1
kmgate    linsegr   0, .01, 1, .25, 0
          outall    asig*kmgate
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

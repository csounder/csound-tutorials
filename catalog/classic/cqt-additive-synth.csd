<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cqt-additive-synth.csd: Additive Synth, Mono
; Unknown author. From The Csound Catalog: CsoundQt Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          maxalloc  1, 1      ; Monophonic synth

          chn_k     "amp1", 3
          chn_k     "amp10", 3
          chn_k     "amp11", 3
          chn_k     "amp12", 3
          chn_k     "amp2", 3
          chn_k     "amp3", 3
          chn_k     "amp4", 3
          chn_k     "amp5", 3
          chn_k     "amp6", 3
          chn_k     "amp7", 3
          chn_k     "amp8", 3
          chn_k     "amp9", 3
          chn_k     "fac1", 3
          chn_k     "fac10", 3
          chn_k     "fac11", 3
          chn_k     "fac12", 3
          chn_k     "fac2", 3
          chn_k     "fac3", 3
          chn_k     "fac4", 3
          chn_k     "fac5", 3
          chn_k     "fac6", 3
          chn_k     "fac7", 3
          chn_k     "fac8", 3
          chn_k     "fac9", 3
          chn_k     "freq", 3
          chn_k     "freq1", 2
          chn_k     "freq10", 2
          chn_k     "freq11", 2
          chn_k     "freq12", 2
          chn_k     "freq2", 2
          chn_k     "freq3", 2
          chn_k     "freq4", 2
          chn_k     "freq5", 2
          chn_k     "freq6", 2
          chn_k     "freq7", 2
          chn_k     "freq8", 2
          chn_k     "freq9", 2
          chn_k     "level", 1
          chn_k     "rel", 1
          chn_k     "reset", 1

          instr     1         ; Additive Synth

          kgoto skipinit
          if cpsmidinn(p4) != 0 then
          chnset    cpsmidinn(p4), "freq"
          endif
skipinit:

kreset    init      0         ; Reset
kresettrig changed   kreset

          if kresettrig == 1 then
          if kreset == 1 then
          reinit    skipinit
          endif
          endif

kamp1     init      1         ; Amplitude: 1, 0 to 1
kamp2     init      0.5       ; Amplitude: 2, 0 to 1
kamp3     init      0.333333  ; Amplitude: 3, 0 to 1
kamp4     init      0.25      ; Amplitude: 4, 0 to 1
kamp5     init      0.2       ; Amplitude: 5, 0 to 1
kamp6     init      0.166667  ; Amplitude: 6, 0 to 1
kamp7     init      0.142857  ; Amplitude: 7, 0 to 1
kamp8     init      0.125     ; Amplitude: 8, 0 to 1
kamp9     init      0.111111  ; Amplitude: 9, 0 to 1
kamp10    init      0.1       ; Amplitude: 10, 0 to 1
kamp11    init      0.090909  ; Amplitude: 11, 0 to 1
kamp12    init      0.083333  ; Amplitude: 12, 0 to 1

kfactor1  init      1         ; Frequency factor: 1, 0 to 24
kfactor2  init      2         ; Frequency factor: 2, 0 to 24
kfactor3  init      3         ; Frequency factor: 3, 0 to 24
kfactor4  init      4         ; Frequency factor: 4, 0 to 24
kfactor5  init      5         ; Frequency factor: 5, 0 to 24
kfactor6  init      6         ; Frequency factor: 6, 0 to 24
kfactor7  init      7         ; Frequency factor: 7, 0 to 24
kfactor8  init      8         ; Frequency factor: 8, 0 to 24
kfactor9  init      9         ; Frequency factor: 9, 0 to 24
kfactor10 init      10        ; Frequency factor: 10, 0 to 24
kfactor11 init      11        ; Frequency factor: 11, 0 to 24
kfactor12 init      12        ; Frequency factor: 12, 0 to 24

kfreq     =         440       ; Base frequency, 100 to 1500
kfreq     portk     kfreq, 0.02, i(kfreq) ; Smooth frequency values

kfreq1    =         kfreq * kfactor1
kfreq2    =         kfreq * kfactor2
kfreq3    =         kfreq * kfactor3
kfreq4    =         kfreq * kfactor4
kfreq5    =         kfreq * kfactor5
kfreq6    =         kfreq * kfactor6
kfreq7    =         kfreq * kfactor7
kfreq8    =         kfreq * kfactor8
kfreq9    =         kfreq * kfactor9
kfreq10   =         kfreq * kfactor10
kfreq11   =         kfreq * kfactor11
kfreq12   =         kfreq * kfactor12

aosc1     poscil3   kamp1, kfreq1, 1, 0
aosc2     poscil3   kamp2, kfreq2, 1, 0
aosc3     poscil3   kamp3, kfreq3, 1, 0
aosc4     poscil3   kamp4, kfreq4, 1, 0
aosc5     poscil3   kamp5, kfreq5, 1, 0
aosc6     poscil3   kamp6, kfreq6, 1, 0
aosc7     poscil3   kamp7, kfreq7, 1, 0
aosc8     poscil3   kamp8, kfreq8, 1, 0
aosc9     poscil3   kamp9, kfreq9, 1, 0
aosc10    poscil3   kamp10, kfreq10, 1, 0
aosc11    poscil3   kamp11, kfreq11, 1, 0
aosc12    poscil3   kamp12, kfreq12, 1, 0

          chnset    kfreq1, "freq1"
          chnset    kfreq2, "freq2"
          chnset    kfreq3, "freq3"
          chnset    kfreq4, "freq4"
          chnset    kfreq5, "freq5"
          chnset    kfreq6, "freq6"
          chnset    kfreq7, "freq7"
          chnset    kfreq8, "freq8"
          chnset    kfreq9, "freq9"
          chnset    kfreq10, "freq10"
          chnset    kfreq11, "freq11"
          chnset    kfreq12, "freq12"

asig      =         aosc1 + aosc2 + aosc3 + aosc4 + aosc5 + aosc6 + aosc7 + aosc8 + aosc9 + aosc10 + aosc11 + aosc12

klevel    init      0.09      ; Level, 0 to 0.5
          outs      (asig*klevel)*5.5, (asig*klevel)*5.5
          endin

          instr     99        ; Always on
krel      init      -1
krel      init      0         ; Partial relationship release, 0 to 4: all harmonics | even harmonics | inharmonic1 | inharmonic2 | inharmonic3
kfreq     init      440       ; Base frequency, 100 to 1500

ktrig     changed   krel

          if ktrig == 1 then
          if krel == 0 then
          chnset    k(1), "fac1"
          chnset    k(2), "fac2"
          chnset    k(3), "fac3"
          chnset    k(4), "fac4"
          chnset    k(5), "fac5"
          chnset    k(6), "fac6"
          chnset    k(7), "fac7"
          chnset    k(8), "fac8"
          chnset    k(9), "fac9"
          chnset    k(10), "fac10"
          chnset    k(11), "fac11"
          chnset    k(12), "fac12"
          elseif krel == 1 then
          chnset    k(1), "fac1"
          chnset    k(3), "fac2"
          chnset    k(5), "fac3"
          chnset    k(7), "fac4"
          chnset    k(9), "fac5"
          chnset    k(11), "fac6"
          chnset    k(13), "fac7"
          chnset    k(15), "fac8"
          chnset    k(17), "fac9"
          chnset    k(19), "fac10"
          chnset    k(21), "fac11"
          chnset    k(23), "fac12"
          elseif krel == 2 then
          chnset    k(1), "fac1"
          chnset    k(1.22), "fac2"
          chnset    k(1.3), "fac3"
          chnset    k(1.35), "fac4"
          chnset    k(1.45), "fac5"
          chnset    k(1.64), "fac6"
          chnset    k(1.7), "fac7"
          chnset    k(1.78), "fac8"
          chnset    k(1.79), "fac9"
          chnset    k(1.81), "fac10"
          chnset    k(1.91), "fac11"
          chnset    k(1.98), "fac12"
          elseif krel == 3 then
          chnset    k(1), "fac1"
          chnset    k(2.22), "fac2"
          chnset    k(3.3), "fac3"
          chnset    k(4.35), "fac4"
          chnset    k(5.45), "fac5"
          chnset    k(6.64), "fac6"
          chnset    k(7.7), "fac7"
          chnset    k(8.78), "fac8"
          chnset    k(9.79), "fac9"
          chnset    k(10.81), "fac10"
          chnset    k(11.91), "fac11"
          chnset    k(12.98), "fac12"
          elseif krel == 4 then
          chnset    k(1.02), "fac1"
          chnset    k(1.05), "fac2"
          chnset    k(1.12), "fac3"
          chnset    k(1.14), "fac4"
          chnset    k(1.19), "fac5"
          chnset    k(1.21), "fac6"
          chnset    k(1.26), "fac7"
          chnset    k(1.29), "fac8"
          chnset    k(1.32), "fac9"
          chnset    k(1.35), "fac10"
          chnset    k(1.36), "fac11"
          chnset    k(1.39), "fac12"
          endif
          endif
          endin

          instr     100       ; Set amplitude to 1 over partial number
          chnset    1/1, "amp1"
          chnset    1/2, "amp2"
          chnset    1/3, "amp3"
          chnset    1/4, "amp4"
          chnset    1/5, "amp5"
          chnset    1/6, "amp6"
          chnset    1/7, "amp7"
          chnset    1/8, "amp8"
          chnset    1/9, "amp9"
          chnset    1/10, "amp10"
          chnset    1/11, "amp11"
          chnset    1/12, "amp12"
          turnoff
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

i 99 0 14

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80

i 100 0 1
</CsScore>
</CsoundSynthesizer>

<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-akbari-foscil.csd: FM with Three Knobs
; David Akbari. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
ivelo     =         10+p5*(127-(10))/127
; init
iamp      =         .488*p5/127
kcps      =         cpsmidinn(p4)
km        init      1.07087   ; controller 12, 1 to 10
kc        init      1.77953   ; controller 13, 1 to 100
kndx      init      1.29921   ; controller 14, 1 to 20
kenv      madsr     .1, 1, .000001, .2
klf       init      0.299213  ; controller 15, 0 to 19
; synth
a1        foscil    iamp, kcps, int(km), int(kc), kndx, 1
khp       =         ivelo*80
alp1      tone      a1, khp
alp2      tone      alp1, khp
alp3      tone      alp2, khp
alp4      tone      alp3, khp
alp5      tone      alp4, khp
alp6      tone      alp5, khp
klfo      oscil     .5, klf, 1
kpan      =         klfo+.5
          outs      (alp6*kenv)*kpan, (alp6*kenv)*(1-kpan)

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1  ; Sine
f 2 0 16384 10 1 .5 .333333 .25 .2 .166667 .142857 .125 .111111 .1 .090909 .083333 .076923  ; Saw
f 3 0 16384 10 1 0 .333333 0 .2 0 .142857 0 .111111 0 .090909 0 .076923  ; Square
f 4 0 16384 11 1  ; Cosine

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

<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-crossfade-keys.csd: Crossfade Two Waveforms
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; toot7.orc
; I USED THIS EXAMPLE SIMPLY TO PLAY WITH THE PARAMETERS AND
; GET A FEEL FOR CROSSFADE.

          instr     1

knote     =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc, 0, .2, .01
ifunc1    =         1                           ; INITIAL WAVEFORM
ifunc2    =         2                           ; CROSSFADE WAVEFORM
ifad1     =         8 - (8 * p3)                ; CALCULATE INITIAL FADE (% OF DUR)
ifad2     =         8 - ifad1                   ; CALCULATE REMAINING DURATION
irel      =         .01                         ; SET VIBRATO RELEASE TIME
idel1     =         8 - (.99 * 8)               ; CALCULATE INITIAL DELAY (% OF DUR)
isus      =         8 - (idel1- irel)           ; CALCULATE REMAINING DURATION
iamp      =         .305

k3        linseg    0, idel1, 7, isus, 7, irel, 0 ; P6=ATTACK TIME
k2        oscil     k3, 5, 1                    ; P7=RELEASE TIME
k1        linen     iamp, .03, 8, .1            ; P8=VIB RATE
a6        oscili    k1, knote*.998+k2, ifunc2   ; P9=VIB DEPTH
a5        oscili    k1, knote*1.002+k2, ifunc2  ; P10=VIB DELAY (0-1)
a4        oscili    k1, knote+k2, ifunc2        ; P11=INITIAL WAVE
a3        oscili    k1, knote*.997+k2, ifunc1   ; P12=CROSS WAVE
a2        oscili    k1, knote*1.003+k2, ifunc1  ; P13=FADE TIME
a1        oscili    k1, knote+k2, ifunc1
kfade     linseg    1, ifad1, 0, ifad2, 1
afunc1    =         kfade*(a1+a2+a3)
afunc2    =         (1 - kfade)*(a4+a5+a6)
          outall    ((afunc1 + afunc2)*.5)*kgate

          endin
</CsInstruments>
<CsScore>
; toot7.sco

f 1 0 2048 10 1  ; SINE
f 2 0 2048 10 1 .5 .3 .25 .2 .167 .14 .125 .111  ; SAWTOOTH
f 3 0 2048 10 1 0 .3 0 .2 0 .14 0 .111  ; SQUARE
f 4 0 2048 10 1 1 1 1 .7 .5 .3 .1  ; PULSE

; in       st   dur  amp  frq       atk  rel  vbrt vbdp vbdl stw  ndw  crstm

; I1  0    8    90   8.07 .03  .1    5        7       .99        1     2    .1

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

<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-midi-cron.csd: Pluck with Five Kinds of Decay
; David Akbari. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1    ; bass
; init
iamp      =         10000*p5/127
kamp      =         1
kcps      =         cpsmidinn(p4)
icps      =         cpsmidinn(p4)
ifn       =         0
kmeth     init      4.8  ; controller 7, 0 to 6
imeth     =         1
; synth
asig      pluck     kamp*iamp, kcps, icps, ifn, imeth
          outs      asig/234057, asig/234057
          endin

          instr     2    ; hat
; init
iamp      =         p5
ifrq      =         cpsmidinn(p4)
idrum     =         1.5  ; controller 10, 1 to 2
ipan      =         .5
          if (idrum == 1) kgoto closed
          if (idrum == 2) kgoto open
; synth
closed:
kampenv   expseg    p4+5000, .2, .01
          kgoto contin
open:
kampenv   linseg    p4+5000, .2, .01
          kgoto contin
contin:
kpan      oscil     .5, ifrq/12, 1
ahhat     oscil     ((kampenv + iamp)/2), ifrq, 5
afilt2    atone     ahhat, 8000
afilt1    atone     afilt2, 8000
kpan      =         kpan+.5
          outs      (afilt1+kpan)/234057, (afilt1+(1-kpan))/234057
          endin

          instr     3    ; snare
; init
iamp      =         10000*p5/127
ifrq      =         cpsmidinn(p4)
iatk      =         .1
; synth
kampenv   expseg    iatk, .5, .001
asnare    oscil     kampenv, ifrq, 5
klfo      oscil     .5, .25, 1
klfo      =         klfo+.5
          outs      (asnare*klfo)/234057, (asnare*(1-klfo))/234057
          endin

          instr     4    ; kick
; init
indx      =         10000*p5/127
ivel      =         p5
; synth
kpenv     expon     60, 1, 40
kampenv   expseg    .001, .01, ivel, 1, .001
akick     foscil    kampenv, kpenv, 1, 4, indx, 1
alpf      butterlp  akick, 80
          outs      alpf/234057, alpf/234057
          endin

          instr     5    ; chord
; init
iamp      =         10000*p5/127
ifrq      =         cpsmidinn(p4)
ipan      =         .5
ilforate  =         .2
; synth
kpan      oscil     .5, ilforate, 1
kvib      oscil     .2, ilforate, 1
kenv      linen     iamp, .25, .75, .25
achord    oscil     kenv, ifrq, 8
achord2   oscil     kenv, ifrq + cpspch(kvib), 8
achord3   oscil     kenv, ifrq + cpspch(-1*kvib), 8
amix      =         achord+achord2+achord3
afilt     butterlp  amix, 1200
afilt2    butterhp  afilt, 250
kpan      =         kpan+.5
          outs      (afilt2*kpan)/234057, (afilt2*(1-kpan))/234057
          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1  ; Sine
f 2 0 16384 10 1 .5 .333333 .25 .2 .166667 .142857 .125 .111111 .1 .090909 .083333 .076923  ; Saw
f 3 0 16384 10 1 0 .333333 0 .2 0 .142857 0 .111111 0 .090909 0 .076923  ; Square
f 4 0 16384 11 1  ; Cosine
f 5 0 16384 21 6 1  ; Noise
f 6 0 8 -2 4.02 5.11 5.02 5.04 5.04 5.11 6.04 5.04
f 7 0 16384 20 2 1
f 8 0 16384 10 1 .5 .333333 .25 .2
f 9 0 16384 10 1 0 0.25 0.0625 0 0.125 0 0.03125  ; gnarly bass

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

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 17.6 0.66 48 100
i 3 18.2 0.66 55 80
i 3 18.8 0.66 60 90
i 3 19.4 0.66 63 85
i 3 20   0.66 67 95
i 3 20.6 0.66 72 110
i 3 21.2 0.66 70 90
i 3 21.8 1.32 67 80
i 3 23   3    48 85
i 3 23   3    60 85
i 3 23   3    63 85
i 3 23   3    67 85

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 5 26.4 0.66 48 100
i 5 27   0.66 55 80
i 5 27.6 0.66 60 90
i 5 28.2 0.66 63 85
i 5 28.8 0.66 67 95
i 5 29.4 0.66 72 110
i 5 30   0.66 70 90
i 5 30.6 1.32 67 80
i 5 31.8 3    48 85
i 5 31.8 3    60 85
i 5 31.8 3    63 85
i 5 31.8 3    67 85
</CsScore>
</CsoundSynthesizer>

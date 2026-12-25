<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-grain3-keys.csd: Grain Cloud Keyboard
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.9.2_grain3.csd

gasig1    init      0             ; riverbero
gasig2    init      0

giWin1    ftgen     1, 0, 4096, 20, 1, 1 ; Hamming

          turnon    2             ; riverbero sempre attivo

          opcode    Granular, a, ikkkki

icps, kfmd, kgdur, kdens, kfn, iwfn xin

kphs      =         0.5
kpmd      =         0.5
kfrpow    =         0
kprpow    randomi   0.02, 0.5, 2  ; distribution
iseed     =         2
iovrlp    =         100

agrain    grain3    icps, kphs, kfmd, kpmd, kgdur, kdens, iovrlp, kfn, iwfn, kfrpow, -kprpow, iseed, 64

          xout      agrain

          endop
          instr     1999          ; the end
          event_i   "e", 0, 11
          endin

          instr     1

iamp      =         1*p5/127
icps      =         cpsmidinn(p4)

kfmd      init      1             ; controller 1, 1 to 1000
kgdur     init      0.0105        ; controller 2, .001 to .02
kfn       init      15            ; controller 3, 10 to 20
kdens     init      25.5          ; controller 4, 1 to 50
kband     init      6050          ; controller 5, 100 to 12000

iwinenv   =         1

; reinizializza il processo quando kfn cambia valore
kchange   changed   kfn
          if kfn = 1 then
          reinit    trig
          endif
trig:

; crea intervalli di tempo diversi tra un grano e il successivo
krnd      randomh   1, kdens, 10

; sintesi granulare

agrain    Granular  icps, kfmd, kgdur, int(krnd)+birnd(.1), int(kfn), iwinenv

; filtro passa alto
afilt     butterhp  agrain, kband

; aggiusta il livello del segnale in relazione al segnale filtrato
aout      balance   afilt, agrain

; limiter per evitare il clip
aclip     clip      aout, 2, .9

; autopan random
kpan      jspline   1, 1, 5
aL, aR    pan2      aclip, kpan

; inviluppo
kadsr     mxadsr    .01, .7, .4, .2

          outs      (aL*kadsr)*iamp, (aR*kadsr)*iamp

          vincr     gasig1, (aL*kadsr)*iamp
          vincr     gasig2, (aR*kadsr)*iamp

          endin

          instr     2             ; reverb

aL, aR    reverbsc  gasig1, gasig2, .75, 16000

          outs      aL, aR

          clear     gasig1, gasig2

          endin
</CsInstruments>
<CsScore>
i 1999 0 11  ; stops after 11 seconds
f 10 0 4096 10 1 0.5 0.333333 0.25 0.2 0.166667 0.142857 0.125 0.111111 0.1
f 11 0 4096 10 1 0 0.333333 0 0.2 0 0.142857 0 0.111111 0 0.090909
f 12 0 4096 10 1 0.111111 0 0.04 0 0.020408 0 0.012346 0 0.008197
f 13 0 4096 10 1 0 0 0 .1 .1 .1 .1 .1 .1
f 14 0 4096 10 1 1 1 1 1 1 1 1 1
f 15 0 4096 10 1 0 1 0 1 0 1 0 .1
f 16 0 4096 10 1 .9 .8 .7 .6 .5 .4 .3 .2 .1
f 17 0 4096 10 1 .1 .2 .4 .1
f 18 0 4096 10 1 0 .1 .2 .3 .2 .1
f 19 0 4096 10 1 0 0 0 1 0 0 0 1
f 20 0 4096 10 1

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
</CsScore>
</CsoundSynthesizer>

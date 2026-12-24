<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-bach-organ.csd: Voices and Organ for Bach
; Keisler. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

          instr     1

icps      =         cpsmidinn(p4)
iamp      =         10000*p5/127
aeg       linenr    iamp, .2, 1, .01
a1        oscil     aeg, icps, 1
          outs      a1/32768, a1/32768

          endin

          instr     2

icps      =         cpsmidinn(p4)
iamp      =         9000*p5/127
a2        linenr    iamp, .2, 2, .01
k1        oscil     icps * .017, 6, 1
a1        oscil     a2, icps + k1, 2
          outs      a1/32768, a1/32768

          endin

          instr     3

itab      =         3
iattack   =         .4
irelease  =         .2
iatdec    =         .01
ifund     =         cpsmidinn(p4)
iamp      =         1000*p5/127
inumh     =         sr/2/ifund              ; CREATES A BANDLIMITED PULSE
ifun      =         1
icutoff   =         ifund
idur      =         1
kvibrate  randh     1, 1                    ; RANDOMIZE RATE FROM 4 TO 6 HZ
iv1       =         ifund*.03
iv2       =         ifund*.04
iv3       =         ifund*.05
iv4       =         ifund*.06

kvibf     linseg    0, idur/4, iv1, idur/4, iv2, idur/4, iv3, idur/4, iv4
kvib      oscil     kvibf, (kvibrate + 5), 1

icfreqf1  table     0, itab
icfreqf2  table     1, itab
icfreqf3  table     2, itab
icfreqf4  table     3, itab

ibwf1     table     5, itab
ibwf2     table     6, itab
ibwf3     table     7, itab
ibwf4     table     8, itab

iampf1    table     10, itab
iampf2    table     11, itab
iampf3    table     12, itab
iampf4    table     13, itab

iampf1    =         iampf1 + dbamp(iamp)
iampf2    =         iampf2 + dbamp(iamp)
iampf3    =         iampf3 + dbamp(iamp)
iampf4    =         iampf4 + dbamp(iamp)

iampf1    =         ampdb(iampf1) + iamp
iampf2    =         ampdb(iampf2) + iamp
iampf3    =         ampdb(iampf3) + iamp
iampf4    =         ampdb(iampf4) + iamp

abuzz     buzz      1, ifund+kvib, inumh, ifun

kampf1    linenr    iampf1, iattack, irelease, iatdec
asigf1    reson     abuzz, icfreqf1, ibwf1
asigf1    tone      asigf1, icutoff
asigf1    =         kampf1 * asigf1

kampf2    linenr    iampf2, iattack, irelease, iatdec
asigf2    reson     abuzz, icfreqf2, ibwf2
asigf2    tone      asigf2, icutoff
asigf2    =         kampf2 * asigf2

kampf3    linenr    iampf3, iattack, irelease, iatdec
asigf3    reson     abuzz, icfreqf3, ibwf3
asigf3    tone      asigf3, icutoff
asigf3    =         kampf3 * asigf3

kampf4    linenr    iampf4, iattack, irelease, iatdec
asigf4    reson     abuzz, icfreqf4, ibwf4
asigf4    tone      asigf4, icutoff
asigf4    =         kampf4 * asigf4

asig      =         asigf1 + asigf2 + asigf3 + asigf4
          outs      asig/32768, asig/32768

          endin

          instr     4

ifamp     =         .4                      ; REL AMP: ATTACK TRANSIENT
ivibamp   =         (1-.4)/2                ; REL AMP: PHASING COMPONENT
iamp      =         ivibamp                 ; REL AMP: FUND TIMBRE
ifreq     =         cpsmidinn(p4)
ifunc     =         9                       ; FUNDAMENTAL TIMBRE FUNC
iarand    =         .1
ifrqrnd   =         15
ifrqvib   =         .1
ifrise    =         .02                     ; ATTACK TRANSIENT SPEED
iat       =         .01                     ; FUNDAMENTAL ATTACK SPEED
idec      =         6
idelt     =         .1                      ; DELAY TIME
ifazamp   =         .002                    ; PHASING AMPLITUDE
iatten    =         1
ifazvib   =         .09                     ; PHASING SPEED

kgate     envlpx    3000, iat, 10, idec, 8, iatten, .01
kfgate    oscil1i   0, ifamp, ifrise, 5     ; ATTACK ENVELOPE

ifac      table     ifreq, 6                ; VIBRATO SCALING
krand     randi     iarand, ifrqrnd, -1     ; vibrato random factor
kvib      oscil     krand+ifac, ifrqvib+krand, 1 ; "BEATING" VIBRATO
afazvib   oscili    ifazamp, ifazvib, 1     ; "PHASING" VIBRATO

aform     oscili    kfgate, ifreq, 4        ; 3 PHASING COMPONENTS
avibsig   oscili    ivibamp, ifreq+kvib, ifunc
asig      oscili    iamp, ifreq, ifunc

ktrango   oscil1i   0, 1, 10*.2, 7          ; TRANSIENT REMOVAL GATE...
adelin    =         (asig+avibsig)*ktrango  ; ...FOR THE DELAYED SIGNAL
adelsig   delayr    idelt                   ; DELAY FOR PHASE FILTERING
aphasig   deltapi   idelt-ifazamp+afazvib-.0001 ; SCALED WITHIN DEFINED...
          delayw    adelin                  ; ...LIMITS

imax      =         1*p5/127
k2gate    linenr    imax, 0, 1, .001
          outs      ((avibsig+asig+aform)*kgate*2*k2gate)/32768, (aphasig*kgate*2*k2gate)/32768

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 2 0 4096 10 .5 .7 .3 .9
f 3 0 16 -2 800 1150 2900 3900 4950 80 90 120 130 140 0 -6 -32 -20 -50 0  ; SOP [A]
f 4 0 4096 10 0 0 .4 0 0 .2 0 .1 .2 .3 .4 .5 .6 .7 .8 .9
f 5 0 129 9 .5 1 0
f 6 0 129 7 .4 50 .4 50 .15 29 .1
f 7 0 129 7 0 129 1
f 8 0 129 9 .4 1 0
f 9 0 4096 10 1 .1 .4 .1 .2 .3 .4 .3 .2 .1

f 100 0 128 7 0 128 1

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
i 4 26.4 0.66 48 100
i 4 27   0.66 55 80
i 4 27.6 0.66 60 90
i 4 28.2 0.66 63 85
i 4 28.8 0.66 67 95
i 4 29.4 0.66 72 110
i 4 30   0.66 70 90
i 4 30.6 1.32 67 80
i 4 31.8 3    48 85
i 4 31.8 3    60 85
i 4 31.8 3    63 85
i 4 31.8 3    67 85
</CsScore>
</CsoundSynthesizer>

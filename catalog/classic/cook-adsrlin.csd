<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-adsrlin.csd: Linear ADSR with Moving Times
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                        ; Linear ADSR envelope with k-rate slopes

ilevl     =         p4                       ; Output level
katk      =         (p5 < .001 ? .001 : p5)  ; Attack time >1ms
kdec      =         (p6 < .001 ? .001 : p6)  ; Decay time >1ms
ksusl     init      p7                       ; Sustain level
krel      =         (p8 < .001 ? .001 : p8)  ; Release time >1ms
ksus      =         p3 - katk - kdec - krel

krate     =         1/(katk + kdec + ksus + krel)

k1        =         katk
k2        =         k1 + kdec
k3        =         k2 + ksus
k4        =         k3 + krel

aramp     oscili    k4, krate, 1

a1        limit     aramp, 0, k1
a2        limit     aramp, k1, k2
a3        limit     aramp, k2, k3
a4        limit     aramp, k3, k4

aramp     =         .25*(a1*(1/katk) + (a2-k1)*(1/kdec) + (a3-k2)*(1/ksus) + (a4-k3)*(1/krel))

adsr1     tablei    aramp, 2, 1
adsr2     tablei    aramp, 3, 1

adsr3     =         adsr1*ksusl + adsr2*(1 - ksusl)
abeep     oscili    1, 220, 5                ; A TONE, SO THAT THE ENVELOPE CAN BE HEARD
          outall    abeep*adsr3*ilevl

          endin
</CsInstruments>
<CsScore>
f 5 0 8193 10 1 .5 .33 .25 .2 .17 .14 .12  ; A bright tone
f 1 0 8193 -7 0 8192 1  ; Ramp
f 2 0 8193 -7 0 2048 1 4096 1 2048 0  ; ADSR(Sustain=1)
f 3 0 8193 -7 0 2048 1 2048 0 4096 0  ; ADSR(Sustain=0)

;   Strt Leng Levl AtkT DecT SusL RelT
i 1 0.00 1.00 1.00 0.10 0.25 0.00 0.10
i 1 1.00 1.00 1.00 0.00 0.50 0.75 0.25
i 1 2.00 1.00 1.00 0.00 0.25 0.00 0.25
e
</CsScore>
</CsoundSynthesizer>

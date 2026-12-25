<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-modfm-piece.csd: Modified FM
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garev1    init      0
garev2    init      0

          opcode    ModFM, a, aakkkki

acos, aph, kamp, kfo, kfc, kbw, itab xin

itm       =         14
icor      =         4.*exp(-1)

ktrig     changed   kbw
          if ktrig == 1 then
k2        =         exp(-kfo/(.29*kbw*icor))
kg2       =         2*sqrt(k2)/(1.-k2)
kndx      =         kg2*kg2/2.
          endif

kf        =         kfc/kfo
kfin      =         int(kf)
ka        =         kf  - kfin
aexp      table     kndx*(1-acos)/itm, 3, 1

ioff      =         0.25
acos1     tablei    aph*kfin, itab, 1, ioff, 1
acos2     tablei    aph*(kfin+1), itab, 1, ioff, 1
asig      =         (ka*acos2 + (1-ka)*acos1)*aexp

          xout      asig*kamp

          endop

          instr     7

iol       =         30                           ; max overlaps
ifun      =         p5                           ; fundamental 1
iamp      =         p4*0.6                       ; overall amp
isecs     =         p3                           ; note duration in secs
irshape   =         13                           ; envlpx rise shape
isine     =         11                           ; sinewave
itxshape  =         12                           ; FOF granules tex shape

          seed      0
idtu      gauss     ifun/100
kndx      phasor    ifun/50 + idtu, p6*2

kform1    tablei    kndx, 101, 1, 0, 1           ; 5 formant regions
kform2    tablei    kndx, 102, 1, 0, 1
kform3    tablei    kndx, 103, 1, 0, 1
kform4    tablei    kndx, 104, 1, 0, 1

; formant amplitudes
kaf2      tablei    kndx, 112, 1, 0, 1
kaf3      tablei    kndx, 113, 1, 0, 1
kaf4      tablei    kndx, 114, 1, 0, 1
kaf5      tablei    kndx, 115, 1, 0, 1

kscal     =         1/(1+ampdb(kaf3)+ampdb(kaf2)+ampdb(kaf4)+ampdb(kaf5)) ; scale output

kbw1      tablei    kndx, 121, 1, 0, 1
kbw2      tablei    kndx, 122, 1, 0, 1
kbw3      tablei    kndx, 123, 1, 0, 1
kbw4      tablei    kndx, 124, 1, 0, 1
kbw5      tablei    kndx, 125, 1, 0, 1

ivib      =         .9*log(ifun)                 ; vibrato intensity

kvib      =         ivib*0.5

; jitter & vibr
kj        randi     kvib, 15, 2
kv        linen     1, 1, p3, 1
iph       rnd31     1, 0
kv        oscili    kvib*kv, 3.8+kv, 1, iph

; fundamental + jitter + vibr

kfun      =         (cpspch(ifun)+kj+kv+idtu)
iadj      =         1.5
iadj2     =         2

aph       phasor    kfun
acos      tablei    aph, 1, 1, 0.25, 1

          if kform1 <= kfun then
kform1    =         kfun
          endif

a1        ModFM     acos, aph, 1, kfun, kform1, kbw1, 1
a2        ModFM     acos, aph, ampdb(kaf2), kfun, kform2, kbw2*iadj, 1
a3        ModFM     acos, aph, ampdb(kaf3), kfun, kform3, kbw3*iadj2, 1
a4        ModFM     acos, aph, ampdb(kaf4), kfun, kform4, kbw4*iadj2, 1
a5        ModFM     acos, aph, ampdb(kaf5), kfun, 4950, kbw5*iadj2, 1

kenv      linseg    0, p8, iamp, p3-p8-p9, iamp, p9, 0
asuml     =         (a3+a4+a5+a2+a1)*kscal*kenv  ; mix all formant regions

asuml     dcblock   asuml
asuml     delay     asuml, rnd(0.005)
garev1    =         asuml*p7 + garev1
garev2    =         asuml*p7 + garev2

          outs      (asuml*(1-p7))/32768, (asuml*(1-p7))/32768

          endin

          instr     1

iamp      =         p4
ilow      =         cpspch(p5)
ispeed    =         p6
ibas      =         ispeed/8
itm       =         14
icor      =         log(2)
ioff      =         0.25

kph       phasor    ibas/16
kmod      tablei    kph*1.1, 1, 1, p8, 1
kmod      =         ((kmod+1)/2)*ilow*17 + ilow*3

kfrq      table     kph, 2, 1, 0, 1
kfrq      pow       2, kfrq/12
kfo       =         kfrq*ilow

kint      table     kph*16.1, 2, 1, 0, 1
kint      pow       2, kint/12

k1        phasor    -ispeed
kfade     linseg    0, 3, 1, p3-6, 1, 3, 0
kamp      portk     k1*iamp*kfade, 0.05

aph       phasor    kfo*kint
acos      tablei    aph, 1, 1, ioff, 1
asig      ModFM     acos, aph, kamp, kfo, kmod, (kmod-kfo)*2, 1

          outs      (asig*(1-p7))/32768, (asig*p7)/32768

          endin

          instr     200

arev1, arev2 freeverb  garev1, garev2, 0.3, 0.3
          outs      arev1/32768, arev2/32768

garev2    =         0
garev1    =         0
          endin
</CsInstruments>
<CsScore>
f 1 0 2048 10 1
f 3 0 131072 "exp" 0 -14 1

f 101 0 4 -2 800 325 350 450
f 102 0 4 -2 1150 700 2000 800
f 103 0 4 -2 2900 2700 2800 2830
f 104 0 4 -2 3900 3800 3600 3800

f 112 0 4 -2 -6 -16 -20 -11
f 113 0 4 -2 -32 -35 -15 -22
f 114 0 4 -2 -20 -40 -40 -22
f 115 0 4 -2 -50 -60 -56 -50

f 121 0 4 -2 80 50 60 70
f 122 0 4 -2 90 60 90 80
f 123 0 4 -2 120 170 100 100
f 124 0 4 -2 130 180 150 130
f 125 0 4 -2 140 200 200 135

f 2 0 8 -2 0 5 10 0 9 2 7 5

t 0 90
i 200 0 60

i 1 0 57 10000 7.00 8     0    0.75
i 1 0 58 10000 6.00 8.025 0.25 0.75
i 1 0 59 10000 8.00 8.05  0.5  0.75
i 1 0 61 10000 6.00 8.075 0.75 0.75
i 1 0 63 10000 7.00 8.1   1    0.75

i 1 30 36 10000 5.00 8     0    0
i 1 30 30 10000 6.00 8.025 0.25 0.25
i 1 30 30 10000 7.00 8.05  0.5  0.5
i 1 30 30 10000 6.00 8.075 0.75 0.75
i 1 30 30 10000 5.00 8.1   1    0

i 7 20 23 10000 9.00 0.1 0.5 5 5
i 7 20 23 10000 9.05 0.2 0.5 . .
i 7 42 22 20000 8.10 0.1 0.8 2 1
i 7 59 1  12000 8.00 0.2 0.6 . .

i 7 20 23 10000 9.00 0.1 0.5 5 5
i 7 20 23 10000 9.05 0.2 0.5 . .
i 7 42 22 20000 8.10 0.1 0.8 2 1
i 7 59 1  12000 8.00 0.2 0.6 . .

i 7 20 23 10000 9.00 0.1 0.5 5 5
i 7 20 23 10000 9.05 0.2 0.5 . .
i 7 42 22 20000 8.10 0.1 0.8 2 1
i 7 59 1  12000 8.00 0.2 0.6 . .

i 7 20 23 10000 9.00 0.1 0.5 5 5
i 7 20 23 10000 9.05 0.2 0.5 . .
i 7 42 22 20000 8.10 0.1 0.8 2 1
i 7 59 1  12000 8.00 0.2 0.6 . .

e 6
</CsScore>
</CsoundSynthesizer>

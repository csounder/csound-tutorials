<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-pharaoh-bell.csd: Bell from Seven Sines
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
iwave     =         2
ienvp     =         1
icps      =         cpsmidinn(p4)
iamp      =         .061*p5/127
kamp      linenr    iamp, .1, .333, .5

kop1      oscil     kamp, 2, ienvp
kop2      oscil     kamp, 2.2, ienvp
kop3      oscil     kamp, 7.2, ienvp
kop4      oscil     kamp, 5.2, ienvp
kop5      oscil     kamp, 3.2, ienvp
kop6      oscil     kamp, 4.2, ienvp

aop1      oscil     kop1, icps, iwave
aop2      oscil     kop2, icps*2, iwave
aop3      oscil     kop3, icps*3, iwave
aop4      oscil     kop4, icps*4, iwave
aop5      oscil     kop5, icps*5, iwave
aop6      oscil     kop6, icps*6, iwave

aout      =         (aop1+aop2+aop3+aop4+aop5+aop6)
kpan      oscil     .5, 1, 1

kpan      =         (kpan + .5)*1.3

          outs      aout*kpan, aout*(1-kpan)

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 7 1 4096 0
f 2 0 4096 7 0 512 1 512 0 512 1 1024 -1 512 0 512 -1 512 0
f 3 0 4096 10 1
f 4 0 4096 7 -.5 96 .5 4000 -.5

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
e
</CsScore>
</CsoundSynthesizer>

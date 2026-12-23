<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; dodge-fmchowningb.csd: Chowning FM Instrument B
; Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
idur      =         p3        ; DURATION OF NOTE
imodur    =         1/p3      ; FREQ OF MOD ENVELOPE OSC IN Hz (1/dur)
icardur   =         1/p3      ; FREQ OF CAR ENVELOPE OSC IN Hz (1/dur)
iamp      =         p4        ; AMPLITUDE OF FM SIGNAL
ifreqcar  =         p5        ; FREQUENCY OF CARRIER IN Hz
ifreqmod  =         p6        ; FREQUENCY OF MODULATOR IN Hz
ibaseindex =         p7 * p6  ; SET STEADY STATE MOD INDEX (p7 = 0,...,n)
ipeakindex =         p8 * p6  ; SET PEAK OF DYNAMIC INDEX (p8 = 0,...,n)
ioffsetindex =         ipeakindex - ibaseindex ; CALCULATE OFFSET OF DYNAMIC MOD INDEX
imodampfun =         p9       ; SET MODULATOR ENVELOPE FUNCTION
icarampfun =         p10      ; SET CARRIER ENVELOPE FUNCTION
imodsigfun =         p11      ; SET MODULATOR WAVE FUNCTION
icarsigfun =         p12      ; SET CARRIER WAVE FUNCTION

kampmod   oscil     ioffsetindex, imodur, imodampfun
kampcar   oscil     iamp, icardur, icarampfun
amodsig   oscil     kampmod + ibaseindex, ifreqmod, imodsigfun
afmsig    oscil     kampcar, ifreqcar + amodsig, icarsigfun
          outall    afmsig
          endin
</CsInstruments>
<CsScore>
; chowning1.sco
; Sine Wave
f 1 0 4096 10 1
; ADSR Trumpet Envelope - fig 1.11
f 2 0 513 7 0 85.33 1 85.33 .75 85.33 .65 170.66 .50 85.33 0
; AR Woodwind Envelope for Carrier - fig 1.12
f 3 0 513 7 0 100 1 392 .9 20 0
; Gated Woodwind Envelope for Modulator - fig 1.13
f 4 0 513 7 0 100 1 412 1
; Exponential decaying envelope for bell-like timbres.
f 5 0 513 5 1 512 .001
; Modification of Exponential envelope for drumlike sounds
f 6 0 513 5 .7 16 .8 48 1 64 .8 128 .2 256 .001
; Modulator envelope for wood-drum sounds
f 7 0 513 7 0 12 1 52 0 460 0
; Ramp
f 8 0 513 7 0 512 1
; Exponential rise
f 9 0 513 5 .001 512 1
; Triangular Wave
f 10 0 512 10 1 0 .111 0 .04 0 .02 0 .012
; Sawtooth Wave
f 11 0 512 10 1 .5 .3 .25 .2 .167 .14 .125 .111
; Square Wave
f 12 0 512 10 1 0 .3 0 .2 0 .14 0 .111
; Narrow Pulse
f 13 0 512 10 1 1 1 1 .7 .5 .3 .1
; Exponential rise and decay
f 14 0 513 5 .1 32 1 480 .01
; Reverse pyramid
f 15 0 513 7 1 256 0 256 1
; ins    strt    dur     amp     fc      fm      strtndx pkndx   modenv  carenv  modfun  carfun
; Brass Timbre
i 1 0 .5 .61 440 440 0 5 2 2 1 1
i 1 1 1  .61 220 220 0 5 2 2 1 1
i 1 3 .5 .61 110 110 0 5 2 2 1 1
i 1 4 2  .61 55  55  0 5 2 2 1 1
s
; Bassoon Timbre
i 1 0 .5 .61 2000 400 0 1.5 4 3 1 1
i 1 1 1  .61 1000 200 0 1.5 4 3 1 1
i 1 3 .5 .61 500  100 0 1.5 4 3 1 1
i 1 4 2  .61 250  50  0 1.5 4 3 1 1
s
; Reed Timbre
i 1 0 .5 .61 600 400 4 2 4 3 1 1
i 1 1 2  .61 300 200 4 2 4 3 1 1
i 1 4 .5 .61 150 50  4 2 4 3 1 1
i 1 5 3  .61 75  25  4 2 4 3 1 1
s
; Bell Timbre
i 1 0  10 .61 200 280 0 10 5 5 1 1
i 1 11 20 .61 50  70  0 20 5 5 1 1
s
; Wood-drum Timbre
i 1 0   .2 .61 40  27.5 0 25 7 6 1 1
i 1 .5  .2 .61 80  55   0 25 7 6 1 1
i 1 1   .2 .61 160 110  0 25 7 6 1 1
i 1 1.5 .2 .61 320 220  0 25 7 6 1 1
e
</CsScore>
</CsoundSynthesizer>

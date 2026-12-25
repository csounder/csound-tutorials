<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-russell-loading-zone.csd: Loading Zone
; Collin Russell. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; sr = 44100
; kr = 441
; ksmps = 100

; GLOBAL EFFECTS RACK

gacmb     init      0                                           ; Comb
garvb     init      0                                           ; Reverb

; ORCHESTRA

          instr     201                                         ; Plucked/LFOBuzz/FM Instrument
idur      =         p3
iamp      =         ampdb(p4)
ifreq     =         cpspch(p5)
icar      =         p6
imod      =         p7
indx      =         p8
ifn       =         p9
iatk      =         p10
irel      =         p11
iatkfn    =         p12
icut1     =         p13
icut2     =         p14
icut3     =         p15
ialine    =         p16
ibline    =         p17
ipandpth  =         p18
ipanfreq  =         p19
irvbsnd   =         p20

kcut      expseg    icut1, idur/2, icut2, idur/2, icut3         ; Cut-off Frequency Envelope
kenv4     envlpx    iamp*.5, iatk, idur/3, irel, iatkfn, .7, .01 ; Pluck Attack Envelope: Computed from Function 3/GEN5
kenv3     line      1000, idur, 0                               ; Buzz Frequency/Pitch Envelope
kenv2     line      ialine, idur, ibline                        ; Oscil LFO Frequency/Rate Envelope
kenv1     linen     iamp*.6, 5, idur, 3                         ; Foscil Amplitude Envelope
kbuzzmod  oscil     20, kenv2, 1                                ; Oscil LFO
kpan      oscil     ipandpth, ipanfreq, 1                       ; Pan LFO
asig4     pluck     kenv4*.5, ifreq, ifreq, 2, 1                ; Pluck Attack High Pitch
asig3     pluck     kenv4, ifreq*.5, ifreq, 2, 1                ; Pluck Attack Low Pitch
asig2     buzz      iamp, kenv3, kbuzzmod, ifn                  ; Buzz w/ LFO and Pitch Envelope
asig1     foscil    kenv1, ifreq, icar, imod, indx, ifn         ; Foscil Fade-In
amix      =         asig1+asig2+asig3+asig4                     ; Mixer
afilt1    butterlp  amix, kcut                                  ; 4-Pole Lowpass Filter
kpanlfo   =         kpan+.5
          outs      (afilt1*kpanlfo)/32768, (afilt1*(1-kpanlfo))/32768
garvb     =         garvb+afilt1+irvbsnd
          endin

          instr     202                                         ; Grain Instrument 1
idur      =         p3
iamp      =         ampdb(p4)
iptch     =         cpspch(p5)
idens     =         p6
iampoff   =         p7
iptchoff  =         p8
igdur     =         p9
igfn      =         p10
iwfn      =         p11
imgdur    =         p12
irvbsnd   =         p13
ilfodpth  =         p14
ilfofrq   =         p15
ilfofn    =         p16
irvbsnd   =         p17
ipandpth  =         p18
ipanfreq  =         p19

kenv1     adsr      1, .5, 1, 50                                ; Amplitude Envelope
klfo      oscil     ilfodpth, ilfofrq, ilfofn                   ; LFO
kpan      oscil     ipandpth, ipanfreq, 1                       ; Panning LFO
asig1     grain     iamp, iptch*klfo, idens, iampoff, iptchoff, igdur, igfn, iwfn, imgdur ; Grain Instrument
afilt1    butterlp  asig1, 6000                                 ; LPF
amix      =         afilt1*kenv1                                ; Mixer
kpanlfo   =         kpan+.5                                     ; Pan
          outs      (amix*kpanlfo)/32768, (amix*(1-kpanlfo))/32768 ; Output
garvb     =         garvb+amix+irvbsnd                          ; Reverb
          endin

          instr     203                                         ; Grain Instrument 2
idur      =         p3
iamp      =         ampdb(p4)
iptch     =         cpspch(p5)
idens     =         p6
iampoff   =         p7
iptchoff  =         p8
igdur     =         p9
igfn      =         p10
iwfn      =         p11
imgdur    =         p12
irvbsnd   =         p13
ilfodpth  =         p14
ilfofrq   =         p15
ilfofn    =         p16
irvbsnd   =         p17
ipandpth  =         p18
ipanfreq  =         p19

kenv1     adsr      1, .5, 1, 50                                ; Amplitude Envelope
klfo      oscil     ilfodpth, ilfofrq, ilfofn                   ; LFO
kpan      oscil     ipandpth, ipanfreq, 1                       ; Panning LFO
asig1     grain     iamp, klfo, idens, iampoff, iptchoff, igdur, igfn, iwfn, imgdur ; Grain Instrument
afilt1    butterlp  asig1, 6000                                 ; LPF
amix      =         afilt1*kenv1                                ; Mixer
kpanlfo   =         kpan+.5                                     ; Pan
          outs      (amix*kpanlfo)/32768, (amix*(1-kpanlfo))/32768 ; Output
garvb     =         garvb+amix+irvbsnd                          ; Reverb
          endin

          instr     124                                         ; Mod from Etude 4
idur      =         p3
iamp      =         ampdb(p4)
ifrq      =         cpspch(p5)
ifun      =         p6
iatk      =         p7
irel      =         p8
iatkfun   =         p9
imodp1    =         p10
imodp2    =         p11
imodfr1   =         p12
imodfr2   =         p13
imodfun   =         p14
ivibdel   =         p15
imoddpt   =         p16
imodfrq   =         p17
irvbsnd   =         p18

kenv      envlpx    iamp, iatk, idur, irel, iatkfun, .7, .01    ; Amplitude Envelope
kvibenv   linseg    0, ivibdel, 1, idur-ivibdel, .3             ; Delayed Vibrato Envelope
klfo      oscil     kvibenv*imoddpt, imodfrq, 1                 ; Delayed Vibrato Clock
kmodpth   expon     imodp1, idur, imodp2                        ; Modulation Depth Envelope
kmodfrq   line      cpspch(imodfr1), idur*1.5, cpspch(imodfr2)  ; Modulation Frequency Envelope
alfo      oscil     kmodpth, kmodfrq, imodfun                   ; Modulation Clock
asig3     oscil     alfo, (ifrq*.99)*klfo, ifun                 ; Simple Oscillator: Frequency*.99
asig2     oscil     alfo, (ifrq*1.01)*klfo, ifun                ; Simple Oscillator: Frequency*1.01
asig1     oscil     alfo, ifrq*klfo, ifun                       ; Simple Oscillator
amix      =         asig1+asig2+asig3                           ; Mixer
          outs      (amix*kenv)/32768, (amix*kenv)/32768
garvb     =         garvb+amix+irvbsnd
          endin

; Not Being Used in Score
          instr     133                                         ; Mod from Etude 5
idur      =         p3
iamp      =         ampdb(p4)
ifrq      =         cpspch(p5)
icut1     =         p6
icut2     =         p7
iresgn    =         p8
irvbsnd   =         p9
kcut      expon     icut1, idur, icut2                          ; Frequency Cut-Off Envelope
aplk      pluck     iamp, ifrq, ifrq, 0, 1                      ; Pluck Sound Source
abpf      butterbp  aplk, kcut, kcut*.2                         ; 4-Pole Bandpass Filter
ahpf      butterhp  aplk, kcut                                  ; 4-Pole Highpass Filter
amix      =         ahpf+(abpf*iresgn)                          ; Mixer
          outs      amix/32768, amix/32768                      ; Output
garvb     =         garvb+amix+irvbsnd
          endin

; GLOBAL EFFECTS RACK

          instr     198                                         ; Comb Instrument
gacmb     init      0
          denorm    gacmb
idur      =         p3
itime     =         p4
iloop     =         p5
kenv      linen     1, .01, idur, .01
acomb     comb      gacmb, itime, iloop, 0
          outs      (acomb*kenv)/32768, (acomb*kenv)/32768
gacmb     =         0
          endin

          instr     199                                         ; Reverb Instrument
garvb     init      0
          denorm    garvb
idur      =         p3
irvbtim   =         p4
ihiatn    =         p5
arvbL     nreverb   garvb, irvbtim, ihiatn
arvbR     nreverb   garvb, irvbtim*1.01, ihiatn*.9
          outs      arvbL/32768, arvbR/32768
garvb     =         0
          endin
</CsInstruments>
<CsScore>
; Function 1 computes a sine wave
; Function 2 computes the first 16 partials o a saw tooth wave
; Function 3 computes the attack of the pluck opcode
; Function 4 will compute the sample, "hellorcb.aif"
; Function 5 will compute an attack for the envlpx opcode

f 1 0 4096 10 1
f 2 0 4096 10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .06
f 3 0 513 5 .001 128 .6 128 .8 256 1
; f4   0  0     1    "hellorcb.aif"  0 4 0
f 5 0 513 5 .01 64 1 64 .5 64 .99 64 .6 64 .98 64 .7 64 .97 32 .8 32 1

; Running Start Point
a 0 0 0

; ins strt dur rvbtim hfroll
i 199 0    85  1.3    .6

; inst strt dur amp freq car mod ndx fn atk rel atkfn cut1 cut2 cut3  aline bline pandpth panfreq rvbsnd ;=================================================================================================== 
i 201 5  30 70 8.1 1 12 60 1 .001 5 3 20 18000 20 2  10 2.5 .1 .2
i .   35 40 65 8.3 1 14 70 1 .001 5 3 20 18000 20 10 1  1   9  .2
i .   55 30 60 7.6 1 15 90 1 .001 5 3 20 18000 20 10 2  5   .1 .2

; instr strt dur amp ptch dens ampoff ptchoff gdur gfn wfn mgdur rvbsnd lfodpth lfofrq lfofn irvbsnd pandpth panfreq
i 202   0    15  35  40   60   100    1000    .8   1   3   1     4      800     .2     1     .6
    2.5     1
i 203   25   15  35  40   80   100    1000    .8   1   3   1     4      200     .5     1     .6
    2.5     .5
i 202   49   7   50  40   90   400    1000    .1   1   3   1     4      3000    .8     2     .6
    2.5     1
i 203   70   10  40  40   70   400    1000    .1   1   3   1     4      3000    .8     2     .6
    2.5     1

; ins strt dur amp frq  fn atk rel atkfun modp1 modp2 modfr1 modfr2 modfun lfodly lfodpth lfofrq rvbsnd
i 124 35   2   50  6.00 1  .03 .3  5      5     10    4.00   10.00  1      .7     1.5     7      .3
i 124 37   2   50  6.00 1  .03 .3  5      5     10    10.00  4.00   1      .7     1.5     7      .3
i 124 40   2.3 50  6.00 1  .03 .3  5      5     10    3.00   11.00  1      .7     1.5     7      .3

i 124 42 5 50 8.05 1 .01 3 5 10 8 7.05 7.04 1 .7 1 50 .3

i 124 45 2.3 50 6.00 1 .03 .3 5 5 10 4.00 10.00 1 .7 1.5 7 .3

i 124 47 5 50 7.05 1 .01 3 5 10 8 7.05 7.04 1 .7 1 50 .3

i 124 49 3 50 6.00 1 .03 .3 5 5 10 10.00 4.00 1 .7 1.5 7 .3

i 124 52 5 50 8.05 1 .01 3 5 10 8 7.05 7.04 1 .7 1 50 .3
i 124 57 5 50 7.05 1 .01 3 5 10 8 7.05 7.04 1 .7 1 50 .3

; ins  st  dur  ampdb  frq  fc1  fc2 resgn rvbsnd
</CsScore>
</CsoundSynthesizer>

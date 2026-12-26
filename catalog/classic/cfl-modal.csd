<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-modal.csd: Modal
; Iain McCurdy, Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;  Modal
; ; by Iain McCurdy
; ; Adapted for CsoundForLive by Colman O'Reilly
; ; www.csoundforlive.com
gkmodes   init      0.5   ; Number of modes, 0 to 50
gksound   init      8     ; Sound, 0 to 19
gklfoamp  init      0     ; LFO: Amplitude, 0 to 50
gklforate init      4.7   ; LFO: Rate, 0 to 20
gkq       init      0     ; Filter: Q, 0 to 0.99
gkcenttmp init      0     ; Cents, -100 to 100
gksemi    init      0     ; Semitones, -12 to 12
gkfqstart init      20000 ; Filter: Start, 20 to 20000
gkfqtime  init      1     ; Filter: Duration, 0.01 to 5
gkfqend   init      20000 ; Filter: End, 20 to 20000
gklfotype init      1     ; LFO: Shape, 0 to 5
gkatt     init      0.001 ; Envelope: Attack, 0.001 to 1
gkdec     init      1     ; Envelope: Decay, 0 to 1
gksus     init      1     ; Envelope: Sustain, 0 to 1
gkrel     init      0.3   ; Envelope: Release, 0 to 1
gkvoices  init      12    ; Number of voices, 1 to 16
gkdelfo   init      0.5   ; LFO: Onset delay, 0 to 30
gkrto1_   init      0     ; Ratios: 01
gkrto1    init      0
gkrto2_   init      0     ; Ratios: 02
gkrto2    init      0
gkrto3_   init      0     ; Ratios: 03
gkrto3    init      0
gkrto4_   init      0     ; Ratios: 04
gkrto4    init      0
gkrto5_   init      0     ; Ratios: 05
gkrto5    init      0
gkrto6_   init      0     ; Ratios: 06
gkrto6    init      0
gkrto7_   init      0     ; Ratios: 07
gkrto7    init      0
gkrto8_   init      0     ; Ratios: 08
gkrto8    init      0
gkrto9_   init      0     ; Ratios: 09
gkrto9    init      0
gkrto10_  init      1000  ; Ratios: 10, 0 to 5000
gkrto10   init      1000
gkrto11_  init      1100  ; Ratios: 11, 0 to 5000
gkrto11   init      1100
gkrto12_  init      1200  ; Ratios: 12, 0 to 5000
gkrto12   init      1200
gkrto13_  init      1300  ; Ratios: 13, 0 to 5000
gkrto13   init      1300
gkrto14_  init      1400  ; Ratios: 14, 0 to 5000
gkrto14   init      1400
gkrto15_  init      1500  ; Ratios: 15, 0 to 5000
gkrto15   init      1500
gkrto16_  init      100   ; Ratios: 16, 0 to 5000
gkrto16   init      100
gkrto17_  init      1700  ; Ratios: 17, 0 to 5000
gkrto17   init      1700
gkrto18_  init      1800  ; Ratios: 18, 0 to 5000
gkrto18   init      1800
gkrto19_  init      1900  ; Ratios: 19, 0 to 5000
gkrto19   init      1900
gkrto20_  init      2000  ; Ratios: 20, 0 to 5000
gkrto20   init      2000
gkrto21_  init      2100  ; Ratios: 21, 0 to 5000
gkrto21   init      2100
gkrto22_  init      2200  ; Ratios: 22, 0 to 5000
gkrto22   init      2200
gkrto23_  init      100   ; Ratios: 23, 0 to 5000
gkrto23   init      100
gkrto24_  init      100   ; Ratios: 24, 0 to 5000
gkrto24   init      100
gkQ1      init      1     ; Q of each mode: 1, 0.01 to 1
gkQ2      init      1     ; Q of each mode: 2, 0.01 to 1
gkQ3      init      1     ; Q of each mode: 3, 0.01 to 1
gkQ4      init      1     ; Q of each mode: 4, 0.01 to 1
gkQ5      init      1     ; Q of each mode: 5, 0.01 to 1
gkQ6      init      1     ; Q of each mode: 6, 0.01 to 1
gkQ7      init      1     ; Q of each mode: 7, 0.01 to 1
gkQ8      init      1     ; Q of each mode: 8, 0.01 to 1
gkQ9      init      1     ; Q of each mode: 9, 0.01 to 1
gkQ10     init      1     ; Q of each mode: 10, 0.01 to 1
gkQ11     init      1     ; Q of each mode: 11, 0.01 to 1
gkQ12     init      1     ; Q of each mode: 12, 0.01 to 1
gkQ13     init      1     ; Q of each mode: 13, 0.01 to 1
gkQ14     init      1     ; Q of each mode: 14, 0.01 to 1
gkQ15     init      1     ; Q of each mode: 15, 0.01 to 1
gkQ16     init      1     ; Q of each mode: 16, 0.01 to 1
gkQ17     init      1     ; Q of each mode: 17, 0.01 to 1
gkQ18     init      1     ; Q of each mode: 18, 0.01 to 1
gkQ19     init      1     ; Q of each mode: 19, 0.01 to 1
gkQ20     init      1     ; Q of each mode: 20, 0.01 to 1
gkQ21     init      1     ; Q of each mode: 21, 0.01 to 1
gkQ22     init      1     ; Q of each mode: 22, 0.01 to 1
gkQ23     init      1     ; Q of each mode: 23, 0.01 to 1
gkQ24     init      1     ; Q of each mode: 24, 0.01 to 1
gkAmp1    init      1     ; Amplitude: 1, 0.01 to 1
gkAmp2    init      1     ; Amplitude: 2, 0.01 to 1
gkAmp3    init      1     ; Amplitude: 3, 0.01 to 1
gkAmp4    init      1     ; Amplitude: 4, 0.01 to 1
gkAmp5    init      1     ; Amplitude: 5, 0.01 to 1
gkAmp6    init      1     ; Amplitude: 6, 0.01 to 1
gkAmp7    init      0     ; Amplitude: 7, 0 to 1
gkAmp8    init      1     ; Amplitude: 8, 0.01 to 1
gkAmp9    init      1     ; Amplitude: 9, 0.01 to 1
gkAmp10   init      1     ; Amplitude: 10, 0.01 to 1
gkAmp11   init      1     ; Amplitude: 11, 0.01 to 1
gkAmp12   init      1     ; Amplitude: 12, 0.01 to 1
gkAmp13   init      1     ; Amplitude: 13, 0.01 to 1
gkAmp14   init      1     ; Amplitude: 14, 0.01 to 1
gkAmp15   init      1     ; Amplitude: 15, 0.01 to 1
gkAmp16   init      1     ; Amplitude: 16, 0.01 to 1
gkAmp17   init      1     ; Amplitude: 17, 0.01 to 1
gkAmp18   init      1     ; Amplitude: 18, 0.01 to 1
gkAmp19   init      1     ; Amplitude: 19, 0.01 to 1
gkAmp20   init      1     ; Amplitude: 20, 0.01 to 1
gkAmp21   init      1     ; Amplitude: 21, 0.01 to 1
gkAmp22   init      1     ; Amplitude: 22, 0.01 to 1
gkAmp23   init      1     ; Amplitude: 23, 0.01 to 1
gkAmp24   init      0.5   ; Amplitude: 24, 0.01 to 1

          zakinit   3, 3

gkQ       init      0.0

          turnon    2     ; actual per-mode table writer
          turnon    22
gisine    ftgen     0, 0, 131072, 10, 1

girtos1   ftgen     0, 0, 2, -2, 1, 1
girtos2   ftgen     0, 0, -6, -2, 1, 2.89, 4.95, 6.99, 8.01, 9.02
girtos3   ftgen     0, 0, -6, -2, 1, 2.0, 3.01, 4.01, 4.69, 5.63
girtos4   ftgen     0, 0, -6, -2, 1, 3.932, 9.538, 16.688, 24.566, 31.147
girtos5   ftgen     0, 0, -7, -2, 1, 2.77828, 5.18099, 8.16289, 11.66063, 15.63801, 19.99
girtos6   ftgen     0, 0, -24, -2, 1, 1.026513174725, 1.4224916858532, 1.4478690202098, 1.4661959580455, \
                      1.499452545408, 1.7891839345101, 1.8768994627782, 1.9645945254541, 1.9786543873113, \
                      2.0334612432847, 2.1452852391916, 2.1561524686621, 2.2533435661294, 2.2905090816065, \
                      2.3331798413917, 2.4567715528268, 2.4925556408289, 2.5661806088514, 2.6055768738808, \
                      2.6692760296751, 2.7140956766436, 2.7543617293425, 2.7710411870043
girtos7   ftgen     0, 0, -6, -2, 1, 3.2, 6.23, 6.27, 9.92, 14.15
girtos8   ftgen     0, 0, -4, -2, 1, 1.47, 2.09, 2.56
girtos9   ftgen     0, 0, -10, -2, 272/437, 538/437, 874/437, 1281/437, 1755/437, 2264/437, 2813/437, 3389/437, 4822/437, 5255/437
girtos10  ftgen     0, 0, -4, -2, 1, 1.47, 2.11, 2.57
girtos11  ftgen     0, 0, -4, -2, 1, 1.42, 2.11, 2.47
girtos12  ftgen     0, 0, -6, -2, 1, 2.572, 4.644, 6.984, 9.723, 12
girtos13  ftgen     0, 0, -6, -2, 1, 2.756, 5.423, 8.988, 13.448, 18.680
girtos14  ftgen     0, 0, -6, -2, 1, 3.984, 10.668, 17.979, 23.679, 33.642
girtos15  ftgen     0, 0, -6, -2, 1, 3.997, 9.469, 15.566, 20.863, 29.440
girtos16  ftgen     0, 0, -5, -2, 1, 1.72581, 5.80645, 7.41935, 13.91935
girtos17  ftgen     0, 0, -7, -2, 1, 2.66242, 4.83757, 7.51592, 10.64012, 14.21019, 18.14027
girtos18  ftgen     0, 0, -5, -2, 1, 2.76515, 5.12121, 7.80681, 10.78409
girtos19  ftgen     0, 0, -5, -2, 1, 2.32, 4.25, 6.63, 9.38
girtos20  ftgen     0, 0, -22, -2, 1, 1.0019054878049, 1.7936737804878, 1.8009908536585, 2.5201981707317, \
                      2.5224085365854, 2.9907012195122, 2.9940548780488, 3.7855182926829, 3.8061737804878, \
                      4.5689024390244, 4.5754573170732, 5.0296493902439, 5.0455030487805, 6.0759908536585, \
                      5.9094512195122, 6.4124237804878, 6.4430640243902, 7.0826219512195, 7.0923780487805, \
                      7.3188262195122, 7.5551829268293
girtos21  ftgen     0, 0, -24, -2, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24
giQs      ftgen     0, 0, -24, -2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
giAmps    ftgen     0, 0, -24, -2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1

          opcode    modemodule, 0, akiii
ain, kbase, icount, ialgfn, imodes xin
krto      table     icount-1, ialgfn
kfrq      =         krto * kbase

          if kfrq > 14000 || krto = 0 goto SKIP
kQ        table     icount-1, giQs
kAmp      table     icount-1, giAmps
a1        mode      ain, kfrq, gkQ*kQ
          zawm      a1*kAmp, 0
icount    =         icount + 1
          if icount <= imodes then
          modemodule ain, kbase, icount, ialgfn, imodes
          endif
SKIP:
          endop

          opcode    modemodulei, 0, akiii
ain, kbase, icount, ialgfn, imodes xin
irto      table     icount-1, ialgfn
kfrq      =         irto * kbase

          if kfrq > 14000 goto SKIP
kQ        table     icount-1, giQs
kAmp      table     icount-1, giAmps
a1        mode      ain, kfrq, gkQ*kQ
          zawm      a1*kAmp, 0
icount    =         icount + 1
          if icount <= imodes then
          modemodulei ain, kbase, icount, ialgfn, imodes
          endif
SKIP:
          endop
          instr     1999  ; the end
          event_i   "e", 0, 10
          endin

          instr     1

ktrig     metro     100
          if (ktrig == 1) then
gkinput   =         0

gkrto1    =         gkrto1_ * 0.01
gkrto2    =         gkrto2_ * 0.01
gkrto3    =         gkrto3_ * 0.01
gkrto4    =         gkrto4_ * 0.01
gkrto5    =         gkrto5_ * 0.01
gkrto6    =         gkrto6_ * 0.01
gkrto7    =         gkrto7_ * 0.01
gkrto8    =         gkrto8_ * 0.01
gkrto9    =         gkrto9_ * 0.01
gkrto10   =         gkrto10_ * 0.01
gkrto11   =         gkrto11_ * 0.01
gkrto12   =         gkrto12_ * 0.01
gkrto13   =         gkrto13_ * 0.01
gkrto14   =         gkrto14_ * 0.01
gkrto15   =         gkrto15_ * 0.01
gkrto16   =         gkrto16_ * 0.01
gkrto17   =         gkrto17_ * 0.01
gkrto18   =         gkrto18_ * 0.01
gkrto19   =         gkrto19_ * 0.01
gkrto20   =         gkrto20_ * 0.01
gkrto21   =         gkrto21_ * 0.01
gkrto22   =         gkrto22_ * 0.01
gkrto23   =         gkrto23_ * 0.01
gkrto24   =         gkrto24_ * 0.01

kbase     =         440
gkbase    tonek     kbase, 20
kQ        init      1000  ; Q main, 10 to 9999
gkQ       tonek     kQ, 20

gkdensity =         10

gkOutGain =         .7

; Q sliders

; Amp sliders

ktrig1    changed   gksound
          if ktrig1=1 then
          reinit    RESTART
          endif
RESTART:
          if i(gksound)==0 then
iBase     =         0.5077195
iQ        =         0.6666600
          elseif i(gksound)==1 then
iBase     =         0.3648900
iQ        =         0.2329580
          elseif i(gksound)==2 then
iBase     =         0.5183400
iQ        =         0.5491000
          elseif i(gksound)==3 then
iBase     =         0.3765900
iQ        =         0.4336500
          elseif i(gksound)==4 then
iBase     =         0.4350800
iQ        =         0.7808000
          elseif i(gksound)==5 then
iBase     =         0.7079800
iQ        =         0.3010000
          elseif i(gksound)==6 then
iBase     =         0.4574400
iQ        =         0.7254200
          elseif i(gksound)==7 then
iBase     =         0.6439000
iQ        =         0.3333200
          elseif i(gksound)==8 then
iBase     =         0.5585450
iQ        =         0.7669800
          elseif i(gksound)==9 then
iBase     =         0.7084800
iQ        =         0.3333200
          elseif i(gksound)==10 then
iBase     =         0.7415300
iQ        =         0.3920000
          elseif i(gksound)==11 then
iBase     =         0.6439000
iQ        =         0.4923900
          elseif i(gksound)==12 then
iBase     =         0.5060400
iQ        =         0.6666600
          elseif i(gksound)==13 then
iBase     =         0.5598000
iQ        =         0.7669800
          elseif i(gksound)==14 then
iBase     =         0.5598000
iQ        =         0.7669800
          elseif i(gksound)==15 then
iBase     =         0.2049000
iQ        =         0.5662750
          elseif i(gksound)==16 then
iBase     =         0.4987000
iQ        =         0.7808000
          elseif i(gksound)==17 then
iBase     =         0.5928300
iQ        =         0.7808000
          elseif i(gksound)==18 then
iBase     =         0.7048270
iQ        =         0.7253370
          elseif i(gksound)==19 then
iBase     =         0.7577000
iQ        =         0.7992690
          elseif i(gksound)==20 then
iBase     =         0.7577000
iQ        =         0.7992690
          endif

gialgfn   init      girtos1+i(gksound)
gimodes   =         ftlen(gialgfn)

          endif
          endin

          instr     2

          tablew    gkQ1, 1-1, giQs
          tablew    gkAmp1, 1-1, giAmps
          tablew    gkrto1, 1-1, girtos21
          tablew    gkQ2, 2-1, giQs
          tablew    gkAmp2, 2-1, giAmps
          tablew    gkrto2, 2-1, girtos21
          tablew    gkQ3, 3-1, giQs
          tablew    gkAmp3, 3-1, giAmps
          tablew    gkrto3, 3-1, girtos21
          tablew    gkQ4, 4-1, giQs
          tablew    gkAmp4, 4-1, giAmps
          tablew    gkrto4, 4-1, girtos21
          tablew    gkQ5, 5-1, giQs
          tablew    gkAmp5, 5-1, giAmps
          tablew    gkrto5, 5-1, girtos21
          tablew    gkQ6, 6-1, giQs
          tablew    gkAmp6, 6-1, giAmps
          tablew    gkrto6, 6-1, girtos21
          tablew    gkQ7, 7-1, giQs
          tablew    gkAmp7, 7-1, giAmps
          tablew    gkrto7, 7-1, girtos21
          tablew    gkQ8, 8-1, giQs
          tablew    gkAmp8, 8-1, giAmps
          tablew    gkrto8, 8-1, girtos21
          tablew    gkQ9, 9-1, giQs
          tablew    gkAmp9, 9-1, giAmps
          tablew    gkrto9, 9-1, girtos21
          tablew    gkQ10, 10-1, giQs
          tablew    gkAmp10, 10-1, giAmps
          tablew    gkrto10, 10-1, girtos21
          tablew    gkQ11, 11-1, giQs
          tablew    gkAmp11, 11-1, giAmps
          tablew    gkrto11, 11-1, girtos21
          tablew    gkQ12, 12-1, giQs
          tablew    gkAmp12, 12-1, giAmps
          tablew    gkrto12, 12-1, girtos21
          tablew    gkQ13, 13-1, giQs
          tablew    gkAmp13, 13-1, giAmps
          tablew    gkrto13, 13-1, girtos21
          tablew    gkQ14, 14-1, giQs
          tablew    gkAmp14, 14-1, giAmps
          tablew    gkrto14, 14-1, girtos21
          tablew    gkQ15, 15-1, giQs
          tablew    gkAmp15, 15-1, giAmps
          tablew    gkrto15, 15-1, girtos21
          tablew    gkQ16, 16-1, giQs
          tablew    gkAmp16, 16-1, giAmps
          tablew    gkrto16, 16-1, girtos21
          tablew    gkQ17, 17-1, giQs
          tablew    gkAmp17, 17-1, giAmps
          tablew    gkrto17, 17-1, girtos21
          tablew    gkQ18, 18-1, giQs
          tablew    gkAmp18, 18-1, giAmps
          tablew    gkrto18, 18-1, girtos21
          tablew    gkQ19, 19-1, giQs
          tablew    gkAmp19, 19-1, giAmps
          tablew    gkrto19, 19-1, girtos21
          tablew    gkQ20, 20-1, giQs
          tablew    gkAmp20, 20-1, giAmps
          tablew    gkrto20, 20-1, girtos21
          tablew    gkQ21, 21-1, giQs
          tablew    gkAmp21, 21-1, giAmps
          tablew    gkrto21, 21-1, girtos21
          tablew    gkQ22, 22-1, giQs
          tablew    gkAmp22, 22-1, giAmps
          tablew    gkrto22, 22-1, girtos21
          tablew    gkQ23, 23-1, giQs
          tablew    gkAmp23, 23-1, giAmps
          tablew    gkrto23, 23-1, girtos21
          tablew    gkQ24, 24-1, giQs
          tablew    gkAmp24, 24-1, giAmps
          tablew    gkrto24, 24-1, girtos21
          endin

          instr     3
klfoamp   tonek     gklfoamp, 10
klforate  tonek     gklforate, 10
kdelfo    madsr     i(gkdelfo), .001, 1, 1
iampfix   =         2

kamp      init      1
apulse    mpulse    kamp, 0

imidinn   =         p4
kcent     =         gkcenttmp * 0.01
kbase     =         cpsmidinn(imidinn + gksemi + kcent)
iamp      =         1*p5/127
kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
klfo      lfo       klfoamp*kdelfo, klforate, i(gklfotype)
kfilt     expseg    i(gkfqstart), i(gkfqtime), i(gkfqend), 6000, i(gkfqend)

icount    init      1
          modemodulei apulse, kbase+klfo, icount, gialgfn, gimodes
aout      zar       0

aout1     =         (aout*gkOutGain) / gimodes

aoutA     moogladder aout1, kfilt, gkq

aout1     balance   aoutA, aout1
          outs      (aout1*kenv*iamp*iampfix)*2.3, (aout1*kenv*iamp*iampfix)*2.3
          zacl      0, 0
          endin

; ; Voice "Stealing" Instrument
          instr     22
kinstr    init      3
kactive   active    kinstr
          if kactive > gkvoices then
          turnoff2  kinstr, 1, 0
          endif
          endin
</CsInstruments>
<CsScore>
i 1999 0 10  ; stops after 10 seconds
i 1    0 7.5

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 0   0.57 48 100
i 3 0.6 0.57 55 80
i 3 1.2 0.57 60 90
i 3 1.8 0.57 63 85
i 3 2.4 0.57 67 95
i 3 3   0.57 72 110
i 3 3.6 0.57 70 90
i 3 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>

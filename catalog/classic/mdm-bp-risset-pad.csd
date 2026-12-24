<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-bp-risset-pad.csd: Bohlen-Pierce: Pad of Clouds
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0
ga2       init      0

          turnon    20

          prealloc  1, 12
          maxalloc  1, 12

; Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gipierce  ftgen     22, 0, 32, -2, 13, 3, 261.625565, 58, 1/1, 4825/4434, 5794/4893, 8989/6976, 11146/7949, 3691/2419, \
                      16310/9823, 1646/911, 7257/3691, 8680/4057, 19573/8407, 21451/8467, 25504/9251, 3/1

; tables for instr 9
gi81      ftgen     81, 0, 8192, 10, 1
gi82      ftgen     82, 0, 8192, 10, 1, 0, .6, 0, .3, 0, .2, 0, .1
gi83      ftgen     83, 0, 8192, 10, 0, 0, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, .1
gi84      ftgen     84, 0, 8192, 10, 1, .5, .2, .1, .05, .02, 0, 0, 0, .1, 0, .1, 0, 0, .1, 0, 0, .1, 0, 0, .1, 0, 0, 0, .1, 0, 0.1
gi85      ftgen     85, 0, 8192, 10, 1, 1, 1, 1, 0.7, 0.5, 0.3, 0.1 ; Pulse
gi86      ftgen     86, 0, 8192, 10, 1, 0, .5, 0, .333, 0, 0, 0, .2, 0, .167 ; Pulse Wave 1/n odd series 1 point missing
gi87      ftgen     87, 0, 8192, 10, 0, 0, 0, 0, .4, .5, .6, .7, .8, 1, 1
gi88      ftgen     88, 0, 8192, 10, 1, 1, 1, 1, .1, .2, .3, .4, .5, .6, .7
gi89      ftgen     89, 0, 8192, 10, 0, 0, 0, 0, .1, .2, .3, .4, .5, .6, .7
gi90      ftgen     90, 0, 8192, 10, 1, 0, 1, 0, .1, 0, .3, 0, .5, 0, .7
gi91      ftgen     91, 0, 8192, 10, 10, 10, 9, 0, 0, 0, 3, 2, 0, 0, 1
gi92      ftgen     92, 0, 8192, 10, 10, 0, 0, 0, 5, 0, 0, 0, 0, 0, 3
gi93      ftgen     93, 0, 8192, 10, 10, 0, 0, 0, 0, 3, 1
gi94      ftgen     94, 0, 8192, 9, 1, 3, 0, 3, 1, 0, 9, .333, 180
gi95      ftgen     95, 0, 8192, 9, .5, -1, 0
gi96      ftgen     96, 0, 8192, 9, 1, 3, 0, 3, 1, 0, 6, 1, 0
          instr     1999                                        ; the end
          event_i   "e", 0, 13
          endin

          instr     1

gk811     init      20                                          ; density - min - 10, max - 4000
gk811     =         324.173                                     ; controller 8, 10 to 4000
gk811     port      gk811, .07

gk813     init      81                                          ; ftable - min 81, max - 96
gk813     =         81.1181                                     ; controller 9, 81 to 96
gk813     port      gk813, .06

; k1 - k10   min = .1   max = 6

k1        init      .1
k2        init      .5
k3        init      1
k4        init      1.5
k5        init      2
k6        init      2.5
k7        init      3
k8        init      3.5
k9        init      4
k10       init      4.5
kpan      init      .5

kvol      =         0.944882                                    ; controller 7, 0 to 1
kvol      port      kvol, .1

kpan      =         0.496063                                    ; controller 6, 1 to 0
kpan      port      kpan, .1

iamp      =         1.4*p5/127

ifrq      cpstuni   p4, gipierce

kgate     linsegr   1, .61, 1, .3, .85, 2.2, .02

irise     =         .7
kenv1     expseg    .01, irise, iamp*1200, 8+ i(gk811)-irise, .01
k1        randi     ifrq*.05, 1, .2/(p2+i(gk811))
k2        randi     ifrq*.25, .1, .3/(p2+i(gk811))
a1        oscili    kenv1, ifrq+k1+k2, i(gk813)
kenv11    expseg    .01, irise, iamp*.83*1200, 8+ i(gk811)-irise, .01
gk811     randi     ifrq*.05*1.154, 1, .2/(p2+8+i(gk811))
k12       randi     ifrq*.25*1.154, .1, .3/(p2+8+i(gk811))
a11       oscili    kenv11, ifrq*1.154+gk811+k12, i(gk813)
kenv21    expseg    .01, irise, iamp*.33*1200, 8+ i(gk811)-irise, .01
k21       randi     ifrq*.051*.417, 1, .2/(p2+8+i(gk811))
k22       randi     ifrq*.25*1.417, .1, .3/(p2+8+i(gk811))
a21       oscili    kenv21, ifrq*1.417+k21+k22, i(gk813)
kenv31    expseg    .01, irise, iamp*.67*1200, 8+ i(gk811)-irise, .01
k31       randi     ifrq*.05*1.604, 1, .2/(p2+8+i(gk811))
k32       randi     ifrq*.25*1.604, .1, .3/(p2+8+i(gk811))
a31       oscili    kenv31, ifrq*1.604+k31+k32, i(gk813)
kenv41    expseg    .01, irise, iamp*1200, 8+ i(gk811)-irise, .01
k41       randi     ifrq*.05*2.521, 1, .2/(p2+8+i(gk811))
k42       randi     ifrq*.25*2.521, .1, .3/(p2+i(gk811))
a41       oscili    kenv41, ifrq*2.521+k41+k42, i(gk813)
kenv51    expseg    .01, irise, iamp*.33*1200, 8+ i(gk811)-irise, .01
k51       randi     ifrq*.05*2.792, 1, .2/(p2+8+i(gk811))
k52       randi     ifrq*.25*2.792, .1, .3/(p2+8+i(gk811))
a51       oscili    kenv51, ifrq*2.792+k51+k52, i(gk813)
kenv61    expseg    .01, irise, iamp*.33*1200, 8+ i(gk811)-irise, .01
k61       randi     ifrq*.05*3.383, 1, .2/(p2+8+i(gk811))
k62       randi     ifrq*.25*3.383, .1, .3/(p2+8+i(gk811))
a61       oscili    kenv61, ifrq*3.383+k61+k62, i(gk813)
a1        =         a1+a11+a21+a31+a41+a51+a61
a3        multitap  a1, .1+i(k1), .5, .1+i(k2), .5, .1+i(k3), .5, .1+i(k4), .5, .1+i(k5), .5, .1+i(k6), .5, .1+i(k7), \
                      .5, .1+i(k8), .5, .1+i(k9), .5, .1+i(k10), .5

asig      =         (a1 + a3) * kgate * kvol

asig      clip      asig, 1, 28000
aL        =         asig*kpan
aR        =         asig*(1-kpan)
          outs      aL/10240, aR/10240
          vincr     ga1, aL*.64
          vincr     ga2, aR*.64
          endin

          instr     20
          denorm    ga1, ga2
k12       init      .57                                         ; reverb send min .1, max 1
al, ar    reverbsc  ga1, ga2, k12, 12000, sr, .2, 0
asigld    dcblock   al
asigrd    dcblock   ar
asigl     clip      asigld, 2, 30000
asigr     clip      asigrd, 2, 30000
          outs      asigl/10240, asigr/10240
          clear     ga1, ga2
          endin
</CsInstruments>
<CsScore>
i 1999 0 13  ; stops after 13 seconds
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

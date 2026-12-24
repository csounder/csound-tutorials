<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-bp-ring.csd: Bohlen-Pierce: Ring Modulation
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0
ga2       init      0

; Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gipierce  ftgen     22, 0, 32, -2, 13, 3, 261.625565, 60, 1/1, 4825/4434, 5794/4893, 8989/6976, 11146/7949, 3691/2419, \
                      16310/9823, 1646/911, 7257/3691, 8680/4057, 19573/8407, 21451/8467, 25504/9251, 3/1

gi51      ftgen     51, 0, 513, 5, .01, 512, 1
gi52      ftgen     52, 0, 8192, 9, 1, 1, 0
gi53      ftgen     53, 0, 512, 9, 0, 42, 1, 172, 1, 84, -1, 172, -1, 42, 0

; maxalloc 1, 12

          turnon    20
          instr     1999                   ; the end
          event_i   "e", 0, 15
          endin

          instr     1

kvol      =         0.944882               ; controller 7, 0 to 1
kvol      port      kvol, .1

kpan      =         0.496063               ; controller 6, 1 to 0
kpan      port      kpan, .1

i3        pow       3, 1/13
irange    =         i3 * 6
kfrq      init      1+(irange-(1))*64/127  ; controller 8, 1 to irange
kfrq      port      kfrq, .1

kmod      =         15.6142                ; controller 9, 1 to 30
kmod      port      kmod, .1

inote     cpstuni   p4, gipierce

kenv      madsr     .02, .2, .9, 2

iamp      =         1*p5/127
kgate     linenr    kmod+20, .01, 4.2, 2
k1        envlpx    kmod+512, .01, .6, .6, 51, 1, .01
i1        pow       3, 1/13

a1        oscili    k1, inote*(1-i1)+kfrq, 52
a2        oscili    a1, inote*1.001, 53

asig      =         (a1 * a2) * kenv * iamp * kvol

asig      clip      asig, 1, 28000
aL        =         asig*kpan
aR        =         asig*(1-kpan)
          outs      aL/93623, aR/93623
          vincr     ga1, aL*.44
          vincr     ga2, aR*.44
          endin

          instr     20
          denorm    ga1, ga2
aLin      buthp     ga1, 111
aRin      buthp     ga2, 111
aL, aR    reverbsc  aLin, aRin, 0.850, 12000, sr, 0.5, 1
aL        clip      aL, 1, 30000
aR        clip      aR, 1, 30000
          outs      aL/93623, aR/93623
          clear     ga1, ga2
          endin
</CsInstruments>
<CsScore>
i 1999 0 15  ; stops after 15 seconds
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

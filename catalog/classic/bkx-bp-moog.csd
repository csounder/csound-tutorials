<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-bp-moog.csd: Bohlen-Pierce: Moog Filter
; Richard Boulanger. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0
ga2       init      0

gisin     ftgen     1, 0, 16384, 10, 1

; Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gipierce  ftgen     22, 0, 32, -2, 13, 3, 261.625565, 60, 1/1, 4825/4434, 5794/4893, 8989/6976, 11146/7949, 3691/2419, \
                      16310/9823, 1646/911, 7257/3691, 8680/4057, 19573/8407, 21451/8467, 25504/9251, 3/1

          turnon    20
; turn default MIDI routing off

; route note events on channel 1 to instr 1

; Define MIDI controllers

; Initialize MIDI controllers
          instr     1999  ; the end
          event_i   "e", 0, 11
          endin

          instr     1
kvol      =         0.5   ; controller 73, 0 to 1
kvol      port      kvol, .01
kpan      =         0.5   ; controller 75, 0 to 1
kpan      port      kpan, .01
kvrb      =         0.5   ; controller 79, 0 to 1
kvrb      port      kvrb, .01
kflt      =         6010  ; controller 72, 20 to 12000
kflt      port      kflt, .01
kres      =         0.5   ; controller 80, .1 to .9
kres      port      kres, .01

icps      cpstuni   p4, gipierce
iamp      =         .5*p5/127

kenv      madsr     .02, .2, .9, .2

kfltmod   madsr     .2, .3, .35, .42

aosc1     vco       kenv, icps, 2
aosc2     vco       kenv, icps*.99, 2

amix      =         ( aosc1 + aosc2 ) * .5

afilt     moogvcf   amix, (261.62556+kflt)*kfltmod, kres

asig      =         afilt*kvol*iamp

aL, aR    pan2      asig, kpan

          outs      aL*3.3, aR*3.3

aLverb    =         aL * kvrb
aRverb    =         aR * kvrb
          vincr     ga1, aLverb
          vincr     ga2, aRverb
          endin

          instr     20
          denorm    ga1, ga2
aL, aR    reverbsc  ga1, ga2, 0.850, 12000, sr, 0.5, 1
          outs      aL*3.3, aR*3.3
          clear     ga1, ga2
          endin
</CsInstruments>
<CsScore>
i 1999 0 11  ; stops after 11 seconds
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

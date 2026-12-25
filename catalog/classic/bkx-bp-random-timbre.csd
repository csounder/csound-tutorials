<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-bp-random-timbre.csd: Bohlen-Pierce: A New Timbre on Each Key
; Richard Boulanger. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0
ga2       init      0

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
kvol      port      kvol, .1

kvrb      init      0.5   ; controller 75, 0 to 1

icps      cpstuni   p4, gipierce
iamp      =         10000*p5/127

kgate     madsr     .02, .2, .9, .2

inote     cpstuni   p4, gipierce
iveloc    =         1*p5/127

ifn       init      rnd(9.5)+1
ipan      init      rnd(1.1)*.9
iatk      init      rnd(.02)+.003

a1        oscili    1, icps, ifn
a2        oscili    1, icps*1.0017, ifn
a3        oscili    1, icps*1.003, ifn
a4        oscili    1, icps*1.00441, ifn
amix      =         (a1 + a2 + a3 + a4)/4
asig      =         amix * iveloc * kvol * kgate

aL, aR    pan2      asig, ipan

          outs      aL*1.6, aR*1.6
aLverb    =         aL * kvrb
aRverb    =         aR * kvrb
          vincr     ga1, aLverb
          vincr     ga2, aRverb
          endin

          instr     20
          denorm    ga1, ga2
aLin      buthp     ga1, 111
aRin      buthp     ga2, 111
aL, aR    reverbsc  aLin, aRin, 0.850, 12000, sr, 0.5, 1
          outs      aL*1.6, aR*1.6
          clear     ga1, ga2
          endin
</CsInstruments>
<CsScore>
i 1999 0 11  ; stops after 11 seconds
f 1 0 2048 10 1 .5 .333 .25 .2 .125 .0625 .03 .01 .005
f 2 0 2048 10 1 0 .6 0 .3 0 .2
f 3 0 2048 10 0 0 0 1 1 1
f 4 0 2048 10 1 .5 .2 .1 .05 .02
f 5 0 2048 10 1 0 .2 0 .1
f 6 0 2048 10 1 1
f 7 0 2048 10 0 0 1 0 1 1
f 8 0 2048 10 0 0 0 1 1 1
f 9 0 2048 10 0 1 0 .5 .4
f 10 0 2048 10 1 0 0 0 0 .3 .1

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

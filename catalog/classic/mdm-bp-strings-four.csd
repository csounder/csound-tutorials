<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-bp-strings-four.csd: Bohlen-Pierce: Four Strings
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0
ga2       init      0

; Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gipierce  ftgen     2, 0, 32, -2, 13, 3, 261.625565, 60, 1/1, 4825/4434, 5794/4893, 8989/6976, 11146/7949, 3691/2419, \
                      16310/9823, 1646/911, 7257/3691, 8680/4057, 19573/8407, 21451/8467, 25504/9251, 3/1

          turnon    20
          instr     1999      ; the end
          event_i   "e", 0, 44
          endin

          instr     1
kvol      =         0.708661  ; controller 7, 0 to 1
kvol      port      kvol, .1

kpan      =         0.496063  ; controller 10, 1 to 0
kpan      port      kpan, .1

kdepth    =         0.496063  ; controller 11, 1 to 0
kdepth    port      kdepth, .1

iamp      =         10000*p5/127
ifrq      cpstuni   p4, gipierce
kgate     madsr     .06, .21, .78, 2

ilfodel   =         .2
ilfodepth =         .5
ilfofunc  =         1
ilfofreq  =         4.000

          timout    0, ilfodel, output
krndz     randi     .5, 15
klfo      oscil     ilfodepth+krndz, ilfofreq, ilfofunc
output:

asig1     pluck     iamp, ifrq + klfo, ifrq, 0, 1
asig2     pluck     iamp, ifrq + klfo - .0008, ifrq, 4, 1
asig3     pluck     iamp, ifrq + klfo + .0008, ifrq, 3, 1
asig4     pluck     iamp, ifrq, ifrq, 5, 2, 2

aflt1     butbp     asig1 + asig2 + asig3 + asig4, 8110, 800
aflt2     butbp     asig1 + asig2 + asig3 + asig4, 2220, 100
aflt3     butbp     asig1 + asig2 + asig3 + asig4, 600, 200
aflt4     butbp     asig1 + asig2 + asig3 + asig4, 261.625, 120

amix      =         aflt1 + aflt2 + aflt3 + aflt4

asig      dcblock   amix * kgate

asig      clip      asig, 1, 22000

aLeft     =         asig*sqrt(kpan)
aRight    =         asig*sqrt(1-kpan)

kFront    =         sqrt(kdepth)
kBack     =         sqrt(1-kdepth)

ga1       =         ga1 + aLeft*.43
ga2       =         ga2 + aRight*.43

          outs      (aLeft * kFront + aLeft * kBack)/84021, (aRight * kFront + aRight * kBack)/84021
          endin

          instr     20
          denorm    ga1, ga2
aLin      buthp     ga1, 111
aRin      buthp     ga2, 111
aL, aR    reverbsc  aLin, aRin, 0.850, 12000, sr, 0.5, 1
aL        clip      aL, 1, 30000
aR        clip      aR, 1, 30000
          outs      (aL*.6 + aL)/84021, (aR*.6 + aR)/84021
ga1       =         0
ga2       =         0
          endin
</CsInstruments>
<CsScore>
i 1999 0 44  ; stops after 44 seconds
f 1 0 8192 10 1  ; Sine
; f2 is gipierce
f 3 0 1024 10 1 0 .3 0 .2 0 .14 0 .111  ; Square
f 4 0 1024 10 1 1 1 1 .7 .5 .3 .1  ; Pulse
f 5 0 1024 10 1 0 .111 0 .04 0 .02 0 .012  ; Triangle
f 6 0 1024 10 1 .5 .3 .25 .2 .167 .14 .125 .111  ; Sawtooth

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

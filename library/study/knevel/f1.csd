<CsoundSynthesizer>
; A melody of seven tones. Dr.B & Dr.C
; 2. Warmed up: a tube, a tape, a wooden box, some ground, a small room. By Dr.B & Dr.C
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
gaDocL init 0                         ; NEW: all sounds meet here
gaDocR init 0
giDocG init 1.45                    ; NEW: how loud. Measured, so that no version is too loud

instr 1
 kenv = linseg:k(0, .01, 1, p3-.31, .5, .3, 0)
 asig = vco2(.3, cpsmidinn(p4))
 asig = moogladder(asig, 1500, .25)*kenv
 gaDocL = gaDocL+(asig)
 gaDocR = gaDocR+(asig)
endin

instr 990                            ; NEW: here it becomes warm
aL    = gaDocL/1*giDocG
aR    = gaDocR/1*giDocG
aL    = tanh(aL*2)*.62                 ; 1. a tube: it adds a few low overtones
aR    = tanh(aR*2)*.62
kwow  = 7+.9*oscili:k(1, .43)+jspline:k(.35, .7, 2.3)
aL    vdelay3 aL, a(kwow), 40          ; 2. a tape: it never runs quite evenly
aR    vdelay3 aR, a(kwow+.6), 40
aL    = tone(aL, 3200)*.85+aL*.15      ; 3. a wooden box: it takes the sharp edges away
aR    = tone(aR, 3200)*.85+aR*.15
aL    = aL+.35*butterlp(aL, 180)       ; 4. and a little more ground under the feet
aR    = aR+.35*butterlp(aR, 180)
a1, a2 reverbsc aL, aR, .62, 4500
aL    = aL+a1*.16                      ; 5. a small room
aR    = aR+a2*.16
aL    clip aL, 0, .9, .6               ; a soft ceiling: nothing goes above .9
aR    clip aR, 0, .9, .6
      outs aL*1, aR*1
      clear gaDocL, gaDocR
endin
alwayson 990
</CsInstruments>
<CsScore>
i 1 0 0.7 52
i 1 0.6 0.7 59
i 1 1.2 0.7 64
i 1 1.8 1.3 67
i 1 3 0.7 66
i 1 3.6 0.7 64
i 1 4.2 2.6 59
f 0 8.8
e
</CsScore>
</CsoundSynthesizer>

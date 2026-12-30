<CsoundSynthesizer>
; A melody of seven tones. Dr.B & Dr.C
; 3. Fattened up: three more copies, higher, lower, and an octave below. By Dr.B & Dr.C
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
giDocG init 1.65                    ; NEW: how loud. Measured, so that no version is too loud
opcode DocTune, a, ak                    ; NEW: a copy at another pitch. Two readers run through a short delay
ain, krt xin
kw    = .07
aph   phasor (1-krt)/kw
abuf  delayr .2
a1    deltapi aph*kw+.002
a2    deltapi ((aph+.5)%1)*kw+.002
      delayw ain
      xout a1*sin(aph*3.14159265)+a2*sin(((aph+.5)%1)*3.14159265)
endop

instr 1
 kenv = linseg:k(0, .01, 1, p3-.31, .5, .3, 0)
 asig = vco2(.3, cpsmidinn(p4))
 asig = moogladder(asig, 1500, .25)*kenv
 gaDocL = gaDocL+(asig)
 gaDocR = gaDocR+(asig)
endin

instr 990                            ; NEW: here it becomes fat
aL    = gaDocL/1*giDocG
aR    = gaDocR/1*giDocG
am    = (aL+aR)*.5
aup   DocTune am, cent(11)              ; 1. a copy a little higher
adn   DocTune am, cent(-13)             ; 2. a copy a little lower
asb   DocTune am, .5                    ; 3. a copy an octave below
asb   butterlp asb, 420
aL    = aL*.7+aup*.6+adn*.15+asb*.55    ; one copy goes to the left, the other one to the right
aR    = aR*.7+adn*.6+aup*.15+asb*.55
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
f 0 7.8
e
</CsScore>
</CsoundSynthesizer>

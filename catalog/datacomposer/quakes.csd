<CsoundSynthesizer>
; Every new earthquake on this planet, as it happens. It needs quakes.py, which sends the numbers
; Csound Data Composer, Dr.B's Csound Instrument Library
<CsOptions>
-odac -d -m0
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

giOSC   OSCinit 8000
giScale ftgen 0, 0, -7, -2, 0, 2, 3, 7, 8, 12, 14    ; the scale. Write your own
gaL     init 0
gaR     init 0

instr 1                                 ; it waits for the telephone to ring
kmag   init 0
kdep   init 0
klon   init 0
klat   init 0
again:
kok    OSClisten giOSC, "/quake", "ffff", kmag, kdep, klon, klat
if kok == 1 then
       event "i", 2, 0, 2+kmag*2, kmag, kdep, klon
  if kmag >= 4.5 then
       event "i", 3, 0, 12, kmag, klon
  endif
       kgoto again
endif
endin

instr 2                                 ; one earthquake. p4 = magnitude, p5 = depth in km, p6 = longitude
ideep  = sqrt(limit:i(p5, 0, 600)/600)            ; 0 = at the surface, 1 = very deep
istep  = int((1-ideep)*27)                        ; the deeper, the lower
ikey   = 40+12*int(istep/7)+table(istep % 7, giScale)
iz     = .05+.4*(limit:i(p4, 0, 8)/8)^1.5         ; the stronger, the louder
asig   = poscil:a(expon:a(1, 1+p4, .001), cpsmidinn(ikey))+poscil:a(expon:a(.3, .4, .001), cpsmidinn(ikey)*3.93)
asig   = asig*iz*linseg:a(0, .003, 1, 1, 1)
aL, aR pan2 asig, .5+p6/400                       ; the date line is at both ends of the room
       outs aL, aR
gaL    = gaL+aL*.5
gaR    = gaR+aR*.5
endin

instr 3                                 ; a strong one: the ground moves
ihz    = 58-p4*3
asig   = poscil:a(expon:a(.34, 9, .001), ihz)+butterlp:a(rand:a(expon:a(.5, 5, .001)), 90)
asig   = asig*linseg:a(0, .3, 1, 1, 1)
aL, aR pan2 asig, .5+p5/400
       outs aL, aR
gaL    = gaL+aL*.4
gaR    = gaR+aR*.4
endin

instr 99
aL, aR reverbsc gaL, gaR, .88, 7000
       outs aL*.6, aR*.6
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1  0 86400
i 99 0 86400
</CsScore>
</CsoundSynthesizer>

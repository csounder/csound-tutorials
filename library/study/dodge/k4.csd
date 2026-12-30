<CsoundSynthesizer>
; The summer of 2009, when the sun slept
; Kp index, GFZ Helmholtz Centre for Geosciences, CC BY 4.0. In thirds, as whole numbers from 0 to 27
; 28 different numbers, and 28 tones: four octaves of a major scale. Each number is a tone
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

giKp    ftgen 0, 0, -320, -2, 2, 4, 3, 2, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 0, 1, 2, 1, 3, 2, 2, 2, 4, 3, 2, 1, 1, 2, 3, 2, 3, \
             6, 6, 1, 1, 1, 3, 6, 5, 4, 5, 2, 1, 1, 1, 2, 3, 2, 2, 1, 3, 2, 5, 4, 2, 3, 1, 5, 4, 3, 3, 2, 2, \
             4, 2, 4, 3, 1, 5, 8, 7, 7, 9, 4, 4, 5, 5, 2, 4, 3, 4, 4, 1, 2, 1, 1, 3, 2, 2, 3, 2, 3, 1, 1, 3, \
             2, 2, 1, 3, 8, 10, 7, 9, 11, 7, 5, 4, 6, 3, 2, 4, 3, 5, 4, 3, 3, 3, 1, 1, 2, 1, 3, 1, 1, 0, 1, \
             1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 2, 1, 1, 2, 0, 1, 0, 0, 1, 1, 1, 1, 0, 0, 0, 1, 4, 4, 6, 5, 7, 1, \
             0, 2, 3, 2, 3, 2, 3, 3, 3, 9, 17, 15, 13, 5, 5, 7, 4, 4, 4, 6, 5, 5, 7, 7, 6, 6, 3, 6, 4, 4, 6, \
             2, 3, 6, 6, 1, 3, 3, 1, 2, 4, 2, 1, 2, 1, 2, 1, 1, 0, 2, 2, 2, 1, 3, 2, 2, 2, 3, 4, 3, 3, 2, 3, \
             0, 2, 2, 3, 1, 2, 2, 1, 0, 0, 1, 0, 0, 4, 3, 6, 4, 1, 0, 2, 7, 5, 4, 3, 2, 2, 0, 3, 2, 3, 3, 4, \
             1, 2, 1, 1, 0, 1, 1, 1, 3, 7, 8, 6, 6, 4, 4, 3, 5, 2, 2, 3, 2, 1, 2, 3, 3, 3, 4, 4, 4, 6, 6, 2, \
             1, 5, 7, 9, 12, 4, 7, 6, 5, 4, 5, 5, 2, 4, 3, 8, 6, 8, 3, 4, 1, 1, 2, 3, 2, 1, 6, 6, 6, 5, 4, 2, \
             3, 4
giScale ftgen 0, 0, -7, -2, 0, 2, 4, 5, 7, 9, 11
gaRoom  init 0

instr 1                                 ; reads number after number. The same number again: the tone is held
ipos   = p4
if ipos < 320 then
inum   table ipos, giKp
ilong  = 1
while ipos+ilong < 320 && table:i(ipos+ilong, giKp) == inum do
ilong  = ilong+1
od
ikey   = 40+12*int(inum/7)+table(inum % 7, giScale)
       event_i "i", 2, 0, ilong*.125+.4, ikey, inum/27
       event_i "i", 1, ilong*.125, .1, ipos+ilong
endif
endin

instr 2
ihz    = cpsmidinn(p4)
aenv   expsegr .001, .004, 1, 1.6, .05, .15, .001
asig   = poscil:a(.8, ihz)+poscil:a(expon:a(.35, .5, .001), ihz*4)+poscil:a(expon:a(.12, .12, .001), ihz*10)
asig   = asig*aenv*(.13+.14*p5)
aL, aR pan2 asig, .3+.4*p5
       outs aL, aR
gaRoom = gaRoom+asig*.35
endin

instr 99
aL, aR reverbsc gaRoom, gaRoom, .82, 8000
       outs aL*.8, aR*.8
gaRoom = 0
endin
</CsInstruments>
<CsScore>
i 1  0 .1 0
i 99 0 43
</CsScore>
</CsoundSynthesizer>
